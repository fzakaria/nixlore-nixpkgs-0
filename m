From: "kanazawahere" <kanazawahere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager cannot manage WiFi devices when networking.wireless.enable = false (missing wpa_supplicant D-Bus activation)
Date: Sun, 27 Sep 2026 00:12:46 +0000
Message-ID: <567290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567290
X-GitHub-Login: kanazawahere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using `services.networkmanager.enable = true` together with `networking.wireless.enable =
lib.mkForce false;` (the commonly recommended way to avoid the standalone `wpa_supplicant@<iface>`
service fighting NetworkManager's own internal wpa_supplicant management — see e.g.
https://discourse.nixos.org/ various threads on "NetworkManager wifi unavailable"), WiFi devices
are permanently stuck in the `unavailable` state in `nmcli device`, even though:

- `rfkill list` shows neither soft nor hard block
- `nmcli radio` shows `WIFI-HW enabled`, `WIFI enabled`
- the kernel driver (e.g. `iwlwifi`) loads firmware successfully and the interface is renamed from
  `wlan0` to its predictable name normally
- `systemctl restart NetworkManager` does not help

`journalctl -u NetworkManager` repeats indefinitely:
```
Couldn't initialize supplicant interface: Failed to D-Bus activate wpa_supplicant service
```
### Root cause (found by tracing, not guessing)

`networking.wireless.enable = false` disables not just the standalone `wpa_supplicant@<iface>`
systemd unit, but ALSO removes `pkgs.wpa_supplicant` from `environment.systemPackages` AND from
`services.dbus.packages` implicitly — since those are only added when the option is `true`. This
happens even though `services.networkmanager` module fully expects `wpa_supplicant` to be present
and D-Bus-activatable at all times (NetworkManager's default WiFi backend requires talking to
`wpa_supplicant` over D-Bus, `iwd` backend notwithstanding).

Simply adding `pkgs.wpa_supplicant` to `environment.systemPackages` is NOT enough (binary present
but no D-Bus registration). Adding `services.dbus.packages = [ pkgs.wpa_supplicant ]` is also NOT
enough by itself — the D-Bus service file
(`share/dbus-1/system-services/fi.w1.wpa_supplicant1.service`) declares
`SystemdService=wpa_supplicant.service`, but if `networking.wireless.enable = false`, no systemd
unit by that name exists at all (`systemctl cat wpa_supplicant.service` → "No files found"), so
dbus-broker/dbus-daemon can never actually start it on demand.

The full, minimal fix requires THREE separate pieces bolted on manually:
```nix
networking.wireless.enable = lib.mkForce false;
environment.systemPackages = [ pkgs.wpa_supplicant ];
services.dbus.packages = [ pkgs.wpa_supplicant ];
systemd.services.wpa_supplicant = {
  description = "WPA Supplicant daemon (D-Bus activated only)";
  serviceConfig.ExecStart = "${pkgs.wpa_supplicant}/sbin/wpa_supplicant -u -s";
  serviceConfig.Restart = "on-failure";
  # deliberately no wantedBy — dbus-broker starts it on demand via SystemdService=
};
```
### Proposed fix

The `services.networkmanager` NixOS module (`nixos/modules/services/networking/networkmanager.nix`)
should unconditionally ensure `pkgs.wpa_supplicant` is registered in `services.dbus.packages` AND
that a D-Bus-activatable `systemd.services.wpa_supplicant` unit (the `-u -s`, no-`wantedBy` variant
above) exists whenever NetworkManager's wifi backend is `wpa_supplicant` (the default) —
INDEPENDENTLY of `networking.wireless.enable`, since that option's only real job is to control the
STANDALONE always-on per-interface wpa_supplicant service, not whether NetworkManager itself can
function.

### Environment

- nixpkgs unstable (`nixos-26.11pre` at time of writing)
- Confirmed reproducible on a fresh `nixos-install` (not just `nixos-rebuild switch`), i.e. this is
  not a stale-state artifact — a completely clean disk + fresh `configuration.nix` hits it every
  time `networking.wireless.enable` is set to `false`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/567290
