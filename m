From: "devotoare" <devotoare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ups: upsdrv.service takes 90s to stop with USB drivers (fixed upstream in NUT 2.8.6)
Date: Sun, 15 Nov 2026 18:20:52 +0000
Message-ID: <588690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588690
X-GitHub-Login: devotoare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Disclosure, per the automation/AI policy: investigated and drafted with the help of an LLM assistant (Claude); reviewed by me, logs are from my machine.

With `power.ups` and a USB driver, every stop of `upsdrv.service` hangs for the full 90s stop timeout until the driver is SIGKILLed. That delays every reboot, and would delay a low-battery shutdown too.

It is a known NUT bug: the driver forks after initialising libusb, and `libusb_exit()` then blocks in the child. Fixed upstream by https://github.com/networkupstools/nut/pull/3437, milestone 2.8.6, which is not released yet. nixpkgs has 2.8.5.

Filing this so there is something to track until 2.8.6 is packaged, and to share a workaround. A backport of that PR to the `nut` package would fix it sooner; I have not checked whether it applies cleanly to 2.8.5.

### Steps to reproduce

1. Enable `power.ups` with a `usbhid-ups` UPS.
2. `time sudo systemctl stop upsdrv` (or reboot).

### Expected behaviour

The unit stops within a few seconds.

### Screenshots

_No response_

### Relevant log output
```console
09:53:21 usbhid-ups[1670]: Signal 15: exiting
09:53:21 systemd[1]: Stopping Uninterruptible Power Supplies (Register all UPS)...
09:54:51 systemd[1]: upsdrv.service: State 'stop-sigterm' timed out. Killing.
09:54:51 systemd[1]: upsdrv.service: Failed with result 'timeout'.
```
### Additional context

Workaround: run the driver in the foreground so it never forks. With this the unit stops immediately.
```nix
systemd.services.upsdrv.serviceConfig = {
  Type = lib.mkForce "notify";
  RemainAfterExit = lib.mkForce false;
  ExecStart = lib.mkForce "${config.power.ups.package}/bin/upsdrvctl -u root -FF start <upsname>";
};
```
Seen with nut 2.8.4, libusb 1.0.30, systemd 262.

Disclosure, per the automation/AI policy: investigated and drafted with the help of an LLM assistant (Claude); reviewed by me, logs are from my machine.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.3, NixOS, 26.11 (Zokor), 26.11.20261107.f4a03c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/02h6ym8j8qvxpjps56n9gx4gxqpg26a0-source`

### Notify maintainers

@nbp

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
GitHub: https://github.com/NixOS/nixpkgs/issues/588690
