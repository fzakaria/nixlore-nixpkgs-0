From: "mnixry" <mnixry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kdePackages.kwin-x11
Date: Thu, 20 Aug 2026 17:30:16 +0000
Message-ID: <554754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554754
X-GitHub-Login: mnixry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```
nix shell "github:NixOS/nixpkgs/nixos-unstable-small#kdePackages.kwin-x11"
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/342793840

### Relevant log output

```console
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/swabpllwrsq8wxxl9866dlwhx8qajdjh-kwin-x11-6.7.4.tar.xz
source root is kwin-x11-6.7.4
separate-debug-info: recording checksum of source files for debug support...
setting SOURCE_DATE_EPOCH to timestamp 1785835330 of file "kwin-x11-6.7.4/tests/xdgtest.cpp"
Running phase: patchPhase
applying patch /nix/store/xl2ig0an34cwzbf2fplxl45yjpc63lsg-0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch
patching file src/nixos_utils.h
patching file src/utils/serviceutils.h
Hunk #1 succeeded at 17 with fuzz 2 (offset -2 lines).
Hunk #2 succeeded at 25 with fuzz 2 (offset -2 lines).
patching file src/waylandwindow.cpp
Hunk #1 succeeded at 14 with fuzz 2 (offset 4 lines).
Hunk #2 succeeded at 162 (offset -12 lines).
patching script interpreter paths in src/plugins/strip-effect-metadata.py
src/plugins/strip-effect-metadata.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3"
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/1j47nykjypaz68160lcvlr2x6lnsxk30-kwin-x11-6.7.4/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/1j47nykjypaz68160lcvlr2x6lnsxk30-kwin-x11-6.7.4/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/1j47nykjypaz68160lcvlr2x6lnsxk30-kwin-x11-6.7.4/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/1j47nykjypaz68160lcvlr2x6lnsxk30-kwin-x11-6.7.4/share/doc/KWin -DCMAKE_INSTALL_INFODIR=/nix/store/1j47nykjypaz68160lcvlr2x6lnsxk30-kwin-x11-6.7.4/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/1j47nykjypaz68160lcvlr2x6lnsxk30-kwin-x11-6.7.4/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/mxfa0xyqal50rs9jdx44figw4j802203-kwin-x11-6.7.4-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/1j47nykjypaz68160lcvlr2x6lnsxk30-kwin-x11-6.7.4/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/1j47nykjypaz68160lcvlr2x6lnsxk30-kwin-x11-6.7.4/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/1j47nykjypaz68160lcvlr2x6lnsxk30-kwin-x11-6.7.4/lib -DCMAKE_STRIP=/nix/store/3d1c302vw7kc8a5vknhmn34c0pd7zm6m-gcc-wrapper-15.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/3d1c302vw7kc8a5vknhmn34c0pd7zm6m-gcc-wrapper-15.3.0/bin/ranlib -DCMAKE_AR=/nix/store/3d1c302vw7kc8a5vknhmn34c0pd7zm6m-gcc-wrapper-15.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/1j47nykjypaz68160lcvlr2x6lnsxk30-kwin-x11-6.7.4 -DQT_MAJOR_VERSION=6 -DQT_OPTIONAL_TOOLS_PATH=/nix/store/7m8r13n65fsnra8788zm2m3bfbd5s9a8-qttools-6.11.1
-- The C compiler identification is GNU 15.3.0
-- The CXX compiler identification is GNU 15.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/3d1c302vw7kc8a5vknhmn34c0pd7zm6m-gcc-wrapper-15.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/3d1c302vw7kc8a5vknhmn34c0pd7zm6m-gcc-wrapper-15.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Error at CMakeLists.txt:15 (find_package):
  Could not find a package configuration file provided by "ECM" (requested
  version 6.26.0) with any of the following names:

    ECM.cps
    ecm.cps
    ECMConfig.cmake
    ecm-config.cmake

  Add the installation prefix of "ECM" to CMAKE_PREFIX_PATH or set "ECM_DIR"
  to a directory containing one of the above files.  If "ECM" provides a
  separate development package or SDK, be sure it has been installed.


-- Configuring incomplete, errors occurred!
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.8-xanmod1, NixOS, 26.11 (Zokor), 26.11.20260817.4df4976`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/jwiqmb49rdn8j9ndxfqx0r724ikdb97g-source`

### Notify maintainers

@K900 @NickCao @SuperSandro2000 @FRidh @LunNova @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/554754
