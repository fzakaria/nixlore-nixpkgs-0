From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos-rebuild-ng: make --diff works with 'dry-activate'
Date: Tue, 24 Feb 2026 22:04:38 +0000
Message-ID: <493808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493808
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also make it actually a no-op with dry-build, since it breaks this specific command.
```
$ sudo nixos-rebuild dry-activate --diff
nixos-rebuild: warning: --diff is a no-op with 'dry-activate'
building the system configuration...
<<< /nix/store/qiy7vnwffy1s095wgpsmsjm4aik0wys8-nixos-system-blackrockshooter-nixos-26.05.20260217.0182a36
>>> /nix/store/sd9ys9ind45aqg5va3fxph0fmd36v21z-nixos-system-blackrockshooter-nixos-26.05.20260223.2fc6539
<diff>
Checking switch inhibitors... done
would stop the following units: accounts-daemon.service, cron.service, earlyoom.service, flood.service, fwupd.service, inputplumber.service, jovian-updater-logo-helper.service, kmod-static-nodes.service, lactd.service, logrotate-checkconf.service, ModemManager.service, NetworkManager.service, nscd.service, ollama.service, plex.service, plymouth-quit-wait.service, plymouth-read-write.service, power-profiles-daemon.service, rtkit-daemon.service, rtorrent.service, scx.service, smartd.service, steamos-manager.service, systemd-ask-password-plymouth.service, systemd-binfmt.service, systemd-fsck-root.service, systemd-machined.service, systemd-modules-load.service, systemd-oomd.service, systemd-oomd.socket, systemd-sysctl.service, systemd-timesyncd.service, systemd-vconsole-setup.service, systemd-zram-setup@zram0.service, udisks2.service, upower.service
would NOT stop the following changed units: greetd.service, libvirt-guests.service, libvirtd.service, plymouth-start.service, post-boot.service, systemd-fsck@dev-disk-by\x2dpartlabel-disk\x2dmain\x2dESP.service, systemd-journal-flush.service, systemd-logind.service, systemd-random-seed.service, systemd-remount-fs.service, systemd-update-utmp.service, systemd-user-sessions.service, user-runtime-dir@1000.service, user@1000.service
would activate the configuration...
would restart systemd
would reload the following units: dbus-broker.service, nftables.service, reload-systemd-vconsole-setup.service
would restart the following units: home-manager-thiagoko.service, nix-daemon.service, polkit.service, sshd.service, systemd-journald.service, systemd-networkd.service, systemd-resolved.service, systemd-udevd.service, tailscaled.service, wpa_supplicant.service
would start the following units: accounts-daemon.service, cron.service, earlyoom.service, flood.service, fwupd.service, inputplumber.service, jovian-updater-logo-helper.service, kmod-static-nodes.service, lactd.service, logrotate-checkconf.service, ModemManager.service, NetworkManager.service, nscd.service, ollama.service, plex.service, plymouth-quit-wait.service, plymouth-read-write.service, power-profiles-daemon.service, rtkit-daemon.service, rtorrent.service, scx.service, smartd.service, steamos-manager.service, systemd-ask-password-plymouth.service, systemd-binfmt.service, systemd-fsck-root.service, systemd-machined.service, systemd-modules-load.service, systemd-oomd.socket, systemd-sysctl.service, systemd-timesyncd.service, systemd-vconsole-setup.service, systemd-zram-setup@zram0.service, udisks2.service, upower.service
Done. The new configuration is /nix/store/sd9ys9ind45aqg5va3fxph0fmd36v21z-nixos-system-blackrockshooter-nixos-26.05.20260223.2fc6539
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/493808
base-commit: 9a92d994b7d0e52130dff632b009290aa7c4279c
