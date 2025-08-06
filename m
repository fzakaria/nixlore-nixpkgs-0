From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Wed, 06 Aug 2025 07:27:31 +0000
Message-ID: <428972.c3157732646@nixpkgs.nixlore.dev>
In-Reply-To: <428972@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#issuecomment-3157732646
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fxzzi

You can make tuigreet claim the vt via following systemd config in `greetd.service`
```
[Service]
StandardError=journal
StandardInput=tty
# Without this errors will spam on screen
StandardOutput=tty

# Without these bootlogs will spam on screen
TTYPath=/dev/tty1
TTYReset=true
TTYVHangup=true
TTYVTDisallocate=true
```
reference: <https://www.reddit.com/r/NixOS/comments/u0cdpi/tuigreet_with_xmonad_how/>
