From: "rhasselbaum" <rhasselbaum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spice-vdagent: Fails to start on QEMU/KVM guest (GNOME)
Date: Sat, 17 Jan 2026 16:16:17 +0000
Message-ID: <481078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481078
X-GitHub-Login: rhasselbaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

After a recent upgrade, `spice-vdagent.service` fails to start on NixOS Unstable running in a QEMU/KVM guest. This causes automatic GNOME desktop resize in virt-manager to fail. If I revert to the previous derivation, it works again.

Error message in the service log:
```
-- Boot dda854e151cc46f0bccab8a0fcbc0cb4 --
Jan 17 10:33:45 nixos systemd[1]: Starting spice-vdagent daemon...
Jan 17 10:33:45 nixos systemd[1]: Started spice-vdagent daemon.
Jan 17 10:33:45 nixos spice-vdagentd[811]: Error getting active session: No data available
Jan 17 10:33:45 nixos spice-vdagentd[811]: Error getting active session: No data available
```

If I restart the service during the session, it starts without error, but auto desktop resize still does not work.

### Steps to reproduce

In a QEMU/KVM (libvirt) guest VM, set:

```
services.qemuGuest.enable = true;
services.spice-vdagentd.enable = true;
```

Reboot the system into GNOME. Observe the desktop does not resize to fill the virt-manager window.

### Expected behaviour

Desktop should resize with the window

### Screenshots

_No response_

### Relevant log output

```console
-- Boot dda854e151cc46f0bccab8a0fcbc0cb4 --
Jan 17 10:33:45 nixos systemd[1]: Starting spice-vdagent daemon...
Jan 17 10:33:45 nixos systemd[1]: Started spice-vdagent daemon.
Jan 17 10:33:45 nixos spice-vdagentd[811]: Error getting active session: No data available
Jan 17 10:33:45 nixos spice-vdagentd[811]: Error getting active session: No data available
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.65, NixOS, 26.05 (Yarara), 26.05.20260116.e4bae1b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"home-manager, nixos-24.05"`
 - nixpkgs: `/nix/store/kfcxqcxb9hcq6x33sg4cmwakbb1ifwg9-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/481078
