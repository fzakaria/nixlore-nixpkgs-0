From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitui: fails to build on aarch64-darwin
Date: Wed, 29 Oct 2025 09:24:07 +0000
Message-ID: <456688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456688
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I'm trying to build and run `gitui` on an M4 MacBook Pro running MacOS Sequoia (15.7.1) and the build fails with a `cc-rs` error.

See below for further details on the error and the system.

### Steps to reproduce

1. Run `nix run nixpkgs#gitui`

### Expected behaviour

`gitui` builds and runs fine

### Screenshots

_No response_

### Relevant log output

```console
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/r4bdqisld94mham4mcf8licc35wkgq55-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
unpackPhase completed in 1 minutes 20 seconds
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/k5pipgc9ncssixdxl4gyhdpb9szwfkb0-950e703cab1dd37e3d02e7316ec99cc0dc70513c.patch
patching file git2-hooks/src/hookspath.rs
Hunk #1 succeeded at 211 (offset -65 lines).
Executing cargoSetupPostPatchHook
Validating consistency between /nix/var/nix/builds/nix-66793-840257251/source/Cargo.lock and /nix/var/nix/builds/nix-66793-840257251/gitui-0.27.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 14 --target aarch64-apple-darwin --offline --profile release
   Compiling proc-macro2 v1.0.92
   Compiling unicode-ident v1.0.14
   Compiling libc v0.2.169
   Compiling cfg-if v1.0.0
   Compiling version_check v0.9.5
   Compiling zeroize v1.8.1
   Compiling typenum v1.17.0
   Compiling subtle v2.6.1
   Compiling shlex v1.3.0
   Compiling const-oid v0.9.6
   Compiling serde v1.0.217
   Compiling autocfg v1.4.0
   Compiling memchr v2.7.4
   Compiling smallvec v1.13.2
   Compiling thiserror v2.0.11
   Compiling log v0.4.22
   Compiling once_cell v1.20.2
   Compiling regex-syntax v0.8.5
   Compiling crossbeam-utils v0.8.21
   Compiling generic-array v0.14.7
   Compiling aho-corasick v1.1.3
   Compiling lock_api v0.4.12
   Compiling parking_lot_core v0.9.10
   Compiling scopeguard v1.2.0
   Compiling fastrand v2.3.0
   Compiling adler2 v2.0.0
   Compiling same-file v1.0.6
   Compiling tinyvec_macros v0.1.1
   Compiling walkdir v2.5.0
   Compiling tinyvec v1.8.1
   Compiling miniz_oxide v0.8.2
   Compiling gix-trace v0.1.11
   Compiling crc32fast v1.4.2
   Compiling quote v1.0.38
   Compiling unicode-normalization v0.1.24
   Compiling byteorder v1.5.0
   Compiling syn v2.0.96
   Compiling regex-automata v0.4.9
   Compiling itoa v1.0.14
   Compiling gix-utils v0.1.13
   Compiling crossbeam-channel v0.5.14
   Compiling sha1_smol v1.0.1
   Compiling allocator-api2 v0.2.21
   Compiling home v0.5.11
   Compiling ahash v0.8.11
   Compiling stable_deref_trait v1.2.0
   Compiling rustix v0.38.43
   Compiling jiff v0.1.21
   Compiling winnow v0.6.22
   Compiling pkg-config v0.3.31
   Compiling writeable v0.5.5
   Compiling litemap v0.7.4
   Compiling der v0.7.9
   Compiling crypto-common v0.1.6
   Compiling block-buffer v0.10.4
   Compiling vcpkg v0.2.15
   Compiling jobserver v0.1.32
   Compiling digest v0.10.7
   Compiling icu_locid_transform_data v1.5.0
   Compiling block-padding v0.3.3
   Compiling icu_properties_data v1.5.0
   Compiling cc v1.2.7
   Compiling inout v0.1.3
   Compiling utf16_iter v1.0.5
   Compiling icu_normalizer_data v1.5.0
   Compiling either v1.13.0
   Compiling write16 v1.0.0
   Compiling utf8_iter v1.0.4
   Compiling cipher v0.4.4
   Compiling libm v0.2.11
   Compiling cpufeatures v0.2.16
   Compiling getrandom v0.2.15
   Compiling errno v0.3.10
   Compiling memmap2 v0.9.5
   Compiling sha2 v0.10.8
   Compiling spki v0.7.3
   Compiling bstr v1.11.3
   Compiling cmake v0.1.52
   Compiling rand_core v0.6.4
   Compiling parking_lot v0.12.3
   Compiling openssl-src v300.4.1+3.4.0
   Compiling num-traits v0.2.19
   Compiling ff v0.13.0
   Compiling signature v2.2.0
   Compiling prodash v29.0.0
   Compiling synstructure v0.13.1
   Compiling percent-encoding v2.3.1
   Compiling base16ct v0.2.0
   Compiling semver v1.0.24
   Compiling form_urlencoded v1.2.1
   Compiling group v0.13.0
   Compiling libz-ng-sys v1.1.21
   Compiling sha1-asm v0.5.3
   Compiling libz-sys v1.1.21
   Compiling openssl-sys v0.9.104
   Compiling sec1 v0.7.3
   Compiling crypto-bigint v0.5.5
   Compiling rustversion v1.0.19
   Compiling libssh2-sys v0.3.0
   Compiling hmac v0.12.1
   Compiling universal-hash v0.5.1
   Compiling opaque-debug v0.3.1
   Compiling rfc6979 v0.4.0
   Compiling crossbeam-epoch v0.9.18
   Compiling rustc_version v0.4.1
   Compiling signal-hook v0.3.17
   Compiling strsim v0.11.1
   Compiling serde_derive v1.0.217
   Compiling thiserror-impl v2.0.11
   Compiling zerocopy-derive v0.7.35
   Compiling zerofrom-derive v0.1.5
   Compiling yoke-derive v0.7.5
   Compiling zerovec-derive v0.10.3
   Compiling displaydoc v0.2.5
warning: sha1-asm@0.5.3: Inherited flag "-fno-omit-frame-pointer" is not supported by the currently used CC
warning: sha1-asm@0.5.3: Warning: supplying the --target arm64-apple-macosx11.3 != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: sha1-asm@0.5.3: src/aarch64_apple.S:64:26: error: invalid variant on expression 'PAGEOFF' (already modified)
warning: sha1-asm@0.5.3:  ldr q4, [x1, #:lo12:.K0@PAGEOFF]
warning: sha1-asm@0.5.3:                          ^
warning: sha1-asm@0.5.3: src/aarch64_apple.S:102:26: error: invalid variant on expression 'PAGEOFF' (already modified)
warning: sha1-asm@0.5.3:  ldr q4, [x1, #:lo12:.K1@PAGEOFF]
warning: sha1-asm@0.5.3:                          ^
warning: sha1-asm@0.5.3: src/aarch64_apple.S:141:26: error: invalid variant on expression 'PAGEOFF' (already modified)
warning: sha1-asm@0.5.3:  ldr q4, [x1, #:lo12:.K2@PAGEOFF]
warning: sha1-asm@0.5.3:                          ^
warning: sha1-asm@0.5.3: src/aarch64_apple.S:180:26: error: invalid variant on expression 'PAGEOFF' (already modified)
warning: sha1-asm@0.5.3:  ldr q4, [x1, #:lo12:.K3@PAGEOFF]
warning: sha1-asm@0.5.3:                          ^
error: failed to run custom build command for `sha1-asm v0.5.3`

Caused by:
  process didn't exit successfully: `/nix/var/nix/builds/nix-66793-840257251/source/target/release/build/sha1-asm-91e0689b78b0923b/build-script-build` (exit status: 1)
  --- stdout
  OUT_DIR = Some(/nix/var/nix/builds/nix-66793-840257251/source/target/aarch64-apple-darwin/release/build/sha1-asm-d720bf5ee634c178/out)
  OPT_LEVEL = Some(z)
  TARGET = Some(aarch64-apple-darwin)
  HOST = Some(aarch64-apple-darwin)
  cargo:rerun-if-env-changed=CC_aarch64-apple-darwin
  CC_aarch64-apple-darwin = None
  cargo:rerun-if-env-changed=CC_aarch64_apple_darwin
  CC_aarch64_apple_darwin = None
  cargo:rerun-if-env-changed=HOST_CC
  HOST_CC = Some(/nix/store/xbi504848gn164lwzv2x2rclwvjxw7w1-clang-wrapper-21.1.2/bin/cc)
  RUSTC_WRAPPER = None
  cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
  cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
  CRATE_CC_NO_DEFAULTS = None
  DEBUG = Some(false)
  cargo:rerun-if-env-changed=MACOSX_DEPLOYMENT_TARGET
  MACOSX_DEPLOYMENT_TARGET = Some(11.3)
  cargo:rerun-if-env-changed=CFLAGS_aarch64-apple-darwin
  CFLAGS_aarch64-apple-darwin = None
  cargo:rerun-if-env-changed=CFLAGS_aarch64_apple_darwin
  CFLAGS_aarch64_apple_darwin = None
  cargo:rerun-if-env-changed=HOST_CFLAGS
  HOST_CFLAGS = None
  cargo:rerun-if-env-changed=CFLAGS
  CFLAGS = None
  CARGO_ENCODED_RUSTFLAGS = Some(-Cforce-frame-pointers=yes)
  OUT_DIR = Some(/nix/var/nix/builds/nix-66793-840257251/source/target/aarch64-apple-darwin/release/build/sha1-asm-d720bf5ee634c178/out)
  cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
  cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
  CRATE_CC_NO_DEFAULTS = None
  TARGET = Some(aarch64-apple-darwin)
  cargo:rerun-if-env-changed=MACOSX_DEPLOYMENT_TARGET
  MACOSX_DEPLOYMENT_TARGET = Some(11.3)
  HOST = Some(aarch64-apple-darwin)
  cargo:rerun-if-env-changed=CFLAGS_aarch64-apple-darwin
  CFLAGS_aarch64-apple-darwin = None
  cargo:rerun-if-env-changed=CFLAGS_aarch64_apple_darwin
  CFLAGS_aarch64_apple_darwin = None
  cargo:rerun-if-env-changed=HOST_CFLAGS
  HOST_CFLAGS = None
  cargo:rerun-if-env-changed=CFLAGS
  CFLAGS = None
  cargo:warning=Inherited flag "-fno-omit-frame-pointer" is not supported by the currently used CC
  cargo:warning=Warning: supplying the --target arm64-apple-macosx11.3 != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
  cargo:warning=src/aarch64_apple.S:64:26: error: invalid variant on expression 'PAGEOFF' (already modified)
  cargo:warning= ldr q4, [x1, #:lo12:.K0@PAGEOFF]
  cargo:warning=                         ^
  cargo:warning=src/aarch64_apple.S:102:26: error: invalid variant on expression 'PAGEOFF' (already modified)
  cargo:warning= ldr q4, [x1, #:lo12:.K1@PAGEOFF]
cargo:warning=                         ^
  cargo:warning=src/aarch64_apple.S:141:26: error: invalid variant on expression 'PAGEOFF' (already modified)
  cargo:warning= ldr q4, [x1, #:lo12:.K2@PAGEOFF]
  cargo:warning=                         ^
  cargo:warning=src/aarch64_apple.S:180:26: error: invalid variant on expression 'PAGEOFF' (already modified)
  cargo:warning= ldr q4, [x1, #:lo12:.K3@PAGEOFF]
  cargo:warning=                         ^

  --- stderr


  error occurred in cc-rs: Command env -u IPHONEOS_DEPLOYMENT_TARGET LC_ALL="C" "/nix/store/xbi504848gn164lwzv2x2rclwvjxw7w1-clang-wrapper-21.1.2/bin/cc" "-Oz" "-ffunction-sections" "-fdata-sections" "-fPIC" "--target=arm64-apple-macosx11.3" "-Wall" "-Wextra" "-march=armv8-a+crypto" "-c" "-o" "/nix/var/nix/builds/nix-66793-840257251/source/target/aarch64-apple-darwin/release/build/sha1-asm-d720bf5ee634c178/out/81a71fbc30f7fcce-aarch64_apple.o" "-c" "src/aarch64_apple.S" with args cc did not execute successfully (status code exit status: 1).


warning: build failed, waiting for other jobs to finish...
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.11.3) 2.31.2`
 - nixpkgs: `/nix/store/662jhmbp6c94zmk1nrsrc5mid4qbgnzm-source`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@Br1ght0ne @yanganto @mfrw 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456688
