From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rsshub: init module
Date: Mon, 16 Mar 2026 04:44:57 +0000
Message-ID: <495256.rc2938119183@nixpkgs.nixlore.dev>
In-Reply-To: <495256.patch.74b66f785b29@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev> <495256.patch.74b66f785b29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256#discussion_r2938119183
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rsshub.nix b/nixos/modules/services/web-apps/rsshub.nix
> @@ -0,0 +1,141 @@
> [...]
> +      '';
> +    };
> +
> +    redis = {
> +      enable = lib.mkEnableOption "Redis for RSSHub";
> +      createLocally = lib.mkOption {
> +        type = lib.types.bool;
> +        default = false;

Should we make this local by default? And maybe adding some assertions like https://github.com/NixOS/nixpkgs/blob/09612cb5a0972cf82bfadb2a63872376bbf00d2d/nixos/modules/services/misc/db-rest.nix#L100-L113 would be helpful
