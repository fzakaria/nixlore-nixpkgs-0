From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-backup: add backupAllExcept option
Date: Wed, 27 Aug 2025 21:06:05 +0000
Message-ID: <437170.rc2305299242@nixpkgs.nixlore.dev>
In-Reply-To: <437170.patch.628be02a27e2@nixpkgs.nixlore.dev>
References: <437170@nixpkgs.nixlore.dev> <437170.patch.628be02a27e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437170#discussion_r2305299242
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/postgresql-backup.nix b/nixos/modules/services/backup/postgresql-backup.nix
> @@ -160,6 +167,14 @@ in
>              assertion = cfg.backupAll -> cfg.databases == [ ];
>              message = "config.services.postgresqlBackup.backupAll cannot be used together with config.services.postgresqlBackup.databases";
>            }
> +          {
> +            assertion = cfg.backupAllExcept != [ ] -> cfg.databases != [ ];
> +            message = "services.postgresqlBackup.backupAllExcept cannot be used together with services.postgresqlBackup.databases";

This assertion smells.

Shouldn't this be


```suggestion
            assertion = cfg.backupAllExcept != [ ] -> cfg.databases == [ ];
            message = "services.postgresqlBackup.backupAllExcept cannot be used together with services.postgresqlBackup.databases";
```

But wouldn't that fail as we set cfg.databases below?
