From: "LekKit" <LekKit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rvvm: 0.6 -> 0.6-unstable-2025-10-02, add dramforever as maintainer, add updateScript
Date: Thu, 16 Oct 2025 05:45:55 +0000
Message-ID: <450920.c3409262603@nixpkgs.nixlore.dev>
In-Reply-To: <450920@nixpkgs.nixlore.dev>
References: <450920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450920#issuecomment-3409262603
X-GitHub-Login: LekKit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> > issues with proprietary Linux nvidia drivers + RVVM seccomp isolation
> 
> https://forums.developer.nvidia.com/t/570-86-16-libglx-nvidia-so-calls-open-dup-close-close-on-every-frame/324035/4

It's great if it's fixed, but yeah, point is that RVVM SDL support is for platforms where a native toolkit is not yet used (MacOS, Emscripten, Serenity, Redox, etc).
The native X11/Wayland backends are more performant due to using shared memory as VRAM (XShm/wl shm), and have low-latency threaded input event handling instead of fixed rate polling that is inherent to SDL.
