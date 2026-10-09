From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-screen-recorder-gtk: fix tray icons
Date: Fri, 09 Oct 2026 06:19:26 +0000
Message-ID: <571637.c6075535050@nixpkgs.nixlore.dev>
In-Reply-To: <571637@nixpkgs.nixlore.dev>
References: <571637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571637#issuecomment-6075535050
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream code seems to have a comment saying that using the icon names alone doesn't work outside of KDE. Have you tested this in other environments? If not, a safer approach might be to replace the paths to absolute paths under `$out`.

为什么不是上游搞错了，其实不存在这种问题呢。我观察 waybar 托盘模块的日志，托盘应用们都是提供图标名而不是一个硬编码路径，这十分合理，根据 xdg 图标主题规范应用应在规范的路径下查找图标和主题，这是图标主题能够工作的根本机制。总之我不想把上游的错误做法带到 nixos 中来。

English translation：
Why isn’t it that upstream is mistaken and this issue doesn’t actually exist? From observing the logs of Waybar’s tray module, tray‑applications all provide icon names rather than hard‑coded paths. This makes perfect sense. Per the XDG Icon Theme specification, applications are supposed to look up icons and themes in the standard locations — this is the fundamental mechanism that makes icon theming work. In short, I do not want to carry over upstream’s flawed approach into NixOS.
