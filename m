From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.hnix-store-{core,remote}: restrict to < 0.7
Date: Sat, 13 Sep 2025 14:32:57 +0000
Message-ID: <442633.rc2346748295@nixpkgs.nixlore.dev>
In-Reply-To: <442633.patch.1311fa28b3b5@nixpkgs.nixlore.dev>
References: <442633@nixpkgs.nixlore.dev> <442633.patch.1311fa28b3b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442633#discussion_r2346748295
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -905,6 +902,24 @@ with haskellLib;
>    # 2020-06-05: HACK: does not pass own build suite - `dontCheck`
>    # 2024-01-15: too strict bound on free < 5.2
>    hnix = doJailbreak (dontCheck super.hnix);
> +  # 2025-09-13: too strict bound on algebraic-graphs
> +  hnix-store-core = warnAfterVersion "0.8" (doJailbreak super.hnix-store-core);

I'm confused by `warnAfterVersion "0.8"` here. `hnix-store-core` is at 0.6.1.0, right? 0.8 has a separate attribute, which doesn't appear to need the jailbreak here.

So this must have been fixed *before* or *with* 0.8, so the warning to remove the jailbreak should trigger before that. Should this just be?

```suggestion
  hnix-store-core = warnAfterVersion "0.6.1" (doJailbreak super.hnix-store-core);
```
