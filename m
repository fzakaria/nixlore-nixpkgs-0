From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gawk: 5.4.0 -> 5.4.1
Date: Sun, 12 Jul 2026 18:16:13 +0000
Message-ID: <540158.c4952243883@nixpkgs.nixlore.dev>
In-Reply-To: <540158@nixpkgs.nixlore.dev>
References: <540158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540158#issuecomment-4952243883
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 1488f541dc3309d5e9b64470ce9890aa4a3fcbba somehow broken `libpng` in `staging` as:

```
$ nix build --no-link -f. libpng -L
...
libpng-apng> contrib/libtests/pnggetset.c: In function 'test_plte_roundtrip':
libpng-apng> contrib/libtests/pnggetset.c:53:8: error: implicit declaration of function 'setjmp' [-Wimplicit-function-declaration]
libpng-apng>    53 |    if (setjmp(png_jmpbuf(png_ptr)))
libpng-apng>       |        ^~~~~~
libpng-apng> In file included from contrib/libtests/pnggetset.c:23:
libpng-apng> contrib/libtests/../../png.h:996:8: error: 'LIBPNG_WAS_COMPILED_WITH__PNG_NO_SETJMP' undeclared (first use in this function)
libpng-apng>   996 |       (LIBPNG_WAS_COMPILED_WITH__PNG_NO_SETJMP)
libpng-apng>       |        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
