From: "juodumas" <juodumas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus: package update restarts all instances
Date: Wed, 10 Sep 2025 13:50:34 +0000
Message-ID: <438214.c3275074570@nixpkgs.nixlore.dev>
In-Reply-To: <438214@nixpkgs.nixlore.dev>
References: <438214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438214#issuecomment-3275074570
X-GitHub-Login: juodumas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All incus containers stopped again during `sudo nixos-rebuild switch`.
But you are right that I can restart the incus service without affecting the instances, so something else is causing this.
Sometimes the `sudo nixos-rebuild switch` process just hangs for a while at this step:
```
building the system configuration...
stopping the following units: audit.service, incus-startup.service, incus.service, incus.socket, kmod-static-nodes.service, logrotate-checkconf.service, mount-pstore.service, network-setup.service, NetworkManager-wait-online.service, NetworkManager.service, nscd.service, resolvconf.service, rtkit-daemon.service, systemd-modules-load.service, systemd-sysctl.service, systemd-timesyncd.service, systemd-tmpfiles-resetup.service, wireguard-wg-bu-peer-sys-vpn-bu-refresh.service, wireguard-wg-bu.service
NOT restarting the following changed units: bluetooth.service, getty@tty1.service, lxcfs.service, systemd-backlight@backlight:intel_backlight.service, systemd-backlight@leds:dell::kbd_backlight.service, systemd-fsck@dev-disk-by\x2duuid-6C98\x2dDC3F.service, systemd-journal-flush.service, systemd-logind.service, systemd-random-seed.service, systemd-remount-fs.service, systemd-update-utmp.service, systemd-user-sessions.service, user-runtime-dir@1000.service, user@1000.service
```

And finally all incus instances stop and the nixos rebuild process continues.

I see that I had `i18n.glibcLocales` override in my config and if I comment that out and rebuild, then incus instances stop again. I have removed my override for the time being and will monitor if the problem will happen again, but as far as I remember I also had the problem before the override, so maybe glibc updates are somehow causing nixos to stop incus containers?

Thanks.
