From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/programs.kdeconnect: bluetooth configuration incomplete
Date: Mon, 12 Jan 2026 22:01:06 +0000
Message-ID: <479507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479507
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

kdeconnect requires an additional dbus configuration in order for Bluetooth support to be functional. Otherwise it will complain about `"qt.bluetooth.bluez: Missing CAP_NET_ADMIN permission. [...]`

I've found someone in the [QT forum suggesting a dbus config adding missing permissions](https://forum.qt.io/topic/114503/missing-cap_net_admin-permission).

Adding this resolves the problem for me.
```
  services.dbus.packages = lib.mkIf config.programs.kdeconnect.enable [
    (pkgs.writeTextFile {
      name = "kdeconnect-bluetooth.conf";
      destination = "/share/dbus-1/system.d/kdeconnect-bluetooth.conf";
      text = ''
        <?xml version="1.0" encoding="UTF-8"?>
        <!DOCTYPE busconfig PUBLIC "-//freedesktop//DTD D-BUS Bus Configuration 1.0//EN" "http://www.freedesktop.org/standards/dbus/1.0/busconfig.dtd">
        <policy group="users">
          <allow own="org.bluez"/>
          <allow send_destination="org.bluez"/>
          <allow send_interface="org.bluez.Agent1"/>
          <allow send_interface="org.bluez.MediaEndpoint1"/>
          <allow send_interface="org.bluez.MediaPlayer1"/>
          <allow send_interface="org.bluez.Profile1"/>
          <allow send_interface="org.bluez.GattCharacteristic1"/>
          <allow send_interface="org.bluez.GattDescriptor1"/>
          <allow send_interface="org.bluez.LEAdvertisement1"/>
          <allow send_interface="org.freedesktop.DBus.ObjectManager"/>
          <allow send_interface="org.freedesktop.DBus.Properties"/>
        </policy>
      '';
    })
  ];
```
### Steps to reproduce

activate `programs.kdeconnect.enable = true;`

### Expected behaviour

bluetooth working

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.4, NixOS, 26.05 (Yarara), 26.05.20260111.ffbc9f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/ln4j1iqnnzs2ynx2cr88bdh65fmds2aq-source`

### Notify maintainers

No active maintainers, maybe @K900 as you've been touching the associated package perhaps?

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479507
