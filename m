From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradient: init at 2.0.0, gradient-cli: init at 2.0.0, nixos/gradient: init module
Date: Mon, 06 Apr 2026 12:43:08 +0000
Message-ID: <506976.rc3039491424@nixpkgs.nixlore.dev>
In-Reply-To: <506976@nixpkgs.nixlore.dev>
References: <506976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506976#discussion_r3039491424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gradient/state.nix b/nixos/modules/services/continuous-integration/gradient/state.nix
> @@ -0,0 +1,406 @@
> [...]
> +        type = types.listOf cacheType;
> +        default = [ ];
> +        description = "List of caches to create";
> +      };
> +
> +      api_keys = mkOption {
> +        type = types.listOf apiKeyType;
> +        default = [ ];

We should use attrsOf as otherwise you cannot easily re-use information from the declared things.
