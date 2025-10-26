From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit, fetchFromGitHub: preserve attributes through overrideAttrs
Date: Sun, 26 Oct 2025 19:31:52 +0000
Message-ID: <455637.c3448846178@nixpkgs.nixlore.dev>
In-Reply-To: <455637@nixpkgs.nixlore.dev>
References: <455637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455637#issuecomment-3448846178
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we'd have to modify both `fetchzip` AND `fetchgit` to use `lib.extendMkDerivation` which would be a much larger refactor than this, which is just a fix for attr preservation in existing builders.

Your proposal inspires me to reconsider its possibility.

As both `fetchzip` and `fetchurl` is based on `stdenvNoCC.mkDerivation` and can be reconstrtucted with use `lib.extendMkDerivation`, we could keep the `fetchgithub`'s automatical power if we could dynamically decide on the *path* to `stdenvNoCC.mkDerivaton` *after* receiving the fixed-point argument, and it turns out to be mathematically possible.

Considering that

- `extendMkDerivation` composition:
  For all `fArg`, `constructDrv0`, `excludeDrvArgNames1`, `excludeDrvArgNames0`, `extendDrvArgs1`, `extendDrvArgs0`, `transform1`, `transform0`,

  Where `${"constructDrv${i + 1}"}` is defined as
  ```nix
  extendMkDerivation {
    constructDrv = ${"constructDrv${i}"};
    excludeDrvArgNames = ${"excludeDrvArgNames${i}"};
    extendDrvArgs = ${"extrendDrvArgs${i}"};
    transform = ${"transform${i}"};
  }
  ```
  `constructDrv2` is equivalent to:
  ```nix
  extendMkDerivation {
    constructDrv = constructDrv0;
    excludeDrvArgNames = excludeDrvArgNames1 ++ excludeDrvArgNames0;
    extendDrvArgs =
      finalAttrs: args:
      lib.flip removeAttrs excludeDrvArgNames0 (extendDrvArgs1 finalAttrs args)
      // extendDrvArgs0 finalAttrs (
        removeAttrs args excludeDrvArgNames1
        // extendDrvArgs1 finalAttrs args
      );
    transform = result: transform1 (transform0 result);
  }
  ```
We can formulate both `fetchzip` and `fetchgit` as an `extendMkDerivation`-based expression where `constructDrv` is `stdenvNoCC.mkDerivation`. Let the components be `<name>0a` and `<name>0b`.

Given that `transform0a == transform0b == id`, we only need to resolve `excludeDrvArgNames` and `extendDrvArgs`.

The `extendDrvArgs` part is easy, as `finalAttrs` and `args` are given as function arguments. The trick is to make `excludeDrvArgNames` the union of `excludeDrvArgNames1a`, `1b`, `0a`, and `0b`, and add back the mis-excluded portion of `args` in `extendDrvArgs`.

Update:
- I fixed the `extendMkDerivation` composition part to include filtered `args` when passing down `extendDrvArgs0`.
- Here is the function to formulate a `extendMkDerivation`-based contsructor to base on the ancestor constructor (in this case, `stdenvNoCC.mkDerivation`):
  ```nix
  {
    accumulateConstructorMetadata =
      constructDrv:
      if constructDrv ? constructDrv.constructDrv then
        let
          constructDrvM1 = accumulateConstructorMetadata constructDrv.constructDrv;
        in
        constructDrv
        // {
          constructDrv = constructDrvM1.constructDrv;
          excludeDrvArgNames = constructDrv.excludeDrvArgNames ++ constructDrvM1.excludeDrvArgNames;
          extendDrvArgs =
            finalAttrs: args:
            removeAttrs (constructDrv.extendDrvArgs finalAttrs args) constructDrvM1.excludeDrvArgNames
            // (constructDrvM1.extendDrvArgs finalAttrs (
              removeAttrs args constructDrv.excludeDrvArgNames // constructDrv.extendDrvArgs finalAttrs args
            ));
          transformDrv = result: constructDrv.transformDrv (constructDrvM1.transformDrv result);
        }
    else
      constructDrv;
  }
  ```
