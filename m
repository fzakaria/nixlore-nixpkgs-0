From: "ptem" <ptem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.spectacle: segfault upon saving video recording
Date: Tue, 17 Mar 2026 20:20:35 +0000
Message-ID: <464035.c4077766854@nixpkgs.nixlore.dev>
In-Reply-To: <464035@nixpkgs.nixlore.dev>
References: <464035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464035#issuecomment-4077766854
X-GitHub-Login: ptem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding to this as I'm experiencing similar instability. I believe the initialization of spectacle is much more slow due to this as well, roughly a ~1s delay from keypress to the region selector + UI being visible.

On nixos-unstable, `amdgpu` with a 9070xt:
 - Screen recordings work + save fine, but the application crashes after saving + exiting out of spectacle.
 - When launching with "capture rectangular region" (presumably `spectacle -rbn`), canceling crashes and notifies through DrKonqi.
 - if instead I launch with `spectacle -rbn`, I get errors about being unable to load tesseract (fine, I don't have it installed), and the following:
```
...
spectacle: Unable to locate a suitable Tesseract shared library
spectacle: Tesseract runtime library not available
...
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
qmlRegisterType requires absolute URLs.
KCrash: Application '.spectacle-wrapped' crashing... crashRecursionCounter = 2
Segmentation fault         (core dumped) spectacle -rbn
```

additional system info:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.18, NixOS, 26.05 (Yarara), 26.05.20260316.5b2c2d8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/cncbwybi5fswwjkg9c76cgwm0bh6wsr9-source`
