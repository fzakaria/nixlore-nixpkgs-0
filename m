From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clash-verge-rev: failed to launch with wayland
Date: Tue, 03 Mar 2026 14:20:56 +0000
Message-ID: <493923.c3991402300@nixpkgs.nixlore.dev>
In-Reply-To: <493923@nixpkgs.nixlore.dev>
References: <493923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493923#issuecomment-3991402300
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using NixOS 25.11 with KDE Plasma 6.5.0 and Wayland session, this happens to me:
```log
13:12:05.541 INFO app_lib::utils::resolve:40 T{tokio-runtime-worker} [ClashVergeRev] Version: 2.4.3
13:12:05.542 INFO app_lib::config::verge:302 T{tokio-runtime-worker} [Config] clash_core配置验证通过: Some("verge-mihomo")
13:12:05.542 INFO app_lib::utils::init:158 T{tokio-runtime-worker} [Setup] try to delete log files, day: 7
13:12:05.542 INFO app_lib::utils::init:410 T{tokio-runtime-worker} [Setup] 后台日志清理任务完成
13:12:05.545 INFO app_lib::config::config:104 T{tokio-runtime-worker} [Config] 生成运行时配置成功
13:12:05.545 INFO app_lib::config::config:112 T{tokio-runtime-worker} [Config] 开始验证配置
13:12:05.546 INFO app_lib::core::validate:331 T{tokio-runtime-worker} [Validate] 生成临时配置文件用于验证
13:12:05.546 INFO app_lib::core::validate:267 T{tokio-runtime-worker} [Validate] 开始验证配置文件: /home/n0099/.local/share/io.github.clash-verge-rev.clash-verge-rev/clash-verge-check.yaml
13:12:05.546 INFO app_lib::core::validate:270 T{tokio-runtime-worker} [Validate] 使用内核: verge-mihomo
13:12:05.546 INFO app_lib::core::validate:275 T{tokio-runtime-worker} [Validate] 验证目录: /home/n0099/.local/share/io.github.clash-verge-rev.clash-verge-rev
13:12:05.552 INFO app_lib::core::validate:295 T{tokio-runtime-worker} [Validate] -------- 验证结果 --------
13:12:05.552 INFO app_lib::core::validate:316 T{tokio-runtime-worker} [Validate] 验证成功
13:12:05.552 INFO app_lib::core::validate:317 T{tokio-runtime-worker} [Validate] -------- 验证结束 --------
13:12:05.552 INFO app_lib::config::config:128 T{tokio-runtime-worker} [Config] 配置验证成功
13:12:05.552 INFO app_lib::utils::window_manager:334 T{tokio-runtime-worker} [Window] 开始创建/显示主窗口, is_show=true
13:12:05.777 INFO app_lib::utils::window_manager:347 T{tokio-runtime-worker} [Window] 新窗口创建成功
13:12:05.777 INFO app_lib::utils::window_manager:86 T{tokio-runtime-worker} [Window] [防抖] 窗口操作被允许执行
13:12:05.777 INFO app_lib::utils::window_manager:149 T{tokio-runtime-worker} [Window] 开始智能显示主窗口
13:12:05.790 INFO app_lib::utils::window_manager:257 T{tokio-runtime-worker} [Window] 开始激活窗口
13:12:05.790 INFO app_lib::utils::window_manager:302 T{tokio-runtime-worker} [Window] 窗口激活成功
13:12:05.790 INFO app_lib::core::tray:518 T{tokio-runtime-worker} [Tray] 正在从AppHandle创建系统托盘
13:12:05.801 INFO app_lib::core::tray:220 T{tokio-runtime-worker} [Tray] System tray created successfully
13:12:05.802 INFO app_lib::core::hotkey:262 T{tokio-runtime-worker} [Setup] Hotkey initialized
13:12:05.803 INFO app_lib::core::timer:80 T{tokio-runtime-worker} [Timer] 已注册的定时任务数量: 0
13:12:05.803 INFO app_lib::core::timer:150 T{tokio-runtime-worker} [Timer] Timer initialization completed
13:12:05.855 INFO app_lib::core::service:490 T{tokio-runtime-worker} [Service] 服务当前可用，检查是否需要重装
13:12:05.855 INFO app_lib::core::service:330 T{tokio-runtime-worker} [Service] 开始检查服务版本 (IPC)
13:12:05.856 INFO app_lib::core::service:509 T{tokio-runtime-worker} [Service] 服务就绪，直接启动
13:12:05.856 INFO app_lib::core::manager::state:113 T{tokio-runtime-worker} [Core] Starting core in service mode
13:12:05.856 INFO app_lib::core::service:394 T{tokio-runtime-worker} [Service] 正在尝试通过服务启动核心
13:12:05.856 INFO app_lib::core::service:330 T{tokio-runtime-worker} [Service] 开始检查服务版本 (IPC)
13:12:05.857 INFO app_lib::core::service:400 T{tokio-runtime-worker} [Service] 服务已运行且版本匹配，直接使用
13:12:05.857 INFO app_lib::core::service:360 T{tokio-runtime-worker} [Service] 尝试使用现有服务启动核心
13:12:05.859 INFO app_lib::core::service:388 T{tokio-runtime-worker} [Service] 服务成功启动核心
13:12:05.921 INFO app_lib::core::event_driven_proxy:147 T{tokio-runtime-worker} [Network] 事件驱动代理管理器启动
13:12:05.921 INFO app_lib::core::sysopt:108 T{tokio-runtime-worker} [Core] 已启用事件驱动代理守卫
13:12:05.924 INFO app_lib::core::event_driven_proxy:228 T{tokio-runtime-worker} [Network] 初始化代理状态
13:12:05.924 INFO app_lib::core::event_driven_proxy:243 T{tokio-runtime-worker} [Network] 代理状态初始化完成: sys=false, pac=false
Gdk-Message: 13:12:06.137: Error 71 (Protocol error) dispatching to Wayland display.
```
runing `clash-verge` with root user seems fixed it.
