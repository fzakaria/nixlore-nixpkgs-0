From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Mon, 20 Jul 2026 12:38:50 +0000
Message-ID: <543446.rc3614316227@nixpkgs.nixlore.dev>
In-Reply-To: <543446.rc3614046255@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev> <543446.rc3614046255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#discussion_r3614316227
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nushell.nix b/nixos/modules/programs/nushell.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pkgs,
> +  ...
> +}:
> +let
> +  cfg = config.programs.nushell;
> +
> +  # Registers plugins via `plugin add` on first interactive launch.
> +  vendorAutoload = pkgs.writeTextDir "share/nushell/vendor/autoload/99-nixos-plugins.nu" ''

Makes sense, I adjusted the config to add `cfg.autoloads` and use `mkDefault`.
