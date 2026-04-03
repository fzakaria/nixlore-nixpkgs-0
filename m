From: "simplexforce" <simplexforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: intel-media-driver: `Bus error (core dumped)` on Intel Arc B580 (Battlemage)
Date: Fri, 03 Apr 2026 07:36:40 +0000
Message-ID: <506234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506234
X-GitHub-Login: simplexforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

## Problem

When running `vainfo`, I get the error `/run/opengl-driver/lib/dri/iHD_drv_video.so has no function __vaDriverInit_1_0` followed by `libva exit with code -1`:
```bash
nix shell nixpkgs#libva-utils -c vainfo
```
```text
Trying display: wayland
libva info: VA-API version 1.22.0
libva info: User environment variable requested driver 'iHD'
libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
libva error: /run/opengl-driver/lib/dri/iHD_drv_video.so has no function __vaDriverInit_1_0
libva info: Trying to open /usr/lib/dri/iHD_drv_video.so
libva info: Trying to open /usr/lib32/dri/iHD_drv_video.so
libva info: Trying to open /usr/lib/x86_64-linux-gnu/dri/iHD_drv_video.so
libva info: Trying to open /usr/lib/i386-linux-gnu/dri/iHD_drv_video.so
libva info: va_openDriver() returns -1
vaInitialize failed with error code -1 (unknown libva error),exit
```

## Environment

Hardware:
```text
c3:00.0 VGA compatible controller [0300]: Intel Corporation Battlemage G21 [Arc B580] [8086:e20b]
```

My configuration, which largely follows the [NixOS Intel Graphics wiki](https://wiki.nixos.org/wiki/Intel_Graphics), but using packages from the `unstable` channel. The reason is that on nixos-25.11 (stable), `vainfo` also crashes but with a different error — I've included that output at the end. I switched the GPU driver packages to `unstable` hoping a newer version might have fixed the issue:
```nix
{ pkgs, ... }:
{
  services.xserver.videoDrivers = [ "modesetting" ];

  hardware.graphics = {
    enable = true;
    package = pkgs.unstable.mesa;
    extraPackages = with pkgs.unstable; [
      # Required for modern Intel GPUs (Xe iGPU and ARC)
      intel-media-driver # VA-API (iHD) userspace
      vpl-gpu-rt # oneVPL (QSV) runtime

      # Optional (compute / tooling):
      intel-compute-runtime # OpenCL (NEO) + Level Zero for Arc/Xe
      # libvdpau-va-gl       # Only if you must run VDPAU-only apps
    ];
  };

  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "iHD";
  };
}
```

### Steps to reproduce

Run `vainfo` with `Intel Arc B580` GPU

### Expected behaviour

- `vainfo` should successfully detect VA-API support and list available profiles and entrypoints for the Intel Arc B580.
- Hardware-accelerated video decoding (VA-API) should work in applications such as Firefox.

### Additional context

## vainfo output with nixos-25.11 packages

For reference, here is the `vainfo` error when using packages from the nixos-25.11 channel:
```
Trying display: wayland
libva info: VA-API version 1.22.0
libva info: User environment variable requested driver 'iHD'
libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
libva info: Found init function __vaDriverInit_1_22
Bus error                  (core dumped) nix shell nixpkgs#libva-utils -c vainfo
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8, NixOS, 25.11 (Xantusia), 25.11.20260203.e576e3c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/kgp2lkqawayipws2p64flyp06sgzzf0r-source`

### Notify maintainers

@SuperSandro2000 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/506234
