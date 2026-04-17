From: "josephst" <josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: resync on config change
Date: Fri, 17 Apr 2026 21:18:23 +0000
Message-ID: <509798.r4132182412@nixpkgs.nixlore.dev>
In-Reply-To: <509798@nixpkgs.nixlore.dev>
References: <509798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509798#pullrequestreview-4132182412
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall, I'm unsure if this is best suited for Nixpkgs or should be left as a configuration set by consumers of this module. Right now, this behavior is possible without having to merge a change to the module, by setting `systemd.timers.recyclarr.timerConfig.OnActiveSec` and `systemd.timers.recyclarr.unitConfig.X-ConfigHash = ...`

Note that a better way of doing this may be using the `restartTriggers` option provided by NixOS, although this would still require changing the timerConfig to include `OnActiveSec`. 

What gives me pause for approving this is that it introduces a behavior that is relatively unlike existing NixOS modules. For instance, when a backup configuration is changed for Restic or Borgbackup, switching to the new configuration does not automatically run the backup. Rather, the backup is performed as scheduled, with the new configuration changes taking effect on the next run of the service. Of course, it's possible to run a backup immediately after switching with `systemctl start restic-backups-foobar.service`. I think a similar behavior is best here - to not automatically resync on configuration change, but rather to sync when the timer next triggers. An immediate resync can be manually performed with `systemctl start recyclarr.service`, or a user could configure `restartTriggers` for the service/timer if they want to resync with each configuration change. 

From looking through Nixpkgs, I think [the ACME service](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/acme/default.nix) does automatically get a new certificate when switching to a new configuration, rather than waiting for the next timer. I think there's an important distinction here in that for the ACME certificate service, getting a new certificate is more a "pull" operation than a "push". Other services that I looked at (vdirsyncer, restic, borgbackup, tarsnap) that follow this model of being a short-lived service that executes on a timer all wait for the next timer to trigger, rather than immediately running when switching to a new configuration.
