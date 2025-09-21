From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Sun, 21 Sep 2025 06:34:37 +0000
Message-ID: <439258.rc2365972236@nixpkgs.nixlore.dev>
In-Reply-To: <439258.rc2359647941@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.rc2359647941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2365972236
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

I *think* I got it to work without disabling this?

3/10 `ghc98` builds since enabling this have been failing, but I'm unsure if that's related to the change or just flakiness I hadn't seen so far:
```
| Run Ghc CompileHs Stage1: compiler/GHC/Utils/Containers/Internal/StrictPair.hs => _build/stage1/compiler/build/GHC/Utils/Containers/Internal/StrictPair.o
Command line: _build/stage0/bin/ghc -Wall -Wcompat -dynamic-too -hisuf hi -osuf o -hcsuf hc -static -hide-all-packages -no-user-package-db '-package-env -' '-package-db _build/stage1/inplace/package.conf.d' '-this-unit-id ghc-9.8.4-80a4' '-package-id array-0.5.8.0-d853' '-package-id base-4.19.2.0-d9c3' '-package-id binary-0.8.9.1-8f2d' '-package-id bytestring-0.12.1.0-3a6c' '-package-id containers-0.6.8-f58e' '-package-id deepseq-1.5.1.0-58b3' '-package-id directory-1.3.8.5-37ec' '-package-id exceptions-0.10.7-e4b4' '-package-id filepath-1.4.301.0-30c0' '-package-id ghc-boot-9.8.4-23e7' '-package-id ghc-heap-9.8.4-57ee' '-package-id ghci-9.8.4-accf' '-package-id hpc-0.7.0.0-f3da' '-package-id process-1.6.25.0-47f9' '-package-id semaphore-compat-1.0.0-defa' '-package-id stm-2.5.3.1-c50b' '-package-id template-haskell-2.21.0.0-a175' '-package-id time-1.12.2-ad5a' '-package-id transformers-0.6.1.0-4ba3' '-package-id unix-2.8.6.0-649d' -i -i/build/ghc-9.8.4-source/_build/stage1/compiler/build -i/build/ghc-9.8.4-source/_build/stage1/compiler/build/autogen -i/build/ghc-9.8.4-source/compiler -Irts/include -I_build/stage1/compiler/build -I_build/stage1/compiler/build/. -Icompiler/. -I/build/ghc-9.8.4-source/libraries/process/include -I/build/ghc-9.8.4-source/_build/stage1/libraries/process/build/include -I/nix/store/59nkc47dyqpdq170kjfcq770bd1jnm0d-libffi-3.5.1-dev/include -I/build/ghc-9.8.4-source/libraries/directory -I/build/ghc-9.8.4-source/_build/stage1/libraries/directory/build -I/build/ghc-9.8.4-source/libraries/unix/include -I/build/ghc-9.8.4-source/_build/stage1/libraries/unix/build/include -I/build/ghc-9.8.4-source/libraries/time/lib/include -I/build/ghc-9.8.4-source/_build/stage1/libraries/time/build/lib/include -I/build/ghc-9.8.4-source/libraries/containers/containers/include -I/build/ghc-9.8.4-source/_build/stage1/libraries/containers/containers/build/include -I/build/ghc-9.8.4-source/libraries/bytestring/include -I/build/ghc-9.8.4-source/_build/stage1/libraries/bytestring/build/include -I/build/ghc-9.8.4-source/libraries/base/include -I/build/ghc-9.8.4-source/_build/stage1/libraries/base/build/include -I/nix/store/cp2yrcm12hqqbxky6a8as5bycgw9xkl1-gmp-with-cxx-6.3.0-dev/include -I/build/ghc-9.8.4-source/libraries/ghc-bignum/include/ -I/build/ghc-9.8.4-source/_build/stage1/libraries/ghc-bignum/build/include/ -I/nix/store/8v0c36wgwbnlfrsqgmllgpf7gv2vcf7l-numactl-2.0.18-dev/include -I/nix/store/59nkc47dyqpdq170kjfcq770bd1jnm0d-libffi-3.5.1-dev/include -I/build/ghc-9.8.4-source/rts/include -I/build/ghc-9.8.4-source/_build/stage1/rts/build/include -optP-include -optP_build/stage1/compiler/build/autogen/cabal_macros.h -optP-DHAVE_INTERNAL_INTERPRETER -optP-DCAN_LOAD_DLL -outputdir _build/stage1/compiler/build -fdiagnostics-color=always -Wall -Wno-name-shadowing -Wnoncanonical-monad-instances -Wnoncanonical-monoid-instances -XHaskell2010 -XNoImplicitPrelude -XBangPatterns -XScopedTypeVariables -XMonoLocalBinds -XTypeOperators -no-global-package-db -package-db=/build/ghc-9.8.4-source/_build/stage1/inplace/package.conf.d -ghcversion-file=rts/include/ghcversion.h -ghcversion-file=rts/include/ghcversion.h -Wnoncanonical-monad-instances -optc-Wno-error=inline -c compiler/GHC/Utils/Containers/Internal/StrictPair.hs -o _build/stage1/compiler/build/GHC/Utils/Containers/Internal/StrictPair.o -fsplit-sections -O -H64m -O2 -haddock -haddock -Winvalid-haddock -Wno-deprecated-flags -Wcpp-undef
===> Command failed with error code: 1
ghc: panic! (the 'impossible' happened)
  GHC version 9.8.4:
        lookupGlobal
  ErrorWithoutFlag
    Failed to load interface for ‘GHC.Num.BigNat’.
    There are files missing in the ‘ghc-bignum-1.3’ package,
    try running 'ghc-pkg check'.
    Use -v to see a list of the files searched for.
  Call stack:
      CallStack (from HasCallStack):
        callStackDoc, called at compiler/GHC/Utils/Panic.hs:191:37 in ghc:GHC.Utils.Panic
        pprPanic, called at compiler/GHC/Tc/Utils/Env.hs:154:18 in ghc:GHC.Tc.Utils.Env
  CallStack (from HasCallStack):
    panic, called at compiler/GHC/Utils/Error.hs:503:29 in ghc:GHC.Utils.Error


Please report this as a GHC bug:  https://www.haskell.org/ghc/reportabug

Command failed
Build failed.
```
(always love to see `the 'impossible' happened`…)

~~I'll keep it enabled for now, and maybe do afew more rebuilds with it disabled / enabled to check if this is general flakiness or actually related…~~

Haven't had this again, so I'll assume this was just a random failure unrelated to the libffi stuff.
