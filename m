From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haskellPackages: fix strictDeps build for a few packages
Date: Tue, 20 Jan 2026 20:33:12 +0000
Message-ID: <481801.rc2709976330@nixpkgs.nixlore.dev>
In-Reply-To: <481801.patch.95e985376797@nixpkgs.nixlore.dev>
References: <481801@nixpkgs.nixlore.dev> <481801.patch.95e985376797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481801#discussion_r2709976330
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -508,10 +508,23 @@ builtins.intersectAttrs super {
>  
>    lz4-frame-conduit = addTestToolDepends [ pkgs.lz4 ] super.lz4-frame-conduit;
>  
> -  safe-exceptions = overrideCabal (drv: {
> -    # Fix strictDeps build error "could not execute: hspec-discover"
> -    testToolDepends = drv.testToolDepends or [ ] ++ [ self.hspec-discover ];
> -  }) super.safe-exceptions;
> +  # Fix strictDeps build error "could not execute: hspec-discover"

`hspec-discover` is one of the build tools that Cabal lets you explicitly depend on and cabal2nix can resolve that correctly if so. Arguably these issues are packaging bugs that should be resolved upstream, so it seems like a good idea to note this as well.

```suggestion
  # Package does not declare tool dependency hspec-discover
```

(and for the others)
