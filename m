From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/man-db: add option to generate cache at runtime
Date: Mon, 09 Feb 2026 15:16:36 +0000
Message-ID: <488395.rc2783209263@nixpkgs.nixlore.dev>
In-Reply-To: <488395.rc2782218928@nixpkgs.nixlore.dev>
References: <488395@nixpkgs.nixlore.dev> <488395.rc2782218928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488395#discussion_r2783209263
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/man-db.nix b/nixos/modules/misc/man-db.nix
> @@ -65,41 +67,81 @@ in
> [...]
> +                {
> +                  nativeBuildInputs = [ buildPackage ];
> +                  preferLocalBuild = true;
> +                }
> +                ''
> +                  echo "MANDB_MAP ${cfg.manualPages}/share/man $out" > man.conf
> +                  mandb -C man.conf -pscq
> +                '';

I'm not entirely sure I follow, but do you mean something like this?

```nix
            manualCache =
              if (!cfg.generateCachesAtRuntime) then
                pkgs.runCommand "man-cache"
                  {
                    nativeBuildInputs = [ buildPackage ];
                    preferLocalBuild = true;
                  }
                  ''
                    echo "MANDB_MAP ${cfg.manualPages}/share/man $out" > man.conf
                    mandb -C man.conf -pscq
                  ''
              else
                "/var/cache/man/nixos-mandb";
          in
          ''
            # Manual pages paths for NixOS
            MANPATH_MAP /run/current-system/sw/bin /run/current-system/sw/share/man
            MANPATH_MAP /run/wrappers/bin          /run/current-system/sw/share/man

            ${lib.optionalString (cfg.generateCachesAtRuntime || config.documentation.man.generateCaches) ''
              # Manual pages caches for NixOS
              MANDB_MAP /run/current-system/sw/share/man ${manualCache}
            ''}
          '';
```
