From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] c3nav: init at 39c3; nixos/c3nav: init
Date: Thu, 02 Jul 2026 12:47:39 +0000
Message-ID: <534671.rc3513104328@nixpkgs.nixlore.dev>
In-Reply-To: <534671.patch.7233d9007db7@nixpkgs.nixlore.dev>
References: <534671@nixpkgs.nixlore.dev> <534671.patch.7233d9007db7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534671#discussion_r3513104328
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/c3nav.nix b/nixos/modules/services/web-apps/c3nav.nix
> @@ -0,0 +1,484 @@
> [...]
> +              defaultText = lib.literalExpression ''
> +                if config.services.c3nav.settings..database.backend == "postgresql" then "/run/postgresql"
> +                else null
> +              '';
> +              description = ''
> +                Database host or socket path.
> +              '';
> +            };

```suggestion
            host = lib.mkOption {
              type = with lib.types; nullOr (oneOf [ types.path types.str ];
              default = if cfg.settings.database.backend == "postgresql" then "/run/postgresql" else null;
              defaultText = lib.literalExpression ''
                if config.services.c3nav.settings..database.backend == "postgresql" then "/run/postgresql"
                else null
              '';
              example = ""; # sqlite example? postgres tcp socket?
              description = ''
                Database host or socket path.
              '';
            };
```
