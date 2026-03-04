From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-zlib: disable tests
Date: Wed, 04 Mar 2026 23:18:38 +0000
Message-ID: <494567.c4000915069@nixpkgs.nixlore.dev>
In-Reply-To: <494567@nixpkgs.nixlore.dev>
References: <494567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494567#issuecomment-4000915069
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is strictly a `zlib` issue, but might be worth bringing up.

---

I looked a bit more into what `guile-zlib` does to find `zlib`.

`configure.ac`:
```autoconf
PKG_CHECK_MODULES([LIBZ], [zlib])
AC_MSG_CHECKING([libz library directory])
PKG_CHECK_VAR([LIBZ_LIBDIR], [zlib], [libdir])
AC_MSG_RESULT([$LIBZ_LIBDIR])
AS_IF([test "x$LIBZ_LIBDIR" = "x"], [
  AC_MSG_FAILURE([Unable to identify libz lib path.])
])
AC_SUBST([LIBZ_LIBDIR])
```

`zlib.pc` from `zlib.dev`:
```pkg-config
prefix=/nix/store/vl8jkqpr0l3fac3cxiy4nwc5paiww1lv-zlib-1.3.1
exec_prefix=${prefix}
libdir=/nix/store/njwanmygmqc5vdhx22mnipiihqp39ysr-zlib-1.3.1-static/lib
sharedlibdir=/nix/store/vl8jkqpr0l3fac3cxiy4nwc5paiww1lv-zlib-1.3.1/lib
includedir=/nix/store/87y9237m9c9m9mxk9ajwdfmn78vz6w2y-zlib-1.3.1-dev/include

Name: zlib
Description: zlib compression library
Version: 1.3.1

Requires:
Libs: -L${libdir} -L${sharedlibdir} -lz
Cflags: -I${includedir}
```

It just loads `libdir` variable from `zlib.pc` and then tries to link to `libz` there (with `.so` seemingly appended by `dynamic-link` in guile):

`configure.log`:
```text
configure:3313: checking for zlib
configure:3320: $PKG_CONFIG --exists --print-errors "zlib"
configure:3323: $? = 0
configure:3337: $PKG_CONFIG --exists --print-errors "zlib"
configure:3340: $? = 0
configure:3398: result: yes
configure:3402: checking libz library directory
configure:3409: $PKG_CONFIG --exists --print-errors "zlib"
configure:3412: $? = 0
configure:3428: result: /nix/store/njwanmygmqc5vdhx22mnipiihqp39ysr-zlib-1.3.1-static/lib
```

`config.scm`:
```scheme
(define-module (zlib config)
  #:export (%libz))

(define %libz
  "/nix/store/njwanmygmqc5vdhx22mnipiihqp39ysr-zlib-1.3.1-static/lib/libz")
```

`zlib.scm`:
```scheme
(define %zlib
  (delay (dynamic-link %libz)))
```

`libdir` in `zlib.pc` changed to `zlib.static` if `splitStaticOutput` is true (default):

https://github.com/NixOS/nixpkgs/blob/e2e86be86b8c028be392f39e1667fb3ee829d410/pkgs/development/libraries/zlib/default.nix#L74

---

Pointing it directly to correct path with env var seems to work:

```diff
--- a/pkgs/by-name/gu/guile-zlib/package.nix
+++ b/pkgs/by-name/gu/guile-zlib/package.nix
@@ -32,6 +32,8 @@
   propagatedBuildInputs = [ zlib ];
   makeFlags = [ "GUILE_AUTO_COMPILE=0" ];

+  env.LIBZ_LIBDIR = "${lib.getLib zlib}/lib";
+
   doCheck = true;

   meta = {
```

Might be a better solution than `override`.
At least it does not require extra fix for eval on `staging`.
