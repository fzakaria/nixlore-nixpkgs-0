From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mame: use sdl3 directly; fix Darwin build
Date: Mon, 02 Mar 2026 04:54:15 +0000
Message-ID: <495586.c3982066609@nixpkgs.nixlore.dev>
In-Reply-To: <495586@nixpkgs.nixlore.dev>
References: <495586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495586#issuecomment-3982066609
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I see what's going on. The default OSD was only changed from `sdl` to `sdl3` on macOS, not any of the other platforms: https://github.com/mamedev/mame/blob/d87f59736550a3d3f557f0fe268eb2e5436ae7b1/makefile#L449-L471

From <https://github.com/mamedev/mame/commit/8349e95e3e0ea4d3081739e2b8bb5787b9e366ba>:
> SDL3 is the default for macOS targets.  Linux/Windows can build with `OSD=sdl3` while we wait for better distro support for SDL3.  Both X11 and Wayland sessions are fully supported on Linux.

Am I okay explicitly set it to `OSD=sdl3` everywhere, or should we look for a different approach?
