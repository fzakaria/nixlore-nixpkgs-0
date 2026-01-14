From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild switch fails with "no such user" errors when using nixos-init & userborn & mutable OverlayFS /etc
Date: Wed, 14 Jan 2026 11:54:58 +0000
Message-ID: <480020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480020
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

* **NixOS Version:** 26.05 (Pre-release/Unstable, 20260113.ccfbb9c)
* **Key Components:**
* `nikstur/userborn` (Immutable users)
* Mutable OverlayFS for `/etc`
* `nixos-init`

### Describe the bug

During `nixos-rebuild switch`, system services fail to start or reload because they are unable to resolve existing usernames.

Specifically, `linger-users.service` fails with exit code 1. The logs explicitly state `id: ‘<username>’: no such user` and `Failed to look up user <username>: No such process`.

This issue occurs even if `linger-users` is disabled; other components relying on user lookup exhibit similar behavior during the switch operation. Additionally, `rtkit-daemon.service` is observed to fail in the same transaction with "Resource temporarily unavailable".

Restarting the system will get stuck at the text `Graphic Interface`.
config: https://github.com/oluceps/nixos-config/commit/fc048c42e431a8893d42fc8cd6f6eb38007693b5 (nixosConfiguration:hastur)

### Steps to reproduce

1. Configure a system with `userborn` and mutable OverlayFS for `/etc` and `nixos-init`.
2. Define a regular user (e.g., `riro`).
3. Run `sudo nixos-rebuild switch`.
4. Observe the failure in the activation output.

### Expected behaviour

successfully rebuild

### Screenshots

_No response_

### Relevant log output
```console
debug: nixos_rebuild.process: calling run with args=['sudo', 'nix-env', '-p', PosixPath('/nix/var/nix/profiles/system'), '--set', PosixPath('/nix/store/2r0d5aln8mar69mlyab0r1cqiqf9s02n-nixos-system-hastur-26.05.20260113.ccfbb9c')], kwargs={}, extra_env=None
[sudo] Please touch the FIDO authenticator.
debug: nixos_rebuild.process: calling run with args=['test', '-d', '/run/systemd/system'], kwargs={}, extra_env=None
debug: nixos_rebuild.process: calling run with args=['sudo', 'systemd-run', '-E', 'LOCALE_ARCHIVE', '-E', 'NIXOS_INSTALL_BOOTLOADER', '-E', 'NIXOS_NO_CHECK', '--collect', '--no-ask-password', '--pipe', '--quiet', '--service-type=exec', '--unit=nixos-rebuild-switch-to-configuration', PosixPath('/nix/store/2r0d5aln8mar69mlyab0r1cqiqf9s02n-nixos-system-hastur-26.05.20260113.ccfbb9c/bin/switch-to-configuration'), 'switch'], kwargs={}, extra_env={'NIXOS_INSTALL_BOOTLOADER': '0'}
Installing Lanzaboote to "/efi"...
Collecting garbage...
Successfully installed Lanzaboote.
stopping the following units: dae.service, microvm-tap-interfaces@sept.service, microvm@sept.service, microvms.target, podman-ipex-llm-container.service, rtkit-daemon.service, sing-box.service, systemd-modules-load.service, systemd-tmpfiles-resetup.service, userborn.service, vaultix-activate.service
NOT restarting the following changed units: greetd.service
activating the configuration...
remounting /etc...
Moving mount
Mounting beneath top mount
Attaching mount /run/nixos-etc.vWGnl77mqb -> /etc
Moving single attached mount
reloading user units for riro...
restarting sysinit-reactivation.target
reloading the following units: dbus-broker.service, nftables.service
restarting the following units: nix-daemon.service, polkit.service
starting the following units: dae.service, podman-ipex-llm-container.service, rtkit-daemon.service, sing-box.service, systemd-modules-load.service, systemd-tmpfiles-resetup.service, userborn.service, vaultix-activate.service
the following new units were started: etc-group.mount, etc-passwd.mount, etc-shadow.mount, k3s.service, kubepods-besteffort.slice, kubepods-burstable.slice, kubepods.slice, run-keys.mount, run-nixos\x2detc\x2dmetadata.lfqhxLkIhq.mount, var-lib-containers-storage-overlay-f9063ae309d39d3b0b38d979b9de8660c7a9cb642aeda77e962fa8ded7a51de0-merged.mount, var-lib-containers-storage-overlay\x2dcontainers-016a3db37d9d12d0a620be05328ef23eb82cf657e9d5cf8df33a169d82c006a0-userdata-shm.mount
warning: the following units failed: linger-users.service, rtkit-daemon.service
× linger-users.service
     Loaded: loaded (/etc/systemd/system/linger-users.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Wed 2026-01-14 19:26:25 +08; 23s ago
 Invocation: 9ba423ff79d04d2f964a8ce029c1c89f
    Process: 17065 ExecStart=/nix/store/kjir01h99zn3ba9iq6glifzkfz981jxp-unit-script-linger-users-start/bin/linger-users-start (code=exited, status=1/FAILURE)
   Main PID: 17065 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 2.5M
        CPU: 11ms

Jan 14 19:26:25 hastur systemd[1]: Starting linger-users.service...
Jan 14 19:26:25 hastur linger-users-start[17076]: id: ‘riro’: no such user
Jan 14 19:26:25 hastur linger-users-start[17065]: Removing linger for missing user riro
Jan 14 19:26:25 hastur loginctl[17081]: Failed to look up user riro: No such process
Jan 14 19:26:25 hastur systemd[1]: linger-users.service: Main process exited, code=exited, status=1/FAILURE
Jan 14 19:26:25 hastur systemd[1]: linger-users.service: Failed with result 'exit-code'.
Jan 14 19:26:25 hastur systemd[1]: Failed to start linger-users.service.

× rtkit-daemon.service - RealtimeKit Scheduling Policy Service
     Loaded: loaded (/etc/systemd/system/rtkit-daemon.service; linked; preset: ignored)
    Drop-In: /nix/store/anv0kdngd55rwaa4ipr89khww1n26qvl-system-units/rtkit-daemon.service.d
             └─overrides.conf
     Active: failed (Result: exit-code) since Wed 2026-01-14 19:26:26 +08; 23s ago
   Duration: 526us
 Invocation: 43b70333949549be841516c72e098843
    Process: 17080 ExecStart=/nix/store/2a8rzrc27pm1aih7xb7ikap67xg4wcs3-rtkit-0.14/libexec/rtkit-daemon (code=exited, status=1/FAILURE)
   Main PID: 17080 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 96K read, 0B written
   Mem peak: 3.6M
        CPU: 93ms

Jan 14 19:26:25 hastur systemd[1]: Starting RealtimeKit Scheduling Policy Service...
Jan 14 19:26:26 hastur systemd[1]: Started RealtimeKit Scheduling Policy Service.
Jan 14 19:26:26 hastur rtkit-daemon[17080]: pthread_create failed: Resource temporarily unavailable
Jan 14 19:26:26 hastur rtkit-daemon[17080]: Demoting known real-time threads.
Jan 14 19:26:26 hastur rtkit-daemon[17080]: Demoted 0 threads.
Jan 14 19:26:26 hastur systemd[1]: rtkit-daemon.service: Main process exited, code=exited, status=1/FAILURE
Jan 14 19:26:26 hastur systemd[1]: rtkit-daemon.service: Failed with result 'exit-code'.
```
### Additional context

* The logs show `etc-passwd.mount`, `etc-group.mount`, and `userborn.service` starting/reloading in the same transaction window as the failing services.
* The `id` command failure implies the user database is momentarily inaccessible or empty during the execution of the service start script.

### System metadata

> nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20260101.d6f7394`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/lzfdha49ip9rgn0k01npcypiwj0rcmys-source`

### Notify maintainers

@nikstur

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
GitHub: https://github.com/NixOS/nixpkgs/issues/480020
