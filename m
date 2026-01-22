From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thin-provisioning-tools: fix cross compilation
Date: Thu, 22 Jan 2026 05:52:20 +0000
Message-ID: <480539.r3690707082@nixpkgs.nixlore.dev>
In-Reply-To: <480539@nixpkgs.nixlore.dev>
References: <480539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480539#pullrequestreview-3690707082
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`pkgsCross.riscv64.thin-provisioning-tools` fails from x86_64-linux, with the side effect that `pkgsCross.aarch64-multiplatform.thin-provisioning-tools` (which works today) _also_ now fails. here's the logs for that, in case it helps debug:
```
$ nix-build -A pkgsCross.aarch64-multiplatform.thin-provisioning-tools
this derivation will be built:
  /nix/store/aw317idbaa303dxbdj4n9slc5c6ff4pi-thin-provisioning-tools-aarch64-unknown-linux-gnu-1.3.0.drv
building '/nix/store/aw317idbaa303dxbdj4n9slc5c6ff4pi-thin-provisioning-tools-aarch64-unknown-linux-gnu-1.3.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/wjkrz2h41626k9pz5hah7ma6f8jsbn5c-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/thin-provisioning-tools-1.3.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
cargoBuildHook flags: -j 24 --target aarch64-unknown-linux-gnu --offline --profile release
   Compiling proc-macro2 v1.0.101
   Compiling quote v1.0.41
   Compiling unicode-ident v1.0.20
   Compiling libc v0.2.177
   Compiling glob v0.3.3
   Compiling pkg-config v0.3.32
   Compiling prettyplease v0.2.37
   Compiling memchr v2.7.6
   Compiling cfg-if v1.0.4
   Compiling minimal-lexical v0.2.1
   Compiling regex-syntax v0.8.8
   Compiling bindgen v0.71.1
   Compiling either v1.15.0
   Compiling shlex v1.3.0
   Compiling bitflags v2.10.0
   Compiling rustc-hash v2.1.1
   Compiling log v0.4.28
   Compiling semver v1.0.27
   Compiling zerocopy v0.8.27
   Compiling getrandom v0.3.4
   Compiling libloading v0.8.9
   Compiling anstyle v1.0.13
   Compiling cfg_aliases v0.2.1
   Compiling utf8parse v0.2.2
   Compiling serde_core v1.0.228
   Compiling anstyle-parse v0.2.7
   Compiling itertools v0.13.0
   Compiling nix v0.30.1
   Compiling rustc_version v0.4.1
   Compiling portable-atomic v1.11.1
   Compiling serde v1.0.228
   Compiling is_terminal_polyfill v1.70.2
   Compiling io-lifetimes v1.0.11
   Compiling once_cell v1.21.3
   Compiling anstyle-query v1.1.4
   Compiling autocfg v1.5.0
   Compiling colorchoice v1.0.4
   Compiling crc32fast v1.5.0
   Compiling unicode-width v0.2.0
   Compiling adler2 v2.0.1
   Compiling anstream v0.6.21
   Compiling aho-corasick v1.1.3
   Compiling nom v7.1.3
   Compiling clang-sys v1.8.1
   Compiling strsim v0.11.1
   Compiling crc32c v0.6.8
   Compiling simd-adler32 v0.3.7
   Compiling clap_lex v0.7.6
   Compiling anyhow v1.0.100
   Compiling jiff v0.2.15
   Compiling thiserror v2.0.17
   Compiling libudev-sys v0.1.4
   Compiling regex-automata v0.4.13
   Compiling num-traits v0.2.19
   Compiling syn v2.0.107
   Compiling miniz_oxide v0.8.9
   Compiling clap_builder v4.5.50
   Compiling unit-prefix v0.5.1
   Compiling retry v2.1.0
   Compiling byteorder v1.5.0
   Compiling bytemuck v1.24.0
   Compiling quick-xml v0.38.3
   Compiling nom v8.0.0
   Compiling roaring v0.11.2
   Compiling rangemap v1.6.0
   Compiling base64 v0.22.1
   Compiling flate2 v1.1.4
   Compiling fixedbitset v0.5.7
   Compiling regex v1.12.2
   Compiling cexpr v0.6.0
   Compiling exitcode v1.1.2
   Compiling data-encoding v2.9.0
   Compiling console v0.16.1
   Compiling rand_core v0.9.3
   Compiling num_cpus v1.17.0
   Compiling udev v0.9.3
   Compiling ppv-lite86 v0.2.21
   Compiling iovec v0.1.4
   Compiling indicatif v0.18.1
   Compiling rand_chacha v0.9.0
   Compiling rand v0.9.2
   Compiling clap v4.5.50
   Compiling env_filter v0.1.4
   Compiling env_logger v0.11.8
   Compiling thiserror-impl v2.0.17
   Compiling num-derive v0.4.2
   Compiling devicemapper-sys v0.3.2
error: failed to run custom build command for `devicemapper-sys v0.3.2`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/devicemapper-sys-55e83915df84add0/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-env-changed=DEVMAPPER_NO_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG_ALLOW_CROSS_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_ALLOW_CROSS_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=TARGET_PKG_CONFIG_ALLOW_CROSS
  cargo:rerun-if-env-changed=PKG_CONFIG_ALLOW_CROSS
  cargo:rerun-if-env-changed=PKG_CONFIG_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=TARGET_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG
  cargo:rerun-if-env-changed=DEVMAPPER_STATIC
  cargo:rerun-if-env-changed=DEVMAPPER_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_STATIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=TARGET_PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=TARGET_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=TARGET_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=SYSROOT
  cargo:rerun-if-env-changed=DEVMAPPER_STATIC
  cargo:rerun-if-env-changed=DEVMAPPER_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_STATIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_DYNAMIC
  cargo:rustc-link-search=native=/nix/store/51zyqq28p8j2a90pnq4xnpn5mdl290zl-lvm2-2.03.37-lib/lib
  cargo:rustc-link-lib=devmapper
  cargo:rerun-if-env-changed=PKG_CONFIG_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=TARGET_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG
  cargo:rerun-if-env-changed=DEVMAPPER_STATIC
  cargo:rerun-if-env-changed=DEVMAPPER_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_STATIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=TARGET_PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=TARGET_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=TARGET_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR

  --- stderr
  /nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/gnu/stubs.h:7:11: fatal error: 'gnu/stubs-32.h' file not found

  thread 'main' (1935) panicked at /build/thin-provisioning-tools-1.3.0-vendor/devicemapper-sys-0.3.2/build.rs:46:10:
  Could not generate dm.h bindings: ClangDiagnostic("/nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/gnu/stubs.h:7:11: fatal error: 'gnu/stubs-32.h' file not found\n")
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
```
