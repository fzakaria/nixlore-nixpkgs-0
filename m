From: "aschoettler" <aschoettler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: direnv
Date: Sat, 15 Nov 2025 01:26:31 +0000
Message-ID: <461781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461781
X-GitHub-Login: aschoettler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- This fails:
  ```
  nix build github:NixOS/nixpkgs/c5ae371f1a6a7fd27823bc500d9390b38c05fa55#legacyPackages.aarch64-darwin.direnv
  ```
- or simply run, on apple silicon:
  ```
  nix build nixpkgs#direnv
  ```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
these 2 derivations will be built:
  /nix/store/7wsllizlpr74l6wadmm0f17f46l8f4xh-fish-4.2.0.drv
  /nix/store/fm6axr1i47fqyjz8zw513waww9mrgdxl-direnv-2.37.1.drv
building '/nix/store/7wsllizlpr74l6wadmm0f17f46l8f4xh-fish-4.2.0.drv'...
fish> Using versionCheckHook
fish> Running phase: unpackPhase
fish> unpacking source archive /nix/store/nb85ii736bb2i3a2mav2knbprqc145xc-source
fish> source root is source
fish> Executing cargoSetupPostUnpackHook
fish> Finished cargoSetupPostUnpackHook
fish> Running phase: patchPhase
fish> applying patch /nix/store/1k9hcxkaz08gav8qjrcas5wwici2qqyr-disable_suid_test.patch
fish> patching file tests/checks/path.fish
fish> Hunk #1 succeeded at 132 (offset 15 lines).
fish> applying patch /nix/store/i29in2135z5ikrw0gmxgqnclipkz6xzv-nix-darwin-path.patch
fish> patching file share/config.fish
fish> Executing cargoSetupPostPatchHook
fish> Validating consistency between /nix/var/nix/builds/nix-5047-1732865246/source/Cargo.lock and /nix/var/nix/builds/nix-5047-1732865246/cargo-deps-vendor/Cargo.lock
fish> Finished cargoSetupPostPatchHook
fish> Running phase: updateAutotoolsGnuConfigScriptsPhase
fish> Running phase: configurePhase
fish> patching script interpreter paths in ./build_tools/git_version_gen.sh
fish> ./build_tools/git_version_gen.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ny5ngjbcqpn01bj3j8fxq1nbqiyaw78q-bash-5.3p3/bin/sh"
fish> patching script interpreter paths in ./tests/test_driver.py
fish> ./tests/test_driver.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/rx5lqd7cq6r9i77xv6qm42i9m5dnwq4w-python3-3.13.9-env/bin/python3"
fish> cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/d033xs4837sn1a64ibr33pdk6nfn4zv5-fish-4.2.0-doc/share/doc/fish -DCMAKE_INSTALL_INFODIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/lib -DCMAKE_STRIP=/nix/store/b0pmskfnq9b3vfqqn2zr0kfp3lj17zaw-clang-wrapper-21.1.2/bin/strip -DCMAKE_RANLIB=/nix/store/b0pmskfnq9b3vfqqn2zr0kfp3lj17zaw-clang-wrapper-21.1.2/bin/ranlib -DCMAKE_AR=/nix/store/b0pmskfnq9b3vfqqn2zr0kfp3lj17zaw-clang-wrapper-21.1.2/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0 -DCMAKE_INSTALL_DOCDIR:STRING=/nix/store/d033xs4837sn1a64ibr33pdk6nfn4zv5-fish-4.2.0-doc/share/doc/fish -DRust_CARGO_TARGET:STRING=aarch64-apple-darwin -DMAC_CODESIGN_ID:BOOL=FALSE
fish> -- The C compiler identification is Clang 21.1.2
fish> -- Detecting C compiler ABI info
fish> -- Detecting C compiler ABI info - done
fish> -- Check for working C compiler: /nix/store/b0pmskfnq9b3vfqqn2zr0kfp3lj17zaw-clang-wrapper-21.1.2/bin/clang - skipped
fish> -- Detecting C compile features
fish> -- Detecting C compile features - done
fish> -- Trying to use PCRE2 from the system
fish> -- Found Rust: /nix/store/58qfkg2idgx439l4mwxrd0hdxvrpqk0r-rustc-wrapper-1.90.0/bin/rustc
fish> -- The following features have been enabled:
fish> 
fish>  * Documentation, user manual and documentation
fish> 
fish> -- The following REQUIRED packages have been found:
fish> 
fish>  * Rust
fish> 
fish> -- Configuring done (0.5s)
fish> -- Generating done (0.0s)
fish> CMake Warning:
fish>   Manually-specified variables were not used by the project:
fish> 
fish>     CMAKE_CXX_COMPILER
fish>     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
fish>     MAC_CODESIGN_ID
fish> 
fish> 
fish> -- Build files have been written to: /nix/var/nix/builds/nix-5047-1732865246/source/build
fish> cmake: enabled parallel building
fish> cmake: enabled parallel installing
fish> Running phase: buildPhase
fish> build flags: -j10
fish> [0/2] Re-checking globbed directories...
fish> [0/10] cd /nix/var/nix/builds/nix-5047-1732865246/source && /nix/store/y5q690ckylx7w0ixjn2s2yf2w0bvvb69-cmake-4.1.2/bin/cmake -E env FISH_CMAKE_BINARY_DIR=/nix/var/nix/builds/nix-5047-1732865246/source/build PREFIX=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0 DOCDIR=/nix/store/d033xs4837sn1a64ibr33pdk6nfn4zv5-fish-4.2.0-doc/share/doc/fish DATADIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/share SYSCONFDIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/etc BINDIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/bin CARGO_TARGET_DIR=/nix/var/nix/builds/nix-5047-1732865246/source/build/cargo/build CARGO_BUILD_RUSTC=/nix/store/58qfkg2idgx439l4mwxrd0hdxvrpqk0r-rustc-wrapper-1.90.0/bin/rustc RUSTFLAGS=\  FISH_SPHINX=/nix/store/h0rpygqj9vjj0ngzq6j54bg0yd8gmkbq-python3.13-sphinx-8.2.3/bin/sphinx-build /nix/store/yplr33zihm2n3xy5f9qxvg700yjgzyqx-cargo-1.90.0/bin/cargo build --bin fish_indent --release  --target aarch64-apple-darwin --no-default-features --features=embed-data,localize-messages && /nix/store/y5q690ckylx7w0ixjn2s2yf2w0bvvb69-cmake-4.1.2/bin/cmake -E copy /nix/var/nix/builds/nix-5047-1732865246/source/build/cargo/build/aarch64-apple-darwin/release/fish_indent /nix/var/nix/builds/nix-5047-1732865246/source/build
fish>    Compiling libc v0.2.177
fish>    Compiling typenum v1.19.0
fish>    Compiling version_check v0.9.5
fish>    Compiling find-msvc-tools v0.1.4
fish>    Compiling shlex v1.3.0
fish>    Compiling rsconf v0.2.2
fish>    Compiling siphasher v1.0.1
fish>    Compiling memchr v2.7.6
fish>    Compiling proc-macro2 v1.0.101
fish>    Compiling rand_core v0.6.4
fish>    Compiling generic-array v0.14.9
fish>    Compiling rand v0.8.5
fish>    Compiling aho-corasick v1.1.3
fish>    Compiling phf_shared v0.12.1
fish>    Compiling phf_shared v0.11.3
fish>    Compiling regex-syntax v0.8.8
fish>    Compiling unicode-ident v1.0.20
fish>    Compiling option-ext v0.2.0
fish>    Compiling cfg-if v1.0.4
fish>    Compiling fastrand v2.3.0
fish>    Compiling quote v1.0.41
fish>    Compiling fish-gettext-mo-file-parser v0.0.0 (/nix/var/nix/builds/nix-5047-1732865246/source/crates/gettext-mo-file-parser)
fish>    Compiling phf_generator v0.12.1
fish>    Compiling phf_generator v0.11.3
fish>    Compiling bstr v1.12.0
fish>    Compiling jobserver v0.1.34
fish>    Compiling cpufeatures v0.2.17
fish>    Compiling block-buffer v0.10.4
fish>    Compiling cc v1.2.41
fish>    Compiling crypto-common v0.1.6
fish>    Compiling dirs-sys v0.5.0
fish>    Compiling digest v0.10.7
fish>    Compiling pkg-config v0.3.32
fish>    Compiling cfg_aliases v0.2.1
fish>    Compiling log v0.4.28
fish>    Compiling same-file v1.0.6
fish>    Compiling sha2 v0.10.9
fish>    Compiling walkdir v2.5.0
fish>    Compiling nix v0.30.1
fish>    Compiling regex-automata v0.4.13
fish>    Compiling dirs v6.0.0
fish>    Compiling phf_codegen v0.11.3
fish>    Compiling phf_codegen v0.12.1
fish>    Compiling autocfg v1.5.0
fish>    Compiling paste v1.0.15
fish>    Compiling num-traits v0.2.19
fish>    Compiling fish-build-helper v0.0.0 (/nix/var/nix/builds/nix-5047-1732865246/source/crates/build-helper)
fish>    Compiling terminfo v0.9.0
fish>    Compiling syn v2.0.107
fish>    Compiling shellexpand v3.1.1
fish>    Compiling pcre2-sys v0.2.9 (https://github.com/fish-shell/rust-pcre2?tag=0.2.9-utf32#85b7afba)
fish>    Compiling fish-build-man-pages v0.0.0 (/nix/var/nix/builds/nix-5047-1732865246/source/crates/build-man-pages)
fish>    Compiling fish-gettext-maps v0.0.0 (/nix/var/nix/builds/nix-5047-1732865246/source/crates/gettext-maps)
fish>    Compiling foldhash v0.1.5
fish>    Compiling allocator-api2 v0.2.21
fish>    Compiling globset v0.4.16
fish>    Compiling bitflags v2.10.0
fish>    Compiling equivalent v1.0.2
fish>    Compiling minimal-lexical v0.2.1
fish>    Compiling rust-embed-utils v8.8.0
fish>    Compiling nom v7.1.3
fish>    Compiling hashbrown v0.15.5
fish>    Compiling phf v0.11.3
fish>    Compiling phf v0.12.1
fish>    Compiling rust-embed-impl v8.8.0
fish>    Compiling fish v4.2.0 (/nix/var/nix/builds/nix-5047-1732865246/source)
fish>    Compiling unicode-width v0.2.2
fish>    Compiling fnv v1.0.7
fish>    Compiling unicode-segmentation v1.12.0
fish>    Compiling widestring v1.2.1
fish>    Compiling macro_rules_attribute-proc_macro v0.2.2
fish>    Compiling rust-embed v8.8.0
fish>    Compiling macro_rules_attribute v0.2.2
fish>    Compiling fish-tempfile v0.0.0 (/nix/var/nix/builds/nix-5047-1732865246/source/crates/tempfile)
fish>    Compiling lru v0.13.0
fish>    Compiling pcre2 v0.2.9 (https://github.com/fish-shell/rust-pcre2?tag=0.2.9-utf32#85b7afba)
fish>    Compiling errno v0.3.14
fish>    Compiling once_cell v1.21.3
fish>    Compiling fish-printf v0.2.1 (/nix/var/nix/builds/nix-5047-1732865246/source/crates/printf)
fish>     Finished `release` profile [optimized] target(s) in 39.54s
fish> [1/10] cd /nix/var/nix/builds/nix-5047-1732865246/source && /nix/var/nix/builds/nix-5047-1732865246/source/build_tools/git_version_gen.sh /nix/var/nix/builds/nix-5047-1732865246/source/build
fish> unknown
fish> [4/10] Linking C executable fish_test_helper
fish> ld: warning: dylib (/nix/store/zklb2hyc3dfr2krs7bnmarckv7sy47kk-gettext-0.25.1/lib/libintl.dylib) was built for newer macOS version (14.0) than being linked (11.0)
fish> [5/10] Building man pages with Sphinx
fish> [6/10] cd /nix/var/nix/builds/nix-5047-1732865246/source && /nix/store/y5q690ckylx7w0ixjn2s2yf2w0bvvb69-cmake-4.1.2/bin/cmake -E env FISH_CMAKE_BINARY_DIR=/nix/var/nix/builds/nix-5047-1732865246/source/build PREFIX=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0 DOCDIR=/nix/store/d033xs4837sn1a64ibr33pdk6nfn4zv5-fish-4.2.0-doc/share/doc/fish DATADIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/share SYSCONFDIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/etc BINDIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/bin CARGO_TARGET_DIR=/nix/var/nix/builds/nix-5047-1732865246/source/build/cargo/build CARGO_BUILD_RUSTC=/nix/store/58qfkg2idgx439l4mwxrd0hdxvrpqk0r-rustc-wrapper-1.90.0/bin/rustc RUSTFLAGS=\  FISH_SPHINX=/nix/store/h0rpygqj9vjj0ngzq6j54bg0yd8gmkbq-python3.13-sphinx-8.2.3/bin/sphinx-build /nix/store/yplr33zihm2n3xy5f9qxvg700yjgzyqx-cargo-1.90.0/bin/cargo build --bin fish --release  --target aarch64-apple-darwin --no-default-features --features=embed-data,localize-messages && /nix/store/y5q690ckylx7w0ixjn2s2yf2w0bvvb69-cmake-4.1.2/bin/cmake -E copy /nix/var/nix/builds/nix-5047-1732865246/source/build/cargo/build/aarch64-apple-darwin/release/fish /nix/var/nix/builds/nix-5047-1732865246/source/build
fish>    Compiling fish v4.2.0 (/nix/var/nix/builds/nix-5047-1732865246/source)
fish>     Finished `release` profile [optimized] target(s) in 24.12s
fish> [7/10] Building HTML documentation with Sphinx
fish> [8/10] cd /nix/var/nix/builds/nix-5047-1732865246/source && /nix/store/y5q690ckylx7w0ixjn2s2yf2w0bvvb69-cmake-4.1.2/bin/cmake -E env FISH_CMAKE_BINARY_DIR=/nix/var/nix/builds/nix-5047-1732865246/source/build PREFIX=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0 DOCDIR=/nix/store/d033xs4837sn1a64ibr33pdk6nfn4zv5-fish-4.2.0-doc/share/doc/fish DATADIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/share SYSCONFDIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/etc BINDIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/bin CARGO_TARGET_DIR=/nix/var/nix/builds/nix-5047-1732865246/source/build/cargo/build CARGO_BUILD_RUSTC=/nix/store/58qfkg2idgx439l4mwxrd0hdxvrpqk0r-rustc-wrapper-1.90.0/bin/rustc RUSTFLAGS=\  FISH_SPHINX=/nix/store/h0rpygqj9vjj0ngzq6j54bg0yd8gmkbq-python3.13-sphinx-8.2.3/bin/sphinx-build /nix/store/yplr33zihm2n3xy5f9qxvg700yjgzyqx-cargo-1.90.0/bin/cargo build --bin fish_key_reader --release  --target aarch64-apple-darwin --no-default-features --features=embed-data,localize-messages && /nix/store/y5q690ckylx7w0ixjn2s2yf2w0bvvb69-cmake-4.1.2/bin/cmake -E copy /nix/var/nix/builds/nix-5047-1732865246/source/build/cargo/build/aarch64-apple-darwin/release/fish_key_reader /nix/var/nix/builds/nix-5047-1732865246/source/build
fish>    Compiling fish v4.2.0 (/nix/var/nix/builds/nix-5047-1732865246/source)
fish>     Finished `release` profile [optimized] target(s) in 6.63s
fish> buildPhase completed in 1 minutes 11 seconds
fish> Running phase: checkPhase
fish> check flags: -j10 fish_run_tests
fish> [0/2] Re-checking globbed directories...
fish> [0/5] cd /nix/var/nix/builds/nix-5047-1732865246/source && /nix/store/y5q690ckylx7w0ixjn2s2yf2w0bvvb69-cmake-4.1.2/bin/cmake -E env FISH_CMAKE_BINARY_DIR=/nix/var/nix/builds/nix-5047-1732865246/source/build PREFIX=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0 DOCDIR=/nix/store/d033xs4837sn1a64ibr33pdk6nfn4zv5-fish-4.2.0-doc/share/doc/fish DATADIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/share SYSCONFDIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/etc BINDIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/bin CARGO_TARGET_DIR=/nix/var/nix/builds/nix-5047-1732865246/source/build/cargo/build CARGO_BUILD_RUSTC=/nix/store/58qfkg2idgx439l4mwxrd0hdxvrpqk0r-rustc-wrapper-1.90.0/bin/rustc RUSTFLAGS=\  FISH_SPHINX=/nix/store/h0rpygqj9vjj0ngzq6j54bg0yd8gmkbq-python3.13-sphinx-8.2.3/bin/sphinx-build /nix/store/yplr33zihm2n3xy5f9qxvg700yjgzyqx-cargo-1.90.0/bin/cargo build --bin fish --release  --target aarch64-apple-darwin --no-default-features --features=embed-data,localize-messages && /nix/store/y5q690ckylx7w0ixjn2s2yf2w0bvvb69-cmake-4.1.2/bin/cmake -E copy /nix/var/nix/builds/nix-5047-1732865246/source/build/cargo/build/aarch64-apple-darwin/release/fish /nix/var/nix/builds/nix-5047-1732865246/source/build
fish>     Finished `release` profile [optimized] target(s) in 0.05s
fish> [1/5] cd /nix/var/nix/builds/nix-5047-1732865246/source && /nix/store/y5q690ckylx7w0ixjn2s2yf2w0bvvb69-cmake-4.1.2/bin/cmake -E env FISH_CMAKE_BINARY_DIR=/nix/var/nix/builds/nix-5047-1732865246/source/build PREFIX=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0 DOCDIR=/nix/store/d033xs4837sn1a64ibr33pdk6nfn4zv5-fish-4.2.0-doc/share/doc/fish DATADIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/share SYSCONFDIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/etc BINDIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/bin CARGO_TARGET_DIR=/nix/var/nix/builds/nix-5047-1732865246/source/build/cargo/build CARGO_BUILD_RUSTC=/nix/store/58qfkg2idgx439l4mwxrd0hdxvrpqk0r-rustc-wrapper-1.90.0/bin/rustc RUSTFLAGS=\  FISH_SPHINX=/nix/store/h0rpygqj9vjj0ngzq6j54bg0yd8gmkbq-python3.13-sphinx-8.2.3/bin/sphinx-build /nix/store/yplr33zihm2n3xy5f9qxvg700yjgzyqx-cargo-1.90.0/bin/cargo build --bin fish_indent --release  --target aarch64-apple-darwin --no-default-features --features=embed-data,localize-messages && /nix/store/y5q690ckylx7w0ixjn2s2yf2w0bvvb69-cmake-4.1.2/bin/cmake -E copy /nix/var/nix/builds/nix-5047-1732865246/source/build/cargo/build/aarch64-apple-darwin/release/fish_indent /nix/var/nix/builds/nix-5047-1732865246/source/build
fish>     Finished `release` profile [optimized] target(s) in 0.04s
fish> [2/5] cd /nix/var/nix/builds/nix-5047-1732865246/source && /nix/store/y5q690ckylx7w0ixjn2s2yf2w0bvvb69-cmake-4.1.2/bin/cmake -E env FISH_CMAKE_BINARY_DIR=/nix/var/nix/builds/nix-5047-1732865246/source/build PREFIX=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0 DOCDIR=/nix/store/d033xs4837sn1a64ibr33pdk6nfn4zv5-fish-4.2.0-doc/share/doc/fish DATADIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/share SYSCONFDIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/etc BINDIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/bin CARGO_TARGET_DIR=/nix/var/nix/builds/nix-5047-1732865246/source/build/cargo/build CARGO_BUILD_RUSTC=/nix/store/58qfkg2idgx439l4mwxrd0hdxvrpqk0r-rustc-wrapper-1.90.0/bin/rustc RUSTFLAGS=\  FISH_SPHINX=/nix/store/h0rpygqj9vjj0ngzq6j54bg0yd8gmkbq-python3.13-sphinx-8.2.3/bin/sphinx-build /nix/store/yplr33zihm2n3xy5f9qxvg700yjgzyqx-cargo-1.90.0/bin/cargo build --bin fish_key_reader --release  --target aarch64-apple-darwin --no-default-features --features=embed-data,localize-messages && /nix/store/y5q690ckylx7w0ixjn2s2yf2w0bvvb69-cmake-4.1.2/bin/cmake -E copy /nix/var/nix/builds/nix-5047-1732865246/source/build/cargo/build/aarch64-apple-darwin/release/fish_key_reader /nix/var/nix/builds/nix-5047-1732865246/source/build
fish>     Finished `release` profile [optimized] target(s) in 0.04s
fish> [3/5] cd /nix/var/nix/builds/nix-5047-1732865246/source && /nix/var/nix/builds/nix-5047-1732865246/source/tests/test_driver.py /nix/var/nix/builds/nix-5047-1732865246/source/build && env FISH_CMAKE_BINARY_DIR=/nix/var/nix/builds/nix-5047-1732865246/source/build PREFIX=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0 DOCDIR=/nix/store/d033xs4837sn1a64ibr33pdk6nfn4zv5-fish-4.2.0-doc/share/doc/fish DATADIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/share SYSCONFDIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/etc BINDIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/bin CARGO_TARGET_DIR=/nix/var/nix/builds/nix-5047-1732865246/source/build/cargo/build CARGO_BUILD_RUSTC=/nix/store/58qfkg2idgx439l4mwxrd0hdxvrpqk0r-rustc-wrapper-1.90.0/bin/rustc RUSTFLAGS=\  FISH_SPHINX=/nix/store/h0rpygqj9vjj0ngzq6j54bg0yd8gmkbq-python3.13-sphinx-8.2.3/bin/sphinx-build /nix/store/yplr33zihm2n3xy5f9qxvg700yjgzyqx-cargo-1.90.0/bin/cargo test --no-default-features --workspace --target-dir /nix/var/nix/builds/nix-5047-1732865246/source/build/cargo/build/aarch64-apple-darwin --target aarch64-apple-darwin --lib
fish> tests/pexpects/prompt_redraw_loop.py                             FAILED     187 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/prompt_redraw_loop.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-zywc0tdd
fish> tests/checks/rc-returned.fish                                    PASSED     802 ms
fish> tests/checks/tmux-invocation.fish                                SKIPPED
fish> tests/checks/for.fish                                            PASSED    1058 ms
fish> tests/checks/cmdsub-limit.fish                                   PASSED    1686 ms
fish> tests/checks/read.fish                                           PASSED     841 ms
fish> tests/pexpects/read.py                                           FAILED     183 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/read.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-hrbn84ni
fish> tests/checks/funced.fish                                         PASSED    1043 ms
fish> tests/checks/tmux-job.fish                                       SKIPPED
fish> tests/checks/realpath.fish                                       PASSED     825 ms
fish> tests/pexpects/scrollback.py                                     FAILED     178 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/scrollback.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc, control
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-nmsoo43u
fish> tests/checks/cmdsub.fish                                         PASSED    1573 ms
fish> tests/checks/function-definition.fish                            PASSED    1026 ms
fish> tests/checks/tmux-multiline-prompt.fish                          SKIPPED
fish> tests/checks/colon-delimited-var.fish                            PASSED    1546 ms
fish> tests/checks/redirect.fish                                       PASSED     815 ms
fish> tests/pexpects/set_color.py                                      FAILED     173 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/set_color.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-rncwkgm9
fish> tests/checks/function.fish                                       PASSED    1090 ms
fish> tests/checks/tmux-pager.fish                                     SKIPPED
fish> tests/checks/command-1.fish                                      PASSED    1519 ms
fish> tests/checks/regex-import.fish                                   PASSED     808 ms
fish> tests/pexpects/sigint.py                                         FAILED     169 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/sigint.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-y3_lwsrh
fish> tests/checks/functions.fish                                      PASSED    1075 ms
fish> tests/checks/tmux-prefix.fish                                    SKIPPED
fish> tests/checks/command-2.fish                                      PASSED    1493 ms
fish> tests/checks/return.fish                                         PASSED     753 ms
fish> tests/pexpects/status.py                                         FAILED     163 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/status.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-0klrcmn6
fish> tests/checks/git.fish                                            SKIPPED
fish> tests/checks/tmux-prompt.fish                                    SKIPPED
fish> tests/checks/command-not-found.fish                              PASSED    1575 ms
fish> tests/checks/scoping.fish                                        PASSED     793 ms
fish> tests/pexpects/stdin_nonblocking.py                              FAILED     158 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/stdin_nonblocking.py", line 3, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-2vm68d9i
fish> tests/checks/glob.fish                                           PASSED     990 ms
fish> tests/checks/tmux-read.fish                                      SKIPPED
fish> tests/checks/command-vars-persist.fish                           PASSED    1464 ms
fish> tests/checks/self-signal-usr1.fish                               PASSED     734 ms
fish> tests/pexpects/terminal.py                                       FAILED     154 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/terminal.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-7em00m11
fish> tests/checks/tmux-scrollback.fish                                SKIPPED
fish> tests/checks/commandline.fish                                    PASSED    1534 ms
fish> tests/checks/set.fish                                            PASSED     775 ms
fish> tests/pexpects/torn_escapes.py                                   FAILED     149 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/torn_escapes.py", line 6, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-swie36y2
fish> tests/checks/history.fish                                        PASSED    1050 ms
fish> tests/checks/tmux-signal.fish                                    SKIPPED
fish> tests/checks/complete-group-order.fish                           PASSED    1432 ms
fish> tests/checks/set_color.fish                                      PASSED     758 ms
fish> tests/checks/indent.fish                                         PASSED     976 ms
fish> tests/checks/tmux-transient-prompt.fish                          SKIPPED
fish> tests/checks/complete.fish                                       PASSED    1507 ms
fish> tests/checks/setenv.fish                                         PASSED     746 ms
fish> tests/checks/tmux-vi-key-bindings.fish                           SKIPPED
fish> tests/checks/init-command-2.fish                                 PASSED     963 ms
fish> tests/checks/complete_directories.fish                           PASSED    1400 ms
fish> tests/checks/init-command-mix-ordering.fish                      PASSED     959 ms
fish> tests/checks/tmux-wrapping.fish                                  SKIPPED
fish> tests/checks/completion-autoload-tombstone.fish                  PASSED    1393 ms
fish> tests/checks/init-command-mix.fish                               PASSED     955 ms
fish> tests/checks/trace.fish                                          PASSED     407 ms
fish> tests/checks/init-command.fish                                   PASSED     951 ms
fish> tests/checks/contains_opt.fish                                   PASSED    1465 ms
fish> tests/checks/slices.fish                                         PASSED     717 ms
fish> tests/checks/init-unreadable-cwd.fish                            PASSED     946 ms
fish> tests/checks/trap_print.fish                                     PASSED     380 ms
fish> tests/checks/count.fish                                          PASSED    1374 ms
fish> tests/checks/source.fish                                         PASSED     709 ms
fish> tests/checks/invocation.fish                                     PASSED    1010 ms
fish> tests/checks/type.fish                                           PASSED     393 ms
fish> tests/checks/create-base-directories.fish                        PASSED    1366 ms
fish> tests/checks/ulimit.fish                                         PASSED     388 ms
fish> tests/checks/deep-cmdsub.fish                                    PASSED    1361 ms
fish> tests/checks/job-control-not-a-tty.fish                          PASSED     933 ms
fish> tests/checks/umask.fish                                          PASSED     383 ms
fish> tests/checks/default-setup-path.fish                             PASSED    1353 ms
fish> tests/checks/job-ids.fish                                        PASSED     929 ms
fish> tests/checks/variable-assignment.fish                            PASSED     376 ms
fish> tests/checks/directory-redirect.fish                             PASSED    1432 ms
fish> tests/checks/stack-overflow.fish                                 PASSED     680 ms
fish> tests/checks/jobs-are-escaped.fish                               PASSED     924 ms
fish> tests/checks/vars_as_commands.fish                               PASSED     370 ms
fish> tests/checks/status-command.fish                                 PASSED     652 ms
fish> tests/checks/version.fish                                        PASSED     347 ms
fish> tests/checks/disown.fish                                         PASSED    1413 ms
fish> tests/checks/status-value.fish                                   PASSED     667 ms
fish> tests/checks/line-continuation.fish                              PASSED     915 ms
fish> tests/checks/vi.fish                                             PASSED     343 ms
fish> tests/checks/empty.fish                                          PASSED    1324 ms
fish> tests/checks/status.fish                                         PASSED     661 ms
fish> tests/checks/line-number.fish                                    PASSED     975 ms
fish> tests/checks/env.fish                                            PASSED    1317 ms
fish> tests/checks/string-advanced.fish                                PASSED     631 ms
fish> tests/checks/locale-numeric.fish                                 SKIPPED
fish> tests/checks/wildcard.fish                                       PASSED     350 ms
fish> tests/checks/eval.fish                                           PASSED    1393 ms
fish> tests/checks/string.fish                                         PASSED     649 ms
fish> tests/checks/locale.fish                                         PASSED     896 ms
fish> tests/checks/wraps.fish                                          PASSED     345 ms
fish> tests/checks/exec.fish                                           PASSED    1384 ms
fish> tests/checks/switch.fish                                         PASSED     621 ms
fish> tests/checks/loops.fish                                          PASSED     958 ms
fish> tests/checks/zero_based_array.fish                               PASSED     340 ms
fish> tests/checks/exit-status-with-closing-stderr.fish                PASSED    1295 ms
fish> tests/checks/symlinks-not-overwritten.fish                       PASSED     591 ms
fish> tests/pexpects/abbrs.py                                          FAILED     334 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/abbrs.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-9zstn4hi
fish> tests/checks/expansion.fish                                      PASSED    1372 ms
fish> tests/checks/syntax-error-location.fish                          PASSED     610 ms
fish> tests/checks/__fish_macos_set_env.fish                           PASSED    1687 ms
fish> tests/pexpects/autosuggest.py                                    FAILED     317 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/autosuggest.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-_w4pdaxz
fish> tests/checks/export.fish                                         PASSED    1281 ms
fish> tests/checks/test-posix.fish                                     PASSED     600 ms
fish> tests/checks/abbr.fish                                           PASSED    1771 ms
fish> tests/pexpects/bind.py                                           FAILED     307 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/bind.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-jht0qszc
fish> tests/checks/test.fish                                           PASSED     595 ms
fish> tests/checks/alias.fish                                          PASSED    1676 ms
fish> tests/pexpects/bind_mode_events.py                               FAILED     296 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/bind_mode_events.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-3pghd1at
fish> tests/checks/features-ampersand-nobg-in-token1.fish              PASSED    1267 ms
fish> tests/checks/threads.fish                                        PASSED     560 ms
fish> tests/checks/andandoror.fish                                     PASSED    1762 ms
fish> tests/checks/no-config.fish                                      PASSED     874 ms
fish> tests/pexpects/cancel_event.py                                   FAILED     285 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/cancel_event.py", line 3, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-49ng_uix
fish> tests/checks/features-nocaret1.fish                              PASSED    1261 ms
fish> tests/checks/time.fish                                           PASSED     579 ms
fish> tests/checks/andor.fish                                          PASSED    1758 ms
fish> tests/checks/no-execute.fish                                     PASSED     926 ms
fish> tests/pexpects/commandline.py                                    FAILED     276 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/commandline.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc, control
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-l3_xve66
fish> tests/checks/features-nocaret2.fish                              PASSED    1256 ms
fish> tests/checks/tmux-abbr.fish                                      SKIPPED
fish> tests/checks/argparse.fish                                       PASSED    1757 ms
fish> tests/pexpects/complete-group-order.py                           FAILED     268 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/complete-group-order.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-y608o_zl
fish> tests/checks/features-nocaret3.fish                              PASSED    1252 ms
fish> tests/checks/tmux-autosuggestion-multiline-resizing-prompt.fish  SKIPPED
fish> tests/checks/autoload.fish                                       PASSED    1651 ms
fish> tests/checks/not.fish                                            PASSED     917 ms
fish> tests/pexpects/complete.py                                       FAILED     261 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/complete.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc, control
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-smjt89ao
fish> tests/checks/features-nocaret4.fish                              PASSED    1248 ms
fish> tests/checks/tmux-autosuggestion-multiline-resizing-window.fish  SKIPPED
fish> tests/checks/bad-option.fish                                     PASSED    1740 ms
fish> tests/checks/nuls.fish                                           PASSED     860 ms
fish> tests/pexpects/cursor_selection.py                               FAILED     253 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/cursor_selection.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-irdvsbml
fish> tests/checks/features-percent-self1.fish                         PASSED    1243 ms
fish> tests/checks/tmux-autosuggestion-multiline.fish                  SKIPPED
fish> tests/checks/basic.fish                                          PASSED    1736 ms
fish> tests/pexpects/disable_mouse.py                                  FAILED     246 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/disable_mouse.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-agasuutc
fish> tests/checks/fish_user_paths.fish                                PASSED    1083 ms
fish> tests/checks/features-percent-self2.fish                         PASSED    1236 ms
fish> tests/checks/tmux-autosuggestion.fish                            SKIPPED
fish> tests/checks/bg.fish                                             PASSED    1729 ms
fish> tests/pexpects/eval-stack-overflow.py                            FAILED     239 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/eval-stack-overflow.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-76j2f63i
fish> tests/checks/features-qmark1.fish                                PASSED    1206 ms
fish> tests/checks/tmux-bind.fish                                      SKIPPED
fish> tests/checks/pipestatus.fish                                     PASSED     898 ms
fish> tests/pexpects/exit_nohang.py                                    FAILED     234 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/exit_nohang.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-xd1g08hy
fish> tests/checks/features-qmark2.fish                                PASSED    1179 ms
fish> tests/checks/tmux-bind2.fish                                     SKIPPED
fish> tests/checks/braces.fish                                         PASSED    1719 ms
fish> tests/pexpects/fkr.py                                            FAILED     229 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/fkr.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-voknb8a_
fish> tests/checks/features-string-backslashes-off.fish                PASSED    1156 ms
fish> tests/checks/tmux-commandline.fish                               SKIPPED
fish> tests/checks/broken-config.fish                                  PASSED    1713 ms
fish> tests/pexpects/generic.py                                        FAILED     223 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/generic.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-enep5ldo
fish> tests/checks/features-string-backslashes.fish                    PASSED    1152 ms
fish> tests/checks/tmux-complete.fish                                  SKIPPED
fish> tests/checks/build-info.fish                                     PASSED    1618 ms
fish> tests/checks/print-help.fish                                     SKIPPED
fish> tests/pexpects/histfile.py                                       FAILED     217 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/histfile.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-0g8ivd93
fish> tests/checks/fg.fish                                             PASSED    1227 ms
fish> tests/checks/tmux-complete2.fish                                 SKIPPED
fish> tests/checks/builtinbuiltin.fish                                 PASSED    1705 ms
fish> tests/checks/printf.fish                                         PASSED     877 ms
fish> tests/pexpects/isatty.py                                         FAILED     211 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/isatty.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-lax323ve
fish> tests/checks/fish_add_path.fish                                  PASSED    1144 ms
fish> tests/checks/tmux-empty-prompt.fish                              SKIPPED
fish> tests/checks/caller-exit.fish                                    PASSED    1611 ms
fish> tests/checks/prompt.fish                                         PASSED     824 ms
fish> tests/pexpects/nullterm.py                                       FAILED     206 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/nullterm.py", line 3, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-z5a33bat
fish> tests/checks/tmux-fish_config.fish                               SKIPPED
fish> tests/checks/caller-observer.fish                                PASSED    1607 ms
fish> tests/checks/psub.fish                                           PASSED     864 ms
fish> tests/pexpects/pipeline.py                                       FAILED     199 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/pipeline.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-c5o1bdg2
fish> tests/checks/fish_delta.fish                                     PASSED    1133 ms
fish> tests/checks/tmux-history-pager.fish                             SKIPPED
fish> tests/checks/random.fish                                         PASSED     856 ms
fish> tests/pexpects/postexec.py                                       FAILED     194 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/postexec.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-xvkawn58
fish> tests/checks/tmux-history-search.fish                            SKIPPED
fish> tests/checks/tmux-history-search2.fish                           SKIPPED
fish> tests/pexpects/tty_ownership.py                                  FAILED     150 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/tty_ownership.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-1huboxbi
fish> tests/pexpects/wildcard_tab.py                                   FAILED     136 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/wildcard_tab.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-7l2qy7dl
fish> tests/pexpects/undo.py                                           FAILED     146 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/undo.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-qsy1zmap
fish> tests/pexpects/wait.py                                           FAILED     141 ms
fish> Traceback (most recent call last):
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpects/wait.py", line 2, in <module>
fish>     from pexpect_helper import SpawnedProc
fish>   File "/nix/var/nix/builds/nix-5047-1732865246/source/tests/pexpect_helper.py", line 24, in <module>
fish>     import pexpect
fish> ModuleNotFoundError: No module named 'pexpect'
fish> Tmpdir is /nix/var/nix/builds/nix-5047-1732865246/fishtest-root-rzqrx0w3/fishtest-2k0tpgvr
fish> tests/checks/bind.fish                                           PASSED    1767 ms
fish> tests/checks/man.fish                                            SKIPPED
fish> tests/checks/po-files-up-to-date.fish                            SKIPPED
fish> tests/checks/math.fish                                           PASSED     987 ms
fish> tests/checks/fish_config.fish                                    SKIPPED
fish> tests/checks/fish_update_completions.fish                        PASSED    1224 ms
fish> tests/checks/config-paths-standalone.fish                        PASSED    1517 ms
fish> tests/checks/sphinx-markdown-changelog.fish                      SKIPPED
fish> tests/checks/message-localization.fish                           PASSED    1002 ms
fish> tests/checks/help-completions.fish                               PASSED    1132 ms
fish> tests/checks/signal.fish                                         PASSED     816 ms
fish> tests/checks/message-localization-tier-is-declared.fish          PASSED    1061 ms
fish> tests/checks/pipeline-pgroup.fish                                PASSED    1084 ms
fish> tests/checks/fds.fish                                            PASSED    1565 ms
fish> tests/checks/job-control-noninteractive.fish                     PASSED    1409 ms
fish> tests/checks/sigint.fish                                         PASSED    1140 ms
fish> tests/checks/sigint2.fish                                        PASSED    1207 ms
fish> tests/checks/disown-parent.fish                                  PASSED    2057 ms
fish> tests/checks/check-completions.fish                              PASSED    2346 ms
fish> tests/checks/noshebang.fish                                      PASSED    1961 ms
fish> tests/checks/po-files-well-formed.fish                           PASSED    1993 ms
fish> tests/checks/path.fish                                           PASSED    2133 ms
fish> tests/checks/trap.fish                                           PASSED    2087 ms
fish> tests/checks/wait.fish                                           PASSED    2849 ms
fish> tests/checks/sphinx-man.fish                                     PASSED    4737 ms
fish> tests/checks/jobs.fish                                           PASSED    5431 ms
fish> tests/checks/sphinx-html.fish                                    PASSED    6073 ms
fish> tests/checks/check-all-fish-files.fish                           PASSED    8674 ms
fish> 149 / 181 passed (34 skipped)
fish> Failed tests:
fish>     tests/pexpects/prompt_redraw_loop.py
fish>     tests/pexpects/read.py
fish>     tests/pexpects/scrollback.py
fish>     tests/pexpects/set_color.py
fish>     tests/pexpects/sigint.py
fish>     tests/pexpects/status.py
fish>     tests/pexpects/stdin_nonblocking.py
fish>     tests/pexpects/terminal.py
fish>     tests/pexpects/torn_escapes.py
fish>     tests/pexpects/abbrs.py
fish>     tests/pexpects/autosuggest.py
fish>     tests/pexpects/bind.py
fish>     tests/pexpects/bind_mode_events.py
fish>     tests/pexpects/cancel_event.py
fish>     tests/pexpects/commandline.py
fish>     tests/pexpects/complete-group-order.py
fish>     tests/pexpects/complete.py
fish>     tests/pexpects/cursor_selection.py
fish>     tests/pexpects/disable_mouse.py
fish>     tests/pexpects/eval-stack-overflow.py
fish>     tests/pexpects/exit_nohang.py
fish>     tests/pexpects/fkr.py
fish>     tests/pexpects/generic.py
fish>     tests/pexpects/histfile.py
fish>     tests/pexpects/isatty.py
fish>     tests/pexpects/nullterm.py
fish>     tests/pexpects/pipeline.py
fish>     tests/pexpects/postexec.py
fish>     tests/pexpects/tty_ownership.py
fish>     tests/pexpects/wildcard_tab.py
fish>     tests/pexpects/undo.py
fish>     tests/pexpects/wait.py
fish> FAILED: [code=1] CMakeFiles/fish_run_tests /nix/var/nix/builds/nix-5047-1732865246/source/build/CMakeFiles/fish_run_tests
fish> cd /nix/var/nix/builds/nix-5047-1732865246/source && /nix/var/nix/builds/nix-5047-1732865246/source/tests/test_driver.py /nix/var/nix/builds/nix-5047-1732865246/source/build && env FISH_CMAKE_BINARY_DIR=/nix/var/nix/builds/nix-5047-1732865246/source/build PREFIX=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0 DOCDIR=/nix/store/d033xs4837sn1a64ibr33pdk6nfn4zv5-fish-4.2.0-doc/share/doc/fish DATADIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/share SYSCONFDIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/etc BINDIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/bin CARGO_TARGET_DIR=/nix/var/nix/builds/nix-5047-1732865246/source/build/cargo/build CARGO_BUILD_RUSTC=/nix/store/58qfkg2idgx439l4mwxrd0hdxvrpqk0r-rustc-wrapper-1.90.0/bin/rustc RUSTFLAGS=\  FISH_SPHINX=/nix/store/h0rpygqj9vjj0ngzq6j54bg0yd8gmkbq-python3.13-sphinx-8.2.3/bin/sphinx-build /nix/store/yplr33zihm2n3xy5f9qxvg700yjgzyqx-cargo-1.90.0/bin/cargo test --no-default-features --workspace --target-dir /nix/var/nix/builds/nix-5047-1732865246/source/build/cargo/build/aarch64-apple-darwin --target aarch64-apple-darwin --lib
fish> ninja: build stopped: subcommand failed.
error: Cannot build '/nix/store/7wsllizlpr74l6wadmm0f17f46l8f4xh-fish-4.2.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/d033xs4837sn1a64ibr33pdk6nfn4zv5-fish-4.2.0-doc
         /nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0
       Last 25 log lines:
       >     tests/pexpects/autosuggest.py
       >     tests/pexpects/bind.py
       >     tests/pexpects/bind_mode_events.py
       >     tests/pexpects/cancel_event.py
       >     tests/pexpects/commandline.py
       >     tests/pexpects/complete-group-order.py
       >     tests/pexpects/complete.py
       >     tests/pexpects/cursor_selection.py
       >     tests/pexpects/disable_mouse.py
       >     tests/pexpects/eval-stack-overflow.py
       >     tests/pexpects/exit_nohang.py
       >     tests/pexpects/fkr.py
       >     tests/pexpects/generic.py
       >     tests/pexpects/histfile.py
       >     tests/pexpects/isatty.py
       >     tests/pexpects/nullterm.py
       >     tests/pexpects/pipeline.py
       >     tests/pexpects/postexec.py
       >     tests/pexpects/tty_ownership.py
       >     tests/pexpects/wildcard_tab.py
       >     tests/pexpects/undo.py
       >     tests/pexpects/wait.py
       > FAILED: [code=1] CMakeFiles/fish_run_tests /nix/var/nix/builds/nix-5047-1732865246/source/build/CMakeFiles/fish_run_tests
       > cd /nix/var/nix/builds/nix-5047-1732865246/source && /nix/var/nix/builds/nix-5047-1732865246/source/tests/test_driver.py /nix/var/nix/builds/nix-5047-1732865246/source/build && env FISH_CMAKE_BINARY_DIR=/nix/var/nix/builds/nix-5047-1732865246/source/build PREFIX=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0 DOCDIR=/nix/store/d033xs4837sn1a64ibr33pdk6nfn4zv5-fish-4.2.0-doc/share/doc/fish DATADIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/share SYSCONFDIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/etc BINDIR=/nix/store/dnkmfs8n084aq5xjp6ic8sxxx8x4skp6-fish-4.2.0/bin CARGO_TARGET_DIR=/nix/var/nix/builds/nix-5047-1732865246/source/build/cargo/build CARGO_BUILD_RUSTC=/nix/store/58qfkg2idgx439l4mwxrd0hdxvrpqk0r-rustc-wrapper-1.90.0/bin/rustc RUSTFLAGS=\  FISH_SPHINX=/nix/store/h0rpygqj9vjj0ngzq6j54bg0yd8gmkbq-python3.13-sphinx-8.2.3/bin/sphinx-build /nix/store/yplr33zihm2n3xy5f9qxvg700yjgzyqx-cargo-1.90.0/bin/cargo test --no-default-features --workspace --target-dir /nix/var/nix/builds/nix-5047-1732865246/source/build/cargo/build/aarch64-apple-darwin --target aarch64-apple-darwin --lib
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/7wsllizlpr74l6wadmm0f17f46l8f4xh-fish-4.2.0.drv
error: Cannot build '/nix/store/fm6axr1i47fqyjz8zw513waww9mrgdxl-direnv-2.37.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bzzrnjkha86x8z0mag565a8cmv3a33iy-direnv-2.37.1
```
### Additional context

I encountered this problem after running `nix flake update` and `home-manager rebuild`. It appears the direnv dependency for `fish` is failing to build because of a missing dependency for python.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/c9asdiqw1rf5qwdjz26f57hp68ppb8fc-source`

### Notify maintainers

@zimbatm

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
GitHub: https://github.com/NixOS/nixpkgs/issues/461781
