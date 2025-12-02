From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/system/boot/systemd/initrd.nix: setting `boot.kernel.enable = false;` breaks evaluation of `boot.initrd.systemd`
Date: Tue, 02 Dec 2025 09:41:25 +0000
Message-ID: <467069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467069
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When setting `boot.kernel.enable = false;`, [this line from `nixos/modules/system/boot/systemd/initrd.nix`](https://github.com/NixOS/nixpkgs/blob/951e2b42384ca9afe6b27e116625c5e5ae77b86d/nixos/modules/system/boot/systemd/initrd.nix#L533) is causing an `error: attribute 'kernel' missing`.

The culprit is that the kernel attribute is only ever set in [`nixos/modules/system/boot/kernel.nix`](https://github.com/NixOS/nixpkgs/blob/951e2b42384ca9afe6b27e116625c5e5ae77b86d/nixos/modules/system/boot/kernel.nix#L387-L388) if `boot.kernel.enable = true`.

I think the desired behavior would be just not to include anything kernel specific in the initrd (e.g. no modules) if the kernel is not enabled.

### Steps to reproduce

Put this in a `default.nix` and run `nix-build`

```nix
let
  nixpkgs = builtins.getFlake "github:nixos/nixpkgs/nixos-25.11";
  config = nixpkgs.lib.nixosSystem {
    modules = [
      (
        { modulesPath, ... }:
        {
          imports = [ (modulesPath + "/installer/netboot/netboot-minimal.nix") ];
          nixpkgs.hostPlatform = "x86_64-linux";
          boot.kernel.enable = false;
          boot.initrd.systemd.enable = true; # disabling this yield a different, but maybe better error
        }
      )
    ];
  };
in
config.config.system.build.netbootRamdisk
```


### Expected behaviour

Evalution suceeds, not traces of kernel specific stuff in the initrd

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I discovered this while upgrading from 25.05 to 25.11 in a embedded config trying to do something akin yocto (as in embedded Linux), but using NixOS.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.05 (Warbler), 25.05.20251113.3acb677`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: aarch64-linux, armv7l-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/wucke13/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/wucke13/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/wucke13/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/wucke13/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ayb0kxl9hkzrpb8pr9rqh8z6365l7x5i-lix-2.91.3/share`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

### Notify maintainers

@nikstur 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/467069
