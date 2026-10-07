From: "TymanWasTaken" <TymanWasTaken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.pyoxipng
Date: Wed, 07 Oct 2026 23:38:47 +0000
Message-ID: <571539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571539
X-GitHub-Login: TymanWasTaken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Attempt to use `python314Packages.pyoxipng` on latest nixpkgs (or `smoked-salmon` in my case, which depends on pyoxipng)
2. Observe build error

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347424013

### Relevant log output

```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/xcqkgyw032iizc18i8kspzgivm3dsdsf-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/test/test_oxipng.py"
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/cargo-deps-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing maturinBuildHook
maturinBuildHook flags: --jobs=2 --offline --target x86_64-unknown-linux-gnu --manylinux off --strip --out /build/source/dist --interpreter python3.14 --release
⚠️  Warning: You specified maturin~=1.8.0 in pyproject.toml under `build-system.requires`, but the current maturin version is 1.15.0
🐍 Found CPython 3.14 at /nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14
🔗 Found pyo3 bindings
[1m[92m   Compiling[0m target-lexicon v0.13.2
[1m[92m   Compiling[0m once_cell v1.21.3
[1m[92m   Compiling[0m crossbeam-utils v0.8.21
[1m[92m   Compiling[0m pyo3-build-config v0.25.1
[1m[92m   Compiling[0m proc-macro2 v1.0.101
[1m[92m   Compiling[0m unicode-ident v1.0.18
[1m[92m   Compiling[0m utf8parse v0.2.2
[1m[92m   Compiling[0m shlex v1.3.0
[1m[92m   Compiling[0m rustix v1.0.8
[1m[92m   Compiling[0m libc v0.2.175
[1m[92m   Compiling[0m cc v1.2.33
[1m[92m   Compiling[0m anstyle-parse v0.2.7
[1m[92m   Compiling[0m crossbeam-epoch v0.9.18
[1m[92m   Compiling[0m colorchoice v1.0.4
[1m[92m   Compiling[0m is_terminal_polyfill v1.70.1
[1m[92m   Compiling[0m anstyle-query v1.1.4
[1m[92m   Compiling[0m rayon-core v1.13.0
[1m[92m   Compiling[0m anstyle v1.0.11
[1m[92m   Compiling[0m bitflags v2.9.2
[1m[92m   Compiling[0m linux-raw-sys v0.9.4
[1m[92m   Compiling[0m anstream v0.6.20
[1m[92m   Compiling[0m libdeflate-sys v1.24.0
[1m[92m   Compiling[0m crossbeam-deque v0.8.6
[1m[92m   Compiling[0m quote v1.0.40
[1m[92m   Compiling[0m pyo3-ffi v0.25.1
[1m[92m   Compiling[0m pyo3-macros-backend v0.25.1
[1m[92m   Compiling[0m log v0.4.27
[1m[92m   Compiling[0m autocfg v1.5.0
[1m[92m   Compiling[0m radium v0.7.0
[1m[92m   Compiling[0m syn v2.0.106
[1m[92m   Compiling[0m memoffset v0.9.1
[1m[92m   Compiling[0m terminal_size v0.4.3
[1m[33mwarning[0m: libdeflate-sys@1.24.0: In file included from libdeflate/lib/adler32.c:28:
[1m[33mwarning[0m: libdeflate-sys@1.24.0: libdeflate/lib/x86/adler32_template.h:135:12: error: attribute 'target' argument 'no-evex512' is unknown
[1m[33mwarning[0m: libdeflate-sys@1.24.0:   135 | ADD_SUFFIX(reduce_to_32bits)(vec_t v_s1, vec_t v_s2, u32 *s1_p, u32 *s2_p)
[1m[33mwarning[0m: libdeflate-sys@1.24.0:       |            ^~~~~~~~~~~~~~~~
[1m[33mwarning[0m: libdeflate-sys@1.24.0: libdeflate/lib/lib_common.h:102:33: note: in definition of macro 'CONCAT_IMPL'
[1m[33mwarning[0m: libdeflate-sys@1.24.0:   102 | #define CONCAT_IMPL(a, b)       a##b
[1m[33mwarning[0m: libdeflate-sys@1.24.0:       |                                 ^
[1m[33mwarning[0m: libdeflate-sys@1.24.0: libdeflate/lib/lib_common.h:104:33: note: in expansion of macro 'CONCAT'
[1m[33mwarning[0m: libdeflate-sys@1.24.0:   104 | #define ADD_SUFFIX(name)        CONCAT(name, SUFFIX)
[1m[33mwarning[0m: libdeflate-sys@1.24.0:       |                                 ^~~~~~
[1m[33mwarning[0m: libdeflate-sys@1.24.0: libdeflate/lib/x86/adler32_template.h:135:1: note: in expansion of macro 'ADD_SUFFIX'
[1m[33mwarning[0m: libdeflate-sys@1.24.0:   135 | ADD_SUFFIX(reduce_to_32bits)(vec_t v_s1, vec_t v_s2, u32 *s1_p, u32 *s2_p)
[1m[33mwarning[0m: libdeflate-sys@1.24.0:       | ^~~~~~~~~~
[1m[33mwarning[0m: libdeflate-sys@1.24.0: In file included from libdeflate/lib/adler32.c:128:
[1m[33mwarning[0m: libdeflate-sys@1.24.0: libdeflate/lib/x86/adler32_impl.h:83:41: error: attribute 'target' argument 'no-evex512' is unknown
[1m[33mwarning[0m: libdeflate-sys@1.24.0:    83 | #  define adler32_x86_avx512_vl256_vnni adler32_x86_avx512_vl256_vnni
[1m[33mwarning[0m: libdeflate-sys@1.24.0:       |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[1m[33mwarning[0m: libdeflate-sys@1.24.0: libdeflate/lib/lib_common.h:102:33: note: in expansion of macro 'adler32_x86_avx512_vl256_vnni'
[1m[33mwarning[0m: libdeflate-sys@1.24.0:   102 | #define CONCAT_IMPL(a, b)       a##b
[1m[33mwarning[0m: libdeflate-sys@1.24.0:       |                                 ^
[1m[33mwarning[0m: libdeflate-sys@1.24.0: libdeflate/lib/lib_common.h:103:33: note: in expansion of macro 'CONCAT_IMPL'
[1m[33mwarning[0m: libdeflate-sys@1.24.0:   103 | #define CONCAT(a, b)            CONCAT_IMPL(a, b)
[1m[33mwarning[0m: libdeflate-sys@1.24.0:       |                                 ^~~~~~~~~~~
[1m[33mwarning[0m: libdeflate-sys@1.24.0: libdeflate/lib/lib_common.h:104:33: note: in expansion of macro 'CONCAT'
[1m[33mwarning[0m: libdeflate-sys@1.24.0:   104 | #define ADD_SUFFIX(name)        CONCAT(name, SUFFIX)
[1m[33mwarning[0m: libdeflate-sys@1.24.0:       |                                 ^~~~~~
[1m[33mwarning[0m: libdeflate-sys@1.24.0: libdeflate/lib/x86/adler32_template.h:183:1: note: in expansion of macro 'ADD_SUFFIX'
[1m[33mwarning[0m: libdeflate-sys@1.24.0:   183 | ADD_SUFFIX(adler32_x86)(u32 adler, const u8 *p, size_t len)
[1m[33mwarning[0m: libdeflate-sys@1.24.0:       | ^~~~~~~~~~
[1m[33mwarning[0m: libdeflate-sys@1.24.0: libdeflate/lib/x86/adler32_template.h:135:12: error: attribute 'target' argument 'evex512' is unknown
[1m[33mwarning[0m: libdeflate-sys@1.24.0:   135 | ADD_SUFFIX(reduce_to_32bits)(vec_t v_s1, vec_t v_s2, u32 *s1_p, u32 *s2_p)
[1m[33mwarning[0m: libdeflate-sys@1.24.0:       |            ^~~~~~~~~~~~~~~~
[1m[33mwarning[0m: libdeflate-sys@1.24.0: libdeflate/lib/lib_common.h:102:33: note: in definition of macro 'CONCAT_IMPL'
[1m[33mwarning[0m: libdeflate-sys@1.24.0:   102 | #define CONCAT_IMPL(a, b)       a##b
[1m[33mwarning[0m: libdeflate-sys@1.24.0:       |                                 ^
[1m[33mwarning[0m: libdeflate-sys@1.24.0: libdeflate/lib/lib_common.h:104:33: note: in expansion of macro 'CONCAT'
[1m[33mwarning[0m: libdeflate-sys@1.24.0:   104 | #define ADD_SUFFIX(name)        CONCAT(name, SUFFIX)
[1m[33mwarning[0m: libdeflate-sys@1.24.0:       |                                 ^~~~~~
[1m[33mwarning[0m: libdeflate-sys@1.24.0: libdeflate/lib/x86/adler32_template.h:135:1: note: in expansion of macro 'ADD_SUFFIX'
[1m[33mwarning[0m: libdeflate-sys@1.24.0:   135 | ADD_SUFFIX(reduce_to_32bits)(vec_t v_s1, vec_t v_s2, u32 *s1_p, u32 *s2_p)
[1m[33mwarning[0m: libdeflate-sys@1.24.0:       | ^~~~~~~~~~
[1m[33mwarning[0m: libdeflate-sys@1.24.0: libdeflate/lib/x86/adler32_impl.h:95:41: error: attribute 'target' argument 'evex512' is unknown
[1m[33mwarning[0m: libdeflate-sys@1.24.0:    95 | #  define adler32_x86_avx512_vl512_vnni adler32_x86_avx512_vl512_vnni
[1m[33mwarning[0m: libdeflate-sys@1.24.0:       |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[1m[33mwarning[0m: libdeflate-sys@1.24.0: libdeflate/lib/lib_common.h:102:33: note: in expansion of macro 'adler32_x86_avx512_vl512_vnni'
[1m[33mwarning[0m: libdeflate-sys@1.24.0:   102 | #define CONCAT_IMPL(a, b)       a##b
[1m[33mwarning[0m: libdeflate-sys@1.24.0:       |                                 ^
[1m[33mwarning[0m: libdeflate-sys@1.24.0: libdeflate/lib/lib_common.h:103:33: note: in expansion of macro 'CONCAT_IMPL'
[1m[33mwarning[0m: libdeflate-sys@1.24.0:   103 | #define CONCAT(a, b)            CONCAT_IMPL(a, b)
[1m[33mwarning[0m: libdeflate-sys@1.24.0:       |                                 ^~~~~~~~~~~
[1m[33mwarning[0m: libdeflate-sys@1.24.0: libdeflate/lib/lib_common.h:104:33: note: in expansion of macro 'CONCAT'
[1m[33mwarning[0m: libdeflate-sys@1.24.0:   104 | #define ADD_SUFFIX(name)        CONCAT(name, SUFFIX)
[1m[33mwarning[0m: libdeflate-sys@1.24.0:       |                                 ^~~~~~
[1m[33mwarning[0m: libdeflate-sys@1.24.0: libdeflate/lib/x86/adler32_template.h:183:1: note: in expansion of macro 'ADD_SUFFIX'
[1m[33mwarning[0m: libdeflate-sys@1.24.0:   183 | ADD_SUFFIX(adler32_x86)(u32 adler, const u8 *p, size_t len)
[1m[33mwarning[0m: libdeflate-sys@1.24.0:       | ^~~~~~~~~~
[1m[33mwarning[0m: libdeflate-sys@1.24.0: In file included from libdeflate/lib/x86/adler32_impl.h:89:
[1m[33mwarning[0m: libdeflate-sys@1.24.0: libdeflate/lib/x86/adler32_template.h: In function 'adler32_x86_avx512_vl256_vnni':
[1m[33mwarning[0m: libdeflate-sys@1.24.0: libdeflate/lib/x86/adler32_template.h:197:21: warning: AVX vector return without AVX enabled changes the ABI [-Wpsabi]
[1m[33mwarning[0m: libdeflate-sys@1.24.0:   197 |         const vec_t ones = VSET1_8(1);
[1m[33mwarning[0m: libdeflate-sys@1.24.0:       |                     ^~~~
[1m[33mwarning[0m: libdeflate-sys@1.24.0: libdeflate/lib/x86/adler32_template.h: In function 'reduce_to_32bits_avx512_vl256_vnni':
[1m[33mwarning[0m: libdeflate-sys@1.24.0: libdeflate/lib/x86/adler32_template.h:135:12: note: the ABI for passing parameters with 32-byte alignment has changed in GCC 4.6
[1m[33mwarning[0m: libdeflate-sys@1.24.0:   135 | ADD_SUFFIX(reduce_to_32bits)(vec_t v_s1, vec_t v_s2, u32 *s1_p, u32 *s2_p)
[1m[33mwarning[0m: libdeflate-sys@1.24.0:       |            ^~~~~~~~~~~~~~~~
[1m[33mwarning[0m: libdeflate-sys@1.24.0: libdeflate/lib/lib_common.h:102:33: note: in definition of macro 'CONCAT_IMPL'
[1m[33mwarning[0m: libdeflate-sys@1.24.0:   102 | #define CONCAT_IMPL(a, b)       a##b
[1m[33mwarning[0m: libdeflate-sys@1.24.0:       |                                 ^
[1m[33mwarning[0m: libdeflate-sys@1.24.0: libdeflate/lib/lib_common.h:104:33: note: in expansion of macro 'CONCAT'
[1m[33mwarning[0m: libdeflate-sys@1.24.0:   104 | #define ADD_SUFFIX(name)        CONCAT(name, SUFFIX)
[1m[33mwarning[0m: libdeflate-sys@1.24.0:       |                                 ^~~~~~
[1m[33mwarning[0m: libdeflate-sys@1.24.0: libdeflate/lib/x86/adler32_template.h:135:1: note: in expansion of macro 'ADD_SUFFIX'
[1m[33mwarning[0m: libdeflate-sys@1.24.0:   135 | ADD_SUFFIX(reduce_to_32bits)(vec_t v_s1, vec_t v_s2, u32 *s1_p, u32 *s2_p)
[1m[33mwarning[0m: libdeflate-sys@1.24.0:       | ^~~~~~~~~~
[1m[33mwarning[0m: libdeflate-sys@1.24.0: In file included from libdeflate/lib/x86/adler32_impl.h:101:
[1m[33mwarning[0m: libdeflate-sys@1.24.0: libdeflate/lib/x86/adler32_template.h: In function 'adler32_x86_avx512_vl512_vnni':
[1m[33mwarning[0m: libdeflate-sys@1.24.0: libdeflate/lib/x86/adler32_template.h:197:21: warning: AVX512F vector return without AVX512F enabled changes the ABI [-Wpsabi]
[1m[33mwarning[0m: libdeflate-sys@1.24.0:   197 |         const vec_t ones = VSET1_8(1);
[1m[33mwarning[0m: libdeflate-sys@1.24.0:       |                     ^~~~
[1m[91merror[0m: failed to run custom build command for `libdeflate-sys v1.24.0`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/libdeflate-sys-3feae4f0aabbdf4a/build-script-build` (exit status: 1)
  --- stdout
  OPT_LEVEL = Some(3)
  TARGET = Some(x86_64-unknown-linux-gnu)
  HOST = Some(x86_64-unknown-linux-gnu)
  cargo:rerun-if-env-changed=CC_x86_64-unknown-linux-gnu
  CC_x86_64-unknown-linux-gnu = None
  cargo:rerun-if-env-changed=CC_x86_64_unknown_linux_gnu
  CC_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=HOST_CC
  HOST_CC = Some(/nix/store/j1938gsbvbhkyz4kbmvjk56r479mkw3s-gcc-wrapper-16.2.0/bin/cc)
  RUSTC_WRAPPER = None
  cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
  cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
  CRATE_CC_NO_DEFAULTS = None
  DEBUG = Some(false)
  CARGO_CFG_TARGET_FEATURE = Some(fxsr,sse,sse2)
  cargo:rerun-if-env-changed=CFLAGS
  CFLAGS = None
  cargo:rerun-if-env-changed=HOST_CFLAGS
  HOST_CFLAGS = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64_unknown_linux_gnu
  CFLAGS_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64-unknown-linux-gnu
  CFLAGS_x86_64-unknown-linux-gnu = None
  CARGO_ENCODED_RUSTFLAGS = Some(-Cforce-frame-pointers=yes)
  OUT_DIR = Some(/build/source/target/x86_64-unknown-linux-gnu/release/build/libdeflate-sys-8872ff9affe7be08/out)
  cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
  cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
  CRATE_CC_NO_DEFAULTS = None
  TARGET = Some(x86_64-unknown-linux-gnu)
  CARGO_CFG_TARGET_FEATURE = Some(fxsr,sse,sse2)
  HOST = Some(x86_64-unknown-linux-gnu)
  cargo:rerun-if-env-changed=CFLAGS
  CFLAGS = None
  cargo:rerun-if-env-changed=HOST_CFLAGS
  HOST_CFLAGS = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64_unknown_linux_gnu
  CFLAGS_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64-unknown-linux-gnu
  CFLAGS_x86_64-unknown-linux-gnu = None
  cargo:warning=In file included from libdeflate/lib/adler32.c:28:
  cargo:warning=libdeflate/lib/x86/adler32_template.h:135:12: error: attribute 'target' argument 'no-evex512' is unknown
  cargo:warning=  135 | ADD_SUFFIX(reduce_to_32bits)(vec_t v_s1, vec_t v_s2, u32 *s1_p, u32 *s2_p)
  cargo:warning=      |            ^~~~~~~~~~~~~~~~
  cargo:warning=libdeflate/lib/lib_common.h:102:33: note: in definition of macro 'CONCAT_IMPL'
  cargo:warning=  102 | #define CONCAT_IMPL(a, b)       a##b
  cargo:warning=      |                                 ^
  cargo:warning=libdeflate/lib/lib_common.h:104:33: note: in expansion of macro 'CONCAT'
  cargo:warning=  104 | #define ADD_SUFFIX(name)        CONCAT(name, SUFFIX)
  cargo:warning=      |                                 ^~~~~~
  cargo:warning=libdeflate/lib/x86/adler32_template.h:135:1: note: in expansion of macro 'ADD_SUFFIX'
  cargo:warning=  135 | ADD_SUFFIX(reduce_to_32bits)(vec_t v_s1, vec_t v_s2, u32 *s1_p, u32 *s2_p)
  cargo:warning=      | ^~~~~~~~~~
  cargo:warning=In file included from libdeflate/lib/adler32.c:128:
  cargo:warning=libdeflate/lib/x86/adler32_impl.h:83:41: error: attribute 'target' argument 'no-evex512' is unknown
  cargo:warning=   83 | #  define adler32_x86_avx512_vl256_vnni adler32_x86_avx512_vl256_vnni
  cargo:warning=      |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  cargo:warning=libdeflate/lib/lib_common.h:102:33: note: in expansion of macro 'adler32_x86_avx512_vl256_vnni'
  cargo:warning=  102 | #define CONCAT_IMPL(a, b)       a##b
  cargo:warning=      |                                 ^
  cargo:warning=libdeflate/lib/lib_common.h:103:33: note: in expansion of macro 'CONCAT_IMPL'
  cargo:warning=  103 | #define CONCAT(a, b)            CONCAT_IMPL(a, b)
  cargo:warning=      |                                 ^~~~~~~~~~~
  cargo:warning=libdeflate/lib/lib_common.h:104:33: note: in expansion of macro 'CONCAT'
  cargo:warning=  104 | #define ADD_SUFFIX(name)        CONCAT(name, SUFFIX)
  cargo:warning=      |                                 ^~~~~~
  cargo:warning=libdeflate/lib/x86/adler32_template.h:183:1: note: in expansion of macro 'ADD_SUFFIX'
  cargo:warning=  183 | ADD_SUFFIX(adler32_x86)(u32 adler, const u8 *p, size_t len)
  cargo:warning=      | ^~~~~~~~~~
  cargo:warning=libdeflate/lib/x86/adler32_template.h:135:12: error: attribute 'target' argument 'evex512' is unknown
  cargo:warning=  135 | ADD_SUFFIX(reduce_to_32bits)(vec_t v_s1, vec_t v_s2, u32 *s1_p, u32 *s2_p)
  cargo:warning=      |            ^~~~~~~~~~~~~~~~
  cargo:warning=libdeflate/lib/lib_common.h:102:33: note: in definition of macro 'CONCAT_IMPL'
  cargo:warning=  102 | #define CONCAT_IMPL(a, b)       a##b
  cargo:warning=      |                                 ^
  cargo:warning=libdeflate/lib/lib_common.h:104:33: note: in expansion of macro 'CONCAT'
  cargo:warning=  104 | #define ADD_SUFFIX(name)        CONCAT(name, SUFFIX)
  cargo:warning=      |                                 ^~~~~~
  cargo:warning=libdeflate/lib/x86/adler32_template.h:135:1: note: in expansion of macro 'ADD_SUFFIX'
  cargo:warning=  135 | ADD_SUFFIX(reduce_to_32bits)(vec_t v_s1, vec_t v_s2, u32 *s1_p, u32 *s2_p)
  cargo:warning=      | ^~~~~~~~~~
  cargo:warning=libdeflate/lib/x86/adler32_impl.h:95:41: error: attribute 'target' argument 'evex512' is unknown
  cargo:warning=   95 | #  define adler32_x86_avx512_vl512_vnni adler32_x86_avx512_vl512_vnni
  cargo:warning=      |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  cargo:warning=libdeflate/lib/lib_common.h:102:33: note: in expansion of macro 'adler32_x86_avx512_vl512_vnni'
  cargo:warning=  102 | #define CONCAT_IMPL(a, b)       a##b
  cargo:warning=      |                                 ^
  cargo:warning=libdeflate/lib/lib_common.h:103:33: note: in expansion of macro 'CONCAT_IMPL'
  cargo:warning=  103 | #define CONCAT(a, b)            CONCAT_IMPL(a, b)
  cargo:warning=      |                                 ^~~~~~~~~~~
  cargo:warning=libdeflate/lib/lib_common.h:104:33: note: in expansion of macro 'CONCAT'
  cargo:warning=  104 | #define ADD_SUFFIX(name)        CONCAT(name, SUFFIX)
  cargo:warning=      |                                 ^~~~~~
  cargo:warning=libdeflate/lib/x86/adler32_template.h:183:1: note: in expansion of macro 'ADD_SUFFIX'
  cargo:warning=  183 | ADD_SUFFIX(adler32_x86)(u32 adler, const u8 *p, size_t len)
  cargo:warning=      | ^~~~~~~~~~
  cargo:warning=In file included from libdeflate/lib/x86/adler32_impl.h:89:
  cargo:warning=libdeflate/lib/x86/adler32_template.h: In function 'adler32_x86_avx512_vl256_vnni':
  cargo:warning=libdeflate/lib/x86/adler32_template.h:197:21: warning: AVX vector return without AVX enabled changes the ABI [-Wpsabi]
  cargo:warning=  197 |         const vec_t ones = VSET1_8(1);
  cargo:warning=      |                     ^~~~
  cargo:warning=libdeflate/lib/x86/adler32_template.h: In function 'reduce_to_32bits_avx512_vl256_vnni':
  cargo:warning=libdeflate/lib/x86/adler32_template.h:135:12: note: the ABI for passing parameters with 32-byte alignment has changed in GCC 4.6
  cargo:warning=  135 | ADD_SUFFIX(reduce_to_32bits)(vec_t v_s1, vec_t v_s2, u32 *s1_p, u32 *s2_p)
  cargo:warning=      |            ^~~~~~~~~~~~~~~~
  cargo:warning=libdeflate/lib/lib_common.h:102:33: note: in definition of macro 'CONCAT_IMPL'
  cargo:warning=  102 | #define CONCAT_IMPL(a, b)       a##b
  cargo:warning=      |                                 ^
  cargo:warning=libdeflate/lib/lib_common.h:104:33: note: in expansion of macro 'CONCAT'
  cargo:warning=  104 | #define ADD_SUFFIX(name)        CONCAT(name, SUFFIX)
  cargo:warning=      |                                 ^~~~~~
  cargo:warning=libdeflate/lib/x86/adler32_template.h:135:1: note: in expansion of macro 'ADD_SUFFIX'
  cargo:warning=  135 | ADD_SUFFIX(reduce_to_32bits)(vec_t v_s1, vec_t v_s2, u32 *s1_p, u32 *s2_p)
  cargo:warning=      | ^~~~~~~~~~
  cargo:warning=In file included from libdeflate/lib/x86/adler32_impl.h:101:
  cargo:warning=libdeflate/lib/x86/adler32_template.h: In function 'adler32_x86_avx512_vl512_vnni':
  cargo:warning=libdeflate/lib/x86/adler32_template.h:197:21: warning: AVX512F vector return without AVX512F enabled changes the ABI [-Wpsabi]
  cargo:warning=  197 |         const vec_t ones = VSET1_8(1);
  cargo:warning=      |                     ^~~~

  --- stderr


  error occurred in cc-rs: command did not execute successfully (status code exit status: 1): LC_ALL="C" "/nix/store/j1938gsbvbhkyz4kbmvjk56r479mkw3s-gcc-wrapper-16.2.0/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "-I" "libdeflate" "-fno-omit-frame-pointer" "-o" "/build/source/target/x86_64-unknown-linux-gnu/release/build/libdeflate-sys-8872ff9affe7be08/out/lib/81d37bb229f1c0d9-adler32.o" "-c" "libdeflate/lib/adler32.c"


[1m[33mwarning[0m: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with "exit status: 101": `env -u CARGO PYO3_BUILD_EXTENSION_MODULE="1" PYO3_ENVIRONMENT_SIGNATURE="cpython-3.14-64bit" PYO3_PYTHON="/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14" PYTHON_SYS_EXECUTABLE="/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14" "cargo" "rustc" "--jobs" "2" "--profile" "release" "--target" "x86_64-unknown-linux-gnu" "--message-format" "json-render-diagnostics" "--offline" "--manifest-path" "/build/source/Cargo.toml" "--lib" "--" "-C" "strip=symbols"`
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.9, NixOS, 26.11 (Zokor), 26.11.20261005.494ce7f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/pgp7knjgswsdv1mzgdhx21v8zmdkbisy-source`



### Notify maintainers

@undefined-landmark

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
GitHub: https://github.com/NixOS/nixpkgs/issues/571539
