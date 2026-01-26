From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.reanimate: unbreak
Date: Mon, 26 Jan 2026 12:54:35 +0000
Message-ID: <475922.rc2727504163@nixpkgs.nixlore.dev>
In-Reply-To: <475922.patch.9ddef6a59861@nixpkgs.nixlore.dev>
References: <475922@nixpkgs.nixlore.dev> <475922.patch.9ddef6a59861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475922#discussion_r2727504163
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2529,9 +2529,93 @@ with haskellLib;
> [...]
> +    ];
> +    buildTools = (drv.buildTools or [ ]) ++ [
> +      # needed for testsuite
> +      pkgs.ffmpeg
> +      pkgs.texliveFull
> +      pkgs.librsvg
> +    ];
> +  }) super.reanimate;

We have this weird split, where overrides which are needed permanently and not just for the current version belong to configuration-nix.nix
