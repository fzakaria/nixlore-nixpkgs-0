From: "j0nnyIO" <j0nnyIO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: udev rule restarts wpa_supplicant when a Wi-Fi Direct (P2P) group interface is created, breaking all P2P connections (Miracast)
Date: Wed, 09 Dec 2026 10:54:51 +0000
Message-ID: <599681.c7548680317@nixpkgs.nixlore.dev>
In-Reply-To: <599681@nixpkgs.nixlore.dev>
References: <599681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599681#issuecomment-7548680317
X-GitHub-Login: j0nnyIO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm this on a second machine with the same versions (NetworkManager 1.58.1, wpa_supplicant 2.12, nixpkgs unstable), different hardware (MediaTek MT7921e), and the same NM-backend + wpa-supplicant setup — so it's not card-specific.

**Symptoms I hit**
- First Miracast attempt: the group interface formed (`p2p-wlp8s0-0`, P2P-GO) but the restart dance tore the session down mid-connection.
- Subsequent attempts: timed out with "no new data interface" because a stale `p2p-wlp8s0-N` lingered and the restart on `remove` never cleaned it up — the only P2P-GO slot stayed occupied, blocking all retries.
- Journal shows exactly the `Stopping WPA Supplicant instance... / Started WPA Supplicant instance...` pattern you captured, timed with `udevadm monitor` showing `ACTION=add DEVTYPE=wlan INTERFACE=p2p-...`.

**Workaround I used (and verified)**
Setting `networking.wireless.interfaces = [ "wlp8s0" ];` makes `cfg.interfaces != []`, so the `optionalString` in `wpa_supplicant.nix` skips the udev rule entirely. After that:
- the rule is gone from `/etc/udev/rules.d` (checked),
- the service becomes the per-instance `wpa_supplicant-wlp8s0.service`,
- the P2P group forms cleanly and EAPOL completes (I then got a full Miracast session to a Hisense VIDAA TV).

Caveat: this switches from auto-detection to a declared interface list, which is awkward for NM-centric setups where you don't want to enumerate interfaces — which is exactly why your suggested fix is the right one.

**Endorsing the `KERNEL!="p2p-*"` fix**
It's the minimal correct change: keep auto-detection for real wlan devices, never restart for wpa-created netdevs. Note it also covers the `p2p-dev-*` interface (both P2P netdevs start with `p2p-`), so neither the group interface nor the P2P device triggers a restart. Since `services.udev.extraRules` is module-global, an alternative/complement would be to skip installing the rule whenever NetworkManager is enabled (NM's internal wpa backend manages its own lifecycle and creating a *declarative* `wpa_supplicant.service` alongside it is arguably wrong anyway).

Happy to test a patch if anyone wants one validated on real hardware before merging.
