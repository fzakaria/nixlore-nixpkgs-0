From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Mon, 20 Jul 2026 09:32:38 +0000
Message-ID: <543446.rc3613281226@nixpkgs.nixlore.dev>
In-Reply-To: <543446.rc3613164173@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev> <543446.rc3613164173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#discussion_r3613281226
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

If the makeWrapper/makeBinaryWrapper approach is used, yeah, I think it'd add two nushells. The current module implementation assumes the vendor autoload style implementation.

Nushell does have other vendor autoload paths:
```
$nu.vendor-autoload-dirs

/run/current-system/sw/share/nushell/vendor/autoload
/nix/var/nix/profiles/default/share/nushell/vendor/autoload
/etc/profiles/per-user/bebop/share/nushell/vendor/autoload
/home/bebop/.local/state/nix/profile/share/nushell/vendor/autoload
/nix/profile/share/nushell/vendor/autoload
/home/bebop/.nix-profile/share/nushell/vendor/autoload
/var/lib/flatpak/exports/share/nushell/vendor/autoload
/home/bebop/.local/share/flatpak/exports/share/nushell/vendor/autoload
/nix/store/jax26qjw76pj6v9ck8gfk2kz6qahnh2d-desktops/share/nushell/vendor/autoload
/nix/store/2qlqp0la5f7q4hf90zw1f1qmvv3hsz25-gtk4-4.22.4/share/gsettings-schemas/gtk4-4.22.4/nushell/vendor/autoload
/nix/store/nrsr9inxq0v02ihrm2cfc548yp0i234g-gsettings-desktop-schemas-50.1/share/gsettings-schemas/gsettings-desktop-schemas-50.1/nushell/vendor/autoload
/nix/store/n2zsbb6drw7hys7pf2qf7h9786yr8p4k-ghostty-1.3.1/share/nushell/vendor/autoload
/nix/store/jbav217344pndjbghzyjmh0mkzy1973i-patchelf-0.15.2/share/nushell/vendor/autoload
/home/bebop/.local/share/nushell/vendor/autoload
```

and the way home-manager does it is by managing `plugin.msgpackz` in the user's config dir:
```
~/opt/nixpkgs> $nu.plugin-path
/home/bebop/.config/nushell/plugin.msgpackz
~/opt/nixpkgs> $nu.default-config-dir
/home/bebop/.config/nushell
```
