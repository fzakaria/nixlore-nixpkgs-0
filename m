From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/lix: init
Date: Tue, 23 Sep 2025 08:22:15 +0000
Message-ID: <445223.rc2371549129@nixpkgs.nixlore.dev>
In-Reply-To: <445223.patch.120df33acc69@nixpkgs.nixlore.dev>
References: <445223@nixpkgs.nixlore.dev> <445223.patch.120df33acc69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445223#discussion_r2371549129
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/lix.nix b/nixos/modules/config/lix.nix
> @@ -0,0 +1,74 @@
> [...]
> +          nix = cfg.packages.lix;
> +          inherit (self) nix-eval-jobs;
> +        };
> +
> +        nix-update = scope.nix-update.override {
> +          nix = cfg.packages.lix;
> +          inherit (self) nixpkgs-review;
> +        };

One minor issue I'm seeing with this is the duplication of overrides. This exact set of overrides is described in the Lix package set. It leads to possible discontinuity because you'd have to ensure overrides stayed mirrored, otherwise you lose Hydra caching.

To be fair none of these packages are really computationally expensive to build, so it's probably not a big deal if we lose Hydra.
