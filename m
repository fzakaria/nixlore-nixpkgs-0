From: "tiklii" <tiklii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fish -- cross compiling for armv7l-hf musl
Date: Sun, 26 Jul 2026 18:17:21 +0000
Message-ID: <546020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546020
X-GitHub-Login: tiklii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

I ran the following:

❯ nix build github:NixOS/nixpkgs/nixos-unstable#pkgsCross.armv7l-hf-multiplatform.pkgsMusl.fish
 -L

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
❯ nix build github:NixOS/nixpkgs/nixos-unstable#pkgsCross.armv7l-hf-multiplatform.pkgsMusl.fish
 -L
fish-armv7l-unknown-linux-musleabihf> Running phase: unpackPhase
fish-armv7l-unknown-linux-musleabihf> unpacking source archive /nix/store/6c45jkswbq36qwp4mq5sm5058jbkf0i0-source
fish-armv7l-unknown-linux-musleabihf> source root is source
fish-armv7l-unknown-linux-musleabihf> Executing cargoSetupPostUnpackHook
fish-armv7l-unknown-linux-musleabihf> Finished cargoSetupPostUnpackHook
fish-armv7l-unknown-linux-musleabihf> Running phase: patchPhase
fish-armv7l-unknown-linux-musleabihf> applying patch /nix/store/jv97yib4cvi166ck04gw40qfb3zjhwhx-disable_suid_test.patch
fish-armv7l-unknown-linux-musleabihf> patching file tests/checks/path.fish
fish-armv7l-unknown-linux-musleabihf> applying patch /nix/store/272kiar79w2810l5ybjwwc032483497w-nix-darwin-path.patch
fish-armv7l-unknown-linux-musleabihf> patching file share/config.fish
fish-armv7l-unknown-linux-musleabihf> applying patch /nix/store/ijzif1kbhgcjlm97r9ng06n259nd8gpb-skip-sgr-tests.patch
fish-armv7l-unknown-linux-musleabihf> patching file src/terminal.rs
fish-armv7l-unknown-linux-musleabihf> Hunk #1 succeeded at 810 (offset 7 lines).
fish-armv7l-unknown-linux-musleabihf> Hunk #2 succeeded at 846 (offset 7 lines).
fish-armv7l-unknown-linux-musleabihf> Hunk #3 succeeded at 901 (offset 7 lines).
fish-armv7l-unknown-linux-musleabihf> # source nixos environment
fish-armv7l-unknown-linux-musleabihf> # note that this is required:
fish-armv7l-unknown-linux-musleabihf> #   1. For all shells, not just login shells (mosh needs this as do some other command-line utilities)
fish-armv7l-unknown-linux-musleabihf> #   2. Before the shell is initialized, so that config snippets can find the commands they use on the PATH
fish-armv7l-unknown-linux-musleabihf> builtin status is-login
fish-armv7l-unknown-linux-musleabihf> or test -z "$__fish_nixos_env_preinit_sourced" -a -z "$ETC_PROFILE_SOURCED" -a -z "$ETC_ZSHENV_SOURCED"
fish-armv7l-unknown-linux-musleabihf> and test -f /etc/fish/nixos-env-preinit.fish
fish-armv7l-unknown-linux-musleabihf> and source /etc/fish/nixos-env-preinit.fish
fish-armv7l-unknown-linux-musleabihf> and set -gx __fish_nixos_env_preinit_sourced 1
fish-armv7l-unknown-linux-musleabihf>
fish-armv7l-unknown-linux-musleabihf> test -n "$NIX_PROFILES"
fish-armv7l-unknown-linux-musleabihf> and begin
fish-armv7l-unknown-linux-musleabihf>   # We ensure that __extra_* variables are read in embedded:config.fish with a preference for
fish-armv7l-unknown-linux-musleabihf>   # user-configured data by making sure the package-specific data comes last. Files are
fish-armv7l-unknown-linux-musleabihf>   # loaded/sourced in encounter order, duplicate basenames get skipped, so we assure this by
fish-armv7l-unknown-linux-musleabihf>   # prepending Nix profile paths (ordered in reverse of the $NIX_PROFILE variable)
fish-armv7l-unknown-linux-musleabihf>   #
fish-armv7l-unknown-linux-musleabihf>   # Note that at this point in evaluation, there is nothing whatsoever on the
fish-armv7l-unknown-linux-musleabihf>   # fish_function_path. That means we don't have most fish builtins, e.g., `eval`.
fish-armv7l-unknown-linux-musleabihf>
fish-armv7l-unknown-linux-musleabihf>   # additional profiles are expected in order of precedence, which means the reverse of the
fish-armv7l-unknown-linux-musleabihf>   # NIX_PROFILES variable (same as config.environment.profiles)
fish-armv7l-unknown-linux-musleabihf>   set -l __nix_profile_paths (string split ' ' $NIX_PROFILES)[-1..1]
fish-armv7l-unknown-linux-musleabihf>
fish-armv7l-unknown-linux-musleabihf>   set -p __extra_completionsdir \
fish-armv7l-unknown-linux-musleabihf>     $__nix_profile_paths"/etc/fish/completions" \
fish-armv7l-unknown-linux-musleabihf>     $__nix_profile_paths"/share/fish/vendor_completions.d"
fish-armv7l-unknown-linux-musleabihf>   set -p __extra_functionsdir \
fish-armv7l-unknown-linux-musleabihf>     $__nix_profile_paths"/etc/fish/functions" \
fish-armv7l-unknown-linux-musleabihf>     $__nix_profile_paths"/share/fish/vendor_functions.d"
fish-armv7l-unknown-linux-musleabihf>   set -p __extra_confdir \
fish-armv7l-unknown-linux-musleabihf>     $__nix_profile_paths"/etc/fish/conf.d" \
fish-armv7l-unknown-linux-musleabihf>     $__nix_profile_paths"/share/fish/vendor_conf.d"
fish-armv7l-unknown-linux-musleabihf> end
fish-armv7l-unknown-linux-musleabihf> Executing cargoSetupPostPatchHook
fish-armv7l-unknown-linux-musleabihf> Validating consistency between /build/source/Cargo.lock and /build/cargo-deps-vendor/Cargo.lock
fish-armv7l-unknown-linux-musleabihf> Finished cargoSetupPostPatchHook
fish-armv7l-unknown-linux-musleabihf> Running phase: updateAutotoolsGnuConfigScriptsPhase
fish-armv7l-unknown-linux-musleabihf> Running phase: updateAutotoolsGnuConfigScriptsPhase
fish-armv7l-unknown-linux-musleabihf> Running phase: configurePhase
fish-armv7l-unknown-linux-musleabihf> patching script interpreter paths in ./build_tools/git_version_gen.sh
fish-armv7l-unknown-linux-musleabihf> ./build_tools/git_version_gen.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/c9mv5v53f7vy3wd00ah0f77k509mzmn7-bash-5.3p15/bin/sh"
fish-armv7l-unknown-linux-musleabihf> patching script interpreter paths in ./tests/test_driver.py
fish-armv7l-unknown-linux-musleabihf> ./tests/test_driver.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/dq9h8d7c5axjp2bxvrf2qdkp3h295pcq-python3-3.14.6-env/bin/python3"
fish-armv7l-unknown-linux-musleabihf> cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/hm48521zly3ysal59akp3nx05iwz7k8d-fish-armv7l-unknown-linux-musleabihf-4.8.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/hm48521zly3ysal59akp3nx05iwz7k8d-fish-armv7l-unknown-linux-musleabihf-4.8.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/hm48521zly3ysal59akp3nx05iwz7k8d-fish-armv7l-unknown-linux-musleabihf-4.8.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/labfn78pa6nc4n805wqb2jypc9bffrq6-fish-armv7l-unknown-linux-musleabihf-4.8.1-doc/share/doc/fish -DCMAKE_INSTALL_INFODIR=/nix/store/hm48521zly3ysal59akp3nx05iwz7k8d-fish-armv7l-unknown-linux-musleabihf-4.8.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/hm48521zly3ysal59akp3nx05iwz7k8d-fish-armv7l-unknown-linux-musleabihf-4.8.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/hm48521zly3ysal59akp3nx05iwz7k8d-fish-armv7l-unknown-linux-musleabihf-4.8.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/hm48521zly3ysal59akp3nx05iwz7k8d-fish-armv7l-unknown-linux-musleabihf-4.8.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/hm48521zly3ysal59akp3nx05iwz7k8d-fish-armv7l-unknown-linux-musleabihf-4.8.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/hm48521zly3ysal59akp3nx05iwz7k8d-fish-armv7l-unknown-linux-musleabihf-4.8.1/lib -DCMAKE_STRIP=/nix/store/gspxg8bl24i276dqc9rd4p03xbyv2hra-armv7l-unknown-linux-musleabihf-gcc-wrapper-15.3.0/bin/armv7l-unknown-linux-musleabihf-strip -DCMAKE_RANLIB=/nix/store/gspxg8bl24i276dqc9rd4p03xbyv2hra-armv7l-unknown-linux-musleabihf-gcc-wrapper-15.3.0/bin/armv7l-unknown-linux-musleabihf-ranlib -DCMAKE_AR=/nix/store/gspxg8bl24i276dqc9rd4p03xbyv2hra-armv7l-unknown-linux-musleabihf-gcc-wrapper-15.3.0/bin/armv7l-unknown-linux-musleabihf-ar -DCMAKE_C_COMPILER=armv7l-unknown-linux-musleabihf-gcc -DCMAKE_CXX_COMPILER=armv7l-unknown-linux-musleabihf-g++ -DCMAKE_INSTALL_PREFIX=/nix/store/hm48521zly3ysal59akp3nx05iwz7k8d-fish-armv7l-unknown-linux-musleabihf-4.8.1 -DCMAKE_INSTALL_DOCDIR:STRING=/nix/store/labfn78pa6nc4n805wqb2jypc9bffrq6-fish-armv7l-unknown-linux-musleabihf-4.8.1-doc/share/doc/fish -DRust_CARGO_TARGET:STRING=armv7-unknown-linux-musleabihf -DCMAKE_SYSTEM_NAME=Linux -DCMAKE_SYSTEM_PROCESSOR=armv7l -DCMAKE_HOST_SYSTEM_NAME=Linux -DCMAKE_HOST_SYSTEM_PROCESSOR=x86_64
fish-armv7l-unknown-linux-musleabihf> -- The C compiler identification is GNU 15.3.0
fish-armv7l-unknown-linux-musleabihf> -- Detecting C compiler ABI info
fish-armv7l-unknown-linux-musleabihf> -- Detecting C compiler ABI info - done
fish-armv7l-unknown-linux-musleabihf> -- Check for working C compiler: /nix/store/gspxg8bl24i276dqc9rd4p03xbyv2hra-armv7l-unknown-linux-musleabihf-gcc-wrapper-15.3.0/bin/armv7l-unknown-linux-musleabihf-gcc - skipped
fish-armv7l-unknown-linux-musleabihf> -- Detecting C compile features
fish-armv7l-unknown-linux-musleabihf> -- Detecting C compile features - done
fish-armv7l-unknown-linux-musleabihf> -- Trying to use PCRE2 from the system
fish-armv7l-unknown-linux-musleabihf> -- Found Rust: /nix/store/4q1hi43n0pai2jhgqr7xcflilb73s3lx-armv7l-unknown-linux-musleabihf-rustc-wrapper-1.97.0/bin/rustc
fish-armv7l-unknown-linux-musleabihf> -- The following features have been enabled:
fish-armv7l-unknown-linux-musleabihf>
fish-armv7l-unknown-linux-musleabihf>  * Translation, message localization (requires gettext)
fish-armv7l-unknown-linux-musleabihf>  * Documentation, user manual and documentation
fish-armv7l-unknown-linux-musleabihf>
fish-armv7l-unknown-linux-musleabihf> -- The following REQUIRED packages have been found:
fish-armv7l-unknown-linux-musleabihf>
fish-armv7l-unknown-linux-musleabihf>  * Rust
fish-armv7l-unknown-linux-musleabihf>
fish-armv7l-unknown-linux-musleabihf> -- Configuring done (0.3s)
fish-armv7l-unknown-linux-musleabihf> -- Generating done (0.0s)
fish-armv7l-unknown-linux-musleabihf> CMake Warning:
fish-armv7l-unknown-linux-musleabihf>   Manually-specified variables were not used by the project:
fish-armv7l-unknown-linux-musleabihf>
fish-armv7l-unknown-linux-musleabihf>     BUILD_TESTING
fish-armv7l-unknown-linux-musleabihf>     CMAKE_CXX_COMPILER
fish-armv7l-unknown-linux-musleabihf>     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
fish-armv7l-unknown-linux-musleabihf>     CMAKE_INSTALL_NAME_DIR
fish-armv7l-unknown-linux-musleabihf>
fish-armv7l-unknown-linux-musleabihf>
fish-armv7l-unknown-linux-musleabihf> -- Build files have been written to: /build/source/build
fish-armv7l-unknown-linux-musleabihf> cmake: enabled parallel building
fish-armv7l-unknown-linux-musleabihf> cmake: enabled parallel installing
fish-armv7l-unknown-linux-musleabihf> Running phase: buildPhase
fish-armv7l-unknown-linux-musleabihf> build flags: -j12
fish-armv7l-unknown-linux-musleabihf> [0/2] Re-checking globbed directories...
fish-armv7l-unknown-linux-musleabihf> [0/7] cd /build/source && /nix/store/fsfnv7a0fbsxh6h7smx9phhp3f2nrx8j-cmake-4.3.4/bin/cmake -E env FISH_CMAKE_BINARY_DIR=/build/source/build PREFIX=/nix/store/hm48521zly3ysal59akp3nx05iwz7k8d-fish-armv7l-unknown-linux-musleabihf-4.8.1 DOCDIR=/nix/store/labfn78pa6nc4n805wqb2jypc9bffrq6-fish-armv7l-unknown-linux-musleabihf-4.8.1-doc/share/doc/fish DATADIR=/nix/store/hm48521zly3ysal59akp3nx05iwz7k8d-fish-armv7l-unknown-linux-musleabihf-4.8.1/share SYSCONFDIR=/nix/store/hm48521zly3ysal59akp3nx05iwz7k8d-fish-armv7l-unknown-linux-musleabihf-4.8.1/etc BINDIR=/nix/store/hm48521zly3ysal59akp3nx05iwz7k8d-fish-armv7l-unknown-linux-musleabihf-4.8.1/bin CARGO_TARGET_DIR=/build/source/build/cargo CARGO_BUILD_RUSTC=/nix/store/4q1hi43n0pai2jhgqr7xcflilb73s3lx-armv7l-unknown-linux-musleabihf-rustc-wrapper-1.97.0/bin/rustc FISH_SPHINX=/nix/store/dq9h8d7c5axjp2bxvrf2qdkp3h295pcq-python3-3.14.6-env/bin/sphinx-build /nix/store/zwlk5ly3k946hlz0vq3b9m5j8y3pbr08-armv7l-unknown-linux-musleabihf-cargo-1.97.0/bin/cargo build --bin fish --release  --target armv7-unknown-linux-musleabihf --no-default-features --features=localize-messages && /nix/store/fsfnv7a0fbsxh6h7smx9phhp3f2nrx8j-cmake-4.3.4/bin/cmake -E copy /build/source/build/cargo/armv7-unknown-linux-musleabihf/release/fish /build/source/build
fish-armv7l-unknown-linux-musleabihf>     Blocking waiting for file lock on package cache
fish-armv7l-unknown-linux-musleabihf>     Blocking waiting for file lock on package cache
fish-armv7l-unknown-linux-musleabihf>     Blocking waiting for file lock on package cache
fish-armv7l-unknown-linux-musleabihf>    Compiling libc v0.2.186
fish-armv7l-unknown-linux-musleabihf>    Compiling find-msvc-tools v0.1.9
fish-armv7l-unknown-linux-musleabihf>    Compiling shlex v2.0.1
fish-armv7l-unknown-linux-musleabihf>    Compiling rsconf v0.3.0
fish-armv7l-unknown-linux-musleabihf>    Compiling proc-macro2 v1.0.106
fish-armv7l-unknown-linux-musleabihf>    Compiling quote v1.0.45
fish-armv7l-unknown-linux-musleabihf>    Compiling unicode-ident v1.0.24
fish-armv7l-unknown-linux-musleabihf>    Compiling version_check v0.9.5
fish-armv7l-unknown-linux-musleabihf>    Compiling cfg-if v1.0.4
fish-armv7l-unknown-linux-musleabihf>    Compiling cfg_aliases v0.2.1
fish-armv7l-unknown-linux-musleabihf>    Compiling widestring v1.2.1
fish-armv7l-unknown-linux-musleabihf>    Compiling memchr v2.8.1
fish-armv7l-unknown-linux-musleabihf>    Compiling nix v0.31.3
fish-armv7l-unknown-linux-musleabihf>    Compiling typenum v1.20.1
fish-armv7l-unknown-linux-musleabihf>    Compiling unicode-width v0.2.2
fish-armv7l-unknown-linux-musleabihf>    Compiling bitflags v2.11.1
fish-armv7l-unknown-linux-musleabihf>    Compiling generic-array v0.14.7
fish-armv7l-unknown-linux-musleabihf>    Compiling siphasher v1.0.3
fish-armv7l-unknown-linux-musleabihf>    Compiling phf_shared v0.13.1
fish-armv7l-unknown-linux-musleabihf>    Compiling option-ext v0.2.0
fish-armv7l-unknown-linux-musleabihf>    Compiling regex-syntax v0.8.10
fish-armv7l-unknown-linux-musleabihf>    Compiling thiserror v2.0.18
fish-armv7l-unknown-linux-musleabihf>    Compiling aho-corasick v1.1.4
fish-armv7l-unknown-linux-musleabihf>    Compiling cc v1.2.63
fish-armv7l-unknown-linux-musleabihf>    Compiling fastrand v2.4.1
fish-armv7l-unknown-linux-musleabihf>    Compiling fish-gettext-mo-file-parser v0.0.0 (/build/source/crates/gettext-mo-file-parser)
fish-armv7l-unknown-linux-musleabihf>    Compiling jobserver v0.1.34
fish-armv7l-unknown-linux-musleabihf>    Compiling dirs-sys v0.5.0
fish-armv7l-unknown-linux-musleabihf>    Compiling syn v2.0.117
fish-armv7l-unknown-linux-musleabihf>    Compiling phf_generator v0.13.1
fish-armv7l-unknown-linux-musleabihf>    Compiling bstr v1.12.1
fish-armv7l-unknown-linux-musleabihf>    Compiling rand_core v0.10.1
fish-armv7l-unknown-linux-musleabihf>    Compiling crypto-common v0.1.7
fish-armv7l-unknown-linux-musleabihf>    Compiling block-buffer v0.10.4
fish-armv7l-unknown-linux-musleabihf>    Compiling same-file v1.0.6
fish-armv7l-unknown-linux-musleabihf>    Compiling digest v0.10.7
fish-armv7l-unknown-linux-musleabihf>    Compiling cpufeatures v0.2.17
fish-armv7l-unknown-linux-musleabihf>    Compiling log v0.4.30
fish-armv7l-unknown-linux-musleabihf>    Compiling regex-automata v0.4.14
fish-armv7l-unknown-linux-musleabihf>    Compiling rustc-hash v2.1.2
fish-armv7l-unknown-linux-musleabihf>    Compiling getrandom v0.4.2
fish-armv7l-unknown-linux-musleabihf>    Compiling type-map v0.5.1
fish-armv7l-unknown-linux-musleabihf>    Compiling fish-build-helper v0.0.0 (/build/source/crates/build-helper)
fish-armv7l-unknown-linux-musleabihf>    Compiling fish-widestring v0.0.0 (/build/source/crates/widestring)
fish-armv7l-unknown-linux-musleabihf>    Compiling sha2 v0.10.9
fish-armv7l-unknown-linux-musleabihf>    Compiling walkdir v2.5.0
fish-armv7l-unknown-linux-musleabihf>    Compiling fish-feature-flags v0.0.0 (/build/source/crates/feature-flags)
fish-armv7l-unknown-linux-musleabihf>    Compiling phf_codegen v0.13.1
fish-armv7l-unknown-linux-musleabihf>    Compiling fish-localization v0.0.0 (/build/source/crates/localization)
fish-armv7l-unknown-linux-musleabihf>    Compiling dirs v6.0.0
fish-armv7l-unknown-linux-musleabihf>    Compiling pkg-config v0.3.33
fish-armv7l-unknown-linux-musleabihf>    Compiling shellexpand v3.1.2
fish-armv7l-unknown-linux-musleabihf>    Compiling fish-common v0.0.0 (/build/source/crates/common)
fish-armv7l-unknown-linux-musleabihf>    Compiling fish-fallback v0.0.0 (/build/source/crates/fallback)
fish-armv7l-unknown-linux-musleabihf>    Compiling fish-gettext-maps v0.0.0 (/build/source/crates/gettext-maps)
fish-armv7l-unknown-linux-musleabihf>    Compiling pcre2-sys v0.2.9 (https://github.com/fish-shell/rust-pcre2?tag=0.2.9-utf32#85b7afba)
fish-armv7l-unknown-linux-musleabihf>    Compiling fish-wcstringutil v0.0.0 (/build/source/crates/wcstringutil)
fish-armv7l-unknown-linux-musleabihf>    Compiling chacha20 v0.10.0
fish-armv7l-unknown-linux-musleabihf>    Compiling fish-widecharwidth v0.0.0 (/build/source/crates/widecharwidth)
fish-armv7l-unknown-linux-musleabihf>    Compiling semver v1.0.28
fish-armv7l-unknown-linux-musleabihf>    Compiling autocfg v1.5.1
fish-armv7l-unknown-linux-musleabihf>    Compiling paste v1.0.15
fish-armv7l-unknown-linux-musleabihf>    Compiling self_cell v1.2.2
fish-armv7l-unknown-linux-musleabihf>    Compiling smallvec v1.15.1
fish-armv7l-unknown-linux-musleabihf>    Compiling displaydoc v0.2.6
fish-armv7l-unknown-linux-musleabihf>    Compiling thiserror-impl v2.0.18
fish-armv7l-unknown-linux-musleabihf>    Compiling globset v0.4.18
fish-armv7l-unknown-linux-musleabihf>    Compiling rustc_version v0.4.1
fish-armv7l-unknown-linux-musleabihf>    Compiling rand v0.10.1
fish-armv7l-unknown-linux-musleabihf>    Compiling num-traits v0.2.19
fish-armv7l-unknown-linux-musleabihf>    Compiling rust-embed-utils v8.11.0
fish-armv7l-unknown-linux-musleabihf>    Compiling fish-fluent v0.0.0 (/build/source/crates/fluent)
fish-armv7l-unknown-linux-musleabihf>    Compiling phf v0.13.1
fish-armv7l-unknown-linux-musleabihf>    Compiling equivalent v1.0.2
fish-armv7l-unknown-linux-musleabihf>    Compiling foldhash v0.2.0
fish-armv7l-unknown-linux-musleabihf>    Compiling assert_matches v1.5.0
fish-armv7l-unknown-linux-musleabihf>    Compiling tinystr v0.8.3
fish-armv7l-unknown-linux-musleabihf>    Compiling allocator-api2 v0.2.21
fish-armv7l-unknown-linux-musleabihf>    Compiling fish v4.8.1 (/build/source)
fish-armv7l-unknown-linux-musleabihf>    Compiling unic-langid-impl v0.9.6
fish-armv7l-unknown-linux-musleabihf>    Compiling unic-langid v0.9.6
fish-armv7l-unknown-linux-musleabihf>    Compiling hashbrown v0.17.1
fish-armv7l-unknown-linux-musleabihf>    Compiling intl_pluralrules v7.0.2
fish-armv7l-unknown-linux-musleabihf>    Compiling intl-memoizer v0.5.3 (https://github.com/danielrainer/fluent-rs?rev=cf712bced280b217b6307edabc2089b3e57204ab#cf712bce)
fish-armv7l-unknown-linux-musleabihf>    Compiling fluent-syntax v0.12.0 (https://github.com/danielrainer/fluent-rs?rev=cf712bced280b217b6307edabc2089b3e57204ab#cf712bce)
fish-armv7l-unknown-linux-musleabihf>    Compiling fluent-langneg v0.13.1
fish-armv7l-unknown-linux-musleabihf>    Compiling rust-embed-impl v8.11.0
fish-armv7l-unknown-linux-musleabihf>    Compiling errno v0.3.14
fish-armv7l-unknown-linux-musleabihf>    Compiling heck v0.5.0
fish-armv7l-unknown-linux-musleabihf>    Compiling either v1.16.0
fish-armv7l-unknown-linux-musleabihf>    Compiling unicode-segmentation v1.13.2
fish-armv7l-unknown-linux-musleabihf>    Compiling macro_rules_attribute-proc_macro v0.2.2
fish-armv7l-unknown-linux-musleabihf>    Compiling fluent-bundle v0.16.0 (https://github.com/danielrainer/fluent-rs?rev=cf712bced280b217b6307edabc2089b3e57204ab#cf712bce)
fish-armv7l-unknown-linux-musleabihf>    Compiling strum_macros v0.28.0
fish-armv7l-unknown-linux-musleabihf>    Compiling itertools v0.14.0
fish-armv7l-unknown-linux-musleabihf>    Compiling fish-wgetopt v0.0.0 (/build/source/crates/wgetopt)
fish-armv7l-unknown-linux-musleabihf>    Compiling macro_rules_attribute v0.2.2
fish-armv7l-unknown-linux-musleabihf>    Compiling fish-printf v0.2.1 (/build/source/crates/printf)
fish-armv7l-unknown-linux-musleabihf>    Compiling fluent v0.17.0 (https://github.com/danielrainer/fluent-rs?rev=cf712bced280b217b6307edabc2089b3e57204ab#cf712bce)
fish-armv7l-unknown-linux-musleabihf>    Compiling fish-util v0.0.0 (/build/source/crates/util)
fish-armv7l-unknown-linux-musleabihf>    Compiling lru v0.18.0
fish-armv7l-unknown-linux-musleabihf>    Compiling rust-embed v8.11.0
fish-armv7l-unknown-linux-musleabihf>    Compiling fish-color v0.0.0 (/build/source/crates/color)
fish-armv7l-unknown-linux-musleabihf>    Compiling fish-gettext v0.0.0 (/build/source/crates/gettext)
fish-armv7l-unknown-linux-musleabihf>    Compiling fish-tempfile v0.0.0 (/build/source/crates/tempfile)
fish-armv7l-unknown-linux-musleabihf>    Compiling xterm-color v1.0.2
fish-armv7l-unknown-linux-musleabihf>    Compiling once_cell v1.21.4
fish-armv7l-unknown-linux-musleabihf>    Compiling pcre2 v0.2.9 (https://github.com/fish-shell/rust-pcre2?tag=0.2.9-utf32#85b7afba)
fish-armv7l-unknown-linux-musleabihf>     Finished `release` profile [optimized] target(s) in 1m 11s
fish-armv7l-unknown-linux-musleabihf> [2/7] Building man pages with Sphinx
fish-armv7l-unknown-linux-musleabihf> FAILED: [code=101] CMakeFiles/sphinx-manpages /build/source/build/CMakeFiles/sphinx-manpages
fish-armv7l-unknown-linux-musleabihf> cd /build/source && env CARGO_TARGET_DIR=/build/source/build/cargo FISH_SPHINX=/nix/store/dq9h8d7c5axjp2bxvrf2qdkp3h295pcq-python3-3.14.6-env/bin/sphinx-build /nix/store/zwlk5ly3k946hlz0vq3b9m5j8y3pbr08-armv7l-unknown-linux-musleabihf-cargo-1.97.0/bin/cargo xtask man-pages
fish-armv7l-unknown-linux-musleabihf>     Blocking waiting for file lock on package cache
fish-armv7l-unknown-linux-musleabihf>     Blocking waiting for file lock on package cache
fish-armv7l-unknown-linux-musleabihf>     Blocking waiting for file lock on package cache
fish-armv7l-unknown-linux-musleabihf>    Compiling proc-macro2 v1.0.106
fish-armv7l-unknown-linux-musleabihf>    Compiling unicode-ident v1.0.24
fish-armv7l-unknown-linux-musleabihf>    Compiling quote v1.0.45
fish-armv7l-unknown-linux-musleabihf>    Compiling libc v0.2.186
fish-armv7l-unknown-linux-musleabihf>    Compiling find-msvc-tools v0.1.9
fish-armv7l-unknown-linux-musleabihf>    Compiling shlex v2.0.1
fish-armv7l-unknown-linux-musleabihf>    Compiling memchr v2.8.1
fish-armv7l-unknown-linux-musleabihf>    Compiling cfg_aliases v0.2.1
fish-armv7l-unknown-linux-musleabihf>    Compiling cfg-if v1.0.4
fish-armv7l-unknown-linux-musleabihf>    Compiling rsconf v0.3.0
fish-armv7l-unknown-linux-musleabihf>    Compiling thiserror v2.0.18
fish-armv7l-unknown-linux-musleabihf>    Compiling crossbeam-utils v0.8.21
fish-armv7l-unknown-linux-musleabihf>    Compiling utf8parse v0.2.2
fish-armv7l-unknown-linux-musleabihf>    Compiling bitflags v2.11.1
fish-armv7l-unknown-linux-musleabihf>    Compiling rustc-hash v2.1.2
fish-armv7l-unknown-linux-musleabihf>    Compiling anstyle-parse v1.0.0
fish-armv7l-unknown-linux-musleabihf>    Compiling type-map v0.5.1
fish-armv7l-unknown-linux-musleabihf>    Compiling nix v0.31.3
fish-armv7l-unknown-linux-musleabihf>    Compiling getrandom v0.4.2
fish-armv7l-unknown-linux-musleabihf>    Compiling anyhow v1.0.102
fish-armv7l-unknown-linux-musleabihf>    Compiling pkg-config v0.3.33
fish-armv7l-unknown-linux-musleabihf>    Compiling anstyle v1.0.14
fish-armv7l-unknown-linux-musleabihf>    Compiling colorchoice v1.0.5
fish-armv7l-unknown-linux-musleabihf>    Compiling rand_core v0.10.1
fish-armv7l-unknown-linux-musleabihf>    Compiling anstyle-query v1.1.5
fish-armv7l-unknown-linux-musleabihf>    Compiling is_terminal_polyfill v1.70.2
fish-armv7l-unknown-linux-musleabihf>    Compiling aho-corasick v1.1.4
fish-armv7l-unknown-linux-musleabihf>    Compiling nix v0.30.1
fish-armv7l-unknown-linux-musleabihf>    Compiling anstream v1.0.0
fish-armv7l-unknown-linux-musleabihf>    Compiling self_cell v1.2.2
fish-armv7l-unknown-linux-musleabihf>    Compiling strsim v0.11.1
fish-armv7l-unknown-linux-musleabihf>    Compiling heck v0.5.0
fish-armv7l-unknown-linux-musleabihf>    Compiling cpufeatures v0.3.0
fish-armv7l-unknown-linux-musleabihf>    Compiling smallvec v1.15.1
fish-armv7l-unknown-linux-musleabihf>    Compiling log v0.4.30
fish-armv7l-unknown-linux-musleabihf>    Compiling clap_lex v1.1.0
fish-armv7l-unknown-linux-musleabihf>    Compiling unicode-width v0.2.2
fish-armv7l-unknown-linux-musleabihf>    Compiling regex-syntax v0.8.10
fish-armv7l-unknown-linux-musleabihf>    Compiling widestring v1.2.1
fish-armv7l-unknown-linux-musleabihf>    Compiling crossbeam-epoch v0.9.18
fish-armv7l-unknown-linux-musleabihf>    Compiling clap_builder v4.6.0
fish-armv7l-unknown-linux-musleabihf>    Compiling syn v2.0.117
fish-armv7l-unknown-linux-musleabihf>    Compiling chacha20 v0.10.0
fish-armv7l-unknown-linux-musleabihf>    Compiling bstr v1.12.1
fish-armv7l-unknown-linux-musleabihf>    Compiling cc v1.2.63
fish-armv7l-unknown-linux-musleabihf>    Compiling jobserver v0.1.34
fish-armv7l-unknown-linux-musleabihf>    Compiling same-file v1.0.6
fish-armv7l-unknown-linux-musleabihf>    Compiling walkdir v2.5.0
fish-armv7l-unknown-linux-musleabihf>    Compiling gettext-po-file-parser v0.0.0 (https://codeberg.org/danielrainer/fluent-ftl-tools?rev=5917664c8f2e4928ef1e480ff5c13bbe1e226066#5917664c)
fish-armv7l-unknown-linux-musleabihf>    Compiling crossbeam-deque v0.8.6
fish-armv7l-unknown-linux-musleabihf>    Compiling shlex v1.3.0
fish-armv7l-unknown-linux-musleabihf>    Compiling is_executable v1.0.5
fish-armv7l-unknown-linux-musleabihf>    Compiling fish-build-helper v0.0.0 (/build/source/crates/build-helper)
fish-armv7l-unknown-linux-musleabihf>    Compiling regex-automata v0.4.14
fish-armv7l-unknown-linux-musleabihf>    Compiling fish-widestring v0.0.0 (/build/source/crates/widestring)
fish-armv7l-unknown-linux-musleabihf>    Compiling rand v0.10.1
fish-armv7l-unknown-linux-musleabihf>    Compiling pcre2-sys v0.2.9 (https://github.com/fish-shell/rust-pcre2?tag=0.2.9-utf32#85b7afba)
fish-armv7l-unknown-linux-musleabihf>    Compiling fish-common v0.0.0 (/build/source/crates/common)
fish-armv7l-unknown-linux-musleabihf>    Compiling fish-feature-flags v0.0.0 (/build/source/crates/feature-flags)
fish-armv7l-unknown-linux-musleabihf>    Compiling pcre2 v0.2.9 (https://github.com/fish-shell/rust-pcre2?tag=0.2.9-utf32#85b7afba)
fish-armv7l-unknown-linux-musleabihf>    Compiling globset v0.4.18
fish-armv7l-unknown-linux-musleabihf>    Compiling fish-tempfile v0.0.0 (/build/source/crates/tempfile)
fish-armv7l-unknown-linux-musleabihf>    Compiling ignore v0.4.25
fish-armv7l-unknown-linux-musleabihf>    Compiling displaydoc v0.2.6
fish-armv7l-unknown-linux-musleabihf>    Compiling thiserror-impl v2.0.18
fish-armv7l-unknown-linux-musleabihf>    Compiling clap_derive v4.6.1
fish-armv7l-unknown-linux-musleabihf>    Compiling tinystr v0.8.3
fish-armv7l-unknown-linux-musleabihf>    Compiling unic-langid-impl v0.9.6
fish-armv7l-unknown-linux-musleabihf>    Compiling fluent-syntax v0.12.0 (https://github.com/danielrainer/fluent-rs?rev=cf712bced280b217b6307edabc2089b3e57204ab#cf712bce)
fish-armv7l-unknown-linux-musleabihf>    Compiling unic-langid v0.9.6
fish-armv7l-unknown-linux-musleabihf>    Compiling intl_pluralrules v7.0.2
fish-armv7l-unknown-linux-musleabihf>    Compiling intl-memoizer v0.5.3 (https://github.com/danielrainer/fluent-rs?rev=cf712bced280b217b6307edabc2089b3e57204ab#cf712bce)
fish-armv7l-unknown-linux-musleabihf>    Compiling fluent-langneg v0.13.1
fish-armv7l-unknown-linux-musleabihf>    Compiling fluent-bundle v0.16.0 (https://github.com/danielrainer/fluent-rs?rev=cf712bced280b217b6307edabc2089b3e57204ab#cf712bce)
fish-armv7l-unknown-linux-musleabihf>    Compiling fluent v0.17.0 (https://github.com/danielrainer/fluent-rs?rev=cf712bced280b217b6307edabc2089b3e57204ab#cf712bce)
fish-armv7l-unknown-linux-musleabihf>    Compiling fluent-ftl-tools v0.1.0 (https://codeberg.org/danielrainer/fluent-ftl-tools?rev=5917664c8f2e4928ef1e480ff5c13bbe1e226066#5917664c)
fish-armv7l-unknown-linux-musleabihf>    Compiling clap v4.6.1
fish-armv7l-unknown-linux-musleabihf>    Compiling clap_complete v4.6.5
fish-armv7l-unknown-linux-musleabihf>    Compiling xtask v0.0.0 (/build/source/crates/xtask)
fish-armv7l-unknown-linux-musleabihf> error: linking with `/nix/store/adcz0m6qq2flmshdf0zz2xwjr5zbq1gr-gcc-wrapper-15.3.0/bin/cc` failed: exit status: 1
fish-armv7l-unknown-linux-musleabihf>   |
fish-armv7l-unknown-linux-musleabihf>   = note:  "/nix/store/adcz0m6qq2flmshdf0zz2xwjr5zbq1gr-gcc-wrapper-15.3.0/bin/cc" "-m64" "/build/source/build/cargo/debug/deps/rustcblOwqu/symbols.o" "<49 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "/build/source/build/cargo/debug/deps/{libxtask-a2abee71cf61ce99,libfish_tempfile-77c718762da3ef39,librand-66d10891110b9e33,libgetrandom-f49d9ecffef7ee7c,libchacha20-3bcf302ad534ed9f,libcpufeatures-16612100728f1808,librand_core-196abb8fcfb9e1ee,libignore-c085d6f693b7bbeb,libcrossbeam_deque-bc7ff053e1ff6ac9,libcrossbeam_epoch-87206a59f69190ba,libcrossbeam_utils-d8559877a7306eec,libglobset-ad01952b39b80cff,libregex_automata-791c13f36d230eac,libregex_syntax-537fe2c48bbacf8b,libbstr-f5aa06e81216a8d5,libaho_corasick-20011e8e8cd8568c,libfish_common-f96294eb7b7f3906,libnix-e46e6f8803522231,libfish_feature_flags-aa195a17a45a74b1,libfish_widestring-afdb95b526277341,libunicode_width-07000febed9f3cfe,libwidestring-dee930a972d92f29,libpcre2-370ef4198c96b9e3,liblog-e580e3d711248df8,libpcre2_sys-f397502aa8bc09f1,libfluent_ftl_tools-5fa2c3ea52cb62b3,libnix-a7eb9a7a4867639f,libbitflags-c524f73cfe66bfd4,libcfg_if-a3f3bf613cdda5e6,liblibc-eb0221cdb010fd5c,libfluent-33ec41fd3da4167c,libfluent_bundle-c108c8ae716bde76,libsmallvec-6f5aa3b4b5bc704a,libfluent_langneg-38f5c2030112365a,libintl_pluralrules-5edcec80f41bd8ea,libself_cell-99a2f1d359a6d37a,libintl_memoizer-4aafa43eeadbd170,libtype_map-d7f2a30537efbc4b,libunic_langid-ad674dc53580e689,libunic_langid_impl-a37d834d5d910545,libtinystr-c6f691f9bd8ab2a3,libfluent_syntax-72dca6c16bb5b306,libmemchr-9c0350ac798c74aa,libthiserror-794c5a90b4bee460,librustc_hash-b3c23b82cf5d9882,libwalkdir-9f210ef5fd06bcc6,libsame_file-0dd74559fe53a3ed,libfish_build_helper-ab23af9783d89abd,librsconf-53cfced8ef2e8129,libcc-3499763436f6e96c,libfind_msvc_tools-ce245f5b582e9c45,libshlex-c0b933d9d8e2a2eb,libclap_complete-25097c6c26048a9f,libshlex-08a72184c605a811,libis_executable-0f76fb2a3c8d8304,libclap-7048b95c6203157d,libclap_builder-2dbde28b4da055ad,libstrsim-4049c818cac74552,libanstream-f704cfb3691f0ca4,libanstyle_query-563c450f0ecfd7bb,libis_terminal_polyfill-3cf06ec73ce1a160,libcolorchoice-b8d7792396ef1587,libanstyle_parse-241c786639f0927b,libutf8parse-929df85f247f68e8,libclap_lex-558e7f17da6142ed,libanstyle-f2d6d732ba825c23,libanyhow-f56e24c7037f8d42}.rlib" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-Wl,-Bdynamic" "-lpcre2-8" "-lpcre2-32" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-L" "/build/source/build/cargo/debug/deps/rustcblOwqu/raw-dylibs" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "/nix/store/nfq82warz8isxcjs629ibhlpal9wincz-pcre2-armv7l-unknown-linux-musleabihf-10.47/lib" "-L" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib" "-o" "/build/source/build/cargo/debug/deps/xtask-cc67cf4c1476944d" "-Wl,--gc-sections" "-pie" "-Wl,-z,relro,-z,now" "-nodefaultlibs"
fish-armv7l-unknown-linux-musleabihf>   = note: some arguments are omitted. use `--verbose` to show all linker arguments
fish-armv7l-unknown-linux-musleabihf>   = note: /nix/store/b01rwyg0ii5v8r50yrikcs5af64x0v0q-binutils-2.46/bin/ld.bfd: skipping incompatible /nix/store/nfq82warz8isxcjs629ibhlpal9wincz-pcre2-armv7l-unknown-linux-musleabihf-10.47/lib/libpcre2-8.so when searching for -lpcre2-8
fish-armv7l-unknown-linux-musleabihf>           /nix/store/b01rwyg0ii5v8r50yrikcs5af64x0v0q-binutils-2.46/bin/ld.bfd: cannot find -lpcre2-8: No such file or directory
fish-armv7l-unknown-linux-musleabihf>           /nix/store/b01rwyg0ii5v8r50yrikcs5af64x0v0q-binutils-2.46/bin/ld.bfd: skipping incompatible /nix/store/nfq82warz8isxcjs629ibhlpal9wincz-pcre2-armv7l-unknown-linux-musleabihf-10.47/lib/libpcre2-8.so when searching for -lpcre2-8
fish-armv7l-unknown-linux-musleabihf>           /nix/store/b01rwyg0ii5v8r50yrikcs5af64x0v0q-binutils-2.46/bin/ld.bfd: skipping incompatible /nix/store/nfq82warz8isxcjs629ibhlpal9wincz-pcre2-armv7l-unknown-linux-musleabihf-10.47/lib/libpcre2-32.so when searching for -lpcre2-32
fish-armv7l-unknown-linux-musleabihf>           /nix/store/b01rwyg0ii5v8r50yrikcs5af64x0v0q-binutils-2.46/bin/ld.bfd: cannot find -lpcre2-32: No such file or directory
fish-armv7l-unknown-linux-musleabihf>           /nix/store/b01rwyg0ii5v8r50yrikcs5af64x0v0q-binutils-2.46/bin/ld.bfd: skipping incompatible /nix/store/nfq82warz8isxcjs629ibhlpal9wincz-pcre2-armv7l-unknown-linux-musleabihf-10.47/lib/libpcre2-32.so when searching for -lpcre2-32
fish-armv7l-unknown-linux-musleabihf>           collect2: error: ld returned 1 exit status
fish-armv7l-unknown-linux-musleabihf>
fish-armv7l-unknown-linux-musleabihf>
fish-armv7l-unknown-linux-musleabihf> error: could not compile `xtask` (bin "xtask") due to 1 previous error
fish-armv7l-unknown-linux-musleabihf> ninja: build stopped: subcommand failed.
error: Cannot build '/nix/store/9dw0a2q58jivikdli157spl0galz87sm-fish-armv7l-unknown-linux-musleabihf-4.8.1.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/hm48521zly3ysal59akp3nx05iwz7k8d-fish-armv7l-unknown-linux-musleabihf-4.8.1
         /nix/store/labfn78pa6nc4n805wqb2jypc9bffrq6-fish-armv7l-unknown-linux-musleabihf-4.8.1-doc
       Last 25 log lines:
       >    Compiling unic-langid v0.9.6
       >    Compiling intl_pluralrules v7.0.2
       >    Compiling intl-memoizer v0.5.3 (https://github.com/danielrainer/fluent-rs?rev=cf712bced280b217b6307edabc2089b3e57204ab#cf712bce)
       >    Compiling fluent-langneg v0.13.1
       >    Compiling fluent-bundle v0.16.0 (https://github.com/danielrainer/fluent-rs?rev=cf712bced280b217b6307edabc2089b3e57204ab#cf712bce)
       >    Compiling fluent v0.17.0 (https://github.com/danielrainer/fluent-rs?rev=cf712bced280b217b6307edabc2089b3e57204ab#cf712bce)
       >    Compiling fluent-ftl-tools v0.1.0 (https://codeberg.org/danielrainer/fluent-ftl-tools?rev=5917664c8f2e4928ef1e480ff5c13bbe1e226066#5917664c)
       >    Compiling clap v4.6.1
       >    Compiling clap_complete v4.6.5
       >    Compiling xtask v0.0.0 (/build/source/crates/xtask)
       > error: linking with `/nix/store/adcz0m6qq2flmshdf0zz2xwjr5zbq1gr-gcc-wrapper-15.3.0/bin/cc` failed: exit status: 1
       >   |
       >   = note:  "/nix/store/adcz0m6qq2flmshdf0zz2xwjr5zbq1gr-gcc-wrapper-15.3.0/bin/cc" "-m64" "/build/source/build/cargo/debug/deps/rustcblOwqu/symbols.o" "<49 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "/build/source/build/cargo/debug/deps/{libxtask-a2abee71cf61ce99,libfish_tempfile-77c718762da3ef39,librand-66d10891110b9e33,libgetrandom-f49d9ecffef7ee7c,libchacha20-3bcf302ad534ed9f,libcpufeatures-16612100728f1808,librand_core-196abb8fcfb9e1ee,libignore-c085d6f693b7bbeb,libcrossbeam_deque-bc7ff053e1ff6ac9,libcrossbeam_epoch-87206a59f69190ba,libcrossbeam_utils-d8559877a7306eec,libglobset-ad01952b39b80cff,libregex_automata-791c13f36d230eac,libregex_syntax-537fe2c48bbacf8b,libbstr-f5aa06e81216a8d5,libaho_corasick-20011e8e8cd8568c,libfish_common-f96294eb7b7f3906,libnix-e46e6f8803522231,libfish_feature_flags-aa195a17a45a74b1,libfish_widestring-afdb95b526277341,libunicode_width-07000febed9f3cfe,libwidestring-dee930a972d92f29,libpcre2-370ef4198c96b9e3,liblog-e580e3d711248df8,libpcre2_sys-f397502aa8bc09f1,libfluent_ftl_tools-5fa2c3ea52cb62b3,libnix-a7eb9a7a4867639f,libbitflags-c524f73cfe66bfd4,libcfg_if-a3f3bf613cdda5e6,liblibc-eb0221cdb010fd5c,libfluent-33ec41fd3da4167c,libfluent_bundle-c108c8ae716bde76,libsmallvec-6f5aa3b4b5bc704a,libfluent_langneg-38f5c2030112365a,libintl_pluralrules-5edcec80f41bd8ea,libself_cell-99a2f1d359a6d37a,libintl_memoizer-4aafa43eeadbd170,libtype_map-d7f2a30537efbc4b,libunic_langid-ad674dc53580e689,libunic_langid_impl-a37d834d5d910545,libtinystr-c6f691f9bd8ab2a3,libfluent_syntax-72dca6c16bb5b306,libmemchr-9c0350ac798c74aa,libthiserror-794c5a90b4bee460,librustc_hash-b3c23b82cf5d9882,libwalkdir-9f210ef5fd06bcc6,libsame_file-0dd74559fe53a3ed,libfish_build_helper-ab23af9783d89abd,librsconf-53cfced8ef2e8129,libcc-3499763436f6e96c,libfind_msvc_tools-ce245f5b582e9c45,libshlex-c0b933d9d8e2a2eb,libclap_complete-25097c6c26048a9f,libshlex-08a72184c605a811,libis_executable-0f76fb2a3c8d8304,libclap-7048b95c6203157d,libclap_builder-2dbde28b4da055ad,libstrsim-4049c818cac74552,libanstream-f704cfb3691f0ca4,libanstyle_query-563c450f0ecfd7bb,libis_terminal_polyfill-3cf06ec73ce1a160,libcolorchoice-b8d7792396ef1587,libanstyle_parse-241c786639f0927b,libutf8parse-929df85f247f68e8,libclap_lex-558e7f17da6142ed,libanstyle-f2d6d732ba825c23,libanyhow-f56e24c7037f8d42}.rlib" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-Wl,-Bdynamic" "-lpcre2-8" "-lpcre2-32" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-L" "/build/source/build/cargo/debug/deps/rustcblOwqu/raw-dylibs" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "/nix/store/nfq82warz8isxcjs629ibhlpal9wincz-pcre2-armv7l-unknown-linux-musleabihf-10.47/lib" "-L" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib" "-o" "/build/source/build/cargo/debug/deps/xtask-cc67cf4c1476944d" "-Wl,--gc-sections" "-pie" "-Wl,-z,relro,-z,now" "-nodefaultlibs"
       >   = note: some arguments are omitted. use `--verbose` to show all linker arguments
       >   = note: /nix/store/b01rwyg0ii5v8r50yrikcs5af64x0v0q-binutils-2.46/bin/ld.bfd: skipping incompatible /nix/store/nfq82warz8isxcjs629ibhlpal9wincz-pcre2-armv7l-unknown-linux-musleabihf-10.47/lib/libpcre2-8.so when searching for -lpcre2-8
       >           /nix/store/b01rwyg0ii5v8r50yrikcs5af64x0v0q-binutils-2.46/bin/ld.bfd: cannot find -lpcre2-8: No such file or directory
       >           /nix/store/b01rwyg0ii5v8r50yrikcs5af64x0v0q-binutils-2.46/bin/ld.bfd: skipping incompatible /nix/store/nfq82warz8isxcjs629ibhlpal9wincz-pcre2-armv7l-unknown-linux-musleabihf-10.47/lib/libpcre2-8.so when searching for -lpcre2-8
       >           /nix/store/b01rwyg0ii5v8r50yrikcs5af64x0v0q-binutils-2.46/bin/ld.bfd: skipping incompatible /nix/store/nfq82warz8isxcjs629ibhlpal9wincz-pcre2-armv7l-unknown-linux-musleabihf-10.47/lib/libpcre2-32.so when searching for -lpcre2-32
       >           /nix/store/b01rwyg0ii5v8r50yrikcs5af64x0v0q-binutils-2.46/bin/ld.bfd: cannot find -lpcre2-32: No such file or directory
       >           /nix/store/b01rwyg0ii5v8r50yrikcs5af64x0v0q-binutils-2.46/bin/ld.bfd: skipping incompatible /nix/store/nfq82warz8isxcjs629ibhlpal9wincz-pcre2-armv7l-unknown-linux-musleabihf-10.47/lib/libpcre2-32.so when searching for -lpcre2-32
       >           collect2: error: ld returned 1 exit status
       >
       >
       > error: could not compile `xtask` (bin "xtask") due to 1 previous error
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/9dw0a2q58jivikdli157spl0galz87sm-fish-armv7l-unknown-linux-musleabihf-4.8.1.drv
```
### Additional context

LLM summary:

**Title:** Cross-compiling fish 4.8.1 fails: `xtask` (man-pages) links against target's pcre2 libs instead of host's

**Summary**

Cross-compiling fish via nixpkgs (`pkgsCross.armv7l-hf-multiplatform.pkgsMusl.fish`, target `armv7-unknown-linux-musleabihf`) fails during the docs build step. The `cargo xtask man-pages` invocation builds a **host-native** helper binary (`xtask`), but the linker is given `-L` pointing at the **target's** cross-compiled PCRE2 libraries, causing `ld` to reject them as incompatible:
```
error: linking with `.../gcc-wrapper-15.3.0/bin/cc` failed: exit status: 1
ld.bfd: skipping incompatible .../pcre2-armv7l-unknown-linux-musleabihf-10.47/lib/libpcre2-8.so when searching for -lpcre2-8
ld.bfd: cannot find -lpcre2-8: No such file or directory
```
**Root cause**

The main `fish` binary build (previous ninja step) correctly links against the ARM/musl pcre2. But the subsequent `cmake --build` target `sphinx-manpages` shells out to `cargo xtask man-pages`, which builds and runs `xtask` on the **host** (needed since it executes during the build). That cargo invocation appears to inherit the same `RUSTFLAGS`/`-L` search paths used for the target build, so the host-native `xtask` binary gets linked with `-m64` (correct, host) but against the armv7 musl pcre2 `.so`s (wrong).

**Environment**
- nixpkgs: `nixos-unstable`
- fish: 4.8.1
- Cross target: `armv7-unknown-linux-musleabihf` (via `pkgsCross.armv7l-hf-multiplatform.pkgsMusl.fish`)
- Build command: `nix build github:NixOS/nixpkgs/nixos-unstable#pkgsCross.armv7l-hf-multiplatform.pkgsMusl.fish -L`

**Expected behavior**

The `xtask` helper (used for generating man pages / codegen during the build) should be compiled and linked purely for the host, without the cross-target's library search paths leaking in.

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.4, NixOS, 26.05 (Yarara), 26.05.20260724.597283a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/8f0lb3wmc172l9zk9rpcwlz39hxzqdxp-source`

### Notify maintainers

@adamcstephens @cole-h @winterqt @SigmaSquadron @R-VdP @lonerOrz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/546020
