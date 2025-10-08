From: "fondfinnel" <fondfinnel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: taglib_extras
Date: Wed, 08 Oct 2025 22:02:23 +0000
Message-ID: <450083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450083
X-GitHub-Login: fondfinnel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

I updated to current `nixos-unstable` branch for nixpkgs and went to rebuild my system using `nh os switch`.

As it's a dependency for `cantata`, build fails when compiling.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/309778058

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/naln49v6s25q9ss49nqzwfck7rd8g8ri-taglib-extras-1.0.1.tar.gz
source root is taglib-extras-1.0.1
setting SOURCE_DATE_EPOCH to timestamp 1253568636 of file "taglib-extras-1.0.1/ChangeLog"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/7cbmfd9a4z15c0wqkp7b81zq4hddialm-2001-taglib-extras-Fix-taglib-2.x-compat.patch
patching file cmake/modules/FindTaglib.cmake
patching file CMakeLists.txt
patching file taglib-extras/audible/audibletag.cpp
patching file taglib-extras/audible/audibletag.h
patching file taglib-extras/rmff/realmediafile.cpp
patching file taglib-extras/rmff/realmediafile.h
patching file taglib-extras/rmff/rmff.cpp
patching file taglib-extras/rmff/rmff.h
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/vm6xmm1vflcvkd0ch8vb1rjynchnn1d4-taglib-extras-1.0.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/vm6xmm1vflcvkd0ch8vb1rjynchnn1d4-taglib-extras-1.0.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/vm6xmm1vflcvkd0ch8vb1rjynchnn1d4-taglib-extras-1.0.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/vm6xmm1vflcvkd0ch8vb1rjynchnn1d4-taglib-extras-1.0.1/share/doc/taglib-extras -DCMAKE_INSTALL_INFODIR=/nix/store/vm6xmm1vflcvkd0ch8vb1rjynchnn1d4-taglib-extras-1.0.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/vm6xmm1vflcvkd0ch8vb1rjynchnn1d4-taglib-extras-1.0.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/vm6xmm1vflcvkd0ch8vb1rjynchnn1d4-taglib-extras-1.0.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/vm6xmm1vflcvkd0ch8vb1rjynchnn1d4-taglib-extras-1.0.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/vm6xmm1vflcvkd0ch8vb1rjynchnn1d4-taglib-extras-1.0.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/vm6xmm1vflcvkd0ch8vb1rjynchnn1d4-taglib-extras-1.0.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/vm6xmm1vflcvkd0ch8vb1rjynchnn1d4-taglib-extras-1.0.1
[33mCMake Warning (dev) at CMakeLists.txt:1 (project):
  cmake_minimum_required() should be called prior to this top-level project()
  call.  Please see the cmake-commands(7) manual for usage documentation of
  both commands.
This warning is for project developers.  Use -Wno-dev to suppress it.
[0m
-- The C compiler identification is GNU 14.3.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
[31mCMake Error at CMakeLists.txt:3 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

[0m
-- Configuring incomplete, errors occurred!
```
### Additional context

Seems like a relatively simple fix - I could be wrong but it appears to be a version mismatch of sorts with `gcc`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9-zen1, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`

### Notify maintainers

As no maintainers are listed, adding the last few commits.

- @ccicnce113424
- @Sigmanificient
- @OPNA2608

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
GitHub: https://github.com/NixOS/nixpkgs/issues/450083
