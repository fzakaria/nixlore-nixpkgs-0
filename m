From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xf86-video-{sis{,usb},sun{cg6,ffb,leo},tdfx}: refactor, move to pkgs/by-name & rename from xorg namespace
Date: Sat, 10 Jan 2026 08:10:24 +0000
Message-ID: <478633.c3732135429@nixpkgs.nixlore.dev>
In-Reply-To: <478633@nixpkgs.nixlore.dev>
References: <478633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478633#issuecomment-3732135429
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478633`
Commit: `ea91683f67bf26b1c939e95070a3ac84f9941f52`

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- xf86-video-tdfx (xorg.xf86videotdfx)

  :white_check_mark: 9 packages built:

- extra-container
- nixos-container
- nixpkgs-manual
- xf86-video-nouveau (xorg.xf86videonouveau)
- xf86-video-sisusb (xorg.xf86videosisusb)
- xf86-video-suncg6 (xorg.xf86videosuncg6)
- xf86-video-sunffb (xorg.xf86videosunffb)
- xf86-video-sunleo (xorg.xf86videosunleo)
- xf86-video-v4l (xorg.xf86videov4l)

---

Error logs: `aarch64-linux`

xf86-video-tdfx
<pre>tdfx_io.c: In function &#x27;TDFXReadControlPIO&#x27;:
tdfx_io.c:56:10: error: implicit declaration of function &#x27;inb&#x27;; did you mean &#x27;minb&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
   56 |   return inb(pTDFX-&gt;PIOBase[0]+addr+1);
      |          ^~~
      |          minb
tdfx_io.c: In function &#x27;TDFXWriteChipLongPIO&#x27;:
tdfx_io.c:60:3: error: implicit declaration of function &#x27;outl&#x27;; did you mean &#x27;moutl&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
   60 |   outl(pTDFX-&gt;PIOBase[chip]+addr, val);
      |   ^~~~
      |   moutl
tdfx_io.c: In function &#x27;TDFXReadChipLongPIO&#x27;:
tdfx_io.c:64:10: error: implicit declaration of function &#x27;inl&#x27;; did you mean &#x27;ynl&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
   64 |   return inl(pTDFX-&gt;PIOBase[chip]+addr);
      |          ^~~
      |          ynl
make[2]: *** [Makefile:513: tdfx_io.lo] Error 1
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [Makefile:451: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:383: all] Error 2</pre>
