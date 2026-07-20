From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Mon, 20 Jul 2026 11:39:20 +0000
Message-ID: <543446.rc3613980299@nixpkgs.nixlore.dev>
In-Reply-To: <543446.rc3613164173@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev> <543446.rc3613164173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#discussion_r3613980299
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nushell.nix b/nixos/modules/programs/nushell.nix
> @@ -0,0 +1,92 @@
> [...]
> +        ${lib.concatLines (lib.mapAttrsToList (k: v: "alias ${k} = ${v}") cfg.shellAliases)}
> +        ${cfg.shellInit}
> +      '';
> +
> +      packages = [
> +        cfg.package
> +      ]
> +      ++ lib.optional hasPlugins (cfg.package.withPlugins cfg.plugins)

@TLATER I updated it to simply include the 99-vendor-autoload.nu file if plugins are present, leaving `nushell.withPlugins` for self-contained situations like devShells. I lef a comment as such in `with-plugins.nix`.

I think it works out better that way too, as leaving `plugin.msgpackz` alone means users can disable/add plugins at runtime if needed.
