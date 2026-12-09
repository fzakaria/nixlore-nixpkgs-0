From: "an0t8" <an0t8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/wpa_supplicant: with enableHardening = true (default), NetworkManager never receives Wi-Fi Direct (P2P) peers
Date: Wed, 09 Dec 2026 03:27:09 +0000
Message-ID: <599682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599682
X-GitHub-Login: an0t8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Nixpkgs version**

Unstable (27.05), nixpkgs `e713fda`

**Describe the bug**

With the hardened service introduced in #427528, NetworkManager's Wi-Fi P2P device never lists any peers, although wpa_supplicant finds them and registers them on D-Bus. Apps using NetworkManager's P2P API (gnome-network-displays) therefore see no Miracast sinks. Setting `networking.wireless.enableHardening = false;` fixes it immediately, with no other change.

**Steps to reproduce**

1. NixOS with `networking.networkmanager.enable = true;` and a P2P-capable card (tested: Intel AX211).
2. Open gnome-network-displays; it starts P2P discovery through NetworkManager.
3. Check NetworkManager's P2P device:
   `busctl --system get-property org.freedesktop.NetworkManager /org/freedesktop/NetworkManager/Devices/<p2p-dev> org.freedesktop.NetworkManager.Device.WifiP2P Peers`

**Expected behavior**

The peers found by wpa_supplicant appear in NetworkManager (`Peers` non-empty).

**Actual behavior**

- wpa_supplicant finds and publishes the peers:
  ```
  P2P-DEVICE-FOUND <addr> … name='<TV>' … wfd_dev_info=0x0113…
  dbus: Register peer object '/fi/w1/wpa_supplicant1/Interfaces/0/Peers/<addr>'
  ```
- NetworkManager: `Peers: ao 0`, and the P2P device's `HwAddress` is empty.
- NetworkManager at `TRACE` level logs its own `call-p2p-find: success` but **no peer events at all**. gnome-network-displays never gets a single P2P peer, not even one ignored for missing WFD IEs.
- With `enableHardening = false`, the same test lists 6 peers in NetworkManager and gnome-network-displays shows the Miracast sinks.

**Additional context**

- The D-Bus policy (`dbus-wpa_supplicant.conf`) looks correct: the `wpa_supplicant` group may own and send, and root may receive signals. Other wpa_supplicant signals (BSS updates) do reach NetworkManager. I haven't identified which hardening directive causes this.
- The PR's checklist left "networkmanager on actual hardware" unticked, and P2P isn't covered by `nixosTests.networking.networkmanager`.
- Related: #599681 (udev rule restarts wpa_supplicant on P2P interface creation). Both are needed for Wi-Fi Direct to work.

**System metadata**

- system: `x86_64-linux`
- host os: Linux 6.18.65, NixOS 27.05 (unstable)
- wpa_supplicant 2.12, NetworkManager 1.58.1, gnome-network-displays 0.99.0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599682
