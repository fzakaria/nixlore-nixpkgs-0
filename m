From: "dbrgn" <dbrgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/hostapd: BindsTo dependency not working with virtual AP devices created through iw
Date: Mon, 28 Jul 2025 22:34:31 +0000
Message-ID: <429207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429207
X-GitHub-Login: dbrgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I'm using the hostapd service:

```nix
services.hostapd = {
  enable = true;
  radios."wlan0" = { ... }; # 2.4 GHz
  radios."wlan1" = { ... }; # 5 GHz
};
```

To be able to use this, I need to create a virtual AP device. From what I researched online, this cannot be done through systemd-networkd, but needs to be set up using iw. I tried these two approaches:

```nix
networking.localCommands = ''
  ${pkgs.iw}/bin/iw dev wlan0 interface add wlan1 type __ap
'';
```

...and

```nix
services.udev.extraRules = ''
  # Create virtual AP
  ACTION=="add", SUBSYSTEM=="net", KERNEL=="wlan0", RUN+="${pkgs.iw}/bin/iw dev $name interface add wlan1 type __ap"
'';
```

In both cases this seems to work, when I reboot the OS, there is a new `wlan1` device.

However, the generated hostapd service file contains this line:

    BindsTo=sys-subsystem-net-devices-wlan1.device sys-subsystem-net-devices-wlan0.device

...and while `sys-subsystem-net-devices-wlan0.device` is up, the other unit is not:

```
[root@corerouter:/etc/nixos]# systemctl status sys-subsystem-net-devices-wlan1.device
○ sys-subsystem-net-devices-wlan1.device - /sys/subsystem/net/devices/wlan1
     Loaded: loaded
     Active: inactive (dead)

Jul 29 00:25:51 corerouter systemd[1]: sys-subsystem-net-devices-wlan1.device: Job sys-subsystem-net-devices-wlan1.device/start timed out.
Jul 29 00:25:51 corerouter systemd[1]: Timed out waiting for device /sys/subsystem/net/devices/wlan1.
Jul 29 00:25:51 corerouter systemd[1]: sys-subsystem-net-devices-wlan1.device: Job sys-subsystem-net-devices-wlan1.device/start failed with result 'timeout'.
```

How can I resolve this, and use hostapd in combination with a virtual AP (i.e. two SSIDs on different channels)?

This seems to be a deficiency of the hostapd module to me (but maybe I'm missing something).

### Steps to reproduce

Use hostapd with multiple SSIDs and multiple channels on a single physical device

### Expected behaviour

There should be a clean NixOS way to achieve this

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.05 (Warbler), 25.05.20250605.4792576`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/0sg4h9ihh33mpg0lsc8idsir4zb9p2xj-source`

### Notify maintainers

Tagging @oddlama 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/429207
