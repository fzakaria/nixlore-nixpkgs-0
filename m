From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/pelican-panel: miscellaneous options and changes
Date: Tue, 17 Nov 2026 11:43:30 +0000
Message-ID: <589472.rc4599083738@nixpkgs.nixlore.dev>
In-Reply-To: <589472.patch.c9e0ef2795c5@nixpkgs.nixlore.dev>
References: <589472@nixpkgs.nixlore.dev> <589472.patch.c9e0ef2795c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589472#discussion_r4599083738
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -198,15 +231,27 @@ in
> [...]
> +      {
> +        assertion =
> +          !(cfg.database.type == "pgsql" && (mergedConfig.DB_USERNAME != mergedConfig.DB_DATABASE));
> +        message = "`services.pelican-panel.environment.DB_USERNAME` must match `services.pelican-panel.environment.DB_DATABASE` when using postgresql";
> +      }
> +      {
> +        assertion = !(cfg.database.type == "pgsql" && (mergedConfig.DB_USERNAME != cfg.user));
> +        message = "`services.pelican-panel.environment.DB_USERNAME` must match `services.pelican-panel.user` when using postgresql";

```suggestion
        assertion =
          !(cfg.database.type == "pgsql" && (mergedConfig.DB_USERNAME != mergedConfig.DB_DATABASE) && cfg.database.createLocally);
        message = "`services.pelican-panel.environment.DB_USERNAME` must match `services.pelican-panel.environment.DB_DATABASE` when using postgresql";
      }
      {
        assertion = !(cfg.database.type == "pgsql" && (mergedConfig.DB_USERNAME != cfg.user) && cfg.database.createLocally);
        message = "`services.pelican-panel.environment.DB_USERNAME` must match `services.pelican-panel.user` when using postgresql";
```
This is only true if the database should be created locally.
