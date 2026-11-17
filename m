From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/pelican-panel: miscellaneous options and changes
Date: Tue, 17 Nov 2026 12:44:54 +0000
Message-ID: <589472.rc4599726661@nixpkgs.nixlore.dev>
In-Reply-To: <589472.patch.c9e0ef2795c5@nixpkgs.nixlore.dev>
References: <589472@nixpkgs.nixlore.dev> <589472.patch.c9e0ef2795c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589472#discussion_r4599726661
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -198,15 +231,34 @@ in
> [...]
> +        message = "`services.pelican-panel.environment.DB_USERNAME` must match `services.pelican-panel.environment.DB_DATABASE` when using postgresql";
> +      }
> +      {
> +        assertion =
> +          !(
> +            cfg.database.type == "pgsql" && (mergedConfig.DB_USERNAME != cfg.user) && cfg.database.createLocally
> +          );
> +        message = "`services.pelican-panel.environment.DB_USERNAME` must match `services.pelican-panel.user` when using postgresql";

```suggestion
        message = "`services.pelican-panel.environment.DB_USERNAME` must match `services.pelican-panel.user` when using postgresql locally";
```
