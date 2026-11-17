From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/pelican-panel: miscellaneous options and changes
Date: Tue, 17 Nov 2026 14:14:24 +0000
Message-ID: <589472.rc4600772562@nixpkgs.nixlore.dev>
In-Reply-To: <589472.patch.c9e0ef2795c5@nixpkgs.nixlore.dev>
References: <589472@nixpkgs.nixlore.dev> <589472.patch.c9e0ef2795c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589472#discussion_r4600772562
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -23,11 +20,12 @@ let
> [...]
> +    optionalAttrs
>      ;
>  
>    artisan = pkgs.writeShellScriptBin "pelican-artisan" ''
> -    cd /var/lib/pelican/www
> -    exec ${pkgs.sudo}/bin/sudo -u pelican ${php}/bin/php artisan "$@"
> +    cd ${cfg.stateDir}/www
> +    exec ${pkgs.sudo}/bin/sudo -u pelican ${cfg.phpPackage}/bin/php artisan "$@"

```suggestion
    exec ${lib.getExe pkgs.sudo} -u pelican ${lib.getExe cfg.phpPackage} artisan "$@"
```
