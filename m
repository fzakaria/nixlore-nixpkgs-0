From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: switch-to-configuration logs are swallowed when running inside nixos-upgrade.service
Date: Fri, 10 Apr 2026 13:52:35 +0000
Message-ID: <508623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508623
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I use the `system.autoUpgrade` setting to set up a `nixos-upgrade.service`. I've noticed that the logs only show output of `nixos-rebuild` itself, not the output of `switch-to-configuration` e.g. reloaded and restarted units

This is different behavior from when you call nixos-rebuild directly, in that case it does show the switch logs. 

### Steps to reproduce

`systemctl start nixos-upgrade.service ; journalctl -eu nixos-upgrade.service`

### Expected behaviour

I expect the `switch-to-configuration` logs to show up in `nixos-upgrade.service` logs

### Screenshots

_No response_

### Relevant log output

Just `journalctl -eu upgrade.service`:


```console
Apr 10 13:13:50 athena nixos-upgrade-start[3627390]: building '/nix/store/2r92n2zfwywjrahb1p8zhkypdj1rhzfd-nixos-system-athena-25.11.20260320.812b398.drv'...
Apr 10 13:13:57 athena nixos-upgrade-start[3627353]: Done. The new configuration is /nix/store/pb7vdddrcr46vidf607qjxx9ja2spm67-nixos-system-athena-25.11.20260320.812b398
Apr 10 13:13:57 athena systemd[1]: nixos-upgrade.service: Deactivated successfully.
Apr 10 13:13:57 athena systemd[1]: Finished NixOS Upgrade.
Apr 10 13:13:57 athena systemd[1]: nixos-upgrade.service: Consumed 33.823s CPU time, 1.1G memory peak, 2.7M read from disk, 10.7M written to disk, 113K incoming IP traffic, 26.5K outgoing IP traffic.
```

`journalctl -eu nixos-upgrade.service -u nixos-rebuild-switch-to-configuration`


```console
Apr 10 13:13:50 athena nixos-upgrade-start[3627390]: building '/nix/store/2r92n2zfwywjrahb1p8zhkypdj1rhzfd-nixos-system-athena-25.11.20260320.812b398.drv'...
Apr 10 13:13:51 athena systemd[1]: Starting [systemd-run] /nix/store/pb7vdddrcr46vidf607qjxx9ja2spm67-nixos-system-athena-25.11.20260320.812b398/bin/switch-to-configuration switch...
Apr 10 13:13:51 athena systemd[1]: Started [systemd-run] /nix/store/pb7vdddrcr46vidf607qjxx9ja2spm67-nixos-system-athena-25.11.20260320.812b398/bin/switch-to-configuration switch.
Apr 10 13:13:51 athena nixos-upgrade-start[3630241]: updating GRUB 2 menu...
Apr 10 13:13:55 athena nixos[3630238]: switching to system configuration /nix/store/pb7vdddrcr46vidf607qjxx9ja2spm67-nixos-system-athena-25.11.20260320.812b398
Apr 10 13:13:55 athena nixos-upgrade-start[3630238]: activating the configuration...
Apr 10 13:13:55 athena nixos-upgrade-start[3634255]: setting up /etc...
Apr 10 13:13:56 athena nixos-upgrade-start[3630238]: reloading user units for root...
Apr 10 13:13:56 athena nixos-upgrade-start[3630238]: restarting sysinit-reactivation.target
Apr 10 13:13:56 athena nixos-upgrade-start[3630238]: reloading the following units: dbus.service
Apr 10 13:13:56 athena nixos-upgrade-start[3630238]: restarting the following units: polkit.service
Apr 10 13:13:57 athena nixos[3630238]: finished switching to system configuration /nix/store/pb7vdddrcr46vidf607qjxx9ja2spm67-nixos-system-athena-25.11.20260320.812b398
Apr 10 13:13:57 athena systemd[1]: nixos-rebuild-switch-to-configuration.service: Deactivated successfully.
Apr 10 13:13:57 athena systemd[1]: nixos-rebuild-switch-to-configuration.service: Consumed 5.179s CPU time, 43.5M memory peak, 5K read from disk, 48K written to disk.
Apr 10 13:13:57 athena nixos-upgrade-start[3627353]: Done. The new configuration is /nix/store/pb7vdddrcr46vidf607qjxx9ja2spm67-nixos-system-athena-25.11.20260320.812b398
Apr 10 13:13:57 athena systemd[1]: nixos-upgrade.service: Deactivated successfully.
Apr 10 13:13:57 athena systemd[1]: Finished NixOS Upgrade.
Apr 10 13:13:57 athena systemd[1]: nixos-upgrade.service: Consumed 33.823s CPU time, 1.1G memory peak, 2.7M read from disk, 10.7M written to disk, 113K incoming IP traffic, 26.5K outgoing IP traffic.
```

### Additional context

I think the reason this happens is because `systemd-run` is used with `--pipe` which passes on the stdout/stderr of the calling process which in this case is a pipe to journald, which then assigns logs it receives the `nixos-rebuild-switch-to-configuration` service label.

If I run this command: `journalctl -eu nixos-upgrade.service -u nixos-rebuild-switch-to-configuration` I do get the expected output

Perhaps we could instead pass a pipe to the `switch-to-configuration` call and have `nixos-rebuild-ng` copy from the pipe to its own stdout/stderr so the logs end up in the right place.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.67, NixOS, 25.11 (Xantusia), 25.11.20260320.812b398`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.3`
 - nixpkgs: `/nix/store/8ggk1060asqg0dl17gbysd9zknlzhjca-source`

### Notify maintainers

@thiagokokada @raboof

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508623
