From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clangStdenv + cmake + LTO: build failure showing CMAKE_CXX_COMPILER_AR-NOTFOUND
Date: Mon, 22 Dec 2025 04:02:54 +0000
Message-ID: <473162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473162
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When using CMake + LTO + clangStdenv to build a C++ library, The link command fails.

### Steps to reproduce

```cmake
# CMakeLists.txt
cmake_minimum_required(VERSION 3.12)

project(test LANGUAGES CXX)

set(CMAKE_INTERPROCEDURAL_OPTIMIZATION TRUE)

add_library(test test.cc)

install(TARGETS test)
```

```nix
# flake.nix
{
  inputs = {
    nixpkgs.url = "nixpkgs/f4556d52b80b425717d8f1fc275d08952bddcbc9";
    flake-parts.url = "flake-parts";
  };

  outputs = { flake-parts, ... }@inputs:
    let
      makePkg = { lib, stdenv, cmake, ninja }:
        stdenv.mkDerivation {
          pname = "test";
          version = "0.1.0";
          nativeBuildInputs = [ cmake ];
          src = lib.cleanSource ./.;
        };

    in
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = inputs.nixpkgs.lib.systems.flakeExposed;

      perSystem = { system, config, pkgs, ... }: rec {
        packages.default = pkgs.callPackage makePkg {
          stdenv = pkgs.clangStdenv;
        };
        devShells.default = packages.default;

        _module.args.pkgs = import inputs.nixpkgs {
          inherit system;
        };
      };
    };
}
```

Tested on a x86_64-linux machine,
```console
$ nix build -L
warning: Git tree '/home/sharzy/tmp/test' is dirty
test> Running phase: unpackPhase
test> unpacking source archive /nix/store/ig2h78j0hwabsdnfx2y49mg6vz98xqgp-source
test> source root is source
test> Running phase: patchPhase
test> Running phase: updateAutotoolsGnuConfigScriptsPhase
test> Running phase: configurePhase
test> cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/0m0dprbkw27mqa4whgr6ccyk4jf5f4ib-test-0.1.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/0m0dprbkw27mqa4whgr6ccyk4jf5f4ib-test-0.1.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/0m0dprbkw27mqa4whgr6ccyk4jf5f4ib-test-0.1.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/0m0dprbkw27mqa4whgr6ccyk4jf5f4ib-test-0.1.0/share/doc/test -DCMAKE_INSTALL_INFODIR=/nix/store/0m0dprbkw27mqa4whgr6ccyk4jf5f4ib-test-0.1.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/0m0dprbkw27mqa4whgr6ccyk4jf5f4ib-test-0.1.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/0m0dprbkw27mqa4whgr6ccyk4jf5f4ib-test-0.1.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/0m0dprbkw27mqa4whgr6ccyk4jf5f4ib-test-0.1.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/0m0dprbkw27mqa4whgr6ccyk4jf5f4ib-test-0.1.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/0m0dprbkw27mqa4whgr6ccyk4jf5f4ib-test-0.1.0/lib -DCMAKE_STRIP=/nix/store/sqlnjj8c3n3si3sjnadhdbcwgrk97g2w-clang-wrapper-21.1.2/bin/strip -DCMAKE_RANLIB=/nix/store/sqlnjj8c3n3si3sjnadhdbcwgrk97g2w-clang-wrapper-21.1.2/bin/ranlib -DCMAKE_AR=/nix/store/sqlnjj8c3n3si3sjnadhdbcwgrk97g2w-clang-wrapper-21.1.2/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/0m0dprbkw27mqa4whgr6ccyk4jf5f4ib-test-0.1.0
test> -- The CXX compiler identification is Clang 21.1.2
test> -- Detecting CXX compiler ABI info
test> -- Detecting CXX compiler ABI info - done
test> -- Check for working CXX compiler: /nix/store/sqlnjj8c3n3si3sjnadhdbcwgrk97g2w-clang-wrapper-21.1.2/bin/clang++ - skipped
test> -- Detecting CXX compile features
test> -- Detecting CXX compile features - done
test> -- Configuring done (0.3s)
test> -- Generating done (0.0s)
test> CMake Warning:
test>   Manually-specified variables were not used by the project:
test> 
test>     BUILD_TESTING
test>     CMAKE_C_COMPILER
test>     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
test>     CMAKE_FIND_USE_PACKAGE_REGISTRY
test>     CMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY
test>     CMAKE_INSTALL_BINDIR
test>     CMAKE_INSTALL_DOCDIR
test>     CMAKE_INSTALL_INCLUDEDIR
test>     CMAKE_INSTALL_INFODIR
test>     CMAKE_INSTALL_LIBEXECDIR
test>     CMAKE_INSTALL_LOCALEDIR
test>     CMAKE_INSTALL_MANDIR
test>     CMAKE_INSTALL_SBINDIR
test> 
test> 
test> -- Build files have been written to: /build/source/build
test> cmake: enabled parallel building
test> cmake: enabled parallel installing
test> Running phase: buildPhase
test> build flags: -j24
test> [1/2] Building CXX object CMakeFiles/test.dir/test.cc.o
test> [2/2] Linking CXX static library libtest.a
test> FAILED: [code=127] libtest.a
test> : && /nix/store/w9jm660dykns6hzrdhxmqfywnc9ail8g-cmake-4.1.2/bin/cmake -E rm -f libtest.a && "CMAKE_CXX_COMPILER_AR-NOTFOUND" qc libtest.a  CMakeFiles/test.dir/test.cc.o && "CMAKE_CXX_COMPILER_RANLIB-NOTFOUND" libtest.a && :
test> sh: line 1: CMAKE_CXX_COMPILER_AR-NOTFOUND: command not found
test> ninja: build stopped: subcommand failed.
```

### Expected behaviour

It should build successfully.

### Additional context

When using clang, cmake tries to find bintools by the `llvm-` prefixed names.

https://github.com/Kitware/CMake/blob/47be8bcf72a592a69cc49fd3e43c6df6cb024c7a/Modules/Compiler/Clang-FindBinUtils.cmake#L26-L34

```cmake
find_program(CMAKE_${_CMAKE_PROCESSING_LANGUAGE}_COMPILER_AR NAMES
    "${_CMAKE_TOOLCHAIN_PREFIX}llvm-ar-${__version_x_y}"
    "${_CMAKE_TOOLCHAIN_PREFIX}llvm-ar-${__version_x}"
    "${_CMAKE_TOOLCHAIN_PREFIX}llvm-ar${__version_x}"
    "${_CMAKE_TOOLCHAIN_PREFIX}llvm-ar"
    HINTS ${__clang_hints}
    NO_CMAKE_PATH NO_CMAKE_ENVIRONMENT_PATH
    DOC "LLVM archiver"
)
```
 But clangStdenv only provides wrapped bintools without `llvm-` prefix. Therefore the above `find_program` call fails silently and leaves a `CMAKE_CXX_COMPILER_AR-NOTFOUND` value. But I have not yet figured out how LTO relates to this issue.


If we remove LTO
```diff
diff --git a/CMakeLists.txt b/CMakeLists.txt
index d40a106..e8d0ea4 100644
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -2,8 +2,6 @@ cmake_minimum_required(VERSION 3.12)
 
 project(test LANGUAGES CXX)
 
-set(CMAKE_INTERPROCEDURAL_OPTIMIZATION TRUE)
-
 add_library(test test.cc)
 
 install(TARGETS test)
```

or use gcc

```diff
diff --git a/flake.nix b/flake.nix
index d32d31e..59a16f5 100644
--- a/flake.nix
+++ b/flake.nix
@@ -20,7 +20,6 @@
 
       perSystem = { system, config, pkgs, ... }: rec {
         packages.default = pkgs.callPackage makePkg {
-          stdenv = pkgs.clangStdenv;
         };
         devShells.default = packages.default;
```

It builds successfully.

Another possible fix is to add llvm-ar and llvm-ranlib to $PATH,

```diff
diff --git a/flake.nix b/flake.nix
index d32d31e..7c5bd07 100644
--- a/flake.nix
+++ b/flake.nix
@@ -6,11 +6,11 @@
 
   outputs = { flake-parts, ... }@inputs:
     let
-      makePkg = { lib, stdenv, cmake, ninja }:
+      makePkg = { lib, stdenv, cmake, ninja, llvmPackages }:
         stdenv.mkDerivation {
           pname = "test";
           version = "0.1.0";
-          nativeBuildInputs = [ cmake ninja ];
+          nativeBuildInputs = [ cmake ninja llvmPackages.bintools-unwrapped ];
           src = lib.cleanSource ./.;
         };
 ```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.62, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - channels(sharzy): `""`
 - nixpkgs: `/nix/store/nv0f6mcdixfwhjqxnnrk3iwfvkgbrxjl-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/473162
