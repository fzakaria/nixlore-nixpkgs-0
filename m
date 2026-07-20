From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Mon, 20 Jul 2026 08:46:14 +0000
Message-ID: <543446.rc3613004213@nixpkgs.nixlore.dev>
In-Reply-To: <543446.patch.885c272a438a@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev> <543446.patch.885c272a438a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#discussion_r3613004213
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nushell.nix b/nixos/modules/programs/nushell.nix
> @@ -0,0 +1,92 @@
> [...]
> +  config = lib.mkIf cfg.enable (
> +    let
> +      hasPlugins = cfg.plugins != [ ];
> +      hasSystemConfig = cfg.shellAliases != { } || cfg.shellInit != "";
> +
> +      # Vendor autoload file for system-wide aliases and init.
> +      # Runs after the user's config.nu, so system config overrides per-user config.
> +      systemAutoload = pkgs.writeTextDir "share/nushell/vendor/autoload/00-nixos.nu" ''

Ordering it with `00` seems overzealous. A user might want to run code before plugins are loaded. `50` feels a lil' late, but is probably appropriate for an OS default.
