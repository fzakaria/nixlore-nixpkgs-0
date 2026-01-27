From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.reanimate: unbreak
Date: Tue, 27 Jan 2026 08:45:10 +0000
Message-ID: <475922.rc2730898682@nixpkgs.nixlore.dev>
In-Reply-To: <475922.rc2727506760@nixpkgs.nixlore.dev>
References: <475922@nixpkgs.nixlore.dev> <475922.rc2727506760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475922#discussion_r2730898682
X-GitHub-Login: maralorn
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

No, my question is: Why does this file need to be removed anyway? I guessed it could have something todo with the patch, but that was probably wrong. (With modifying the patch I meant using nixpkgs tooling to ignore parts of the patch.)
