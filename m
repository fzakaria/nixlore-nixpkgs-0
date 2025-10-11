From: "LoganWalls" <LoganWalls@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gitui (aarch64-darwin)
Date: Sat, 11 Oct 2025 01:10:09 +0000
Message-ID: <450861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450861
X-GitHub-Login: LoganWalls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build `gitui` from the latest nixpkgs unstable on `aarch64-darwin`:

```
nix-shell -p '(let unstable = fetchTarball { url = "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz"; }; in import unstable {}).gitui'
```

### Can Hydra reproduce this build failure?

Yes.

### Link to Hydra build job

https://hydra.nixos.org/build/309575716

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/r4bdqisld94mham4mcf8licc35wkgq55-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/k5pipgc9ncssixdxl4gyhdpb9szwfkb0-950e703cab1dd37e3d02e7316ec99cc0dc70513c.patch
patching file git2-hooks/src/hookspath.rs
Hunk #1 succeeded at 211 (offset -65 lines).
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-gitui-0.27.0.drv-0/source/Cargo.lock and /private/tmp/nix-build-gitui-0.27.0.drv-0/gitui-0.27.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 10 --target aarch64-apple-darwin --offline --profile release
[1m[32m   Compiling[0m proc-macro2 v1.0.92
[1m[32m   Compiling[0m unicode-ident v1.0.14
[1m[32m   Compiling[0m libc v0.2.169
[1m[32m   Compiling[0m cfg-if v1.0.0
[1m[32m   Compiling[0m version_check v0.9.5
[1m[32m   Compiling[0m zeroize v1.8.1
[1m[32m   Compiling[0m typenum v1.17.0
[1m[32m   Compiling[0m subtle v2.6.1
[1m[32m   Compiling[0m shlex v1.3.0
[1m[32m   Compiling[0m const-oid v0.9.6
[1m[32m   Compiling[0m serde v1.0.217
[1m[32m   Compiling[0m autocfg v1.4.0
[1m[32m   Compiling[0m memchr v2.7.4
[1m[32m   Compiling[0m smallvec v1.13.2
[1m[32m   Compiling[0m thiserror v2.0.11
[1m[32m   Compiling[0m generic-array v0.14.7
[1m[32m   Compiling[0m log v0.4.22
[1m[32m   Compiling[0m once_cell v1.20.2
[1m[32m   Compiling[0m aho-corasick v1.1.3
[1m[32m   Compiling[0m regex-syntax v0.8.5
[1m[32m   Compiling[0m crossbeam-utils v0.8.21
[1m[32m   Compiling[0m quote v1.0.38
[1m[32m   Compiling[0m syn v2.0.96
[1m[32m   Compiling[0m lock_api v0.4.12
[1m[32m   Compiling[0m jobserver v0.1.32
[1m[32m   Compiling[0m parking_lot_core v0.9.10
[1m[32m   Compiling[0m cc v1.2.7
[1m[32m   Compiling[0m cpufeatures v0.2.16
[1m[32m   Compiling[0m getrandom v0.2.15
[1m[32m   Compiling[0m scopeguard v1.2.0
[1m[32m   Compiling[0m same-file v1.0.6
[1m[32m   Compiling[0m tinyvec_macros v0.1.1
[1m[32m   Compiling[0m fastrand v2.3.0
[1m[32m   Compiling[0m adler2 v2.0.0
[1m[32m   Compiling[0m miniz_oxide v0.8.2
[1m[32m   Compiling[0m regex-automata v0.4.9
[1m[32m   Compiling[0m crypto-common v0.1.6
[1m[32m   Compiling[0m block-buffer v0.10.4
[1m[32m   Compiling[0m cmake v0.1.52
[1m[32m   Compiling[0m digest v0.10.7
[1m[32m   Compiling[0m tinyvec v1.8.1
[1m[32m   Compiling[0m walkdir v2.5.0
[1m[32m   Compiling[0m parking_lot v0.12.3
[1m[32m   Compiling[0m gix-trace v0.1.11
[1m[32m   Compiling[0m crc32fast v1.4.2
[1m[32m   Compiling[0m byteorder v1.5.0
[1m[32m   Compiling[0m itoa v1.0.14
[1m[32m   Compiling[0m prodash v29.0.0
[1m[32m   Compiling[0m crossbeam-channel v0.5.14
[1m[32m   Compiling[0m libz-ng-sys v1.1.21
[1m[32m   Compiling[0m sha1-asm v0.5.3
[1m[32m   Compiling[0m sha1_smol v1.0.1
[1m[32m   Compiling[0m allocator-api2 v0.2.21
[1m[32m   Compiling[0m home v0.5.11
[1m[32m   Compiling[0m unicode-normalization v0.1.24
[1m[32m   Compiling[0m ahash v0.8.11
[1m[32m   Compiling[0m stable_deref_trait v1.2.0
[1m[32m   Compiling[0m rustix v0.38.43
[1m[32m   Compiling[0m rand_core v0.6.4
[1m[32m   Compiling[0m errno v0.3.10
[1m[32m   Compiling[0m jiff v0.1.21
[1m[32m   Compiling[0m gix-utils v0.1.13
[1m[32m   Compiling[0m winnow v0.6.22
[1m[32m   Compiling[0m writeable v0.5.5
[1m[32m   Compiling[0m synstructure v0.13.1
[1m[32m   Compiling[0m litemap v0.7.4
[1m[32m   Compiling[0m pkg-config v0.3.31
[1m[32m   Compiling[0m memmap2 v0.9.5
[1m[32m   Compiling[0m der v0.7.9
[1m[32m   Compiling[0m bstr v1.11.3
[1m[32m   Compiling[0m icu_locid_transform_data v1.5.0
[1m[32m   Compiling[0m vcpkg v0.2.15
[1m[32m   Compiling[0m block-padding v0.3.3
[1m[32m   Compiling[0m icu_properties_data v1.5.0
[1m[33mwarning[0m[1m:[0m sha1-asm@0.5.3: Inherited flag "-fno-omit-frame-pointer" is not supported by the currently used CC
[1m[33mwarning[0m[1m:[0m sha1-asm@0.5.3: Warning: supplying the --target arm64-apple-macosx11.3 != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
[1m[33mwarning[0m[1m:[0m sha1-asm@0.5.3: src/aarch64_apple.S:64:26: error: invalid variant on expression 'PAGEOFF' (already modified)
[1m[33mwarning[0m[1m:[0m sha1-asm@0.5.3:  ldr q4, [x1, #:lo12:.K0@PAGEOFF]
[1m[33mwarning[0m[1m:[0m sha1-asm@0.5.3:                          ^
[1m[33mwarning[0m[1m:[0m sha1-asm@0.5.3: src/aarch64_apple.S:102:26: error: invalid variant on expression 'PAGEOFF' (already modified)
[1m[33mwarning[0m[1m:[0m sha1-asm@0.5.3:  ldr q4, [x1, #:lo12:.K1@PAGEOFF]
[1m[33mwarning[0m[1m:[0m sha1-asm@0.5.3:                          ^
[1m[33mwarning[0m[1m:[0m sha1-asm@0.5.3: src/aarch64_apple.S:141:26: error: invalid variant on expression 'PAGEOFF' (already modified)
[1m[33mwarning[0m[1m:[0m sha1-asm@0.5.3:  ldr q4, [x1, #:lo12:.K2@PAGEOFF]
[1m[33mwarning[0m[1m:[0m sha1-asm@0.5.3:                          ^
[1m[33mwarning[0m[1m:[0m sha1-asm@0.5.3: src/aarch64_apple.S:180:26: error: invalid variant on expression 'PAGEOFF' (already modified)
[1m[33mwarning[0m[1m:[0m sha1-asm@0.5.3:  ldr q4, [x1, #:lo12:.K3@PAGEOFF]
[1m[33mwarning[0m[1m:[0m sha1-asm@0.5.3:                          ^
[1m[31merror[0m[1m:[0m failed to run custom build command for `sha1-asm v0.5.3`

Caused by:
  process didn't exit successfully: `/private/tmp/nix-build-gitui-0.27.0.drv-0/source/target/release/build/sha1-asm-3b66be5cdf96bf07/build-script-build` (exit status: 1)
  --- stdout
  OUT_DIR = Some(/private/tmp/nix-build-gitui-0.27.0.drv-0/source/target/aarch64-apple-darwin/release/build/sha1-asm-0598ca717fe1a70e/out)
  OPT_LEVEL = Some(z)
  TARGET = Some(aarch64-apple-darwin)
  HOST = Some(aarch64-apple-darwin)
  cargo:rerun-if-env-changed=CC_aarch64-apple-darwin
  CC_aarch64-apple-darwin = None
  cargo:rerun-if-env-changed=CC_aarch64_apple_darwin
  CC_aarch64_apple_darwin = None
  cargo:rerun-if-env-changed=HOST_CC
  HOST_CC = Some(/nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/cc)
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
  OUT_DIR = Some(/private/tmp/nix-build-gitui-0.27.0.drv-0/source/target/aarch64-apple-darwin/release/build/sha1-asm-0598ca717fe1a70e/out)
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


  error occurred in cc-rs: Command env -u IPHONEOS_DEPLOYMENT_TARGET LC_ALL="C" "/nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/cc" "-Oz" "-ffunction-sections" "-fdata-sections" "-fPIC" "--target=arm64-apple-macosx11.3" "-Wall" "-Wextra" "-march=armv8-a+crypto" "-c" "-o" "/private/tmp/nix-build-gitui-0.27.0.drv-0/source/target/aarch64-apple-darwin/release/build/sha1-asm-0598ca717fe1a70e/out/81a71fbc30f7fcce-aarch64_apple.o" "-c" "src/aarch64_apple.S" with args cc did not execute successfully (status code exit status: 1).


[1m[33mwarning[0m[1m:[0m build failed, waiting for other jobs to finish...
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

### Notify maintainers

@Br1ght0ne  @yanganto  @mfrw 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/450861
