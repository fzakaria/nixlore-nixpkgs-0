From: "sobornostea" <sobornostea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nvidia: gsp firmware is not properly disabled
Date: Wed, 26 Nov 2025 17:01:35 +0000
Message-ID: <465310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465310
X-GitHub-Login: sobornostea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Hello,

I am currently trying to disable GSP firmware on my Nvidia Turing card. I would expect the `gsp.enable = false;` option to set the kernel module parameter as such `NVreg_EnableGpuFirmware=0` (see Nvidia documentation : https://download.nvidia.com/XFree86/Linux-x86_64/510.39.01/README/gsp.html)

Unfortunately this does not seem to be the case ? It seems like it simply does not load the nvidia firmware in the firmware files

https://github.com/NixOS/nixpkgs/blob/1c8ba8d3f7634acac4a2094eef7c32ad9106532c/nixos/modules/hardware/video/nvidia.nix#L642

You can check whether the kernel module is set by running `modprobe -c | grep "NVreg_EnableGpuFirmware"`

### Steps to reproduce

Make sure that you are not using the open source nvidia driver (GSP cannot be disabled there) (`hardware.nvidia.open = false`)

Set `hardware.nvidia.gsp.enable = false;`

Rebuild your system

### Expected behaviour

I would expect `NVreg_EnableGpuFirmware=0`, which can be checked with `modprobe -c | grep "NVreg_EnableGpuFirmware"`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/qkph2sflcz4i39krcsk6zjk16jr9w3s4-source'
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/k5z8rkvj1fn1nrf05l5a86aflc5s1p6m-stdenv-linux
copying path '/nix/store/k5z8rkvj1fn1nrf05l5a86aflc5s1p6m-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 25.11 (Xantusia), 25.11.20251120.117cc7f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/sobornost/.config/nix/nix.conf:/nix/store/ibmaizy96v2gl9fqc2hmdafin7xhx64y-kglobalacceld-6.5.3/etc/xdg/nix/nix.conf:/nix/store/ibmaizy96v2gl9fqc2hmdafin7xhx64y-kglobalacceld-6.5.3/etc/xdg/nix/nix.conf:/home/sobornost/.config/kdedefaults/nix/nix.conf:/nix/store/xkviv7b6jjk3lx83xbixcvfqnf3ywbm2-plasma-workspace-6.5.3/etc/xdg/nix/nix.conf:/nix/store/ibmaizy96v2gl9fqc2hmdafin7xhx64y-kglobalacceld-6.5.3/etc/xdg/nix/nix.conf:/nix/store/36y5iwi59cif5y984xmhniggm8kiq0g6-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/sobornost/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/sobornost/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/sobornost/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/sobornost/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/i6lm069c9din9v4ry6szspx5zrn0qzhv-lix-2.93.3/share`
 - nixpkgs: `/nix/store/qkph2sflcz4i39krcsk6zjk16jr9w3s4-source`


### Notify maintainers

I can't seem to find the maintainer, so I will tag @Kiskae assuming they are maintainers given what git blame says. Sorry for the inconvenience if not.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/465310
