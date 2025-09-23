From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/lix: init
Date: Tue, 23 Sep 2025 10:59:02 +0000
Message-ID: <445223.rc2371918787@nixpkgs.nixlore.dev>
In-Reply-To: <445223.rc2371549129@nixpkgs.nixlore.dev>
References: <445223@nixpkgs.nixlore.dev> <445223.rc2371549129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445223#discussion_r2371918787
X-GitHub-Login: RaitoBezarius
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

Yeah, this is what I touch upon in my PR body. It cannot lead to discontinuity per se because we have the closure I added that hold it in cache of Hydra.

The duplication is really the big problem to me.
