# Stage production only - menggunakan build yang sudah ada
FROM nginx:alpine

# Copy folder dist yang sudah di-build
COPY dist /usr/share/nginx/html

# Copy custom nginx config
COPY nginx.conf /etc/nginx/nginx.conf

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]