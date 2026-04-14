From: "30350n" <30350n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inventree: add module services and test
Date: Tue, 14 Apr 2026 16:39:13 +0000
Message-ID: <508844.rc3081027495@nixpkgs.nixlore.dev>
In-Reply-To: <508844.patch.c150445adf28@nixpkgs.nixlore.dev>
References: <508844@nixpkgs.nixlore.dev> <508844.patch.c150445adf28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508844#discussion_r3081027495
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/inventree.nix b/nixos/modules/services/misc/inventree.nix
> @@ -0,0 +1,447 @@
> [...]
> +    lib.mkMerge [
> +      {
> +        services.inventree.settings = {
> +          INVENTREE_DB_ENGINE = cfg.database.dbtype;
> +          INVENTREE_DB_NAME = cfg.database.dbname;
> +          INVENTREE_DB_HOST = cfg.database.dbhost;
> +          INVENTREE_DB_USER = cfg.database.dbuser;
> +          INVENTREE_DB_PORT = toString cfg.database.dbport;

```suggestion
          INVENTREE_DB_HOST = cfg.database.dbhost;
          INVENTREE_DB_USER = cfg.database.dbuser;
          INVENTREE_DB_PORT = (toString cfg.database.dbport) if cfg.data.dbport != null else null;
```

The `django-dbbackup` module used to handle InvenTree database backups doesn't support using unix socket paths as the database host. Atleast until this is resolved (I already reported it at the upstream repo [django-dbbackup#670](https://github.com/Archmonger/django-dbbackup/issues/670)), it might be better to leave `INVENTREE_DB_HOST` and `INVENTREE_DB_PORT` unset by default.
