From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Mon, 20 Jul 2026 10:32:08 +0000
Message-ID: <543446.rc3613607351@nixpkgs.nixlore.dev>
In-Reply-To: <543446.rc3613164173@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev> <543446.rc3613164173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#discussion_r3613607351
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

Ohh, oops, I see that now. I can adjust it to be on one or the other:
```
    environment.systemPackages = [
      (
        if cfg.plugins != []
        then (cfg.package.withPlugins cfg.plugins)
        else cfg.package
      )
    ];
```
