From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.restic: check that ExecStart is generated
Date: Wed, 30 Sep 2026 12:16:03 +0000
Message-ID: <564192.rc4144454119@nixpkgs.nixlore.dev>
In-Reply-To: <564192.patch.b1ff1db01a22@nixpkgs.nixlore.dev>
References: <564192@nixpkgs.nixlore.dev> <564192.patch.b1ff1db01a22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564192#discussion_r4144454119
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -372,6 +372,15 @@ in
> [...]
> +        {
> +          assertion =
> +            let
> +              fileBackup = (backup.paths != null && backup.paths != [ ]) || backup.dynamicFilesFrom != null;
> +              commandBackup = backup.command != [ ];
> +            in
> +            fileBackup || commandBackup;
> +          message = "services.restic.backups.${name}: please set one of `command`, `paths` or `dynamicFilesFrom`.";

This matches the condition for a non-empty `ExecStart` (`doBackup`, `pruneCmd`, `checkCmd`), so jobs that only prune or only check keep working:

```suggestion
            fileBackup || commandBackup || backup.pruneOpts != [ ] || backup.runCheck;
          message = "services.restic.backups.${name}: nothing to run, please set one of `command`, `paths` or `dynamicFilesFrom`, or `pruneOpts` or `runCheck` for a job that only prunes or checks.";
```
