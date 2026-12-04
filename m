From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 26.11 Upgrade destroyed my system (GRUB error: symbol grub_memcpy not found)
Date: Fri, 04 Dec 2026 20:06:27 +0000
Message-ID: <597629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597629
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

My system does not boot anymore after upgrade and i can't roll back.

### Steps to reproduce

1. nixos-rebuild switch

### Expected behaviour

Usable system after upgrade
Still being able to roll back in case of issues with upgrades

### Screenshots

https://github.com/user-attachments/assets/f5e41b9d-c7d4-472c-abd1-763f9ccf4afa

### Relevant log output
```console
Dez 04 20:52:59 gaming switch-to-configuration[103662]: the following new units were started: NetworkManager-dispatcher.service
Dez 04 20:52:59 gaming switch-to-configuration[103662]: warning: the following units failed: display-manager.service
Dez 04 20:52:59 gaming switch-to-configuration[104018]: ● display-manager.service - Display Manager
Dez 04 20:52:59 gaming switch-to-configuration[104018]:      Loaded: loaded (/etc/systemd/system/display-manager.service; linked; preset: ignored)
Dez 04 20:52:59 gaming switch-to-configuration[104018]:      Active: activating (auto-restart) (Result: exit-code) since Fri 2026-12-04 20:52:59 CET; 208ms ago
Dez 04 20:52:59 gaming switch-to-configuration[104018]:  Invocation: e39c079e378e45c196215f7cd4dd9764
Dez 04 20:52:59 gaming switch-to-configuration[104018]:     Process: 103837 ExecStartPre=/nix/store/a27fsgxp26fz0fn3ihzqrasr8grpmqj8-unit-script-display-manager-pre-start/bin/display-manager-pre-start (code=exited, status=0/SUCCESS)
Dez 04 20:52:59 gaming switch-to-configuration[104018]:     Process: 103935 ExecStart=/nix/store/sx8kbkdr17kirvnx4nkcjzdv2swzs6mm-unit-script-display-manager-start/bin/display-manager-start (code=exited, status=1/FAILURE)
Dez 04 20:52:59 gaming switch-to-configuration[104018]:    Main PID: 103935 (code=exited, status=1/FAILURE)
Dez 04 20:52:59 gaming switch-to-configuration[104018]:          IP: 0B in, 0B out
Dez 04 20:52:59 gaming switch-to-configuration[104018]:          IO: 0B read, 0B written
Dez 04 20:52:59 gaming switch-to-configuration[104018]:    Mem peak: 16.8M
Dez 04 20:52:59 gaming switch-to-configuration[104018]:         CPU: 143ms
Dez 04 20:52:59 gaming nixos[103662]: switching to system configuration /nix/store/k1q663wfh16h8x2aan13p7nzwqz5q23i-nixos-system-gaming-26.11.937.dd3cfcafd316 failed (status 4)
Dez 04 20:52:59 gaming systemd[1]: display-manager.service: Scheduled restart job, restart counter is at 1.
Dez 04 20:52:59 gaming systemd[1]: nixos-rebuild-switch-to-configuration.service: Main process exited, code=exited, status=4/NOPERMISSION
Dez 04 20:52:59 gaming systemd[1]: nixos-rebuild-switch-to-configuration.service: Failed with result 'exit-code'.
```
Full log:

[log.zip](https://github.com/user-attachments/files/35891802/log.zip)

### Additional context

I used Pantheon desktop, which was killed by nixos-rebuild (https://github.com/NixOS/nixpkgs/issues/556736, https://github.com/NixOS/nixpkgs/issues/588708), so it was also killed while updating grub. This is fundamentally broken. Then did i run it 2 times in TTY, but it was also not successful. The Display Manager service failed always. I hoped it would work after reboot.

nixos-rebuild did not reinstall grub when running again.

The issue seems to be GRUB specific. EFI update was described to be less likely to fail.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.66, NixOS, 26.11 (Zokor), 26.11.937.dd3cfcafd316`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"agenix, home-manager-26.11.tar.gz, nixos-26.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/13yr0nvhaqg4ary9wc90xd2vkdn7ms7y-nixos-26.11/nixos`

### Notify maintainers

@thiagokokada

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
GitHub: https://github.com/NixOS/nixpkgs/issues/597629
