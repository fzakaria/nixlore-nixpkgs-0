From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Inventree: init pkgs, modules
Date: Mon, 02 Feb 2026 07:50:59 +0000
Message-ID: <478011.rc2753007778@nixpkgs.nixlore.dev>
In-Reply-To: <478011.rc2676299441@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev> <478011.rc2676299441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011#discussion_r2753007778
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/inventree.nix b/nixos/modules/services/misc/inventree.nix
> @@ -0,0 +1,321 @@
> [...]
> +        INVENTREE_OIDC_PRIVATE_KEY_FILE = "${cfg.dataDir}/config/oidc_private_key.txt";
> +        INVENTREE_STATIC_ROOT = "${cfg.dataDir}/data/static_root";
> +        INVENTREE_MEDIA_ROOT = "${cfg.dataDir}/data/media";
> +        INVENTREE_BACKUP_DIR = "${cfg.dataDir}/data/backups";
> +        INVENTREE_DB_ENGINE = "django.db.backends.sqlite3";
> +        INVENTREE_DB_NAME = "inventree.db";
> +        INVENTREE_SITE_URL = "http://localhost:8000";
> +        INVENTREE_PLUGIN_FILE = "${cfg.dataDir}/data/plugins";

The way it is defined here, the settings `default` has lower priority, which means it doesn't not merge with the users settings defined via `config`. This means as soon as the user defines anything under `settings`, all defaults will be ignored.

Instead, you should define your defaults under `config` in order for it to have normal priority which allows merging. Instead of defining the whole `settings` attrset as low priority, define individual settings keys as lower priority:
```
{
  config = {
    services.inventree.settings = {
      INVENTREE_CONFIG_FILE = lib.mkDefault "${cfg.dataDir}/config/config.yaml";
      ...
    };
  };
}
```

This way the whole settings attrs itself has normal priority, but the individual keys have lower (default) prio.

This should then be the single source of truth, and `env` should be removed.
