From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/lix: init
Date: Wed, 24 Sep 2025 22:37:53 +0000
Message-ID: <445223.rc2377230561@nixpkgs.nixlore.dev>
In-Reply-To: <445223.rc2371549129@nixpkgs.nixlore.dev>
References: <445223@nixpkgs.nixlore.dev> <445223.rc2371549129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445223#discussion_r2377230561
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

Out of curiosity, why not just have this overlay replace `pkgs.nix` with `pkgs.lixPackageSets.latest.lix`? That change alone should propagate to all leaf packages that consume `pkgs.nix` directly, achieving pretty much the same effect?

I do acknowledge that this has a _way_ wider area-of-effect, including messing up things that _actually_ need Nix. I suppose that is a fair consideration to have.
