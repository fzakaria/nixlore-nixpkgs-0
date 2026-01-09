From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Inventree: init pkgs, modules
Date: Fri, 09 Jan 2026 14:27:48 +0000
Message-ID: <478011.rc2676390818@nixpkgs.nixlore.dev>
In-Reply-To: <478011.patch.9b846c356336@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev> <478011.patch.9b846c356336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011#discussion_r2676390818
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/inventree.nix b/nixos/modules/services/misc/inventree.nix
> @@ -0,0 +1,321 @@
> [...]
> +    INVENTREE_SECRET_KEY_FILE = "${cfg.dataDir}/config/secret_key.txt";
> +    INVENTREE_OIDC_PRIVATE_KEY_FILE = "${cfg.dataDir}/config/oidc_private_key.txt";
> +    INVENTREE_STATIC_ROOT = "${cfg.dataDir}/data/static_root";
> +    INVENTREE_MEDIA_ROOT = "${cfg.dataDir}/data/media";
> +    INVENTREE_BACKUP_DIR = "${cfg.dataDir}/data/backups";
> +    INVENTREE_DB_ENGINE = "django.db.backends.sqlite3";
> +    INVENTREE_DB_NAME = "inventree.db";
> +    INVENTREE_SITE_URL = "http://localhost:8000";

Do we need this `http` endpoint? nginx is set up to use a unix socket. Can we disable the http endpoint?
