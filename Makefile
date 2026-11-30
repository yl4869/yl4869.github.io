# 日常发文章：make run MESSAGE="标题"
# 说明：CI（GitHub Actions）会在推送到 main 后自动构建并部署到 Pages，
#       本地不再需要手动 deploy 到 deploy 分支。
.PHONY: run clean build commit

# 提交信息，可用 make run MESSAGE="..." 覆盖
MESSAGE ?= 更新博客 $(shell date '+%Y-%m-%d %H:%M')
COMMIT=deployed on $(shell date) by ${USER}: ${MESSAGE}

run: build commit
	@echo "====> 已推送 main，GitHub Actions 将自动部署到 Pages"

clean:
	rm -rf public

build:
	hugo

commit:
	git add -A
	@if git diff --cached --quiet; then \
		echo "没有改动，无需提交"; \
	else \
		git commit -m "$(COMMIT)" && git push origin main; \
	fi
