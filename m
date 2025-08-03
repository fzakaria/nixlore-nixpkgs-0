From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] openrazer: 3.10.1 -> 3.10.3
Date: Sun, 03 Aug 2025 17:18:12 +0000
Message-ID: <426784.c3148571677@nixpkgs.nixlore.dev>
In-Reply-To: <426784@nixpkgs.nixlore.dev>
References: <426784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426784#issuecomment-3148571677
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per [docs](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases) this seems to fall into eligible category "Patch versions with fixes", but to confirm that probably need to try it with kernel 6.14 .

Based on build failure:
```
       > razermouse_driver.c: In function 'razer_mouse_init':
       > razermouse_driver.c:4940:5: error: implicit declaration of function 'hrtimer_init'; did you mean 'hrtimers_init'? []
       >  4940 |     hrtimer_init(&dev->repeat_timer, CLOCK_MONOTONIC, HRTIMER_MODE_REL);
       >       |     ^~~~~~~~~~~~
       >       |     hrtimers_init
       > make[4]: *** [/nix/store/4a87dmba6q8r9h91x9vgb5kwzpcxv66b-linux-6.15.8-dev/lib/modules/6.15.8/source/scripts/Makefile.build:203: razermouse_driver.o] Error 1
```
These source lines likely relevant and for kernel 6.13+ `hrtimer_setup` will be used instead of `hrtimers_init`.

https://github.com/openrazer/openrazer/blob/aa2a123a1d18e72ad1dc1f669e6a211fd39f2cfe/driver/razermouse_driver.c#L5026-L5033

So it should build fine on 6.12 (latest available before removal)

P.S.
From [6.15 release notes](https://cdn.kernel.org/pub/linux/kernel/v6.x/ChangeLog-6.15):
```
commit 9779489a31d77a7b9cb6f20d2d2caced4e29dbe6
Author: Nam Cao <namcao@linutronix.de>
Date:   Wed Feb 5 11:55:10 2025 +0100

    hrtimers: Delete hrtimer_init()
    
    hrtimer_init() is now unused. Delete it.
```
Link: https://lore.kernel.org/all/003722f60c7a2a4f8d4ed24fb741aa313b7e5136.1738746927.git.namcao@linutronix.de
