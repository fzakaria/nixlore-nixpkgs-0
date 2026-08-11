From: "MishowHD" <MishowHD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networkmanager/iwd: Wi-Fi with iwd backend not working after boot, requires manual restart of iwd+NetworkManager
Date: Tue, 11 Aug 2026 10:08:22 +0000
Message-ID: <551427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551427
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When using NetworkManager with `wifi.backend = "iwd"`, the Wi-Fi device is
not usable after a fresh boot. `nmcli device` shows the interface but no
connection is ever established (or the device shows as unavailable). The
only workaround is to manually restart both `iwd.service` and
`NetworkManager.service` after boot, at which point Wi-Fi starts working
immediately.

### Steps to reproduce

1. Configure:
```nix
   networking.networkmanager = {
     enable = true;
     wifi.backend = "iwd";
   };
   networking.wireless.iwd.settings = {
     Settings.AddressRandomization = "network";
   };
```
2. `nixos-rebuild switch` and reboot.
3. After boot, `nmcli device` shows the Wi-Fi device but it never connects
   / stays in a broken state.
4. `sudo systemctl stop iwd.service NetworkManager.service` and then starts again — Wi-Fi
   connects immediately after.

### Expected behaviour

Work ootb

### Screenshots

_No response_

### Relevant log output
```console
Aug 11 11:57:45 lap-01 iwd[1184]: Wiphy phy0 will only use the default interface
Aug 11 11:57:45 lap-01 iwd[1184]: No default interface for wiphy 0
Aug 11 11:57:45 lap-01 NetworkManager[1183]: <warn>  [1786442265.2127] device (/net/connman/iwd/0): error setting IPv4 forwarding to '0': No such file or directory
Aug 11 11:57:45 lap-01 iwd[1184]: udev interface=wlan0 ifindex=3
Aug 11 11:57:45 lap-01 iwd[1184]: udev interface=tailscale0 ifindex=4

--- after manual stop+start, it works ---

Aug 11 11:58:42 lap-01 iwd[3345]: Wiphy phy0 will only use the default interface
Aug 11 11:58:42 lap-01 iwd[3345]: event: state, old: disconnected, new: autoconnect_quick
Aug 11 11:58:44 lap-01 systemd[1]: Starting Network Manager...
Aug 11 11:58:45 lap-01 systemd[1]: Started Network Manager.
Aug 11 11:58:45 lap-01 NetworkManager[3390]: <warn>  [1786442325.1212] device (/net/connman/iwd/0): error setting IPv4 forwarding to '0': Resource temporarily unavailable
Aug 11 11:58:49 lap-01 iwd[3345]: event: connect-info, ssid: MyNetwork, bss: xx:xx:xx:xx:xx:xx, signal: -65, load: 0/255
Aug 11 11:58:49 lap-01 iwd[3345]: event: state, old: autoconnect_quick, new: connecting (auto)
Aug 11 11:58:49 lap-01 iwd[3345]: event: state, old: connecting (auto), new: connected
```
### Additional context

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.7, NixOS, 26.11 (Zokor), 26.11.20260809.279b4a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/xk2kl6xaj4dp0rdnk6p32nrwhkxmi7vp-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/551427
