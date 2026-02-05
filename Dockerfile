FROM redis:7.4-alpine

LABEL maintainer="Thuy Dinh <thuydx@zendgroup.vn>" \
      author="Thuy Dinh" \
      description="Optimized Redis image"

# Copy custom redis config
COPY redis.conf /usr/local/etc/redis/redis.conf

# Expose Redis port
EXPOSE 6379

# Use custom config
CMD ["redis-server", "/usr/local/etc/redis/redis.conf"]
