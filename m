From: "30350n" <30350n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inventree: add module services and test
Date: Mon, 20 Apr 2026 14:58:01 +0000
Message-ID: <508844.rc3111594863@nixpkgs.nixlore.dev>
In-Reply-To: <508844.patch.c150445adf28@nixpkgs.nixlore.dev>
References: <508844@nixpkgs.nixlore.dev> <508844.patch.c150445adf28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508844#discussion_r3111594863
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/inventree.nix b/nixos/modules/services/misc/inventree.nix
> @@ -0,0 +1,409 @@
> [...]
> +          INVENTREE_DB_NAME = cfg.database.dbname;
> +          INVENTREE_DB_HOST = cfg.database.dbhost;
> +          INVENTREE_DB_USER = cfg.database.dbuser;
> +          INVENTREE_DB_PORT = if cfg.database.dbport != null then toString cfg.database.dbport else null;
> +
> +          INVENTREE_CONFIG_FILE = lib.mkDefault "${cfg.dataDir}/config/config.yaml";
> +          INVENTREE_OIDC_PRIVATE_KEY_FILE = lib.mkDefault "${cfg.dataDir}/config/oidc_private_key.txt";
> +          INVENTREE_STATIC_ROOT = lib.mkDefault "${cfg.dataDir}/data/static_root";

```suggestion
          INVENTREE_STATIC_ROOT = lib.mkDefault "${cfg.package}/lib/inventree/static";
```

Undo this again.
