From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xorg.xorgserver: need to keep 21.1.18 due to upstream regression
Date: Wed, 17 Dec 2025 10:24:58 +0000
Message-ID: <471620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471620
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change in #457804 breaks nvidia-drm as has been reported in multiple places ([1](https://askubuntu.com/q/1560297/1027063) [2](https://discussion.fedoraproject.org/t/nvidia-drivers-broken-after-recent-update/172737/3) [3](https://bbs.archlinux.org/viewtopic.php?id=309874)) and reproduced on my machine (laptop with both integrated AMD GPU and discrete NVIDIA GPU). Error message:

```
glx: failed to create dri3 screen
failed to load driver: nvidia-drm
```

The message can be seen in multiple places where OpenGL is used, typically when `glxinfo` is run. Before this is fixed in the upstream, we need to keep the 21.1.18 version available in nixpkgs for affected users.

CC @LeSuisse

---
GitHub: https://github.com/NixOS/nixpkgs/issues/471620
