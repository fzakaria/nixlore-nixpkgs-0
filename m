From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphest: init at 1.8.2-unstable-2026-01-21
Date: Sat, 20 Sep 2025 01:37:16 +0000
Message-ID: <444217.rc2364991334@nixpkgs.nixlore.dev>
In-Reply-To: <444217.rc2363342310@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev> <444217.rc2363342310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217#discussion_r2364991334
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +  static =
> +    p:
> +    p.overrideAttrs (oldAttrs: {
> +      configureFlags = oldAttrs.configureFlags ++ [ "--enable-static" ];
> +    });
> +  # The dependencies of graphest-fftw-sys and graphest-arb-sys need to be static
> +  fftwFloatStatic = static fftwFloat;
> +  flintStatic = static flint;

Unfortunately `pkgsStatic.flint` build fails.

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/5630mrni8ikjp91049yd0cs6mrhsf2fz-ntl-11.5.1.tar.gz
source root is ntl-11.5.1/src
setting SOURCE_DATE_EPOCH to timestamp 1624480787 of file "ntl-11.5.1/src/libtool-seed/configure.ac"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./libtool-origin/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./libtool-origin/config.guess
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./libtool-origin/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./libtool-origin/config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing libtool script ./libtool-origin/ltmain.sh
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/sh"
configure flags: DEF_PREFIX=\$\(out\) SHARED=on NATIVE=off TUNE=x86 CXX=x86_64-unknown-linux-musl-c++ NTL_GF2X_LIB=on GF2X_PREFIX=/nix/store/di428z71mww2j3yyryp8q9s3awpjifph-gf2x-static-x86_64-unknown-linux-musl-1.3.0 --enable-static --disable-shared --disable-shared
Error: unrecognized option: --enable-static
type "./configure -h" for help
```

It fails even with `withNtl = fales;`:

```console
/nix/store/2lxkb5n0rjjkc0n3x6sqhd5qxjra6x3p-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /build/flint-3.3.1/libflint.a(double_interval_merged.o): in function `d_randtest2':
/build/flint-3.3.1/src/double_interval.h:188: multiple definition of `d_randtest2'; /build/cc7cRRi3.o:/build/flint-3.3.1/src/mag/test/t-d_log_lower_bound.c:28: first defined here
```
