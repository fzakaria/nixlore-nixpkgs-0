From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-backup: add backupAllExcept option
Date: Sun, 31 Aug 2025 18:30:42 +0000
Message-ID: <437170.rc2312577865@nixpkgs.nixlore.dev>
In-Reply-To: <437170.rc2305299242@nixpkgs.nixlore.dev>
References: <437170@nixpkgs.nixlore.dev> <437170.rc2305299242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437170#discussion_r2312577865
X-GitHub-Login: SuperSandro2000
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

yep, I've removed the assertion.
