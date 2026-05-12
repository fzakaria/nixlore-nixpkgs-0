From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: add iOS and iOS simulator cross-compilation
Date: Tue, 12 May 2026 14:13:43 +0000
Message-ID: <512100.rc3227113727@nixpkgs.nixlore.dev>
In-Reply-To: <512100.patch.68e33ee4eb98@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev> <512100.patch.68e33ee4eb98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100#discussion_r3227113727
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
> @@ -27,6 +27,16 @@ let
> [...]
> +  # bash's AC_RUN_IFELSE cross-compile fallback already marks it unavailable, so
> +  # only the clang availability warning needs silencing pre-18.4.
> +  isIos = stdenv.hostPlatform.isiOS;
> +  iosBelow = v: isIos && lib.versionOlder (stdenv.hostPlatform.darwinMinVersion or "0") v;
> +
> +  iosCflags = lib.optionalString (iosBelow "18.4") "-Wno-unguarded-availability-new";
> +
> +  iosConfigureFlags = lib.optionals isIos [ "ac_cv_func_getentropy=no" ];

Bash builds for you? It doesn't for me with Xcode 26.0:

```console
$ NIXPKGS_ALLOW_UNFREE=1 nix-build --option sandbox relaxed -E '
    let
      pkgs = import (fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/fe4c8633e37f526d6b7eb31fffb02c3aa3a84cf7.tar.gz";
        sha256 = "1sn21bkj9jhy74p57qwbjw7iwrjg930dbqmv9nqnpk9pcj3cylx2";
      }) {
        overlays = [
          (final: prev: {
            darwin = prev.darwin.overrideScope (dfinal: dprev: {
              xcode = dprev.xcode_26_Apple_silicon;
            });
          })
        ];
      };
    in
      [
        pkgs.darwin.xcode
        pkgs.pkgsCross.iphone64.bash
      ]
    '
these 2 derivations will be built:
  /nix/store/zyxl1nyzrsv4sw1w4bkh56f52irkg0fb-readline-arm64-apple-ios-8.3p3.drv
  /nix/store/8qgdv1ckszmy6an5cswlvkk5y0in7657-bash-interactive-arm64-apple-ios-5.3p9.drv
building '/nix/store/zyxl1nyzrsv4sw1w4bkh56f52irkg0fb-readline-arm64-apple-ios-8.3p3.drv'...

...
...
...

Running phase: buildPhase
build flags: SHELL=/nix/store/h86nkwrrbxydyjzmw11hm3iijs2g1vks-bash-5.3p9/bin/bash
make: Nothing to be done for 'all'.
Running phase: installPhase
install flags: SHELL=/nix/store/h86nkwrrbxydyjzmw11hm3iijs2g1vks-bash-5.3p9/bin/bash pkgconfigdir=/nix/store/6hplgqqnyn97llhzz5yjd7d26115wmnk-readline-arm64-apple-ios-8.3p3-dev/lib/pkgconfig m4datadir=/nix/store/6hplgqqnyn97llhzz5yjd7d26115wmnk-readline-arm64-apple-ios-8.3p3-dev/share/aclocal aclocaldir=/nix/store/6hplgqqnyn97llhzz5yjd7d26115wmnk-readline-arm64-apple-ios-8.3p3-dev/share/aclocal install
make: Nothing to be done for 'install'.
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-66317-3420132003/ in /nix/store/9xk7h3m08zz1vpq0h0xdm3f73xpd8lkb-readline-arm64-apple-ios-8.3p3...
patching script interpreter paths in /nix/store/9xk7h3m08zz1vpq0h0xdm3f73xpd8lkb-readline-arm64-apple-ios-8.3p3
note: keeping build directory '/nix/var/nix/builds/nix-66317-3420132003'
error: builder for '/nix/store/zyxl1nyzrsv4sw1w4bkh56f52irkg0fb-readline-arm64-apple-ios-8.3p3.drv' failed to produce output path for output 'doc' at '/nix/store/b78phyfylygaywm15hr36gjs63m3qw3z-readline-arm64-apple-ios-8.3p3-doc'
error: Cannot build '/nix/store/8qgdv1ckszmy6an5cswlvkk5y0in7657-bash-interactive-arm64-apple-ios-5.3p9.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8d2ms89a5q66hkzrmm3iz5sqj5k12z9s-bash-interactive-arm64-apple-ios-5.3p9-info
         /nix/store/bd0lzs6rda6rlpd00qivp18b8cmb8na9-bash-interactive-arm64-apple-ios-5.3p9-man
         /nix/store/bgqzng59d06qb5zp1gaayvf3yga7b2r9-bash-interactive-arm64-apple-ios-5.3p9-dev
         /nix/store/jzkyyxfkymcrmswi43pjszdvjz09gpyw-bash-interactive-arm64-apple-ios-5.3p9
         /nix/store/lnzlqd8kympjcg3qkm1cgd4rkj145ndh-bash-interactive-arm64-apple-ios-5.3p9-doc
```
