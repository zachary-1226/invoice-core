# 使用轻量级官方 Go 1.21 Alpine 镜像作为基础镜像
FROM golang:1.21-alpine

# 安装必要的系统级依赖（如 git、ca-certificates 等）
RUN apk add --no-cache git ca-certificates build-base

# 设置工作目录为 /app
WORKDIR /app

# 将项目的所有文件拷贝到容器的 /app 目录下
COPY . .

# 整理并下载依赖项，确保生成并补全 go.sum
RUN go mod tidy

# 默认启动命令：运行核心测试用例
CMD ["go", "run", "examples/core_runner.go"]
