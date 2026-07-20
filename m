From: "Yethal" <Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Mon, 20 Jul 2026 12:05:45 +0000
Message-ID: <543446.rc3614126203@nixpkgs.nixlore.dev>
In-Reply-To: <543446.patch.885c272a438a@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev> <543446.patch.885c272a438a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#discussion_r3614126203
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nushell.nix b/nixos/modules/programs/nushell.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ...
> +}:
> +let
> +  cfg = config.programs.nushell;
> +
> +  # Registers plugins via `plugin add` on first interactive launch.
> +  vendorAutoload = pkgs.writeTextDir "share/nushell/vendor/autoload/99-nixos-plugins.nu" ''
> +    for plugin in [ ${lib.concatStringsSep " " (map (p: "'${lib.getExe p}'") cfg.plugins)} ] {

Since you're already generating nushell code with nix don't overcomplicate it with a loop, just generate a line for each plugin you want to load
