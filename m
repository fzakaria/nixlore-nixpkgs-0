From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Contracts for file backups
Date: Wed, 20 May 2026 22:23:35 +0000
Message-ID: <522054.rc3277536881@nixpkgs.nixlore.dev>
In-Reply-To: <522054.rc3277368600@nixpkgs.nixlore.dev>
References: <522054@nixpkgs.nixlore.dev> <522054.rc3277368600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522054#discussion_r3277536881
X-GitHub-Login: KiaraGrouwstra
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

in the falsy case the suggestion returns empty list rather than null, which as per the declared type i'm not sure is intended here
