From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Sun, 14 Sep 2025 15:45:47 +0000
Message-ID: <442652.c3289641973@nixpkgs.nixlore.dev>
In-Reply-To: <442652@nixpkgs.nixlore.dev>
References: <442652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442652#issuecomment-3289641973
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>        > /nix/store/zkvp5mrs2x620labv8gy506rrqdd9r35-tcl-9.0.1/include/tclTomMath.h:45:13: fatal error: tommath.h: No such file or directory
>        >    45 | #   include "tommath.h"
>        >       |             ^~~~~~~~~~~
> ```

Adding `libtommath` to `buildInputs` fixes that but produces different errors:
```
_tkinter.c: In function ‘unicodeFromTclObj’:
_tkinter.c:508:49: error: passing argument 2 of ‘Tcl_GetStringFromObj’ from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  508 |     const char *s = Tcl_GetStringFromObj(value, &len);
      |                                                 ^~~~
      |                                                 |
      |                                                 int *
In file included from /nix/store/zkvp5mrs2x620labv8gy506rrqdd9r35-tcl-9.0.1/include/tcl.h:2442,
                 from _tkinter.c:51:
/nix/store/zkvp5mrs2x620labv8gy506rrqdd9r35-tcl-9.0.1/include/tclDecls.h:1754:43: note: expected ‘Tcl_Size *’ {aka ‘long int *’} but argument is of type ‘int *’
 1754 |                                 Tcl_Size *lengthPtr);
      |                                 ~~~~~~~~~~^~~~~~~~~
```
