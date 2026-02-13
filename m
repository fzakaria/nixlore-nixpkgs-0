From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix eval cycle when doCheck is enabled for cross
Date: Fri, 13 Feb 2026 19:39:56 +0000
Message-ID: <485817.rc2805803965@nixpkgs.nixlore.dev>
In-Reply-To: <485817.rc2755533114@nixpkgs.nixlore.dev>
References: <485817@nixpkgs.nixlore.dev> <485817.rc2755533114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485817#discussion_r2805803965
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-windows.nix b/pkgs/development/haskell-modules/configuration-windows.nix
> @@ -6,6 +6,16 @@ in
>  
>  with haskellLib;
>  
> +let
> +  # Avoid a cycle by disabling tests and the external interpreter for packages that are dependencies of iserv-proxy.
> +  # These in particular can't rely on template haskell for cross-compilation anyway as they can't rely on iserv-proxy.
> +  # Also disable tests during iserv-proxy bootstrap since test packages tend to rely on TH for discovering test cases
> +  breakCrossCycle = lib.flip lib.pipe [

Huh, I guess that is doable because `iserv-proxy` is basically two executables and we don't expect this to mess up uses of the library component?

After 
```diff
-  lib.mapAttrs (_: pkg: overrideCabal {
+  lib.mapAttrs (_: overrideCabal {
```
I get
`error: function 'anonymous lambda' called with unexpected argument 'mkDerivation'`

I think this is because the `super` we're calling `mapAttrs` on  is full of all kinds of stuff, not just haskell packages.

```
trace: buildHaskellPackages
trace: mkDerivation
trace: ghc
trace: mkDerivation
trace: ghc
trace: buildHaskellPackages
trace: mkDerivation
trace: ghc
trace: buildHaskellPackages
trace: mkDerivation
trace: ghc
trace: array
trace: base
trace: binary
trace: bytestring
trace: containers
trace: deepseq
trace: directory
trace: filepath
trace: ghci
trace: network
trace: stm
trace: iserv-proxy
trace: callPackage
trace: buildHaskellPackages
trace: buildHaskellPackages
trace: mkDerivation
trace: mkDerivation
trace: ghc
trace: ghc
trace: array
trace: array
trace: base
...
```

I tried
```nix
  iserv-proxy =
    let
      override = overrideCabal {
        doCheck = false;
        enableExternalInterpreter = false;
      };
      overlay =
        lib.mapAttrs (_: pkg: if (pkg ? isHaskellLibrary) then override pkg else pkg);
    in
      super.iserv-proxy.overrideScope (_: overlay);
```
which yielded the much simpler trace 
```
trace: network
trace: iserv-proxy
trace: network
trace: network
trace: network
```

and seems to have the desired effect when I flip to `doCheck ? true`

```
$ nix-build -A pkgsStatic.haskell.packages.ghc910.iserv-proxy
/nix/store/c74h3c04clkhhna7381bjibjzv7vslns-iserv-proxy-static-arm64-apple-darwin-9.3-unstable-2025-10-30

$ nix-build -A pkgsStatic.haskell.packages.ghc910.network --dry-run
these 7 derivations will be built:
  /nix/store/lk8mhhpn6p4b9l915f4paaqq21zqvfrw-QuickCheck-static-arm64-apple-darwin-2.15.0.1.drv
  /nix/store/228wvamcdb62fgn48lm20389fadv8pdd-quickcheck-io-static-arm64-apple-darwin-0.2.0.drv
  /nix/store/k55lk790mawrr0c32riqm39mycwhkml0-hspec-meta-static-arm64-apple-darwin-2.11.16.drv
  /nix/store/710948sb2vgqa8kpr8aifv8z6kjab7vn-hspec-discover-static-arm64-apple-darwin-2.11.16.drv
  /nix/store/l900dh8pb2c06bj3adf35dy4ciqkzpiv-hspec-core-static-arm64-apple-darwin-2.11.16.drv
  /nix/store/lamam22170hyxss4j78f3hd12m812k38-hspec-static-arm64-apple-darwin-2.11.16.drv
  /nix/store/wzra7d8bxi5yh2xyfycngd3vzn5qrnla-network-static-arm64-apple-darwin-3.2.8.0.drv

$ nix-build -A pkgsStatic.haskell.packages.ghc910.th-orphans --dry-run
these 15 derivations will be built:
  /nix/store/lk8mhhpn6p4b9l915f4paaqq21zqvfrw-QuickCheck-static-arm64-apple-darwin-2.15.0.1.drv
  /nix/store/228wvamcdb62fgn48lm20389fadv8pdd-quickcheck-io-static-arm64-apple-darwin-0.2.0.drv
  /nix/store/k55lk790mawrr0c32riqm39mycwhkml0-hspec-meta-static-arm64-apple-darwin-2.11.16.drv
  /nix/store/710948sb2vgqa8kpr8aifv8z6kjab7vn-hspec-discover-static-arm64-apple-darwin-2.11.16.drv
  /nix/store/l900dh8pb2c06bj3adf35dy4ciqkzpiv-hspec-core-static-arm64-apple-darwin-2.11.16.drv
  /nix/store/lamam22170hyxss4j78f3hd12m812k38-hspec-static-arm64-apple-darwin-2.11.16.drv
  /nix/store/09vig77h5bwdvnn3wmfqcwdxigbnglbx-th-compat-static-arm64-apple-darwin-0.1.7.drv
  /nix/store/z91yzc4r0mbjpyaml67wiwcidjr5mbd1-optparse-applicative-static-arm64-apple-darwin-0.18.1.0.drv
  /nix/store/hac3fbaygqalrmwy73i4kvdm8w57jp9r-tasty-static-arm64-apple-darwin-1.5.3.drv
  /nix/store/v2ka4gi3qnalzaghaixh6hmf1rgbypf6-tasty-hunit-static-arm64-apple-darwin-0.10.2.drv
  /nix/store/laslw4zwq6k8mmnwqsx6z1sqvzjs9j7p-syb-static-arm64-apple-darwin-0.7.2.4.drv
  /nix/store/nknkrk4v53ghc0hn42xl3nmkag4cjjw9-th-expand-syns-static-arm64-apple-darwin-0.4.12.0.drv
  /nix/store/p9jigh3lgpg8cyy6mdflmprgvyp2gy7v-safe-static-arm64-apple-darwin-0.3.21.drv
  /nix/store/zj2bbc0fiy4yq890vzz2i382yalzpay6-th-reify-many-static-arm64-apple-darwin-0.1.10.drv
  /nix/store/vghplsv578j8xwhiy2x6jdh6i5da6fn8-th-orphans-static-arm64-apple-darwin-0.13.17.drv
```
with iserv-proxy indeed being used during these builds
```
Building test suite 'test-quickcheck-gshrink' for QuickCheck-2.15.0.1...
[1 of 1] Compiling Main             ( tests/GShrinkExample.hs, dist/build/test-quickcheck-gshrink/test-quickcheck-gshrink-tmp/Main.o )
---> Starting interpreter on port 8026
Listening on port 8026
```

but this is a bit weird - rather than overriding only the haskell closure of iserv-proxy, we're overriding all haskell deps and throwing them into the overlay.
Can we maybe override `mkDerivation`/`overrideCabal` itself within the closure of `iserv-proxy` ?  

@sternenseemann IIRC you had some ideas on how to approach this bootstrap?
