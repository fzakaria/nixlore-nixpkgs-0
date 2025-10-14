From: "LekKit" <LekKit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rvvm: 0.6 -> 0.6-unstable-2025-10-02, add dramforever as maintainer, add updateScript
Date: Tue, 14 Oct 2025 05:57:51 +0000
Message-ID: <450920.c3400231260@nixpkgs.nixlore.dev>
In-Reply-To: <450920@nixpkgs.nixlore.dev>
References: <450920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450920#issuecomment-3400231260
X-GitHub-Login: LekKit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Also, IMHO, there is not reason for building RVVM with both sdl and wayland/x11 support. But CC @LekKit.

The upstream default is to build X11 + Wayland support on Linux, and SDL2 on Darwin (MacOS).

The native X11/Wayland backends are slightly more performant, and SDL causes issues with proprietary Linux nvidia drivers + RVVM seccomp isolation. Those are worked around by forcing SDL to run over XWayland in software rendering, but really there are no real reasons to use it that way.

> First thing that comes to mind to replacing SDL2 with SDL3. I'll write about other changes later.

Yeah not a bad idea if the distro already started to default to SDL2-compat. Pass `USE_SDL=3` to do this, but upstream default is so that older distributions without SDL3 may still build it out of the box. There technically isn't much difference between the two.
