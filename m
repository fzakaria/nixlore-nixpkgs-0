From: "gfriloux" <gfriloux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: make-single-disk-zfs-image.nix: Unable to build image - Kernel module 9p missing
Date: Fri, 24 Oct 2025 07:09:46 +0000
Message-ID: <455144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455144
X-GitHub-Login: gfriloux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Trying to use this file to build a `qcow2` image with `zfs` fails.
I am able to use `make-disk-image.nix` for `ext4`, making me believe something is wrong with `make-single-disk-zfs-image.nix`, but i may be wrong!
Build will complain saying the `9p` kernel module is missing.  

I indeed find reference to this module inside `make-single-disk-zfs-image.nix`.

I have to admit that : 
1. I did not know about what is `9p` before running into this issue.
2. I am still discovering `nix`.
3. I am uncertain about a ton of things.

### Steps to reproduce

I have the following `qcow.nix` file:
```
{ config, lib, pkgs, modulesPath, ... }:
{
  imports = [
    "${toString modulesPath}/virtualisation/qemu-vm.nix"
  ];

  fileSystems."/" = {
    device = "rpool/root/nixos";
    #autoResize = true;
    fsType = "zfs";
    neededForBoot = true;
  };

  boot.loader.grub.devices = ["/dev/vda"];

  networking.hostId = "3ff2b539";


  system.build.qcow2 = pkgs.callPackage (pkgs.path + "/nixos/lib/make-single-disk-zfs-image.nix") {      
    inherit pkgs lib config; # We inherit the config.
    format = "qcow2";
  };
}
```
This file is probably wrong in many ways, i am still discovering `nix`.

### Expected behaviour

If a kernel module is referenced inside this nix file, then this code should make sure it is actually installed.

### Screenshots

_No response_

### Relevant log output

```console
nix build .#nixosConfigurations.build-qcow2.config.system.build.qcow2
error: builder for '/nix/store/d4sb5pvfywb5h4r3hxh97v32wzaxrbik-kernel-modules-shrunk.drv' failed with exit code 1;
       last 3 log lines:
       > kernel version is 6.12.54
       > root module: 9p
       > modprobe: FATAL: Module 9p not found in directory /nix/store/3ifa92br0639fvq0kbjpsx046ahq08nj-kernel-modules/lib/modules/6.12.54
       For full logs, run:
         nix-store -l /nix/store/d4sb5pvfywb5h4r3hxh97v32wzaxrbik-kernel-modules-shrunk.drv
error: 1 dependencies of derivation '/nix/store/5h8w893xv9vkphyfhyhvm49faf4j9v2z-vm-run-stage1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vwj1gkq6i4y4x7p43c7ldq0v1qj8gzz4-initrd.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nn26m6aghgv798ki5y6nn076gm3jj4rn-vm-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yvmigviidsi29bgmnaqgvcmzz1nra2dr-nixos-disk-image.drv' failed to build
error: Recipe `build` failed on line 2 with exit code 1
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.6-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"catppuccin, nix-cli, nixpkgs"`
 - nixpkgs: `/nix/store/4wqfgriv9p2f62d6sqwx9wd2rb46mvn7-nixpkgs/nixpkgs`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/455144
