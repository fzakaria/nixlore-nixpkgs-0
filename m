From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Contracts for file backups
Date: Wed, 20 May 2026 21:43:49 +0000
Message-ID: <522054.rc3277368600@nixpkgs.nixlore.dev>
In-Reply-To: <522054.patch.f8ea94f21622@nixpkgs.nixlore.dev>
References: <522054@nixpkgs.nixlore.dev> <522054.patch.f8ea94f21622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522054#discussion_r3277368600
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -423,7 +473,11 @@ in
> [...]
>              paths = lib.mkOption {
>                type = with lib.types; nullOr (coercedTo str lib.singleton (listOf str));
> -              default = null;
> +              default =
> +                if config.fileBackupContract == null then
> +                  null
> +                else
> +                  config.fileBackupContract.input.sourceDirectories;

Nit

```suggestion
                lib.optional (config.fileBackupContract != null) config.fileBackupContract.input.sourceDirectories;
```
