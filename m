From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kiwix-serve: init module
Date: Thu, 05 Mar 2026 04:05:13 +0000
Message-ID: <496047.rc2887465421@nixpkgs.nixlore.dev>
In-Reply-To: <496047.patch.8c6fb9a75252@nixpkgs.nixlore.dev>
References: <496047@nixpkgs.nixlore.dev> <496047.patch.8c6fb9a75252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496047#discussion_r2887465421
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/kiwix-serve.nix b/nixos/modules/services/misc/kiwix-serve.nix
> @@ -0,0 +1,173 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +        description = "Whether to open the firewall for the configured port.";
> +      };
> +
> +      library = lib.mkOption {
> +        type = types.nullOr (types.attrsOf types.path);
> +        default = null;

Any reason to distinguish between `null` and `{ }` here? NOTE: `{ }` won't trigger the assertion below but _will_ fail at runtime (no zims).
