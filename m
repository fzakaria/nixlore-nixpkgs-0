From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: irods-icommands
Date: Mon, 27 Oct 2025 08:46:51 +0000
Message-ID: <456136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456136
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix-build -A irods-icommands

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/308840868

### Relevant log output
```console
Running phase: unpackPhase
unpacking source archive /nix/store/12ghgkdfvnndk5anl49vrxkhbyx1248l-source
source root is source
Running phase: patchPhase
applying patch /nix/store/f1dxdxk19cnhdbr20r23vhcrqn0mks2h-catch2-3.9.0-compat.patch
patching file tests/CMakeLists.txt
Hunk #1 succeeded at 74 (offset -1 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/aiscjn6ig6sqn5bc521kvhvr9dwkfa0b-spdlog-1.15.3/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/aiscjn6ig6sqn5bc521kvhvr9dwkfa0b-spdlog-1.15.3/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/aiscjn6ig6sqn5bc521kvhvr9dwkfa0b-spdlog-1.15.3/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/ippqlfs64blfx8n127hga3p1izil91kq-spdlog-1.15.3-doc/share/doc/spdlog -DCMAKE_INSTALL_INFODIR=/nix/store/aiscjn6ig6sqn5bc521kvhvr9dwkfa0b-spdlog-1.15.3/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/aiscjn6ig6sqn5bc521kvhvr9dwkfa0b-spdlog-1.15.3/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/cc6xff1xna6bvadqiaf5yi0kx2dla9hg-spdlog-1.15.3-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/aiscjn6ig6sqn5bc521kvhvr9dwkfa0b-spdlog-1.15.3/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/aiscjn6ig6sqn5bc521kvhvr9dwkfa0b-spdlog-1.15.3/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/aiscjn6ig6sqn5bc521kvhvr9dwkfa0b-spdlog-1.15.3/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/aiscjn6ig6sqn5bc521kvhvr9dwkfa0b-spdlog-1.15.3 -DSPDLOG_BUILD_SHARED:BOOL=TRUE -DSPDLOG_BUILD_STATIC:BOOL=FALSE -DSPDLOG_BUILD_EXAMPLE:BOOL=FALSE -DSPDLOG_BUILD_BENCH:BOOL=FALSE -DSPDLOG_BUILD_TESTS:BOOL=TRUE -DSPDLOG_FMT_EXTERNAL:BOOL=TRUE
-- The CXX compiler identification is GNU 14.3.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Build spdlog: 1.15.3
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Build type: Release
-- Looking for fwrite_unlocked
-- Looking for fwrite_unlocked - found
-- Generating tests
-- Could NOT find PkgConfig (missing: PKG_CONFIG_EXECUTABLE) 
-- Packaged version of Catch will be used.
-- Generating install
-- Configuring done (0.7s)
-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_C_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025
    SPDLOG_BUILD_STATIC


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j2 SHELL=/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash
[  3%] Building CXX object CMakeFiles/spdlog.dir/src/stdout_sinks.cpp.o
[  6%] Building CXX object CMakeFiles/spdlog.dir/src/spdlog.cpp.o
In file included from /build/source/include/spdlog/common.h:50,
                 from /build/source/include/spdlog/common-inl.h:7,
                 from /build/source/src/spdlog.cpp:8:
/build/source/include/spdlog/fmt/fmt.h:28:14: fatal error: fmt/base.h: No such file or directory
   28 |     #include <fmt/base.h>
      |              ^~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/spdlog.dir/build.make:79: CMakeFiles/spdlog.dir/src/spdlog.cpp.o] Error 1
In file included from /build/source/include/spdlog/common.h:50,
                 from /build/source/include/spdlog/logger.h:17,
                 from /build/source/include/spdlog/async_logger.h:17,
                 from /build/source/include/spdlog/async.h:17,
                 from /build/source/src/stdout_sinks.cpp:10:
/build/source/include/spdlog/fmt/fmt.h:28:14: fatal error: fmt/base.h: No such file or directory
   28 |     #include <fmt/base.h>
      |              ^~~~~~~~~~~~
compilation terminated.
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/spdlog.dir/build.make:93: CMakeFiles/spdlog.dir/src/stdout_sinks.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:109: CMakeFiles/spdlog.dir/all] Error 2
make: *** [Makefile:166: all] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.54, NixOS, 25.11 (Xantusia), 25.11.20251022.01f116e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/sqilaxdxljyalv530z1qrd1q3nd4lyxq-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/456136
