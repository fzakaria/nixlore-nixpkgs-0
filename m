From: "Quincunx271" <Quincunx271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: allow long-running backups
Date: Wed, 22 Jul 2026 04:53:20 +0000
Message-ID: <544398.rc3627559386@nixpkgs.nixlore.dev>
In-Reply-To: <544398.rc3626857203@nixpkgs.nixlore.dev>
References: <544398@nixpkgs.nixlore.dev> <544398.rc3626857203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544398#discussion_r3627559386
X-GitHub-Login: Quincunx271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -166,6 +166,8 @@ let
>        serviceConfig = {
>          User = cfg.user;
>          Group = cfg.group;
> +        # Allow the job to run as long as it needs to.
> +        Type = "oneshot";

IIRC, the other references to the oneshot type on that page are the relevant ones: 

> TimeoutStartSec=[¶](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html?__goaway_challenge=meta-refresh&__goaway_id=8866491a7aadde6012621d6913240ccd#TimeoutStartSec=)
Configures the time to wait for start-up. If a daemon service does not signal start-up completion within the configured time, the service will be considered failed and will be shut down again. The precise action depends on the TimeoutStartFailureMode= option. Takes a unit-less value in seconds, or a time span value such as "5min 20s". Pass "infinity" to disable the timeout logic. Defaults to DefaultTimeoutStartSec= set in the manager, except when Type=oneshot is used, in which case the timeout is disabled by default (see [systemd-system.conf(5)](https://www.freedesktop.org/software/systemd/man/latest/systemd-system.conf.html#)).

And there's also TimeoutStopSec and RuntimeMaxSec.

Tomorrow, I'll try to dig up the history from my config that shows exactly what's going on. IIRC, there is a combination of options which would work, but it makes more sense to me to mark the service as oneshot, given its nature.
