From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfractint: compile with c17
Date: Sun, 29 Nov 2026 16:56:09 +0000
Message-ID: <593748.c7259290613@nixpkgs.nixlore.dev>
In-Reply-To: <593748@nixpkgs.nixlore.dev>
References: <593748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593748#issuecomment-7259290613
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593748 --checkout base`
Commit: `cbe95b2c351842db3d76eb9d96b0faa6424813d7`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- xfractint

---

Error logs: `x86_64-linux`

xfractint
<pre>editpal.c:1519:60: note: expected &#x27;void (*)(void)&#x27; but argument is of type &#x27;void (*)(int,  struct _RGBEditor *, void *)&#x27;
 1519 | static RGBEditor *RGBEditor_Construct(int x, int y, void (*other_key)(),
      |                                                     ~~~~~~~^~~~~~~~~~~~
editpal.c:2643:13: note: &#x27;PalTable__other_key&#x27; declared here
 2643 | static void PalTable__other_key(int key, RGBEditor *rgb, VOIDPTR info)
      |             ^~~~~~~~~~~~~~~~~~~
editpal.c:3320:19: error: passing argument 4 of &#x27;RGBEditor_Construct&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
 3320 |                   PalTable__change, this);
      |                   ^~~~~~~~~~~~~~~~
      |                   |
      |                   void (*)(struct _RGBEditor *, void *)
editpal.c:1520:46: note: expected &#x27;void (*)(void)&#x27; but argument is of type &#x27;void (*)(struct _RGBEditor *, void *)&#x27;
 1520 |                                       void (*change)(), VOIDPTR info)
      |                                       ~~~~~~~^~~~~~~~~
editpal.c:2534:13: note: &#x27;PalTable__change&#x27; declared here
 2534 | static void PalTable__change(RGBEditor *rgb, VOIDPTR info)
      |             ^~~~~~~~~~~~~~~~
make[1]: *** [&lt;builtin&gt;: editpal.o] Error 1
make[1]: Leaving directory &#x27;/build/xfractint-20.04p16/common&#x27;
make: *** [Makefile:314: xfractint] Error 2</pre>
