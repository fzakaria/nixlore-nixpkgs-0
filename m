From: "khartahk" <khartahk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plex: fails after installing libva
Date: Fri, 05 Dec 2025 11:40:39 +0000
Message-ID: <468070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468070
X-GitHub-Login: khartahk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Plex service fails after adding `libva` package under `hardware.graphics.extraPackages = [ libva ];`

### Steps to reproduce
```
services.plex.enable = true;
hardware.graphics = lib.mkIf cfg.mediaSupport {
  enable = true;
  extraPackages = with pkgs; [
    intel-media-driver
    intel-vaapi-driver

    # VA-API
    libva
  ];
};
```
### Expected behaviour

Plex should run and have acess to intel cpu quick sync

### Screenshots

_No response_

### Relevant log output
```console
dec 05 12:16:20 nixos systemd[1]: Starting Plex Media Server...
dec 05 12:16:20 nixos systemd[1]: Started Plex Media Server.
dec 05 12:16:20 nixos plexmediaserver[29697]: Error relocating /run/opengl-driver/lib/libva.so.2: __isoc23_sscanf: symbol not found
dec 05 12:16:20 nixos systemd[1]: plex.service: Main process exited, code=exited, status=127/n/a
dec 05 12:16:20 nixos systemd[1]: plex.service: Failed with result 'exit-code'.
dec 05 12:16:21 nixos systemd[1]: plex.service: Scheduled restart job, restart counter is at 5.
dec 05 12:16:21 nixos systemd[1]: plex.service: Start request repeated too quickly.
dec 05 12:16:21 nixos systemd[1]: plex.service: Failed with result 'exit-code'.
dec 05 12:16:21 nixos systemd[1]: Failed to start Plex Media Server.
```
### Additional context

OS is still on 25.05 but plex and libva are both on 25.11.
Also tried 25.05 and unstable for those two packages but got the same error.
I guess the issue is with the libva library (version 2.22.0).

Tried to us libva 2.21.0 by cloning the nixos-25.05 repo and setting
`pkgs/development/libraries/libva/default.nix`
```
version = "2.21.0";

src = fetchFromGitHub {
  owner = "intel";
  repo = "libva";
  rev = finalAttrs.version;
  sha256 = "sha256-X9H5nxbYFSMfxZMxs3iWwCgdrJ2FTVWW7tlgQek3WIg";
};
```
and running: `nixos-rebuild switch --flake .#MYSERVER --override-input nixpkgs /path/to/github/NixOS/nixpkgs`

but got the following error:
```
error: builder for '/nix/store/6bcdqp0gklhn98g35ygn67gid4hkgzzw-vpl-gpu-rt-25.2.1.drv' failed with exit code 2;
       last 25 log lines:
       >                  from /build/source/_studio/shared/umc/core/umc/src/umc_va_base.cpp:22:
       > /build/source/_studio/shared/include/mfxvideo++int.h:87:62: error: 'VAProfileVVCMain10' was not declared in this scope; did you mean 'VAProfileHEVCMain10'?
       >    87 | DEFINE_GUID_VA(DXVA_Intel_ModeVVC_VLD,                       VAProfileVVCMain10,   VAEntrypointVLD);
       >       |                                                              ^~~~~~~~~~~~~~~~~~
       > /build/source/_studio/shared/include/mfxvideo++int.h:48:32: note: in definition of macro 'DEFINE_GUID_VA'
       >    48 |     static const GUID name = { profile, entrypoint >> 16, entrypoint & 0xffff, {} }
       >       |                                ^~~~~~~
       > make[2]: *** [_studio/shared/umc/core/umc/CMakeFiles/umc.dir/build.make:124: _studio/shared/umc/core/umc/CMakeFiles/umc.dir/src/umc_va_base.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[2]: Leaving directory '/build/source/build'
       > [ 21%] Built target asc_avx2
       > make[2]: Leaving directory '/build/source/build'
       > make[1]: *** [CMakeFiles/Makefile2:844: _studio/shared/umc/core/umc/CMakeFiles/umc.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > [ 22%] Linking CXX static library ../../../__lib/Release/libvpp_hw_avx2.a
       > cd /build/source/build/_studio/mfx_lib/vpp && /nix/store/7va01f1pa6bkxy2a869dx148ajxx16dd-cmake-3.31.6/bin/cmake -P CMakeFiles/vpp_hw_avx2.dir/cmake_clean_target.cmake
       > cd /build/source/build/_studio/mfx_lib/vpp && /nix/store/7va01f1pa6bkxy2a869dx148ajxx16dd-cmake-3.31.6/bin/cmake -E cmake_link_script CMakeFiles/vpp_hw_avx2.dir/link.txt --verbose=1
       > /nix/store/kks0nbx2riwry5qsx0qr87qr0lswmhzi-gcc-wrapper-14.3.0/bin/ar qc ../../../__lib/Release/libvpp_hw_avx2.a CMakeFiles/vpp_hw_avx2.dir/src/mfx_perc_enc_vpp_avx2.cpp.o
       > /nix/store/kks0nbx2riwry5qsx0qr87qr0lswmhzi-gcc-wrapper-14.3.0/bin/ranlib ../../../__lib/Release/libvpp_hw_avx2.a
       > make[2]: Leaving directory '/build/source/build'
       > [ 22%] Built target vpp_hw_avx2
       > make[2]: Leaving directory '/build/source/build'
       > [ 22%] Built target asc_sse4
       > make[1]: Leaving directory '/build/source/build'
       > make: *** [Makefile:139: all] Error 2
       For full logs, run:
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 25.05 (Warbler), 25.05.20251128.9a7b80b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/3b3zkj8cxpakmh6k4papb0hl3pq2pj4y-source`

### Notify maintainers

plex: @badmutex @Forkk @LnL7 @pjones @thoughtpolice @MayNiklas

libva: @SuperSandro2000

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
GitHub: https://github.com/NixOS/nixpkgs/issues/468070
