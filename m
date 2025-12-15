From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/containers: interface names have to be escaped in unit names (leads to timeouts)
Date: Mon, 15 Dec 2025 12:03:54 +0000
Message-ID: <471011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471011
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When moving interfaces into a container using `containers.<name>.interfaces`, the module sets up After= and Wants= dependencies on the network interface unit. If the unit name contains characters that have to be escaped in systemd unit names, such as hyphens, the generated dependencies are referring to not existing unit paths. This leads the container startup to hang for a minute (depending on configured timeouts). Example systemd logs for a device named `wg-test` (note how systemd derives the incorrect device path `/sys/subsystem/net/devices/wg/test`):
```
systemd[1]: sys-subsystem-net-devices-wg-air.device: Job sys-subsystem-net-devices-wg-test.device/start timed out.
systemd[1]: Timed out waiting for device /sys/subsystem/net/devices/wg/test.
systemd[1]: sys-subsystem-net-devices-wg-air.device: Job sys-subsystem-net-devices-wg-test.device/start failed with result 'timeout'.
```
The dependencies are set up here: https://github.com/NixOS/nixpkgs/blob/c8cfcd6ccd422e41cc631a0b73ed4d5a925c393d/nixos/modules/virtualisation/nixos-containers.nix#L1055-L1056

### Steps to reproduce

1. Set up a network device with a name containing a character that has to be escaped in systemd unit names, such as a hyphen.
2. Set up a NixOS container that uses the interface using the `containers.<name>.interfaces` option.
3. Observe timeout upon starting the container.

### Expected behaviour

The dependencies should be set up correctly. A timeout should not occur.

### Screenshots

_No response_

### Relevant log output
```console
systemd[1]: sys-subsystem-net-devices-wg-air.device: Job sys-subsystem-net-devices-wg-test.device/start timed out.
systemd[1]: Timed out waiting for device /sys/subsystem/net/devices/wg/test.
systemd[1]: sys-subsystem-net-devices-wg-air.device: Job sys-subsystem-net-devices-wg-test.device/start failed with result 'timeout'.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.118, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: <redacted>
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/azv639a070gjjjr2h0bld6kf30xxr65y-lix-2.94.0/share`
 - nixpkgs: <redacted>

### Notify maintainers

No maintainers are specified for this module, at least to my knowledge.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/471011
