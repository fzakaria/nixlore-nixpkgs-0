From: "todork" <todork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mutter: SIGSEGV in meta_wayland_compositor_new on Wayland with nvidiaPackages.legacy_580 (Quadro P2200)
Date: Sun, 29 Nov 2026 06:50:22 +0000
Message-ID: <594917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594917
X-GitHub-Login: todork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (26.11)

### Describe the bug

After updating from NixOS 26.05 (Generation 168) to NixOS 26.11beta (Generation 169), GDM fails to start the Wayland greeter session on an NVIDIA Quadro P2200 GPU using `hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.legacy_580;`.

`gnome-shell` (`51.1`) crashes immediately with `SIGSEGV` inside `meta_wayland_compositor_new` (`libmutter-51.so.0.0.0`), causing GDM to hit `GdmLocalDisplayFactory: maximum number of display failures reached. Giving up.`

Generation 168 (`gnome-shell` / `mutter` 50.6 with `nvidia` 580.178.04 on the exact same Linux `6.18.65` kernel) works properly under Wayland.

### Steps to reproduce

1. Configure NixOS `26.11beta` with GNOME (`services.desktopManager.gnome.enable = true` / `services.displayManager.gdm.enable = true`) and an NVIDIA Pascal GPU (`Quadro P2200`).
2. Enable NVIDIA drivers with `services.xserver.videoDrivers = [ "nvidia" ];` and `hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.legacy_580;` (`nvidia_drm.modeset=1` is active: `/sys/module/nvidia_drm/parameters/modeset` returns `Y`).
3. Reboot into the `26.11beta` generation.
4. GDM fails to launch the Wayland greeter and drops to TTY.

### Minimal reproducer

```nix

```

### Expected behaviour

GDM and `gnome-shell` (`51.1`) start normally under Wayland as they did in NixOS `26.05` (`mutter` `50.6`).

### Screenshots

_No response_

### Relevant log output

```console
gnome-shell[2150]: Running GNOME Shell (using mutter 51.1) as a Wayland display server
gnome-shell[2150]: Thread 'KMS thread' will be using high priority scheduling
gnome-shell[2150]: Device '/dev/dri/card1' prefers shadow buffer
gnome-shell[2150]: Added device '/dev/dri/card1' (nvidia-drm) using atomic mode setting.
gnome-shell[2150]: Created gbm renderer for '/dev/dri/card1'
gnome-shell[2150]: Boot VGA GPU /dev/dri/card1 selected as primary
gnome-shell[2150]: Obtained a high priority EGL context
kernel: .gnome-shell-wr[2150]: segfault at 8 ip 00007fe5a6bc592a sp 00007ffd4cdddf50 error 4 in libmutter-51.so.0.0.0[1c592a,7fe5a6a71000+1e0000]
systemd-coredump[2188]: Process 2150 (.gnome-shell-wr) of user 60579 dumped core.
Stack trace of thread 2150:
#0  0x00007fe5a6bc592a meta_wayland_compositor_new (libmutter-51.so.0 + 0x1c592a)
#1  0x00007fe5a6b454ce meta_context_start (libmutter-51.so.0 + 0x1454ce)
#2  0x00005817c5e629b4 main (.gnome-shell-wrapped + 0x39b4)
```

### Additional context

## Package version diff (working 26.05 vs broken 26.11beta)
egl-gbm: 1.1.3 -> 1.1.4
egl-wayland: 1.1.21 -> 1.1.24
egl-wayland2: 1.0.1 -> 1.0.2
egl-x11: 1.0.5 -> 1.0.6
gnome-shell: 50.6 -> 51.1
mutter: 50.6 -> 51.1
mesa-libgbm: 26.0.3 -> 26.1.3
nvidia-kernel-modules: 580.178.04-6.18.65 -> 580.196.07-6.18.65
nvidia-x11: 580.178.04 -> 580.196.07
wayland: 1.25.0 -> 1.26.0
wayland-protocols: 1.48 -> 1.50

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.65, NixOS, 26.05 (Yarara), 26.05.15358.2ced669bc364`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/cdx30r6hjyrpr1bd4kcj3ifymb49nydx-nixos-26.05/nixos`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc
Yes, it is important - Wayland not starts.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594917
