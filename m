From: "MOIS3Y" <MOIS3Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hyprlandPlugins.hyprexpo: build failure - fatal error: HookSystemManager.hpp: No such file or directory
Date: Thu, 26 Mar 2026 07:16:30 +0000
Message-ID: <503629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503629
X-GitHub-Login: MOIS3Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The hyprlandPlugins.hyprexpo package (version 0.53.0) fails to build. It seems like the compilation fails because it cannot find the hyprland/src/managers/HookSystemManager.hpp header file, which might have been moved or renamed in recent Hyprland versions

### Steps to reproduce

Try to include it in a Home Manager configuration
```nix
wayland.windowManager.hyprland = {
  enable = true;
  package = pkgs.hyprland;
  plugins = [ pkgs.hyprlandPlugins.hyprexpo ];
};
```
Or run the following command in the terminal
```sh
nix shell github:NixOS/nixpkgs#hyprlandPlugins.hyprexpo
```
### Expected behaviour

The package should build successfully and provide the Hyprexpo plugin for Hyprland.

### Screenshots

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/29zjnansyn7aaqkv7lgbdvsv9spzljm2-source/hyprexpo
source root is hyprexpo
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/niagjnfyph5bny8198j2bxfmk0wh9rl5-hyprexpo-0.53.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/niagjnfyph5bny8198j2bxfmk0wh9rl5-hyprexpo-0.53.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/niagjnfyph5bny8198j2bxfmk0wh9rl5-hyprexpo-0.53.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/niagjnfyph5bny8198j2bxfmk0wh9rl5-hyprexpo-0.53.0/share/doc/hyprexpo -DCMAKE_INSTALL_INFODIR=/nix/store/niagjnfyph5bny8198j2bxfmk0wh9rl5-hyprexpo-0.53.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/niagjnfyph5bny8198j2bxfmk0wh9rl5-hyprexpo-0.53.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/niagjnfyph5bny8198j2bxfmk0wh9rl5-hyprexpo-0.53.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/niagjnfyph5bny8198j2bxfmk0wh9rl5-hyprexpo-0.53.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/niagjnfyph5bny8198j2bxfmk0wh9rl5-hyprexpo-0.53.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/niagjnfyph5bny8198j2bxfmk0wh9rl5-hyprexpo-0.53.0/lib -DCMAKE_STRIP=/nix/store/f7ix8l45ycaw3y2d5lv69y84c23ahjgz-gcc-wrapper-15.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/f7ix8l45ycaw3y2d5lv69y84c23ahjgz-gcc-wrapper-15.2.0/bin/ranlib -DCMAKE_AR=/nix/store/f7ix8l45ycaw3y2d5lv69y84c23ahjgz-gcc-wrapper-15.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/niagjnfyph5bny8198j2bxfmk0wh9rl5-hyprexpo-0.53.0
-- The C compiler identification is GNU 15.2.0
-- The CXX compiler identification is GNU 15.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/f7ix8l45ycaw3y2d5lv69y84c23ahjgz-gcc-wrapper-15.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/f7ix8l45ycaw3y2d5lv69y84c23ahjgz-gcc-wrapper-15.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found PkgConfig: /nix/store/d0immrndpxnhx32vcfbxngmnf7hmqyc3-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for modules 'hyprland;libdrm;libinput;libudev;pangocairo;pixman-1;wayland-server;xkbcommon'
--   Found hyprland, version 0.54.2
--   Found libdrm, version 2.4.131
--   Found libinput, version 1.29.2
--   Found libudev, version 259
--   Found pangocairo, version 1.57.0
--   Found pixman-1, version 0.46.4
--   Found wayland-server, version 1.24.0
--   Found xkbcommon, version 1.13.1
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
-- Configuring done (2.8s)
-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR


-- Build files have been written to: /build/hyprexpo/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j6 SHELL=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash
[ 33%] Building CXX object CMakeFiles/hyprexpo.dir/OverviewPassElement.cpp.o
[ 33%] Building CXX object CMakeFiles/hyprexpo.dir/ExpoGesture.cpp.o
[ 50%] Building CXX object CMakeFiles/hyprexpo.dir/CMakeFiles/4.1.2/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
[ 66%] Building CXX object CMakeFiles/hyprexpo.dir/main.cpp.o
[ 83%] Building CXX object CMakeFiles/hyprexpo.dir/overview.cpp.o
In file included from /build/hyprexpo/overview.cpp:1:
/build/hyprexpo/overview.hpp:9:10: fatal error: hyprland/src/managers/HookSystemManager.hpp: No such file or directory
    9 | #include <hyprland/src/managers/HookSystemManager.hpp>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/hyprexpo/ExpoGesture.cpp:3:
/build/hyprexpo/overview.hpp:9:10: fatal error: hyprland/src/managers/HookSystemManager.hpp: No such file or directory
    9 | #include <hyprland/src/managers/HookSystemManager.hpp>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
compilation terminated.
make[2]: *** [CMakeFiles/hyprexpo.dir/build.make:79: CMakeFiles/hyprexpo.dir/ExpoGesture.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/hyprexpo.dir/build.make:135: CMakeFiles/hyprexpo.dir/overview.cpp.o] Error 1
In file included from /build/hyprexpo/OverviewPassElement.cpp:3:
/build/hyprexpo/overview.hpp:9:10: fatal error: hyprland/src/managers/HookSystemManager.hpp: No such file or directory
    9 | #include <hyprland/src/managers/HookSystemManager.hpp>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprexpo.dir/build.make:93: CMakeFiles/hyprexpo.dir/OverviewPassElement.cpp.o] Error 1
In file included from /build/hyprexpo/main.cpp:18:
/build/hyprexpo/overview.hpp:9:10: fatal error: hyprland/src/managers/HookSystemManager.hpp: No such file or directory
    9 | #include <hyprland/src/managers/HookSystemManager.hpp>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprexpo.dir/build.make:121: CMakeFiles/hyprexpo.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprexpo.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```
### Additional context

_No response_

### System metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.10, NixOS, 26.05 (Yarara), 26.05.20260213.a82ccc3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/4ggd0kb8as38xa0kr730qpnsa89df0x7-source`
```
### Notify maintainers

@khaneliman @johnrtitor @NotAShelf @donovanglover @fufexan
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
GitHub: https://github.com/NixOS/nixpkgs/issues/503629
