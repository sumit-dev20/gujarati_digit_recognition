# 1. Use an official Python runtime as the base image
FROM python:3.10

# 2. Set working directory inside the container
WORKDIR /app

# 3. Copy dependency file first (for caching layers)
COPY requirements.txt .

# 4. Install Python dependencies
RUN pip install -r requirements.txt

# 5. Copy the rest of the project files into the container
COPY . .

# 6. Expose a port (only if your project serves an API or Streamlit app)
EXPOSE 8501

# 7. Set the command to run your project (example: streamlit app)
CMD ["streamlit", "run", "app.py"]
