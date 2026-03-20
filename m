From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: fix qt wrapping
Date: Fri, 20 Mar 2026 12:03:31 +0000
Message-ID: <499937.c4097549803@nixpkgs.nixlore.dev>
In-Reply-To: <499937@nixpkgs.nixlore.dev>
References: <499937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499937#issuecomment-4097549803
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've mentioned this already in PR description:
> The hook provided by wrapQtAppsHook only apply to ELF files, so the python script won't be wrapped.

When wrapQtAppsHooks runs, `$out/bin/pince` is a .py file, not an ELF, so it is skipped by the hook. `qtWrapperArgs` is still populated so it can be used for manual wrapping.

Without this I cannot launch pince on my system (NixOS 25.11, KDE):
```
$ sudo -E pince
qt.qpa.plugin: Could not load the Qt platform plugin "wayland" in "" even though it was found.
qt.qpa.plugin: From 6.5.0, xcb-cursor0 or libxcb-cursor0 is needed to load the Qt xcb platform plugin.
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: linuxfb, offscreen, vnc, xcb, minimal, minimalegl, wayland-brcm, wayland-egl, wayland, vkkhrdisplay, eglfs.

error: 
Killed by signal 6.
```
