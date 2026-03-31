From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.cabal2nix-unstable: 2026-01-25 -> 2026-03-07
Date: Tue, 31 Mar 2026 15:21:00 +0000
Message-ID: <494199.rc3016624243@nixpkgs.nixlore.dev>
In-Reply-To: <494199.patch.25eb3594716b@nixpkgs.nixlore.dev>
References: <494199@nixpkgs.nixlore.dev> <494199.patch.25eb3594716b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494199#discussion_r3016624243
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -143,6 +143,8 @@ with haskellLib;
>  
>          cabal-install-solver = super.cabal-install-solver.overrideScope cabalInstallOverlay;
>  
> +        cabal2nix-unstable = super.cabal2nix-unstable.overrideScope cabalInstallOverlay;
> +

The changes to configuration-common.nix here cause cabal2nix-unstable to not work on `staging` anymore right now. I'm getting these errors:

```
hackage2nix: user error (cannot parse cabal file /nix/store/bpvx0k9wdfz0jrazp654if0cxr539f1w-unpacked-cabal-hashes/type-fold/0.1.0.0/type-fold.cabal)

hackage2nix: user error (cannot parse cabal file /nix/store/bpvx0k9wdfz0jrazp654if0cxr539f1w-unpacked-cabal-hashes/shibuya-pgmq-adapter/0.1.0.0/shibuya-pgmq-adapter.cabal)
hackage2nix: user error (cannot parse cabal file /nix/store/bpvx0k9wdfz0jrazp654if0cxr539f1w-unpacked-cabal-hashes/shibuya-core/0.1.0.0/shibuya-core.cabal)


hackage2nix: user error (cannot parse cabal file /nix/store/bpvx0k9wdfz0jrazp654if0cxr539f1w-unpacked-cabal-hashes/shibuya-metrics/0.1.0.0/shibuya-metrics.cabal)
```

These files use `cabal-version: 3.14`, so it seems like the override is not applied to all the right packages?

When I revert these changes, it works again.
