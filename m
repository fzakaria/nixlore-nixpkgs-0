From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellystat: init module
Date: Sun, 08 Nov 2026 14:33:11 +0000
Message-ID: <552946.rc4506569324@nixpkgs.nixlore.dev>
In-Reply-To: <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
References: <552946@nixpkgs.nixlore.dev> <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552946#discussion_r4506569324
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellystat.nix b/nixos/modules/services/misc/jellystat.nix
> @@ -0,0 +1,276 @@
> [...]
> +      requires = lib.optional cfg.database.createLocally "postgresql.target";
> +      wants = [ "network-online.target" ];
> +
> +      # Jellystat refuses to start when POSTGRES_PASSWORD is undefined, even
> +      # though peer authentication does not use it.
> +      environment =
> +        lib.optionalAttrs (cfg.secretFiles.POSTGRES_PASSWORD == null) { POSTGRES_PASSWORD = ""; }
> +        // lib.mapAttrs (_: toEnvValue) cfg.settings;

I think we should use [mergeAttrs](https://noogle.dev/f/lib/mergeAttrs/) because while specifying Postgres pass env var would be bad if someone explicitly sets it we don’t want to silently override their config.
