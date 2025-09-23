From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc{94,96,98,912}.haskell-language-server: Fix build
Date: Tue, 23 Sep 2025 09:33:36 +0000
Message-ID: <444937.rc2371721034@nixpkgs.nixlore.dev>
In-Reply-To: <444937.patch.3bce98bfed6c@nixpkgs.nixlore.dev>
References: <444937@nixpkgs.nixlore.dev> <444937.patch.3bce98bfed6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444937#discussion_r2371721034
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
> @@ -130,22 +130,32 @@ self: super: {
> [...]
>          ormolu = doJailbreak self.ormolu_0_7_2_0; # ansi-terminal
>          hlint = self.hlint_3_6_1;
>          stylish-haskell = self.stylish-haskell_0_14_5_0;
> +        retrie = doJailbreak super.retrie;
> +        floskell = doJailbreak super.floskell;
>        }
>      )
> +    retrie

Right, here. Since this is currently broken on staging-next, we will need to unbreak it first, I guess. Or unbreak it just for these GHC versions here or so.

On GHC 9.10 it fails with:
```
Encountered missing or private dependencies:
    base >=4.11 && <4.20,
    data-default >=0.7.1 && <0.8,
    ghc >=9.2 && <9.9,
    ghc-exactprint >=1.5.0 && <1.9
```
This indicates it should work fine on lower versions, but we marked it broken based on that failure.
