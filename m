From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: Add option `randomizedOffset`
Date: Sat, 14 Mar 2026 21:00:24 +0000
Message-ID: <478737.r3949274570@nixpkgs.nixlore.dev>
In-Reply-To: <478737@nixpkgs.nixlore.dev>
References: <478737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478737#pullrequestreview-3949274570
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Running multiple borgbackup jobs at the same time is not possible: Borg locks the state directory and concurrent jobs will be killed and not run.
>
> With the new option `randomizedOffset`, jobs can be staggered over a timeframe. This has also the added benefit of stretching the load.

As an aside, IMHO, relying on `RandomizedOffsetSec`'s randomness to reduce the likelihood of locking failures is too fragile. My setup hard-codes `services.borgbackup.jobs.<name>.startAt` based on setup-specific profiling such that services operating on the same BorgBackup repository practically never overlap. My setup scales `RandomizedDelaySec` based on the number of services operating on different BorgBackup repository that run at the same `services.borgbackup.jobs.<name>.startAt` time. For example, my `borg create` (`services.borgbackup.jobs.<name>.createCommand`) commands run at 3:33 (`services.borgbackup.jobs.<name>.startAt`) and my `borg check` commands run at 5:55, with independent BorgBackup repository workloads being distributed through a scaled `RandomizedDelaySec` based on the number of independent BorgBackup repositories.

> Borg with this added option has been running since end of November on my server and has not have locking issues since then (but often before).

I assume this explains your suggested very large `example` value:

https://github.com/NixOS/nixpkgs/blob/1d58e8b4c8e7aba9a7512805974aaf81e9a8690b/nixos/modules/services/backup/borgbackup.nix#L507
