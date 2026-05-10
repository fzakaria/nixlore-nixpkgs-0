From: "itscrystalline" <itscrystalline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxKernel.packages.linux_7_0.nvidia_x11: Kernel drivers not present on latest (595.71.05)
Date: Sun, 10 May 2026 14:05:08 +0000
Message-ID: <518710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518710
X-GitHub-Login: itscrystalline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

On nixpkgs-unstable presumably post commit https://github.com/NixOS/nixpkgs/commit/6b3ad531894bdbff7e6116d65947e36276ab66d8 when the driver was upgraded to version `595.71.05`,
Nvidia driver kernel modules are no longer being bundled in the
`kernel-modules/lib/modules/7.0.3/misc/` directory. This essentially makes the GPU unusable. The previous version (`595.58.03`) still bundles the kernel module.

### Steps to reproduce

1. Switch to the kernel package `pkgs.linuxKernel.packages.linux_7_0` on unstable, post commit https://github.com/NixOS/nixpkgs/commit/6b3ad531894bdbff7e6116d65947e36276ab66d8. This will pull in kernel 7.0.3 at the time of writing.
2.  enable the nvidia driver., which will pull in version `595.71.05`
```
nix-repl> pkgs.linuxKernel.packages.linux_7_0.nvidia_x11
«derivation /nix/store/m913hvi9hczkmib9bv6fkxddn6w9yf8x-nvidia-x11-595.71.05.drv»
```
3. build the system derivation `nix build .#nixosConfigurations.<hostname>.config.system.build.toplevel`
4. in `result/kernel-modules`, there will be no `misc` directory. if there is, then it will be missing `nvidia*.ko` modules.
```shell
 $ ls -l result/kernel-modules/lib/modules/7.0.3/
lrwxrwxrwx    - root  1  1月  1970 kernel -> /nix/store/dimfyg1dhlgcr237mcm7za50c1f8chb3-linux-7.0.3-modules/lib/modules/7.0.3/kernel
.r--r--r-- 2.0M root  1  1月  1970 modules.alias
.r--r--r-- 2.0M root  1  1月  1970 modules.alias.bin
lrwxrwxrwx    - root  1  1月  1970 modules.builtin -> /nix/store/dimfyg1dhlgcr237mcm7za50c1f8chb3-linux-7.0.3-modules/lib/modules/7.0.3/modules.builtin
.r--r--r--  23k root  1  1月  1970 modules.builtin.alias.bin
.r--r--r-- 7.0k root  1  1月  1970 modules.builtin.bin
lrwxrwxrwx    - root  1  1月  1970 modules.builtin.modinfo -> /nix/store/dimfyg1dhlgcr237mcm7za50c1f8chb3-linux-7.0.3-modules/lib/modules/7.0.3/modules.builtin.modinfo
.r--r--r-- 1.1M root  1  1月  1970 modules.dep
.r--r--r-- 1.4M root  1  1月  1970 modules.dep.bin
.r--r--r--  498 root  1  1月  1970 modules.devname
lrwxrwxrwx    - root  1  1月  1970 modules.order -> /nix/store/dimfyg1dhlgcr237mcm7za50c1f8chb3-linux-7.0.3-modules/lib/modules/7.0.3/modules.order
.r--r--r-- 2.4k root  1  1月  1970 modules.softdep
.r--r--r-- 838k root  1  1月  1970 modules.symbols
.r--r--r-- 1.0M root  1  1月  1970 modules.symbols.bin
lrwxrwxrwx    - root  1  1月  1970 updates -> /nix/store/znp7b29jcc00mg3bpsj6h635biq25jk1-v4l2loopback-0.15.3/lib/modules/7.0.3/updates
```
### Expected behaviour

if you switch back to 25.11, the `misc` directory will appear and `nvidia*.ko`  will be as normal.
```shell
$  ls /run/booted-system/kernel-modules/lib/modules/7.0.3/misc/nvidia*
/run/booted-system/kernel-modules/lib/modules/7.0.3/misc/nvidia-drm.ko
/run/booted-system/kernel-modules/lib/modules/7.0.3/misc/nvidia-modeset.ko
/run/booted-system/kernel-modules/lib/modules/7.0.3/misc/nvidia-peermem.ko
/run/booted-system/kernel-modules/lib/modules/7.0.3/misc/nvidia-uvm.ko
/run/booted-system/kernel-modules/lib/modules/7.0.3/misc/nvidia.ko
```
### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

the previous version of the driver on unstable `595.58.03` bundles the drivers as normal. stable driver `580.142` is also normal.

on nixpkgs stable:
```shell
$ inxi -G
Graphics:
  Device-1: Intel CometLake-H GT2 [UHD Graphics] driver: i915 v: kernel
  Device-2: NVIDIA TU117M [GeForce GTX 1650 Mobile / Max-Q] driver: nvidia
    v: 580.142
  Device-3: Sonix USB2.0 HD UVC WebCam driver: uvcvideo type: USB
  Display: wayland server: X.org v: 1.21.1.22 compositor: niri driver:
    gpu: i915,nvidia,nvidia-nvswitch resolution: 1: 1920x1080~100Hz
    2: 1920x1080~144Hz
  API: EGL Message: EGL data requires eglinfo. Check --recommends.
  Info: Tools: gpu: gputop, intel_gpu_top, lsgpu, nvidia-settings,
    nvidia-smi x11: xprop,xrandr
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.3, NixOS, 25.11 (Xantusia), 25.11.20260505.0c88e1f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.4
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/itscrystalline/.config/nix/nix.conf:/nix/store/mm3lar672d7v6v9hxj5piwhdp1lriykb-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/itscrystalline/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/itscrystalline/.nix-profile/etc/xdg/nix/nix.conf:/home/itscrystalline/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/itscrystalline/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/itscrystalline/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/04fzclc8sa1ziv056i3ljnj9qy5kabay-lix-2.93.4/share`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11"`
 - nixpkgs: `/nix/store/7w2x8yric1i39jc4prsj2s1xrabm71yx-source`

### Notify maintainers

@Kiskae @edwtjo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/518710
