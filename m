From: "30350n" <30350n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inventree: add module services and test
Date: Wed, 15 Apr 2026 10:40:30 +0000
Message-ID: <508844.rc3085817239@nixpkgs.nixlore.dev>
In-Reply-To: <508844.rc3078413375@nixpkgs.nixlore.dev>
References: <508844@nixpkgs.nixlore.dev> <508844.rc3078413375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508844#discussion_r3085817239
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/inventree.nix b/nixos/modules/services/misc/inventree.nix
> @@ -0,0 +1,447 @@
> [...]
> +          INVENTREE_DB_NAME = cfg.database.dbname;
> +          INVENTREE_DB_HOST = cfg.database.dbhost;
> +          INVENTREE_DB_USER = cfg.database.dbuser;
> +          INVENTREE_DB_PORT = toString cfg.database.dbport;
> +
> +          INVENTREE_CONFIG_FILE = lib.mkDefault "${cfg.dataDir}/config/config.yaml";
> +          INVENTREE_OIDC_PRIVATE_KEY_FILE = lib.mkDefault "${cfg.dataDir}/config/oidc_private_key.txt";
> +          INVENTREE_STATIC_ROOT = lib.mkDefault "${cfg.package}/lib/inventree/static";

Actually, scratch that, `collectstatic` is already being done during the package build, so the whole `inventree-static` service should just be removed.
