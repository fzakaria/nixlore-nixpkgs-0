From: "Gabgobie" <Gabgobie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.qemuGuest: Service doesn't start on x86-64 Proxmox VM
Date: Sun, 02 Nov 2025 01:47:50 +0000
Message-ID: <457687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457687
X-GitHub-Login: Gabgobie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When enabling the [QEMU Guest Agent](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/nixos/modules/virtualisation/qemu-guest-agent.nix) using `services.qemuGuest.enable = true;`, the service will be defined and findable using `systemctl status qemu-guest-agent` but is not started.

search.nixos.org: https://search.nixos.org/options?channel=25.05&show=services.qemuGuest.enable&query=services.qemuGuest

### Steps to reproduce

1. Install a new [nixos-25.05/latest-nixos-minimal-x86_64-linux VM](https://channels.nixos.org/nixos-25.05/latest-nixos-minimal-x86_64-linux.iso) (4 Cores/4GB RAM in my case)
1. Declare `services.qemuGuest.enable = true;`
1. Rebuild: `nixos-rebuild switch --upgrade`
1. Optional: reboot
1. Run `systemctl status qemu-guest-agent`

The service is not started and marked as dead.

Fix(?): run `systemctl start qemu-guest-agent`. This seems to persist across reboots but breaks the declarative nature of the system.

I am also worried that future `nixos-rebuild switch` invocations will undo this fix.

### Expected behaviour

I would expect the service to be started and active when declaring `enable = true`.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

The closest other issue I can find is #113909

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.55, NixOS, 25.05 (Warbler), 25.05.811874.daf6dc47aa4b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/lcqdswq8cizhq5mrxvynwvxv5nb52id5-nixos-25.05/nixos`

### Notify maintainers

The [service file](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/nixos/modules/virtualisation/qemu-guest-agent.nix) doesn't list maintainers so I'll tag @r-vdp as the last editor. I hope you don't mind/know who to @ instead.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/457687
