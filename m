From: "turtton" <turtton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sdl3-image
Date: Sat, 19 Jul 2025 03:33:14 +0000
Message-ID: <426562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426562
X-GitHub-Login: turtton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Clone latest unstable or master branch
2. Run `nix-build . -A sdl3-image`
3. Build failed

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/302488880

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/8lsx1ah676xvlwb2ipagi1y5iw55mmbn-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/735b6m0i87848affqfk9nycdb7y58mgl-sdl3-image-3.2.4-lib/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/735b6m0i87848affqfk9nycdb7y58mgl-sdl3-image-3.2.4-lib/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/735b6m0i87848affqfk9nycdb7y58mgl-sdl3-image-3.2.4-lib/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/lbdsp8pyc4l89krdd4y1g7jzb6z15zh4-sdl3-image-3.2.4/share/doc/SDL3_image -DCMAKE_INSTALL_INFODIR=/nix/store/lbdsp8pyc4l89krdd4y1g7jzb6z15zh4-sdl3-image-3.2.4/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/lbdsp8pyc4l89krdd4y1g7jzb6z15zh4-sdl3-image-3.2.4/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/rwa06qaqrwpd8pjlf1835zarmi26i47y-sdl3-image-3.2.4-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/lbdsp8pyc4l89krdd4y1g7jzb6z15zh4-sdl3-image-3.2.4/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/lbdsp8pyc4l89krdd4y1g7jzb6z15zh4-sdl3-image-3.2.4/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/735b6m0i87848affqfk9nycdb7y58mgl-sdl3-image-3.2.4-lib/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/7nlf5v84s4p2yhx327j8495yik60qnzh-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/7nlf5v84s4p2yhx327j8495yik60qnzh-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/7nlf5v84s4p2yhx327j8495yik60qnzh-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/lbdsp8pyc4l89krdd4y1g7jzb6z15zh4-sdl3-image-3.2.4 -DSDLIMAGE_STRICT:BOOL=TRUE -DSDLIMAGE_DEPS_SHARED:BOOL=FALSE -DSDLIMAGE_BACKEND_STB:BOOL=TRUE -DSDLIMAGE_BACKEND_IMAGEIO:BOOL=FALSE -DSDLIMAGE_TESTS:BOOL=TRUE
-- The C compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/7nlf5v84s4p2yhx327j8495yik60qnzh-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Configuring SDL3_image 3.2.4
-- Detecting Target CPU Architecture
-- Detecting Target CPU Architecture - X64
-- Performing Test LINKER_SUPPORTS_VERSION_SCRIPT
-- Performing Test LINKER_SUPPORTS_VERSION_SCRIPT - Success
-- Performing Test HAVE_WL_NO_UNDEFINED
-- Performing Test HAVE_WL_NO_UNDEFINED - Success
-- SDL3_image: Using system libavif
-- Found TIFF: /nix/store/2vr72axg8pklihpzzg0mgwlzidsvvd63-libtiff-4.7.0-dev/lib/cmake/tiff (found version "4.7.0")
-- SDL3_image: Using system libtiff
-- Found webp: /nix/store/9zy58c8psdibzywn11i88a8r8hlgwysj-libwebp-1.5.0/lib/libwebp.so
-- SDL3_image: Using system libwebp
-- SDL3_image backends:
-- - enabled:  stb avif bmp gif jpg lbm pcx png pnm qoi svg tga tif webp xcf xpm xv
-- - disabled: imageio wic jxl
-- Configuring done (0.6s)
CMake Error in CMakeLists.txt:
  Imported target "avif" includes non-existent path

    "/nix/store/haaq8xdpnm7sir968pfsfdzq9qxhhy1d-libavif-1.3.0/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.



-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_CXX_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


CMake Generate step failed.  Build files cannot be regenerated correctly.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35-xanmod1, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/58vnacryphyy1jra3g7b5ni5ja5402r2-nixos/nixos`

### Notify maintainers

@EvysGarden @EvysGarden @LordGrimmauld @jansol @marcin-serwin @pbsds

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/426562
