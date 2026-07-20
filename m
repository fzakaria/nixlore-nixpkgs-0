From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Mon, 20 Jul 2026 09:14:03 +0000
Message-ID: <543446.rc3613164173@nixpkgs.nixlore.dev>
In-Reply-To: <543446.patch.885c272a438a@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev> <543446.patch.885c272a438a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#discussion_r3613164173
X-GitHub-Login: TLATER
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

Wait, does this even work as intended? This would result in two nushells being added to environment.systemPackages, as well as two autoload files, no? This should just be `cfg.plugins`, *or* just a use of the `symlinkJoin` I think? Ah, that's how you'd get rid of the function duplication, too.

So that was not just a nit, it was an indicator that the architecture is wrong.

While we're at it, is there a better way to get plugins to be loadable than symlinking them to a global path?
