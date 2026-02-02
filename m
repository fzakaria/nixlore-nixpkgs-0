From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] recurseIntoAttrsWith: init
Date: Mon, 02 Feb 2026 11:49:20 +0000
Message-ID: <482817.rc2753956392@nixpkgs.nixlore.dev>
In-Reply-To: <482817.patch.1a105443c932@nixpkgs.nixlore.dev>
References: <482817@nixpkgs.nixlore.dev> <482817.patch.1a105443c932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482817#discussion_r2753956392
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -386,6 +369,21 @@ let
> [...]
> +      type = types.uniq (
> +        types.enum [
> +          "hydra"
> +          "eval"
> +          "search"
> +        ]
> +      );
> +      default = "eval";

Pinging the @NixOS/nixpkgs-ci team, because `eval` recursionMode will be unused initially. However, if the Eval jobs were to pass `recursionMode=eval` to override `recursionMode=hydra` in release.nix, it would be possible to run CI's eval for more packages than those built on hydra.

Not done in here, because this probably needs better reporting of "rebuilds" - not all packages that are evaluated in "eval" mode will actually count as rebuilds for hydra, so the labels would be off initially...
