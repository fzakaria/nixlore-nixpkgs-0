From: "Popax21" <Popax21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnv: bind /etc/egl to fix EGL on NVIDIA systems
Date: Sat, 24 Oct 2026 15:37:22 +0000
Message-ID: <578041.c6386114498@nixpkgs.nixlore.dev>
In-Reply-To: <578041@nixpkgs.nixlore.dev>
References: <578041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578041#issuecomment-6386114498
X-GitHub-Login: Popax21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's required in /etc/egl for some applications, another example is gamescope

Per my testing (on a latest `nixos-unstable` / NixOS 26.11 Zokor machine), it is required for all EGL apps (i.e. all OpenGL Wayland apps) on an NVIDIA system. Running under `strace`, it seems like `libnvidia_EGL.so` is hardcoded to only check `/etc/egl/egl_external_platform.d` / `/usr/share/egl/egl_external_platform.d` (in order) for its platform definition files; `$XDG_DATA_DIRS` (i.e. `/run/opengl-driver`) is never consulted.
