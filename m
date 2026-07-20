From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Mon, 20 Jul 2026 10:23:42 +0000
Message-ID: <543446.rc3613563074@nixpkgs.nixlore.dev>
In-Reply-To: <543446.rc3613164173@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev> <543446.rc3613164173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#discussion_r3613563074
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

Nah, I mean, you're adding nushell + the autoload file with `environment.systemPackages`.

But you *also* use `withPlugins` to create a `symlinkJoin`-bundled set of symlinks that point to the same `cfg.package`, a subtly different autoload file, and a bunch of plugins.

I.e., your current code is adding two of the same nushell binary to `environment.systemPackages` (which isn't too harmful), and two subtly different autoloads files (which also isn't too harmful, but implementation drift could lead to issues).

I'm curious why nix isn't complaining about a collision with this implementation.
