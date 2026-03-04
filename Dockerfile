FROM artifactory.nioint.com/dd-venus-docker-virtual/base/rockylinux/rockylinux8.7python3.13:1.1

WORKDIR /app

# Install deps first for better layer caching
COPY requirements.txt /app/requirements.txt

# Proxy for dependency downloads (adjust/remove if your build env doesn't need it)
ENV http_proxy=http://proxy.nioint.com:8080
ENV https_proxy=http://proxy.nioint.com:8080

RUN python3 -m ensurepip --upgrade && \
    python3 -m pip install --no-cache-dir --upgrade pip && \
    python3 -m pip install --no-cache-dir -r /app/requirements.txt

# Clear proxy
ENV http_proxy=
ENV https_proxy=

COPY . /app

ENV PYTHONUNBUFFERED=1
EXPOSE 8000

# Run the Flask app (note: app.py supports --host/--port args)
CMD ["python3", "-u", "fy_calc_web/app.py", "--host", "0.0.0.0", "--port", "8000"]
