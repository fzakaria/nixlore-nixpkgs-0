From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-backup: add backupAllExcept option
Date: Wed, 03 Sep 2025 06:42:53 +0000
Message-ID: <437170.rc2317924834@nixpkgs.nixlore.dev>
In-Reply-To: <437170.patch.628be02a27e2@nixpkgs.nixlore.dev>
References: <437170@nixpkgs.nixlore.dev> <437170.patch.628be02a27e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437170#discussion_r2317924834
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/postgresql-backup.nix b/nixos/modules/services/backup/postgresql-backup.nix
> @@ -169,6 +180,10 @@ in
>            }
>          ];
>  
> +        services.postgresqlBackup.databases = lib.mkIf (cfg.backupAllExcept != [ ]) (
> +          lib.filter (db: lib.any (x: db != x) cfg.backupAllExcept) config.services.postgresql.databases

```suggestion
          lib.subtractLists cfg.backupAllExcept config.services.postgresql.databases
```
