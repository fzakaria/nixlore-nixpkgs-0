From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Contracts for file backups
Date: Fri, 12 Jun 2026 22:16:54 +0000
Message-ID: <522054.rc3406505770@nixpkgs.nixlore.dev>
In-Reply-To: <522054.rc3374587854@nixpkgs.nixlore.dev>
References: <522054@nixpkgs.nixlore.dev> <522054.rc3374587854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522054#discussion_r3406505770
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -830,6 +887,79 @@ in
> [...]
> +                        description = ''
> +                          As which user the backup should run.
> +                        '';
> +                        type = lib.types.str;
> +                        example = "vaultwarden";
> +                      };
> +
> +                      sourceDirectories = lib.mkOption {

Do services just get to request backups? Because just because the service maintainer thinks something needs backups doesn't mean that I as a user of the service agree. I'd expect an opt-in mechanism and if I'm opting in explicitly, having the retention settings right there as well makes it a lot easier to maintain an overview.

Doing a systemwide default for backup retention is good but control over individual backups is also important I don't use the same retention for my various backups.
