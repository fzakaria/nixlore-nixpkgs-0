From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Contracts for file backups
Date: Mon, 08 Jun 2026 17:13:37 +0000
Message-ID: <522054.rc3375058873@nixpkgs.nixlore.dev>
In-Reply-To: <522054.rc3374587854@nixpkgs.nixlore.dev>
References: <522054@nixpkgs.nixlore.dev> <522054.rc3374587854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522054#discussion_r3375058873
X-GitHub-Login: ibizaman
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

> The naming is unfortunate, the fileBackup contract only allows backing up sourceDirectories. Something like paths sounds broader.

That’s a good point. The name file comes from the need to distinguish between backing up actual files on disk and not streams. Streams would be coming from the stdout of programs, for example for backing up a database. This is purposely not proposed here to keep the scope somewhat small but I do have an implementation.

I don’t know if there’s a better name than path but path does encapsulate both files and directories. At least to my knowledge. Then we could rename the option sourcePaths.

> Another option that does seem lacking is retention. Disk space is not unlimited so pruning of backups is pretty much essential. Having that in its own contract feels like it would decouple things more than necessary.

That’s indeed a valid concern but IMO it doesn’t belong in this contract which is only used to let a service tell what to back up. The contract sits between the consumer and the provider. Retention is more of a concern between the backup service and the user, so between the provider and the user. 

Now having the user be able to tell its preference for backup retention once and that be applied to all backup services is an interesting consideration.
