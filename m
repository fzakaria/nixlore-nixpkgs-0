From: "j0nnyIO" <j0nnyIO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: with enableHardening = true (default), NetworkManager never receives Wi-Fi Direct (P2P) peers
Date: Wed, 09 Dec 2026 10:53:18 +0000
Message-ID: <599682.c7548642629@nixpkgs.nixlore.dev>
In-Reply-To: <599682@nixpkgs.nixlore.dev>
References: <599682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599682#issuecomment-7548642629
X-GitHub-Login: j0nnyIO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm this on a second machine with the same versions (NetworkManager 1.58.1, wpa_supplicant 2.12, nixpkgs unstable), so it's not isolated to the Intel AX211.

**My setup**
- Card: MediaTek MT7921e (`wlp8s0`), `networking.networkmanager.enable = true`, `enableHardening` left at the default (`true`).
- Same signature: `wpa_supplicant` logs `P2P-DEVICE-FOUND <addr> … name='App1' … wfd_dev_info=0x001100000064` and registers `/fi/w1/wpa_supplicant1/Interfaces/0/Peers/<addr>`, while NetworkManager's `WifiP2P.Peers` stays `ao 0` and the P2P device's `HwAddress` is empty. NM logs `call-p2p-find: success` but emits no peer events.
- Flipping `enableHardening = false` would likewise be expected to fix it (I worked around it rather than toggling, see below).

**Two extra data points that might help narrow the culprit**

1. **The `wpa_supplicant` group is empty on a default install.** `/etc/group` shows `wpa_supplicant:x:990:` with no members. The hardened unit runs `User=wpa_supplicant`/`Group=wpa_supplicant`, and NM runs as root. If the P2P peer signal path depends on group-based D-Bus authorization (rather than the `wpa_supplicant` group own/send rules in `dbus-wpa_supplicant.conf`), an empty group could matter here. Worth checking whether the policy actually grants what NM needs for the *P2P-specific* signals, given that BSS updates (per the OP) do arrive but P2P peers don't.

2. **`UMask = "0077"` + `RootDirectory = "/run/wpa_supplicant"` + `BindPaths` with `/run/dbus` (only when `dbusControlled`).** The P2P flow is the one that most exercises the control/D-Bus interplay. I can't pin the exact directive from the outside, but the combination of `UMask=0077`, `PrivateTmp`, `ProtectSystem=strict` and the `RootDirectory`/`BindPaths` layout are the hardening bits I'd suspect first for a P2P-specific (vs. BSS-specific) breakage.

**Workaround I used (no toggle needed)**
Since NM never publishes the peers, I bypassed it entirely: read the peer objects straight off wpa_supplicant's D-Bus (`/fi/w1/wpa_supplicant1/Interfaces/0/Peers/*`, via `DeviceName`/`Manufacturer`/`ModelName`/`config_method`/`groupcapability`). That got a Miracast sink discovered and connected. So the underlying wpa discovery is fine — it's specifically the NM P2P peer relay that's broken under hardening.

Happy to run any specific tests (e.g. bisecting individual hardening directives, or capturing NM at `TRACE` + `wpa_supplicant` debug) if a maintainer wants more data — just say what's useful.
