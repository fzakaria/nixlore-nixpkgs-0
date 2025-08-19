From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{liquidhaskell, liquidhaskell-boot, liquid-fixpoint, smtlib-backends-process, smtlib-backends-tests}: unbreak
Date: Tue, 19 Aug 2025 14:38:26 +0000
Message-ID: <433722.rc2285489827@nixpkgs.nixlore.dev>
In-Reply-To: <433722.patch.c36dbedd95db@nixpkgs.nixlore.dev>
References: <433722@nixpkgs.nixlore.dev> <433722.patch.c36dbedd95db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433722#discussion_r2285489827
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -791,11 +791,17 @@ builtins.intersectAttrs super {
> [...]
> +    overrideCabal (drv: {
> +      preCheck = ''
> +        export PATH=$PWD/dist/build/fixpoint:$PATH
> +      ''
> +      + (drv.preCheck or "");
> +    }) super.liquid-fixpoint
> +  );
> +  liquidhaskell = dontCheck super.liquidhaskell;

Let's move the comments to where they belong:

```suggestion
  # The tests need to execute the built executables ("fixpoint" and "liquid").
  liquid-fixpoint = dontCheck (
    overrideCabal (drv: {
      preCheck = ''
        export PATH=$PWD/dist/build/fixpoint:$PATH
      ''
      + (drv.preCheck or "");
    }) super.liquid-fixpoint
  );
  
  # https://github.com/ucsd-progsys/liquid-fixpoint/issues/760
  liquidhaskell = dontCheck super.liquidhaskell;
```

Also the second comment could take a very brief, one liner, summary of the linked issue, so that the reader doesn't need to click through issues for a first idea.
