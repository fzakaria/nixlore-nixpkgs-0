From: "an0t8" <an0t8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/wpa_supplicant: udev rule restarts wpa_supplicant when a Wi-Fi Direct (P2P) group interface is created, breaking all P2P connections (Miracast)
Date: Wed, 09 Dec 2026 03:26:28 +0000
Message-ID: <599681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599681
X-GitHub-Login: an0t8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Nixpkgs version**

Unstable (27.05), nixpkgs `e713fda`

**Describe the bug**

When `networking.wireless.interfaces` is empty (the default, and always the case with NetworkManager), the module installs:

```
ACTION=="add|remove", SUBSYSTEM=="net", ENV{DEVTYPE}=="wlan", \
  RUN+="${systemctl} try-restart wpa_supplicant.service"
```

When wpa_supplicant starts a Wi-Fi Direct connection, it creates a P2P group interface (e.g. `p2p-wlp0s20-0`, `DEVTYPE=wlan`). The rule matches it and restarts wpa_supplicant in the middle of the connection, which tears down the group. The rule fires again when the interface is removed. As a result, Wi-Fi Direct connections can never complete. gnome-network-displays (Miracast) fails as soon as a sink is selected.

**Steps to reproduce**

1. NixOS with `networking.networkmanager.enable = true;` (wpa_supplicant backend) and a Wi-Fi card that supports P2P.
2. Open gnome-network-displays and select a Miracast sink found over Wi-Fi Direct.
3. The connection fails immediately.

**Expected behavior**

The P2P group forms and the connection completes.

**Actual behavior (journal)**

```
wpa_supplicant[…]: P2P-FIND-STOPPED
systemd[1]: Stopping WPA Supplicant instance...
wpa_supplicant[…]: p2p-dev-wlp0s20: CTRL-EVENT-TERMINATING
systemd[1]: Started WPA Supplicant instance.
systemd[1]: Stopping WPA Supplicant instance...      (second restart, on interface removal)
systemd[1]: Started WPA Supplicant instance.
```

`udevadm monitor -s net -p` at the same moment shows `ACTION=add DEVTYPE=wlan INTERFACE=p2p-wlp0s20-0`.

**Workaround / suggested fix**

Exclude P2P group interfaces. wpa_supplicant creates them itself, so restarting it for them is never wanted:

```
ACTION=="add|remove", SUBSYSTEM=="net", ENV{DEVTYPE}=="wlan", KERNEL!="p2p-*", \
  RUN+="${systemctl} try-restart wpa_supplicant.service"
```

Local workaround that confirms it: a rule ordered before `99-local.rules` with `KERNEL=="p2p-*", RUN:="${pkgs.coreutils}/bin/true"`. With it, the P2P group forms (`P2P-GO-NEG-SUCCESS`, `WPS-SUCCESS`, `P2P-GROUP-FORMATION-SUCCESS`) and Miracast streams.

**Additional context**

Reported on Discourse in Oct 2025 (https://discourse.nixos.org/t/how-can-i-use-miracast-in-nixos/29405/8) but never filed here.

**System metadata**

- system: `x86_64-linux`
- host os: Linux 6.18.65, NixOS 27.05 (unstable)
- wpa_supplicant 2.12, NetworkManager 1.58.1, gnome-network-displays 0.99.0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599681
