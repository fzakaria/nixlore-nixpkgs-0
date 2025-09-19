From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Fri, 19 Sep 2025 11:41:39 +0000
Message-ID: <439258.rc2362622497@nixpkgs.nixlore.dev>
In-Reply-To: <439258.rc2359647941@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.rc2359647941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2362622497
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.6-binary.nix b/pkgs/development/compilers/ghc/9.6.6-binary.nix
> @@ -0,0 +1,386 @@
> [...]
> +        -e 's/"powerpc64-linux-gnu-gcc")/"gcc")/g' \
> +        -e 's/"powerpc64-linux-gnu-g++")/"g++")/g' \
> +        -e 's/"powerpc64-linux-gnu-ld")/"ld")/g' \
> +        -e 's/"powerpc64-linux-gnu-ar")/"ar")/g' \
> +        -e 's/"powerpc64-linux-gnu-ranlib")/"ranlib")/g' \
> +        -e 's/"llc-18")/"llc")/g' \
> +        -e 's/"opt-18")/"opt")/g' \
> +        -e 's/"Use LibFFI", "YES"/"Use LibFFI", "NO"/g' \

```
error: Cannot build '/nix/store/3iaybqfxljbpkqb2fi5fgwb4zdmlh9s0-clock-0.8.4.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/c7dbi0hjv9yjsqis60hawvaxzah8yrxv-clock-0.8.4
       Last 25 log lines:
       > Using runghc version 9.6.6 found on system at:
       > /nix/store/85mdnkl1b2672vdfs8pk18i694lr4fpb-ghc-binary-9.6.6/bin/runghc-9.6.6
       > Using strip version 2.44 found on system at:
       > /nix/store/xxhdxz4h66w0g2d74f71w5f5ya27wyqq-gcc-wrapper-14.3.0/bin/strip
       > Using tar found on system at:
       > /nix/store/dv8a9ncwh3p750qd0xf7pnx6flca5cmm-gnutar-1.35/bin/tar
       > No uhc found
       > Running phase: buildPhase
       > Preprocessing library for clock-0.8.4..
       > Building library for clock-0.8.4..
       > [1 of 2] Compiling System.Clock     ( dist/build/System/Clock.hs, dist/build/System/Clock.o )
       >
       > In file included from /build/ghc228_0/ghc_2.c:4:0: error: 
       >
       > /nix/store/85mdnkl1b2672vdfs8pk18i694lr4fpb-ghc-binary-9.6.6/lib/ghc/lib/../lib/ppc64-linux-ghc-9.6.6/rts-1.0.2/include/rts/ghc_ffi.h:28:10: error:
       >      fatal error: ffi.h: No such file or directory
       >        28 | #include "ffi.h"
       >           |          ^~~~~~~
       >    |
       > 28 | #include "ffi.h"
       >    |          ^
       > compilation terminated.
       >
       > <no location info>: error:
       >     `gcc' failed in phase `C Compiler'. (Exit code: 1)
```
I'll see if I can get that working, so we don't need to disable this.
