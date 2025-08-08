From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Fri, 08 Aug 2025 15:49:04 +0000
Message-ID: <428972.c3168365800@nixpkgs.nixlore.dev>
In-Reply-To: <428972@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#issuecomment-3168365800
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @fxzzi
> 
> You can make tuigreet claim the vt via following systemd config in `greetd.service`
> 
> ```
> [Service]
> StandardError=journal
> StandardInput=tty
> # Without this errors will spam on screen
> StandardOutput=tty
> 
> # Without these bootlogs will spam on screen
> TTYPath=/dev/tty1
> TTYReset=true
> TTYVHangup=true
> TTYVTDisallocate=true
> ```
> 
> reference: https://www.reddit.com/r/NixOS/comments/u0cdpi/tuigreet_with_xmonad_how/

This worked! would people here like for me to open a PR so this can be the default behavior?
