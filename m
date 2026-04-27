From: "rkjnsn" <rkjnsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lldb: fails to build if nix store has more than two path components
Date: Mon, 27 Apr 2026 18:36:08 +0000
Message-ID: <514130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514130
X-GitHub-Login: rkjnsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

[lldb/default.nix](https://github.com/NixOS/nixpkgs/blob/0726a0ecb6d4e08f6adced58726b95db924cef57/pkgs/development/compilers/llvm/common/lldb/default.nix#L119) currently has the following:

`(lib.cmakeFeature "CLANG_RESOURCE_DIR" "../../../../${lib.getLib libclang}")`

Since `lib.getLib libclang` yields an absolute path, this only works if the nix store location has two path components (like the default /nix/store).

To support other configurations, it should probably be something like this (assuming it can't just be specified as an absolute path):

`(lib.cmakeFeature "CLANG_RESOURCE_DIR" "../../${lib.removePrefix builtins.storeDir (lib.getLib libclang)}")`

### Steps to reproduce

`NIX_STORE_DIR=$HOME/test-nix/store NIX_STATE_DIR=$HOME/test-nix/state NIX_LOG_DIR=$HOME/test-nix/log nix-build '<nixpkgs>' -A lldb`

### Expected behaviour

lldb should build successfully

### Screenshots

_No response_

### Relevant log output
```console
lldb> Running phase: unpackPhase
lldb> unpacking source archive /home/rkjnsn/test-nix/store/n93aaiavlwfd4xcn2y61rya0hpvg65pa-lldb-src-21.1.7
lldb> source root is lldb-src-21.1.7/lldb
lldb> Running phase: patchPhase
lldb> applying patch /home/rkjnsn/test-nix/store/19rx5ylgfx8j16y5d74gmszgvw4vywki-gnu-install-dirs.patch
lldb> patching file bindings/lua/CMakeLists.txt
lldb> Hunk #1 succeeded at 53 with fuzz 2 (offset -3 lines).
lldb> patching file bindings/python/CMakeLists.txt
lldb> Hunk #1 succeeded at 165 (offset 5 lines).
lldb> patching file cmake/modules/AddLLDB.cmake
lldb> Hunk #1 succeeded at 106 (offset -3 lines).
lldb> patching file tools/intel-features/CMakeLists.txt
lldb> patching file source/API/CMakeLists.txt
lldb> Hunk #1 succeeded at 150 (offset 35 lines).
lldb> Running phase: updateAutotoolsGnuConfigScriptsPhase
lldb> Running phase: configurePhase
lldb> cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/home/rkjnsn/test-nix/store/k7m4jl58k3qp65xdvz05ia2yckd9imi6-lldb-21.1.7/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/home/rkjnsn/test-nix/store/k7m4jl58k3qp65xdvz05ia2yckd9imi6-lldb-21.1.7/libexec -DCMAKE_INSTALL_LIBDIR=/home/rkjnsn/test-nix/store/k7m4jl58k3qp65xdvz05ia2yckd9imi6-lldb-21.1.7/lib -DCMAKE_INSTALL_DOCDIR=/home/rkjnsn/test-nix/store/k7m4jl58k3qp65xdvz05ia2yckd9imi6-lldb-21.1.7/share/doc/lldb -DCMAKE_INSTALL_INFODIR=/home/rkjnsn/test-nix/store/k7m4jl58k3qp65xdvz05ia2yckd9imi6-lldb-21.1.7/share/info -DCMAKE_INSTALL_MANDIR=/home/rkjnsn/test-nix/store/k7m4jl58k3qp65xdvz05ia2yckd9imi6-lldb-21.1.7/share/man -DCMAKE_INSTALL_INCLUDEDIR=/home/rkjnsn/test-nix/store/b75z3p2waqa0vqhzkyvfbx2x31jcd24c-lldb-21.1.7-dev/include -DCMAKE_INSTALL_SBINDIR=/home/rkjnsn/test-nix/store/k7m4jl58k3qp65xdvz05ia2yckd9imi6-lldb-21.1.7/sbin -DCMAKE_INSTALL_BINDIR=/home/rkjnsn/test-nix/store/k7m4jl58k3qp65xdvz05ia2yckd9imi6-lldb-21.1.7/bin -DCMAKE_INSTALL_NAME_DIR=/home/rkjnsn/test-nix/store/k7m4jl58k3qp65xdvz05ia2yckd9imi6-lldb-21.1.7/lib -DCMAKE_STRIP=/home/rkjnsn/test-nix/store/76c3bf5hchgv2snfjgw2ijmr9vvpn29z-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/home/rkjnsn/test-nix/store/76c3bf5hchgv2snfjgw2ijmr9vvpn29z-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/home/rkjnsn/test-nix/store/76c3bf5hchgv2snfjgw2ijmr9vvpn29z-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/home/rkjnsn/test-nix/store/k7m4jl58k3qp65xdvz05ia2yckd9imi6-lldb-21.1.7 -DLLDB_INCLUDE_TESTS:BOOL=FALSE -DLLVM_ENABLE_RTTI:BOOL=FALSE -DClang_DIR:STRING=/home/rkjnsn/test-nix/store/j8633pj5pv6r15zapyja6xqn1p13g7mg-clang-21.1.7-dev/lib/cmake -DLLVM_EXTERNAL_LIT:STRING=/home/rkjnsn/test-nix/store/nxsa4bj1i9qxlfcpv47v50i7grm3n6qj-python3.13-lit-18.1.8/bin/lit -DCLANG_RESOURCE_DIR:STRING=../../../..//home/rkjnsn/test-nix/store/8zjd4yvxp282693mkyxazhxwxj3mh6i4-clang-21.1.7-lib -DLLDB_CODESIGN_IDENTITY:STRING=
lldb> -- The C compiler identification is GNU 14.3.0
lldb> -- The CXX compiler identification is GNU 14.3.0
lldb> -- Detecting C compiler ABI info
lldb> -- Detecting C compiler ABI info - done
lldb> -- Check for working C compiler: /home/rkjnsn/test-nix/store/76c3bf5hchgv2snfjgw2ijmr9vvpn29z-gcc-wrapper-14.3.0/bin/gcc - skipped
lldb> -- Detecting C compile features
lldb> -- Detecting C compile features - done
lldb> -- Detecting CXX compiler ABI info
lldb> -- Detecting CXX compiler ABI info - done
lldb> -- Check for working CXX compiler: /home/rkjnsn/test-nix/store/76c3bf5hchgv2snfjgw2ijmr9vvpn29z-gcc-wrapper-14.3.0/bin/g++ - skipped
lldb> -- Detecting CXX compile features
lldb> -- Detecting CXX compile features - done
lldb> -- Could NOT find FFI (missing: FFI_LIBRARIES HAVE_FFI_CALL)
lldb> -- Found ZLIB: /home/rkjnsn/test-nix/store/20iwkaakc6c8azszn71rnmadj1q2fb0p-zlib-1.3.2/lib/libz.so (found version "1.3.2")
lldb> -- Found LibXml2: /home/rkjnsn/test-nix/store/vw6y2j3r1vv3yvh465s4p43ass54pwpg-libxml2-2.15.1/lib/libxml2.so (found version "2.15.1")
lldb> -- Could NOT find FFI (missing: FFI_LIBRARIES HAVE_FFI_CALL)
lldb> -- Linker detection: GNU ld
lldb> -- Performing Test C_SUPPORTS_FPIC
lldb> -- Performing Test C_SUPPORTS_FPIC - Success
lldb> -- Performing Test CXX_SUPPORTS_FPIC
lldb> -- Performing Test CXX_SUPPORTS_FPIC - Success
lldb> -- Building with -fPIC
lldb> -- Performing Test C_SUPPORTS_FNO_SEMANTIC_INTERPOSITION
lldb> -- Performing Test C_SUPPORTS_FNO_SEMANTIC_INTERPOSITION - Success
lldb> -- Performing Test CXX_SUPPORTS_FNO_SEMANTIC_INTERPOSITION
lldb> -- Performing Test CXX_SUPPORTS_FNO_SEMANTIC_INTERPOSITION - Success
lldb> -- Performing Test SUPPORTS_FVISIBILITY_INLINES_HIDDEN_FLAG
lldb> -- Performing Test SUPPORTS_FVISIBILITY_INLINES_HIDDEN_FLAG - Success
lldb> -- Performing Test CXX_SUPPORTS_SUGGEST_OVERRIDE_FLAG
lldb> -- Performing Test CXX_SUPPORTS_SUGGEST_OVERRIDE_FLAG - Success
lldb> -- Performing Test CXX_WSUGGEST_OVERRIDE_ALLOWS_ONLY_FINAL
lldb> -- Performing Test CXX_WSUGGEST_OVERRIDE_ALLOWS_ONLY_FINAL - Success
lldb> -- Performing Test C_WCOMMENT_ALLOWS_LINE_WRAP
lldb> -- Performing Test C_WCOMMENT_ALLOWS_LINE_WRAP - Failed
lldb> -- Performing Test C_SUPPORTS_CTAD_MAYBE_UNSPPORTED_FLAG
lldb> -- Performing Test C_SUPPORTS_CTAD_MAYBE_UNSPPORTED_FLAG - Failed
lldb> -- Performing Test CXX_SUPPORTS_CTAD_MAYBE_UNSPPORTED_FLAG
lldb> -- Performing Test CXX_SUPPORTS_CTAD_MAYBE_UNSPPORTED_FLAG - Success
lldb> -- Performing Test LINKER_SUPPORTS_COLOR_DIAGNOSTICS
lldb> -- Performing Test LINKER_SUPPORTS_COLOR_DIAGNOSTICS - Failed
lldb> -- Looking for os_signpost_interval_begin
lldb> -- Looking for os_signpost_interval_begin - not found
lldb> -- Performing Test HAVE_CXX_ATOMICS_WITHOUT_LIB
lldb> -- Performing Test HAVE_CXX_ATOMICS_WITHOUT_LIB - Success
lldb> -- Performing Test HAVE_CXX_ATOMICS64_WITHOUT_LIB
lldb> -- Performing Test HAVE_CXX_ATOMICS64_WITHOUT_LIB - Success
lldb> -- Performing Test LLVM_HAS_ATOMICS
lldb> -- Performing Test LLVM_HAS_ATOMICS - Success
lldb> CMake Error at cmake/modules/LLDBStandalone.cmake:145 (message):
lldb>   Expected directory for clang-resource-headers not found:
lldb>   /home/rkjnsn/test-nix/store/j8633pj5pv6r15zapyja6xqn1p13g7mg-clang-21.1.7-dev/lib/cmake/clang/../../..//bin/../../../../home/rkjnsn/test-nix/store/8zjd4yvxp282693mkyxazhxwxj3mh6i4-clang-21.1.7-lib
lldb> Call Stack (most recent call first):
lldb>   CMakeLists.txt:35 (include)
lldb> 
lldb> -- Configuring incomplete, errors occurred!
error: builder for '/home/rkjnsn/test-nix/store/ack4ahjx6lw6jsy4g8sa92hnbvr527vn-lldb-21.1.7.drv' failed with exit code 1
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.82, NixOS, 25.11 (Xantusia), 25.11.9840.a4bf06618f0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/rkjnsn/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/rkjnsn/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/rkjnsn/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/rkjnsn/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/gdxrycycvhnhgg13rqmhmcfv16bbl7s0-lix-2.93.3/share`
 - channels(root): `""`
 - channels(rkjnsn): `"nixos-22.05-22.05, nixos-unstable"`
 - nixpkgs: `/var/lib/nix-channels/nixpkgs`

### Notify maintainers

@RossComputerGuy @alyssais @Ericson2314 @emilazy @rrbutani @sternenseemann @balsoft @infinisil @pyrox0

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
GitHub: https://github.com/NixOS/nixpkgs/issues/514130
