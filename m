From: "blurrq" <blurrq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/hardware.openrazer: device working not correct
Date: Sun, 07 Jun 2026 16:22:13 +0000
Message-ID: <529188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529188
X-GitHub-Login: blurrq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

after switching from 25.11 to 26.05 my razer mouse working not correctly.
Razer Basilisk V3 PRO 35k connected via Razer Mouse Dock PRO (2.4 connection)

after update linux doesn't see left/right tilt of middle button and hypershift button
(check with wev, its not see it at all)

when i connect by bluetooth/wire it see this buttons (binded on them alt)

on 25.11 its see all buttons
```
{
  environment.systemPackages = with pkgs; [ /*polychromatic razergenie */ openrazer-daemon razer-cli input-remapper ];

  hardware.openrazer = {
    enable = true;
    users = [ <user> ];
    devicesOffOnScreensaver = false;
    syncEffectsEnabled = true;
    keyStatistics = false;
    batteryNotifier = {
      enable = true;
      percentage = 15;
      frequency = 1200;
    };
  };
#  boot.kernelModules = [ "hid-razer" "openrazer" ];
}

  services.udev.extraRules = ''
    # Razer WebHID/WebUSB
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="1532", MODE="0660", GROUP="users", TAG+="uaccess"
    SUBSYSTEM=="usb", ATTRS{idVendor}=="1532", MODE="0660", GROUP="users", TAG+="uaccess"
  '';
```
### Steps to reproduce

connect mouse via dock and try to use described buttons

### Expected behaviour

see this buttons

### Screenshots

_No response_

### Relevant log output
```console
● openrazer-daemon.service - Daemon to manage razer devices in userspace
     Loaded: loaded (/etc/systemd/user/openrazer-daemon.service; enabled; preset: ignored)
     Active: active (running) since Sun 2026-06-07 18:53:51 EEST; 12min ago
 Invocation: 9d692d60344d4255865e5c1e0a499fd7
       Docs: man:openrazer-daemon(8)
   Main PID: 4023 (openrazer-daemo)
      Tasks: 4 (limit: 76159)
     Memory: 24.7M (peak: 26.7M)
        CPU: 130ms
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/openrazer-daemon.service
             └─4023 openrazer-daemon

Jun 07 18:53:51 nixosHome systemd[3032]: Starting Daemon to manage razer devices in userspace...
Jun 07 18:53:51 nixosHome openrazer-daemon[4023]: Starting daemon.
Jun 07 18:53:51 nixosHome systemd[3032]: Started Daemon to manage razer devices in userspace.
Jun 07 18:53:51 nixosHome openrazer-daemon[4023]: 2026-06-07 18:53:51 | razer                          | INFO     | Initialising Daemon (v3.12.3). Pid: 4023
Jun 07 18:53:51 nixosHome openrazer-daemon[4023]: 2026-06-07 18:53:51 | razer.screensaver              | INFO     | Initialising DBus Screensaver Monitor
Jun 07 18:53:51 nixosHome openrazer-daemon[4023]: 2026-06-07 18:53:51 | razer                          | INFO     | Found device.0: 0003:1532:00A4.0009
Jun 07 18:53:51 nixosHome openrazer-daemon[4023]: 2026-06-07 18:53:51 | razer.device0                  | INFO     | Initialising device.0 RazerMouseDockPro
Jun 07 18:53:51 nixosHome openrazer-daemon[4023]: 2026-06-07 18:53:51 | razer                          | INFO     | Found device.1: 0003:1532:0F20.0004
Jun 07 18:53:51 nixosHome openrazer-daemon[4023]: 2026-06-07 18:53:51 | razer.device1                  | INFO     | Initialising device.1 RazerBaseStationV2Chroma
Jun 07 18:53:51 nixosHome openrazer-daemon[4023]: 2026-06-07 18:53:51 | razer                          | INFO     | Serving DBus
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.05 (Yarara), 26.05.20260603.6b31628`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/snzg7swkp0vsd2qch9izsbmxnyb13ca0-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/529188
