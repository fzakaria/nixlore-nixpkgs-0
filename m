From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Fri, 05 Sep 2025 17:26:44 +0000
Message-ID: <440410.rc2325665844@nixpkgs.nixlore.dev>
In-Reply-To: <440410.rc2325530557@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev> <440410.rc2325530557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#discussion_r2325665844
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -242,16 +224,16 @@ in
> [...]
> -            bb.packages.ghc963
> +            bb.packages.ghc967
>            else if stdenv.buildPlatform.isDarwin then
>              # it seems like the GHC 9.6.* bindists are built with a different
>              # toolchain than we are using (which I'm guessing from the fact
>              # that 9.6.4 bindists pass linker flags our ld doesn't support).
>              # With both 9.6.3 and 9.6.4 binary it is impossible to link against
>              # the clock package (probably a hsc2hs problem).

My first try was GHC 9.10.1 bootstrapped with GHC 9.6.3 bindist. That didn't go well:

```
Command line: _build/stage0/bin/ghc -Wall -Wcompat -dynamic-too -hisuf hi -osuf o -hcsuf hc -static -hide-all-packages -no-user-package-db '-package-env -' '-package-db _build/stage1/inplace/package.conf.d' '-this-unit-id ghc-9.10.1-2d80' '-this-package-name ghc' '-package-id array-0.5.7.0-d14a' '-package-id base-4.20.0.0-245e' '-package-id binary-0.8.9.2-bd9f' '-package-id bytestring-0.12.1.0-09b7' '-package-id containers-0.7-075b' '-package-id deepseq-1.5.0.0-e9a2' '-package-id directory-1.3.8.3-b756' '-package-id exceptions-0.10.7-f257' '-package-id filepath-1.5.2.0-beb0' '-package-id ghc-boot-9.10.1-a05b' '-package-id ghc-heap-9.10.1-8c01' '-package-id ghci-9.10.1-2a94' '-package-id hpc-0.7.0.1-d5e4' '-package-id process-1.6.19.0-9b88' '-package-id semaphore-compat-1.0.0-50e0' '-package-id stm-2.5.3.1-4de9' '-package-id template-haskell-2.22.0.0-bf0b' '-package-id time-1.12.2-12b0' '-package-id transformers-0.6.1.1-33ea' '-package-id unix-2.8.5.1-d9bc' -i -i/private/tmp/nix-build-ghc-9.10.1.drv-0/ghc-9.10.1-source/_build/stage1/compiler/build -i/private/tmp/nix-build-ghc-9.10.1.drv-0/ghc-9.10.1-source/_build/stage1/compiler/build/autogen -i/private/tmp/nix-build-ghc-9.10.1.drv-0/ghc-9.10.1-source/compiler -Irts/include -I_build/stage1/compiler/build -I_build/stage1/compiler/build/. -Icompiler/. -I/private/tmp/nix-build-ghc-9.10.1.drv-0/ghc-9.10.1-source/libraries/process/include -I/private/tmp/nix-build-ghc-9.10.1.drv-0/ghc-9.10.1-source/_build/stage1/libraries/process/build/include -I/nix/store/6l4a9194dbsr493wpr1j86k8arwsmgkg-libffi-39-dev/include -I/private/tmp/nix-build-ghc-9.10.1.drv-0/ghc-9.10.1-source/libraries/directory -I/private/tmp/nix-build-ghc-9.10.1.drv-0/ghc-9.10.1-source/_build/stage1/libraries/directory/build -I/private/tmp/nix-build-ghc-9.10.1.drv-0/ghc-9.10.1-source/libraries/unix/include -I/private/tmp/nix-build-ghc-9.10.1.drv-0/ghc-9.10.1-source/_build/stage1/libraries/unix/build/include -I/private/tmp/nix-build-ghc-9.10.1.drv-0/ghc-9.10.1-source/libraries/time/lib/include -I/private/tmp/nix-build-ghc-9.10.1.drv-0/ghc-9.10.1-source/_build/stage1/libraries/time/build/lib/include -I/private/tmp/nix-build-ghc-9.10.1.drv-0/ghc-9.10.1-source/libraries/containers/containers/include -I/private/tmp/nix-build-ghc-9.10.1.drv-0/ghc-9.10.1-source/_build/stage1/libraries/containers/containers/build/include -I/private/tmp/nix-build-ghc-9.10.1.drv-0/ghc-9.10.1-source/libraries/bytestring/include -I/private/tmp/nix-build-ghc-9.10.1.drv-0/ghc-9.10.1-source/_build/stage1/libraries/bytestring/build/include -I/nix/store/pff8c9a4l487r0jaipibq21mkww5f1yw-libiconv-109/include -I/private/tmp/nix-build-ghc-9.10.1.drv-0/ghc-9.10.1-source/libraries/ghc-internal/include -I/private/tmp/nix-build-ghc-9.10.1.drv-0/ghc-9.10.1-source/_build/stage1/libraries/ghc-internal/build/include -I/nix/store/m7ivsi1p0f2pl7dzhd5dhnxd04f6y7rs-gmp-with-cxx-6.3.0-dev/include -I/private/tmp/nix-build-ghc-9.10.1.drv-0/ghc-9.10.1-source/libraries/ghc-bignum/include/ -I/private/tmp/nix-build-ghc-9.10.1.drv-0/ghc-9.10.1-source/_build/stage1/libraries/ghc-bignum/build/include/ -I/nix/store/6l4a9194dbsr493wpr1j86k8arwsmgkg-libffi-39-dev/include -I/private/tmp/nix-build-ghc-9.10.1.drv-0/ghc-9.10.1-source/rts/include -I/private/tmp/nix-build-ghc-9.10.1.drv-0/ghc-9.10.1-source/_build/stage1/rts/build/include -optP-include -optP_build/stage1/compiler/build/autogen/cabal_macros.h -optc--target=arm64-apple-darwin -optc-Qunused-arguments -optP-DHAVE_INTERNAL_INTERPRETER -optP-DCAN_LOAD_DLL -outputdir _build/stage1/compiler/build -fdiagnostics-color=always -Wall -Wno-name-shadowing -Wnoncanonical-monad-instances -Wnoncanonical-monoid-instances -XGHC2021 -XNoImplicitPrelude -XMonoLocalBinds -no-global-package-db -package-db=/private/tmp/nix-build-ghc-9.10.1.drv-0/ghc-9.10.1-source/_build/stage1/inplace/package.conf.d -ghcversion-file=rts/include/ghcversion.h -ghcversion-file=rts/include/ghcversion.h -Wnoncanonical-monad-instances -optc-Wno-unknown-pragmas -optP-Wno-nonportable-include-path -c compiler/GHC/Utils/Containers/Internal/StrictPair.hs -o _build/stage1/compiler/build/GHC/Utils/Containers/Internal/StrictPair.o -O -H64m -O2 -haddock -haddock -Winvalid-haddock -Wno-deprecated-flags -Wcpp-undef
===> Command failed with error code: 1
ghc: panic! (the 'impossible' happened)
  GHC version 9.10.1:
        lookupGlobal
  ErrorWithoutFlag
    Failed to load interface for ‘GHC.Num.BigNat’.
    There are files missing in the ‘ghc-bignum-1.3’ package,
    try running 'ghc-pkg check'.
    Use -v to see a list of the files searched for.
  Call stack:
      CallStack (from HasCallStack):
        callStackDoc, called at compiler/GHC/Utils/Panic.hs:190:37 in ghc:GHC.Utils.Panic
        pprPanic, called at compiler/GHC/Tc/Utils/Env.hs:159:18 in ghc:GHC.Tc.Utils.Env
  CallStack (from HasCallStack):
    panic, called at compiler/GHC/Utils/Error.hs:507:29 in ghc:GHC.Utils.Error
```

I'm not sure whether that's the originally observed error.

I am trying to do GHC 9.10.2 on GHC 9.6.7 bindist now to see whether things might have changed.
