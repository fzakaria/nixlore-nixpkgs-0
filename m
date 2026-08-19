From: "domifi" <domifi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libfprint-2-tod1-goodix
Date: Wed, 19 Aug 2026 12:29:28 +0000
Message-ID: <548503.c5342111377@nixpkgs.nixlore.dev>
In-Reply-To: <548503@nixpkgs.nixlore.dev>
References: <548503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548503#issuecomment-5342111377
X-GitHub-Login: domifi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, there are multiple confusing things happening here:

The AUR package [libfprint-2-tod1-goodix](https://aur.archlinux.org/packages/libfprint-2-tod1-goodix) is for devices with USB-ID `27c6:550a`, not `27c6:533c`. In this regard it is equivalent to the nixpkg package [libfprint-2-tod1-goodix-550a](https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/li/libfprint-2-tod1-goodix-550a/package.nix). In fact, the -550a nixpkg package downloads from the same URL as the AUR package (`https://download.lenovo.com/pccbbs/mobiles/r1slg01w.zip`).

This also explains the version mismatch. 0.0.6 seems to be the last version supporting `27c6:533c` (the reader in my XPS 13 9300), while later versions seem to be only for `27c6:550a`. https://code.launchpad.net/libfprint-2-tod1-goodix on branch `ubuntu/jammy-devel` has both 0.0.6 and 0.0.9 and implies compatibility for `53xc` and `550a` respectively:
```
[ubuntu/jammy-devel][/tmp/tmp.1Vq0VPlMlD/libfprint-2-tod1-goodix]$ ls usr/lib/x86_64-linux-gnu/libfprint-2/tod-1
libfprint-tod-goodix-53xc-0.0.6.so  libfprint-tod-goodix-550a-0.0.9.so
```

I have briefly tested `libfprint-tod-goodix-550a` with my `27c6:533c`-device (XPS 13 9300) and it didn't work.

Additionally, I am not convinced Launchpad is fully accessible again. Somethings still seems to be wrong with git.launchpad.net. Any device at my home internet connection can't reach the server. The clone times out. Connected through a mobile hotspot works, and so does cloning to my VPS. Maybe this is ISP-related? (I use Vodafone Germany (Netz BaWü Hessen)) I don't think it is my setup, as it stopped working without a change from my side.
