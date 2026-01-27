From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.reanimate: unbreak
Date: Tue, 27 Jan 2026 13:07:38 +0000
Message-ID: <475922.rc2731928123@nixpkgs.nixlore.dev>
In-Reply-To: <475922.rc2727506760@nixpkgs.nixlore.dev>
References: <475922@nixpkgs.nixlore.dev> <475922.rc2727506760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475922#discussion_r2731928123
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2529,9 +2529,93 @@ with haskellLib;
> [...]
> +      pkgs.librsvg
> +      pkgs.pango
> +    ];
> +  }) super.reanimate-svg;
> +
> +  # 2026-01-06: modernize to GHC 9.10.3
> +  reanimate = overrideCabal (drv: {
> +    # file in Hackage but not on github, need to remove here

`decompose.hs` relies on `hgeometry`, but that was [removed as a dependency](https://github.com/reanimate/reanimate/commit/f58a00e) when v1.1.6 released. So it is a test that will not compile. I've updated the comments to reflect this. 

> I guessed it could have something todo with the patch, but that was probably wrong

Okay yeah I believe my patch is correct, since it does not affect `decompose.hs` and patches fine otherwise.

As for why it stuck around in Hackage but not GitHub I have no idea.
