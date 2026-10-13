From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atlantis: init
Date: Tue, 13 Oct 2026 20:54:47 +0000
Message-ID: <438725.rc4263914192@nixpkgs.nixlore.dev>
In-Reply-To: <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
References: <438725@nixpkgs.nixlore.dev> <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438725#discussion_r4263914192
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/atlantis.nix b/nixos/modules/services/web-apps/atlantis.nix
> @@ -0,0 +1,215 @@
> [...]
> +  utils,
> +  ...
> +}:
> +let
> +  cfg = config.services.atlantis;
> +  settingsFormat = pkgs.formats.yaml { };
> +  restartPaths =
> +    lib.optional (cfg.environmentFile != null) cfg.environmentFile ++ lib.attrValues cfg.credentials;

Why do we set `environmentFile` here as well as in `restartTriggers`. Is there an edge case where one wouldn't catch it but the other would?
