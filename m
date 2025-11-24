From: "stupidcomputer" <stupidcomputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ueberzugpp-2.9.6
Date: Mon, 24 Nov 2025 20:03:24 +0000
Message-ID: <464681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464681
X-GitHub-Login: stupidcomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

1. Include a package that requires `ueberzugpp` (like `ytfzf`) in a derivation. Here's an example derivation:
```nix
{ stdenv
, lib
# shell scripts stuff
, makeWrapper
, sshuttle
, scrcpy
, sxhkd
, bash
, feh
, jq
, fzy
, figlet
, curl
, ytfzf
, xrandr
, xrectsel
, ffcast
, svkbd
, xkbset
, rbw
, xclip
, x11vnc
, xmessage
, imagemagick
}:

stdenv.mkDerivation rec {
  pname = "utils";
  version = "1.01";

  src = ./utils;

  nativeBuildInputs = [ makeWrapper ];
  buildInputs = [ bash feh xrandr jq curl ytfzf fzy sshuttle svkbd scrcpy rbw xclip ffcast xkbset xmessage imagemagick x11vnc ];

  installPhase = ''
    mkdir -p $out/bin

    for i in $(ls $src/); do
      cp $src/$i $out/bin
      wrapProgram $out/bin/$i --prefix PATH : ${lib.makeBinPath [ sxhkd bash feh xrandr jq ytfzf figlet curl fzy xkbset sshuttle svkbd scrcpy xrectsel ffcast xmessage imagemagick x11vnc ]}
    done
  '';
}
```
2. Use `pkgs.callPackage` to invoke and build the derivation.
```nix
{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    [...]
    (pkgs.callPackage ./path/to/derivation.nix {})
  ];
}
```
3. Build the NixOS configuration and see that building `ueberzugpp` has failed.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/314796105

### Relevant log output

```console
nix:coper:~/dots/boxes/copernicus$ rebuild
building the system configuration...
error: builder for '/nix/store/lfzxvcf13p2kwcyf9i6gd4r9wi10s7rc-ueberzugpp-2.9.6.drv' failed with exit code 1;
       last 25 log lines:
       > to the PKG_CONFIG_PATH environment variable
       > Package 'xau', required by 'xcb', not found
       > -- Found Wayland_Client: /nix/store/b3gdmzfivf8dx6c6lvix14fybyig2i4w-wayland-1.23.1/lib/libwayland-client.so (found version "1.23.1")
       > -- Found Wayland: /nix/store/b3gdmzfivf8dx6c6lvix14fybyig2i4w-wayland-1.23.1/lib/libwayland-client.so (found version "1.23.1") found components: Client
       > Package wayland-scanner was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `wayland-scanner.pc'
       > to the PKG_CONFIG_PATH environment variable
       > No package 'wayland-scanner' found
       > CMake Warning at /nix/store/4qci154jnzvf846ckxd3x6v8vmsywjls-extra-cmake-modules-5.116.0/share/ECM/find-modules/FindWayland.cmake:130 (message):
       >   Could not find wayland.xml in
       > Call Stack (most recent call first):
       >   CMakeLists.txt:147 (find_package)
       >
       >
       > -- Found WaylandProtocols: //nix/store/cpmkkdww2blafp1bx749kzc8h8g8i6j7-wayland-protocols-1.44/share/wayland-protocols (found version "1.44")
       > -- Found WaylandScanner: /nix/store/4j10amqsnyw2r87d434d01fnwgmbl4jw-wayland-scanner-1.23.1-bin/bin/wayland-scanner
       > CMake Error at /nix/store/7va01f1pa6bkxy2a869dx148ajxx16dd-cmake-3.31.6/share/cmake-3.31/Modules/FindCUDAToolkit.cmake:896 (message):
       >   Could not find nvcc, please set CUDAToolkit_ROOT.
       > Call Stack (most recent call first):
       >   /nix/store/zn63y1sgz781ccj25ip57zmgh7n71wx7-opencv-4.11.0/lib/cmake/opencv4/OpenCVConfig.cmake:86 (find_package)
       >   /nix/store/zn63y1sgz781ccj25ip57zmgh7n71wx7-opencv-4.11.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
       >   CMakeLists.txt:174 (find_package)
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/lfzxvcf13p2kwcyf9i6gd4r9wi10s7rc-ueberzugpp-2.9.6.drv
error: 1 dependencies of derivation '/nix/store/vdxdb52qxqmfsgixyjysc9ygghdv6948-ytfzf-2.6.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i2bdkzkwqygm2pc9nq9n3r3n6s72953k-utils-1.01.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nw9jpp4m2bmpm2x4aj2vi31kbi170bw1-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g8gzcc9y2q3jzbvc17w2l90nh8vpxfmn-nixos-system-copernicus-25.05.20251124.1c8ba8d.drv' failed to build

nix:coper:~/dots/boxes/copernicus$ nix log /nix/store/lfzxvcf13p2kwcyf9i6gd4r9wi10s7rc-ueberzugpp-2.9.6.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/kh5zyd3jiqh6da6z4z72r5qhfcxr9fj4-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/share
/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9
.6/share/doc/ueberzugpp -DCMAKE_INSTALL_INFODIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/0byjlqg12bha4dl4kbi6i
8g6r4qlhsn9-ueberzugpp-2.9.6/include -DCMAKE_INSTALL_SBINDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/0byjlqg12bha4dl4kbi6i8
g6r4qlhsn9-ueberzugpp-2.9.6/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/kks0nbx2riwry5qsx0qr87qr0lswmhzi-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/kks0nbx2riwry5qsx0qr87qr0lswmhzi-gcc-wrapper-14.3.0/bin/ranlib -D
CMAKE_AR=/nix/store/kks0nbx2riwry5qsx0qr87qr0lswmhzi-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6 -DENABLE_WAYLAND=ON -DKDE_INSTALL_EXECROOTDIR=/nix/store/0byjl
qg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6 -DKDE_INSTALL_BINDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/bin -DKDE_INSTALL_SBINDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/sbin -DKDE_INSTALL_LIBDIR=/nix/store/0byjlqg12bha4dl4kbi6i8
g6r4qlhsn9-ueberzugpp-2.9.6/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/lib/cmake -DKDE_INSTALL_INCLUDEDIR=/nix/store/0byjlqg12b
ha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_DATAROOTDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/share -DKDE_INSTALL_DATADIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/share -DKDE_INST
ALL_DOCBUNDLEDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberz
ugpp-2.9.6/share/kconf_update -DKDE_INSTALL_KSERVICES5DIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/share/kservices5 -DKDE_INSTALL_KSERVICETYPES5DIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/share/kservicetypes5 -DKDE_INSTALL_KXMLGUI5D
IR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/share/kxmlgui5 -DKDE_INSTALL_KNOTIFY5RCDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/share/knotifications5 -DKDE_INSTALL_ICONDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/
share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlh
sn9-ueberzugpp-2.9.6/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/
store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/s
hare/appdata -DKDE_INSTALL_MANDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/share/man -DKDE_INSTALL_INFODIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzug
pp-2.9.6/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTE
MSERVICEDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/etc -DKDE_INSTALL_CONFDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.
6/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/0byjlqg12bha4dl4kbi6i8g6r4qlhsn9-ueberzugpp-2.9.6/etc/xdg/autostart -DECM_DIR=/nix/store/4qci154jnzvf846ckxd3x6v8vmsywjls-extra-cmake-modules-5.116.0/share/ECM/cmake
-- The CXX compiler identification is GNU 14.3.0
-- The C compiler identification is GNU 14.3.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/kks0nbx2riwry5qsx0qr87qr0lswmhzi-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/kks0nbx2riwry5qsx0qr87qr0lswmhzi-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Found PkgConfig: /nix/store/h5rj7l2nxnhwz88jj5ljkpr1dz3x0p0f-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found OpenSSL: /nix/store/2fxp204b9jh1s3lpggdlnws44vvzw1w9-openssl-3.4.3/lib/libcrypto.so (found version "3.4.3")
-- Looking for std::execution::par_unseq
-- Looking for std::execution::par_unseq - found
-- Checking for module 'xcb'
--   Found xcb, version 1.17.0
Package xau was not found in the pkg-config search path.
Perhaps you should add the directory containing `xau.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xau', required by 'xcb', not found
Package xau was not found in the pkg-config search path.
Perhaps you should add the directory containing `xau.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xau', required by 'xcb', not found
Package xau was not found in the pkg-config search path.
Perhaps you should add the directory containing `xau.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xau', required by 'xcb', not found
Package xau was not found in the pkg-config search path.
Perhaps you should add the directory containing `xau.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xau', required by 'xcb', not found
-- Checking for module 'xcb-image'
--   Found xcb-image, version 0.4.1
Package xau was not found in the pkg-config search path.
Perhaps you should add the directory containing `xau.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xau', required by 'xcb', not found
Package xau was not found in the pkg-config search path.
Perhaps you should add the directory containing `xau.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xau', required by 'xcb', not found
Package xau was not found in the pkg-config search path.
Perhaps you should add the directory containing `xau.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xau', required by 'xcb', not found
Package xau was not found in the pkg-config search path.
Perhaps you should add the directory containing `xau.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xau', required by 'xcb', not found
-- Checking for module 'xcb-res'
--   Found xcb-res, version 1.17.0
Package xau was not found in the pkg-config search path.
Perhaps you should add the directory containing `xau.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xau', required by 'xcb', not found
Package xau was not found in the pkg-config search path.
Perhaps you should add the directory containing `xau.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xau', required by 'xcb', not found
Package xau was not found in the pkg-config search path.
Perhaps you should add the directory containing `xau.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xau', required by 'xcb', not found
Package xau was not found in the pkg-config search path.
Perhaps you should add the directory containing `xau.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xau', required by 'xcb', not found
-- Found Wayland_Client: /nix/store/b3gdmzfivf8dx6c6lvix14fybyig2i4w-wayland-1.23.1/lib/libwayland-client.so (found version "1.23.1")
-- Found Wayland: /nix/store/b3gdmzfivf8dx6c6lvix14fybyig2i4w-wayland-1.23.1/lib/libwayland-client.so (found version "1.23.1") found components: Client
Package wayland-scanner was not found in the pkg-config search path.
Perhaps you should add the directory containing `wayland-scanner.pc'
to the PKG_CONFIG_PATH environment variable
No package 'wayland-scanner' found
CMake Warning at /nix/store/4qci154jnzvf846ckxd3x6v8vmsywjls-extra-cmake-modules-5.116.0/share/ECM/find-modules/FindWayland.cmake:130 (message):
  Could not find wayland.xml in
Call Stack (most recent call first):
  CMakeLists.txt:147 (find_package)


-- Found WaylandProtocols: //nix/store/cpmkkdww2blafp1bx749kzc8h8g8i6j7-wayland-protocols-1.44/share/wayland-protocols (found version "1.44")
-- Found WaylandScanner: /nix/store/4j10amqsnyw2r87d434d01fnwgmbl4jw-wayland-scanner-1.23.1-bin/bin/wayland-scanner
CMake Error at /nix/store/7va01f1pa6bkxy2a869dx148ajxx16dd-cmake-3.31.6/share/cmake-3.31/Modules/FindCUDAToolkit.cmake:896 (message):
  Could not find nvcc, please set CUDAToolkit_ROOT.
Call Stack (most recent call first):
  /nix/store/zn63y1sgz781ccj25ip57zmgh7n71wx7-opencv-4.11.0/lib/cmake/opencv4/OpenCVConfig.cmake:86 (find_package)
  /nix/store/zn63y1sgz781ccj25ip57zmgh7n71wx7-opencv-4.11.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
  CMakeLists.txt:174 (find_package)


-- Configuring incomplete, errors occurred!
```

### Additional context

What's weird is that invoking the package from nix shell (eg `nix shell nixpkgs#ueberzugpp`) does not fail. I'm not sure why this is failing in this derivation in particular.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.56, NixOS, 25.05 (Warbler), 25.05.20251124.1c8ba8d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/79nihxkkd2gix5y4ijf0zmyznx04lghn-source`

### Notify maintainers

@Aleksanaa @wegank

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
GitHub: https://github.com/NixOS/nixpkgs/issues/464681
