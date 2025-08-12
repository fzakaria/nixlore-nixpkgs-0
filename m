From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghc-typelits-natnormalise: jailbreak and patch tests
Date: Tue, 12 Aug 2025 21:33:49 +0000
Message-ID: <432513.rc2271327797@nixpkgs.nixlore.dev>
In-Reply-To: <432513.rc2265276528@nixpkgs.nixlore.dev>
References: <432513@nixpkgs.nixlore.dev> <432513.rc2265276528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432513#discussion_r2271327797
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
> @@ -83,6 +83,15 @@ in
>    ormolu = doDistribute self.ormolu_0_7_7_0;
>    stylish-haskell = doDistribute self.stylish-haskell_0_15_0_1;
>  
> +  # 2025-08-10: Tests fail, but fix is not released yet https://github.com/clash-lang/ghc-typelits-natnormalise/issues/89

I just tried this:

```nix
  # 2025-08-10: Tests fail, but fix is not released yet https://github.com/clash-lang/ghc-typelits-natnormalise/issues/89
  ghc-typelits-natnormalise = warnAfterVersion "0.7.11" (
    appendPatch (
      pkgs.fetchpatch {
        name = "ghc-typelits-natnormalise-0.7.11-test-fix.patch";
        url = "https://github.com/clash-lang/ghc-typelits-natnormalise/commit/a133c7e4dc38834e0cd913eeb7a10d501642dc26.patch";
        sha256 = "sha256-ADVXtjj30i826WxPvt7EaNzmDOLGz5KiWcSQJ+44FWA=";
      }
    ) super.ghc-typelits-natnormalise_0_7_11
  );

```

but it's not cleanly applying:

```
marc@Mac nixpkgs % nix log /nix/store/yb8lwghlv5grpxkp5hhgfh15k6l5sls0-ghc-typelits-natnormalise-0.7.11.drv
Running phase: setupCompilerEnvironmentPhase
@nix { "action": "setPhase", "phase": "setupCompilerEnvironmentPhase" }
Build with /nix/store/b7zf0i0kshl2cxd539zblxhxb615wp4s-ghc-9.10.2.
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/jcnc7gvy9hzvcp006dw2ilvj5wbzi4gn-ghc-typelits-natnormalise-0.7.11.tar.gz
source root is ghc-typelits-natnormalise-0.7.11
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file "ghc-typelits-natnormalise-0.7.11/tests/Tests.hs"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/abi1pz6p8c85wg2h89c9m7dsk9nbiigf-ghc-typelits-natnormalise-0.7.11-test-fix.patch
can't find file to patch at input line 3
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|--- a/.github/workflows/haskell-ci.yml
|+++ b/.github/workflows/haskell-ci.yml
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored
patching file tests/ErrorTests.hs
```
