From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Contracts for file backups
Date: Mon, 08 Jun 2026 15:53:08 +0000
Message-ID: <522054.rc3374587854@nixpkgs.nixlore.dev>
In-Reply-To: <522054.patch.f8ea94f21622@nixpkgs.nixlore.dev>
References: <522054@nixpkgs.nixlore.dev> <522054.patch.f8ea94f21622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522054#discussion_r3374587854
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

The naming is unfortunate, the *file*Backup contract only allows backing up source*Directories*. Something like paths sounds broader.

Another option that does seem lacking is retention. Disk space is not unlimited so pruning of backups is pretty much essential. Having that in its own contract feels like it would decouple things more than necessary.
