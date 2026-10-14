From: "ichabot" <ichabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networkd: reload instead of restart when .netdev files change (systemd >= 257)
Date: Wed, 14 Oct 2026 18:44:55 +0000
Message-ID: <574094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574094
X-GitHub-Login: ichabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Problem

`nixos/modules/system/boot/networkd.nix` treats only `.network` files as reloadable (#249643). Every `.netdev` change goes into the `restartTriggers` of `systemd-networkd.service`, so the switch restarts networkd.

A restart re-applies **all** netdevs. For WireGuard this uses `WGDEVICE_F_REPLACE_PEERS`, so changing one WireGuard `.netdev` (e.g. one peer of one tunnel) drops every WireGuard session on the host, including unrelated tunnels.

### What changed in systemd

Since systemd 257, `networkctl reload` also updates existing netdevs from changed `.netdev` files (NEWS 257: "systemd-networkd now gracefully updates netdev settings specified in .netdev files when 'networkctl reload' is called"). `netdev_reload()` only re-applies netdevs whose file changed; unchanged links keep running. Settings that cannot change after creation (e.g. `Kind=`, VLAN `Id=`) are still not applied to an existing link.

### Proposal

With `systemd.package` >= 257, move `.netdev` files to `reloadTriggers` as well, or offer it as an opt-in option (e.g. `systemd.network.reloadOnNetdevChange`). The docs should note that immutable settings need the link removed (a restart does not remove links either).

Happy to send a PR if this direction is acceptable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574094
