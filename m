From: "timholl" <timholl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/lxd: fails to start VMs
Date: Fri, 05 Sep 2025 10:16:03 +0000
Message-ID: <440382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440382
X-GitHub-Login: timholl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When I try to start a VM (via the web UI), it fails with a message stating that the `-runas` argument is unknown to QEMU (see screenshot below).

### Steps to reproduce

- create a VM (succeeds), then
- click on the start button (fails)

### Expected behaviour

The VM starts normally (just as in 24.05)

### Screenshots

https://github.com/user-attachments/assets/20841314-d7ba-4024-82c5-c1502ee1d5f1

### Relevant log output
```console

```
### Additional context

The QEMU `-runas` Argument was [deprecated in 9.1](https://gitlab.com/qemu-project/qemu/-/commit/95e0fb0afac678b13a70b476b4ad564569d6df8c) and [removed in version 10.0](https://www.qemu.org/docs/master/about/removed-features.html#runas-removed-in-10-0) in favor of `-run-with`.
LXD already [fixed this](https://github.com/canonical/lxd/issues/15771) (by selecting the argument depending on the QEMU version) in version LXD 6.5, but this fix did not reach LTS yet.

Since the QEMU in nixpkgs unstable is currently at 10.0.3, it is too new for the current LXD LTS (5.21.2) in nixpkgs unstable.

*For 25.05*:

I also tested nixpkgs 25.05, where QEMU is at 9.2.4 and therefore should still contain the deprecated option, but this gives me an entirely different error message

> Failed setting up device via monitor: Failed adding block device for disk device "root": Failed adding block device: Failed to find file descriptor with matching flags=0x4002

This is apparently [an upstream bug](https://discuss.linuxcontainers.org/t/incus-6-5-incus-vm-not-starting-in-cluster/21538) for QEMU >= 9.1, which was [fixed](https://github.com/lxc/incus/pull/1196).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.44, NixOS, 25.11 (Xantusia), 25.11.20250902.d0fc308`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/8vfhnwmmzqqzy97q9c5m4bzyaqqf63zy-source`

### Notify maintainers

@adamcstephens @arianvp (from git history, since `lxd` module does not declare maintainers).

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
GitHub: https://github.com/NixOS/nixpkgs/issues/440382
