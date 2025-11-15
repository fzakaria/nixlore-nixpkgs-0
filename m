From: "rszyma" <rszyma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osu-lazer-bin: fix opengl renderer on nvidia + wayland
Date: Sat, 15 Nov 2025 23:43:21 +0000
Message-ID: <462052.c3537100738@nixpkgs.nixlore.dev>
In-Reply-To: <462052@nixpkgs.nixlore.dev>
References: <462052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462052#issuecomment-3537100738
X-GitHub-Login: rszyma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It shouldn't be needed, it fails silently if not found.

The problem with hiding it behind `nativeWayland` or similar, is that some people may not set nativeWayland=true but instead set `SDL_VIDEODRIVER=wayland` in globabal env vars. Osu will still try running wayland but it won't work if on nvidia.

---

BTW, I tried the alternative of setting `__EGL_EXTERNAL_PLATFORM_CONFIG_DIRS=/etc/egl/egl_external_platform.d` but somehow it doesn't work (looks like a bug in egl-wayland with resolving more than 2 layers of symlinks). Setting `__EGL_EXTERNAL_PLATFORM_CONFIG_DIRS=/run/opengl-driver/share/egl/egl_external_platform.d` does work, but I don't think it will work outside nixos? In a way `/etc/egl/egl_external_platform.d` path is more portable.
