From: "30350n" <30350n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inventree: add module services and test
Date: Tue, 14 Apr 2026 11:00:05 +0000
Message-ID: <508844.rc3078947945@nixpkgs.nixlore.dev>
In-Reply-To: <508844.patch.c150445adf28@nixpkgs.nixlore.dev>
References: <508844@nixpkgs.nixlore.dev> <508844.patch.c150445adf28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508844#discussion_r3078947945
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/inventree.nix b/nixos/modules/services/misc/inventree.nix
> @@ -0,0 +1,447 @@
> [...]
> +          INVENTREE_OIDC_PRIVATE_KEY_FILE = lib.mkDefault "${cfg.dataDir}/config/oidc_private_key.txt";
> +          INVENTREE_STATIC_ROOT = lib.mkDefault "${cfg.package}/lib/inventree/static";
> +          INVENTREE_MEDIA_ROOT = lib.mkDefault "${cfg.dataDir}/data/media";
> +          INVENTREE_BACKUP_DIR = lib.mkDefault "${cfg.dataDir}/data/backups";
> +          INVENTREE_SITE_URL = lib.mkDefault "http://${cfg.domain}";
> +          INVENTREE_PLUGIN_FILE = lib.mkDefault "${cfg.dataDir}/data/plugins/plugins.txt";
> +          INVENTREE_PLUGIN_DIR = lib.mkDefault "${cfg.dataDir}/data/plugins";
> +          INVENTREE_ADMIN_PASSWORD_FILE = lib.mkDefault cfg.adminPasswordFile;

```suggestion
          INVENTREE_ADMIN_USER = lib.mkDefault "admin";
          INVENTREE_ADMIN_EMAIL = lib.mkDefault "admin@${cfg.domain}";
          INVENTREE_ADMIN_PASSWORD_FILE = lib.mkDefault cfg.adminPasswordFile;
```

Admin user will only be created if `INVENTREE_ADMIN_USER` and `INVENTREE_ADMIN_EMAIL` are set.
