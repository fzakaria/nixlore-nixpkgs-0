From: "kennystrawnmusic" <kennystrawnmusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: snowman
Date: Mon, 13 Oct 2025 13:50:46 +0000
Message-ID: <451676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451676
X-GitHub-Login: kennystrawnmusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. `git clone https://github.com/kennystrawnmusic/nixpwnbox; cd nixpwnbox`
2. `./mkisoimage.sh` if nixpkgs aren't installed; `nix-build '<nixpkgs/nixos>' -A config.system.build.isoImage -I nixos-config=iso.nix` if nixpkgs are installed already or if you're on NixOS.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

TODO

### Relevant log output
```console
Running phase: unpackPhase
unpacking source archive /nix/store/wk0zdynw01v9zdg3cr3rc7qr1c2794bb-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/4wx1hab21ym1lkizi5h92hkhp2n1nf3a-snowman-0.1.3/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/4wx1hab21ym1lkizi5h92hkhp2n1nf3a-snowman-0.1.3/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/4wx1hab21ym1lkizi5h92hkhp2n1nf3a-snowman-0.1.3/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/4wx1hab21ym1lkizi5h92hkhp2n1nf3a-snowman-0.1.3/share/doc/Decompiler -DCMAKE_INSTALL_INFODIR=/nix/store/4wx1hab21ym1lkizi5h92hkhp2n1nf3a-snowman-0.1.3/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/4wx1hab21ym1lkizi5h92hkhp2n1nf3a-snowman-0.1.3/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/4wx1hab21ym1lkizi5h92hkhp2n1nf3a-snowman-0.1.3/include -DCMAKE_INSTALL_SBINDIR=/nix/store/4wx1hab21ym1lkizi5h92hkhp2n1nf3a-snowman-0.1.3/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/4wx1hab21ym1lkizi5h92hkhp2n1nf3a-snowman-0.1.3/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/4wx1hab21ym1lkizi5h92hkhp2n1nf3a-snowman-0.1.3/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/4wx1hab21ym1lkizi5h92hkhp2n1nf3a-snowman-0.1.3
CMake Deprecation Warning at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.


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
CMake Warning (dev) at CMakeLists.txt:115 (find_package):
  Policy CMP0167 is not set: The FindBoost module is removed.  Run "cmake
  --help-policy CMP0167" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found Boost: /nix/store/pfljy718vzlbycg1l9rzzh8rpzcjg9il-boost-1.87.0-dev/lib/cmake/Boost-1.87.0/BoostConfig.cmake (found suitable version "1.87.0", minimum required is "1.46.0")
-- Looking for IDA SDK - not found
CMake Error at 3rd-party/capstone/capstone/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
```
### Additional context

Related to #445447; came across at least one more example during this build

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.8+kali-amd64, Kali GNU/Linux, 2025.3, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.0`
 - nixpkgs: `/nix/store/s7bi8g3dw9c74lrkbz4v8q8kgingy3rn-nixpkgs/nixpkgs`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/451676
