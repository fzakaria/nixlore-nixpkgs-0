From: "monk3yd" <monk3yd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.impit: init at 0.7.1
Date: Tue, 14 Oct 2025 06:28:47 +0000
Message-ID: <451542.rc2428048083@nixpkgs.nixlore.dev>
In-Reply-To: <451542.rc2426752930@nixpkgs.nixlore.dev>
References: <451542@nixpkgs.nixlore.dev> <451542.rc2426752930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451542#discussion_r2428048083
X-GitHub-Login: monk3yd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/impit/default.nix b/pkgs/development/python-modules/impit/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +  RUSTFLAGS = "--cfg reqwest_unstable";
> +  nativeBuildInputs = [
> +    rustPlatform.cargoSetupHook
> +    rustPlatform.maturinBuildHook
> +    cargo
> +    rustc
> +    perl

For openssl

```
[monk3yd@zephyrus]➜ nixpkgs nix-build -A python3Packages.impit
this derivation will be built:
  /nix/store/mvcbsxh9a8zzszzxvgfndqiq5hrqam21-python3.13-impit-0.7.1.drv
building '/nix/store/mvcbsxh9a8zzszzxvgfndqiq5hrqam21-python3.13-impit-0.7.1.drv'...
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
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/s1x56asadmd5xc2dfb68x1nd2c6inkan-impit-0.7.1.tar.gz
source root is impit-0.7.1
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
setting SOURCE_DATE_EPOCH to timestamp 1757327384 of file "impit-0.7.1/python/impit/py.typed"
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/impit-0.7.1/Cargo.lock and /build/cargo-deps-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing maturinBuildHook
maturinBuildHook flags: --jobs=16 --offline --target x86_64-unknown-linux-gnu --manylinux off --strip --release --out /build/impit-0.7.1/dist --interpreter python3.13
🍹 Building a mixed python/rust project
🔗 Found pyo3 bindings
🐍 Found CPython 3.13 at /nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3.13
   Compiling proc-macro2 v1.0.101
   Compiling unicode-ident v1.0.18
   Compiling libc v0.2.175
   Compiling cfg-if v1.0.3
   Compiling pin-project-lite v0.2.16
   Compiling autocfg v1.5.0
   Compiling smallvec v1.15.1
   Compiling shlex v1.3.0
   Compiling futures-core v0.3.31
   Compiling parking_lot_core v0.9.11
   Compiling scopeguard v1.2.0
   Compiling portable-atomic v1.11.1
   Compiling futures-io v0.3.31
   Compiling critical-section v1.2.0
   Compiling bytes v1.10.1
   Compiling slab v0.4.11
   Compiling stable_deref_trait v1.2.0
   Compiling itoa v1.0.15
   Compiling value-bag v1.11.1
   Compiling futures-sink v0.3.31
   Compiling memchr v2.7.5
   Compiling pkg-config v0.3.32
   Compiling bitflags v2.9.2
   Compiling siphasher v1.0.1
   Compiling rand_core v0.6.4
   Compiling pin-utils v0.1.0
   Compiling futures-channel v0.3.31
   Compiling crossbeam-utils v0.8.21
   Compiling target-lexicon v0.13.2
   Compiling futures-task v0.3.31
   Compiling fs_extra v1.3.0
   Compiling phf_shared v0.11.3
   Compiling rand v0.8.5
   Compiling log v0.4.27
   Compiling dunce v1.0.5
   Compiling lock_api v0.4.13
   Compiling fastrand v2.3.0
   Compiling zeroize v1.8.1
   Compiling litemap v0.8.0
   Compiling parking v2.2.1
   Compiling fnv v1.0.7
   Compiling writeable v0.6.1
   Compiling icu_normalizer_data v2.0.0
   Compiling aws-lc-rs v1.13.3
   Compiling serde v1.0.219
   Compiling icu_properties_data v2.0.1
   Compiling http v1.3.1
   Compiling atomic-waker v1.1.2
   Compiling alloc-no-stdlib v2.0.4
   Compiling percent-encoding v2.3.2
   Compiling quote v1.0.40
   Compiling once_cell v1.21.3
   Compiling getrandom v0.3.3
   Compiling phf_generator v0.11.3
   Compiling concurrent-queue v2.5.0
   Compiling zerocopy v0.8.26
   Compiling alloc-stdlib v0.2.2
   Compiling rustls-pki-types v1.12.0
   Compiling vcpkg v0.2.15
   Compiling brotli-decompressor v5.0.0
   Compiling syn v2.0.106
   Compiling tracing-core v0.1.34
   Compiling pyo3-build-config v0.26.0
   Compiling event-listener v5.4.1
   Compiling phf_codegen v0.11.3
   Compiling untrusted v0.9.0
   Compiling cfg_aliases v0.2.1
   Compiling rustls v0.23.29 (https://github.com/apify/rustls?branch=main#f384c6c1)
   Compiling rustix v1.0.8
   Compiling jobserver v0.1.33
   Compiling signal-hook-registry v1.4.6
   Compiling mio v1.0.4
   Compiling socket2 v0.6.0
   Compiling getrandom v0.2.16
   Compiling cc v1.2.33
   Compiling parking_lot v0.12.4
   Compiling tracing v0.1.41
   Compiling event-listener-strategy v0.5.4
   Compiling new_debug_unreachable v1.0.6
   Compiling rand_core v0.9.3
   Compiling thiserror v2.0.16
   Compiling http-body v1.0.1
   Compiling futures-lite v2.6.1
   Compiling hashbrown v0.15.5
   Compiling brotli v8.0.2
   Compiling equivalent v1.0.2
   Compiling tinyvec_macros v0.1.1
   Compiling httparse v1.10.1
   Compiling subtle v2.6.1
   Compiling utf8_iter v1.0.4
   Compiling linux-raw-sys v0.9.4
   Compiling heck v0.5.0
   Compiling tinyvec v1.10.0
   Compiling string_cache_codegen v0.5.4
   Compiling form_urlencoded v1.2.2
   Compiling foreign-types-shared v0.1.1
   Compiling encoding_index_tests v0.1.4
   Compiling precomputed-hash v0.1.1
   Compiling try-lock v0.2.5
   Compiling ipnet v2.11.0
   Compiling tower-service v0.3.3
   Compiling openssl v0.10.73
   Compiling want v0.3.1
   Compiling cmake v0.1.54
   Compiling openssl-src v300.5.2+3.5.2
   Compiling indexmap v2.10.0
   Compiling web_atoms v0.1.3
   Compiling foreign-types v0.3.2
   Compiling async-lock v3.4.1
   Compiling quinn-udp v0.5.13
   Compiling async-task v4.7.1
   Compiling native-tls v0.2.14
   Compiling version_check v0.9.5
   Compiling num-conv v0.1.0
   Compiling crc32fast v1.5.0
   Compiling mac v0.1.1
   Compiling powerfmt v0.2.0
   Compiling zstd-safe v7.2.4
   Compiling time-core v0.1.4
   Compiling futf v0.1.5
   Compiling pyo3-macros-backend v0.26.0
   Compiling cookie v0.18.1
   Compiling time-macros v0.2.22
   Compiling ppv-lite86 v0.2.21
   Compiling deranged v0.4.0
   Compiling pyo3-ffi v0.26.0
   Compiling async-channel v2.5.0
   Compiling socket2 v0.5.10
   Compiling quinn v0.11.8
   Compiling num-traits v0.2.19
   Compiling rustc-hash v2.1.1
   Compiling utf-8 v0.7.6
   Compiling dtoa v1.0.10
   Compiling lru-slab v0.1.2
   Compiling base64 v0.22.1
   Compiling ryu v1.0.20
   Compiling adler2 v2.0.1
   Compiling aws-lc-sys v0.30.0
   Compiling ring v0.17.14
   Compiling openssl-sys v0.9.109
   Compiling zstd-sys v2.0.15+zstd.1.5.7
   Compiling serde_json v1.0.143
   Compiling openssl-probe v0.1.6
   Compiling rand_chacha v0.9.0
   Compiling miniz_oxide v0.8.9
   Compiling dtoa-short v0.3.5
   Compiling tendril v0.4.3
   Compiling rand v0.9.2
   Compiling webpki-roots v1.0.2
   Compiling selectors v0.31.0
   Compiling piper v0.2.4
   Compiling memoffset v0.9.1
   Compiling sync_wrapper v1.0.2
   Compiling string_cache v0.8.9
warning: openssl-sys@0.9.109: configuring OpenSSL build: Command 'perl' not found. Is perl installed?
warning: openssl-sys@0.9.109: openssl-src: failed to build OpenSSL from source
error: failed to run custom build command for `openssl-sys v0.9.109`

Caused by:
  process didn't exit successfully: `/build/impit-0.7.1/target/release/build/openssl-sys-d94d45a92b9ec600/build-script-main` (exit status: 1)
  --- stdout
  cargo:rustc-check-cfg=cfg(osslconf, values("OPENSSL_NO_OCB", "OPENSSL_NO_SM4", "OPENSSL_NO_SEED", "OPENSSL_NO_CHACHA", "OPENSSL_NO_CAST", "OPENSSL_NO_IDEA", "OPENSSL_NO_CAMELLIA", "OPENSSL_NO_RC4", "OPENSSL_NO_BF", "OPENSSL_NO_PSK", "OPENSSL_NO_DEPRECATED_3_0", "OPENSSL_NO_SCRYPT", "OPENSSL_NO_SM3", "OPENSSL_NO_RMD160", "OPENSSL_NO_EC2M", "OPENSSL_NO_OCSP", "OPENSSL_NO_CMS", "OPENSSL_NO_COMP", "OPENSSL_NO_SOCK", "OPENSSL_NO_STDIO", "OPENSSL_NO_EC", "OPENSSL_NO_SSL3_METHOD", "OPENSSL_NO_KRB5", "OPENSSL_NO_TLSEXT", "OPENSSL_NO_SRP", "OPENSSL_NO_RFC3779", "OPENSSL_NO_SHA", "OPENSSL_NO_NEXTPROTONEG", "OPENSSL_NO_ENGINE", "OPENSSL_NO_BUF_FREELISTS", "OPENSSL_NO_RC2"))
  cargo:rustc-check-cfg=cfg(openssl)
  cargo:rustc-check-cfg=cfg(libressl)
  cargo:rustc-check-cfg=cfg(boringssl)
  cargo:rustc-check-cfg=cfg(awslc)
  cargo:rustc-check-cfg=cfg(libressl250)
  cargo:rustc-check-cfg=cfg(libressl251)
  cargo:rustc-check-cfg=cfg(libressl252)
  cargo:rustc-check-cfg=cfg(libressl261)
  cargo:rustc-check-cfg=cfg(libressl270)
  cargo:rustc-check-cfg=cfg(libressl271)
  cargo:rustc-check-cfg=cfg(libressl273)
  cargo:rustc-check-cfg=cfg(libressl280)
  cargo:rustc-check-cfg=cfg(libressl281)
  cargo:rustc-check-cfg=cfg(libressl291)
  cargo:rustc-check-cfg=cfg(libressl310)
  cargo:rustc-check-cfg=cfg(libressl321)
  cargo:rustc-check-cfg=cfg(libressl332)
  cargo:rustc-check-cfg=cfg(libressl340)
  cargo:rustc-check-cfg=cfg(libressl350)
  cargo:rustc-check-cfg=cfg(libressl360)
  cargo:rustc-check-cfg=cfg(libressl361)
  cargo:rustc-check-cfg=cfg(libressl370)
  cargo:rustc-check-cfg=cfg(libressl380)
  cargo:rustc-check-cfg=cfg(libressl381)
  cargo:rustc-check-cfg=cfg(libressl382)
  cargo:rustc-check-cfg=cfg(libressl390)
  cargo:rustc-check-cfg=cfg(libressl400)
  cargo:rustc-check-cfg=cfg(libressl410)
  cargo:rustc-check-cfg=cfg(ossl101)
  cargo:rustc-check-cfg=cfg(ossl102)
  cargo:rustc-check-cfg=cfg(ossl102f)
  cargo:rustc-check-cfg=cfg(ossl102h)
  cargo:rustc-check-cfg=cfg(ossl110)
  cargo:rustc-check-cfg=cfg(ossl110f)
  cargo:rustc-check-cfg=cfg(ossl110g)
  cargo:rustc-check-cfg=cfg(ossl110h)
  cargo:rustc-check-cfg=cfg(ossl111)
  cargo:rustc-check-cfg=cfg(ossl111b)
  cargo:rustc-check-cfg=cfg(ossl111c)
  cargo:rustc-check-cfg=cfg(ossl111d)
  cargo:rustc-check-cfg=cfg(ossl300)
  cargo:rustc-check-cfg=cfg(ossl310)
  cargo:rustc-check-cfg=cfg(ossl320)
  cargo:rustc-check-cfg=cfg(ossl330)
  cargo:rustc-check-cfg=cfg(ossl340)
  cargo:rerun-if-env-changed=X86_64_UNKNOWN_LINUX_GNU_OPENSSL_NO_VENDOR
  X86_64_UNKNOWN_LINUX_GNU_OPENSSL_NO_VENDOR unset
  cargo:rerun-if-env-changed=OPENSSL_NO_VENDOR
  OPENSSL_NO_VENDOR unset
  cargo:rerun-if-env-changed=X86_64_UNKNOWN_LINUX_GNU_OPENSSL_CONFIG_DIR
  X86_64_UNKNOWN_LINUX_GNU_OPENSSL_CONFIG_DIR unset
  cargo:rerun-if-env-changed=OPENSSL_CONFIG_DIR
  OPENSSL_CONFIG_DIR unset
  TARGET = Some(x86_64-unknown-linux-gnu)
  OUT_DIR = Some(/build/impit-0.7.1/target/x86_64-unknown-linux-gnu/release/build/openssl-sys-f3949360d1f9fa0b/out)
  cargo:rerun-if-env-changed=CC_x86_64-unknown-linux-gnu
  CC_x86_64-unknown-linux-gnu = None
  cargo:rerun-if-env-changed=CC_x86_64_unknown_linux_gnu
  CC_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=HOST_CC
  HOST_CC = Some(/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/cc)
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
  CARGO_ENCODED_RUSTFLAGS = Some(--cfgreqwest_unstable)
  cargo:rerun-if-env-changed=AR_x86_64-unknown-linux-gnu
  AR_x86_64-unknown-linux-gnu = None
  cargo:rerun-if-env-changed=AR_x86_64_unknown_linux_gnu
  AR_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=HOST_AR
  HOST_AR = None
  cargo:rerun-if-env-changed=AR
  AR = Some(ar)
  cargo:rerun-if-env-changed=CC_KNOWN_WRAPPER_CUSTOM
  CC_KNOWN_WRAPPER_CUSTOM = None
  cargo:rerun-if-env-changed=ARFLAGS
  ARFLAGS = None
  cargo:rerun-if-env-changed=HOST_ARFLAGS
  HOST_ARFLAGS = None
  cargo:rerun-if-env-changed=ARFLAGS_x86_64_unknown_linux_gnu
  ARFLAGS_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=ARFLAGS_x86_64-unknown-linux-gnu
  ARFLAGS_x86_64-unknown-linux-gnu = None
  cargo:rerun-if-env-changed=RANLIB_x86_64-unknown-linux-gnu
  RANLIB_x86_64-unknown-linux-gnu = None
  cargo:rerun-if-env-changed=RANLIB_x86_64_unknown_linux_gnu
  RANLIB_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=HOST_RANLIB
  HOST_RANLIB = None
  cargo:rerun-if-env-changed=RANLIB
  RANLIB = Some(ranlib)
  cargo:rerun-if-env-changed=RANLIBFLAGS
  RANLIBFLAGS = None
  cargo:rerun-if-env-changed=HOST_RANLIBFLAGS
  HOST_RANLIBFLAGS = None
  cargo:rerun-if-env-changed=RANLIBFLAGS_x86_64_unknown_linux_gnu
  RANLIBFLAGS_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=RANLIBFLAGS_x86_64-unknown-linux-gnu
  RANLIBFLAGS_x86_64-unknown-linux-gnu = None
  running cd "/build/impit-0.7.1/target/x86_64-unknown-linux-gnu/release/build/openssl-sys-f3949360d1f9fa0b/out/openssl-build/build/src" && env -u CROSS_COMPILE AR="ar" CC="/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/cc" RANLIB="ranlib" "perl" "./Configure" "--prefix=/build/impit-0.7.1/target/x86_64-unknown-linux-gnu/release/build/openssl-sys-f3949360d1f9fa0b/out/openssl-build/install" "--openssldir=/usr/local/ssl" "no-shared" "no-module" "no-tests" "no-comp" "no-zlib" "no-zlib-dynamic" "--libdir=lib" "no-ssl3" "no-md2" "no-rc5" "no-weak-ssl-ciphers" "no-camellia" "no-idea" "no-seed" "linux-x86_64" "-O2" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64"
  cargo:warning=configuring OpenSSL build: Command 'perl' not found. Is perl installed?
  cargo:warning=openssl-src: failed to build OpenSSL from source

  --- stderr



  Error configuring OpenSSL build:
      Command 'perl' not found. Is perl installed?
      Command failed: cd "/build/impit-0.7.1/target/x86_64-unknown-linux-gnu/release/build/openssl-sys-f3949360d1f9fa0b/out/openssl-build/build/src" && env -u CROSS_COMPILE AR="ar" CC="/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/cc" RANLIB="ranlib" "perl" "./Configure" "--prefix=/build/impit-0.7.1/target/x86_64-unknown-linux-gnu/release/build/openssl-sys-f3949360d1f9fa0b/out/openssl-build/install" "--openssldir=/usr/local/ssl" "no-shared" "no-module" "no-tests" "no-comp" "no-zlib" "no-zlib-dynamic" "--libdir=lib" "no-ssl3" "no-md2" "no-rc5" "no-weak-ssl-ciphers" "no-camellia" "no-idea" "no-seed" "linux-x86_64" "-O2" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64"



warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with "exit status: 101": `env -u CARGO PYO3_BUILD_EXTENSION_MODULE="1" PYO3_ENVIRONMENT_SIGNATURE="cpython-3.13-64bit" PYO3_PYTHON="/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3.13" PYTHON_SYS_EXECUTABLE="/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3.13" "cargo" "rustc" "--jobs" "16" "--target" "x86_64-unknown-linux-gnu" "--message-format" "json-render-diagnostics" "--offline" "--manifest-path" "/build/impit-0.7.1/impit-python/Cargo.toml" "--release" "--lib" "--" "-C" "str
ip=symbols"`
error: builder for '/nix/store/mvcbsxh9a8zzszzxvgfndqiq5hrqam21-python3.13-impit-0.7.1.drv' failed with exit code 1;
       last 25 log lines:
       >   RANLIBFLAGS = None
       >   cargo:rerun-if-env-changed=HOST_RANLIBFLAGS
       >   HOST_RANLIBFLAGS = None
       >   cargo:rerun-if-env-changed=RANLIBFLAGS_x86_64_unknown_linux_gnu
       >   RANLIBFLAGS_x86_64_unknown_linux_gnu = None
       >   cargo:rerun-if-env-changed=RANLIBFLAGS_x86_64-unknown-linux-gnu
       >   RANLIBFLAGS_x86_64-unknown-linux-gnu = None
       >   running cd "/build/impit-0.7.1/target/x86_64-unknown-linux-gnu/release/build/openssl-sys-f3949360d1f9fa0b/out/openssl-build/build/src" && env -u CROSS_COMPILE AR="ar" CC="/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/cc" RANLIB="ranlib" "perl" "./Configure" "--prefix=/build/impit-0.7.1/target/x86_64-unknown-linux-gnu/release/build/openssl-sys-f3949360d1f9fa0b/out/openssl-build/install" "--openssldir=/usr/local/ssl" "no-shared" "no-module" "no-tests" "no-comp" "no-zlib" "no-zlib-dynamic" "--libdir=lib" "no-ssl3" "no-md2" "no-rc5" "no-weak-ssl-ciphers" "no-camellia" "no-idea" "no-seed" "linux-x86_64" "-O2" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64"
       >   cargo:warning=configuring OpenSSL build: Command 'perl' not found. Is perl installed?
       >   cargo:warning=openssl-src: failed to build OpenSSL from source
       >
       >   --- stderr
       >
       >
       >
       >   Error configuring OpenSSL build:
       >       Command 'perl' not found. Is perl installed?
       >       Command failed: cd "/build/impit-0.7.1/target/x86_64-unknown-linux-gnu/release/build/openssl-sys-f3949360d1f9fa0b/out/openssl-build/build/src" && env -u CROSS_COMPILE AR="ar" CC="/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/cc" RANLIB="ranlib" "perl" "./Configure" "--prefix=/build/impit-0.7.1/target/x86_64-unknown-linux-gnu/release/build/openssl-sys-f3949360d1f9fa0b/out/openssl-build/install" "--openssldir=/usr/local/ssl" "no-shared" "no-module" "no-tests" "no-comp" "no-zlib" "no-zlib-dynamic" "--libdir=lib" "no-ssl3""no-md2" "no-rc5" "no-weak-ssl-ciphers" "no-camellia" "no-idea" "no-seed" "linux-x86_64" "-O2" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64"
       >
       >
       >
       > warning: build failed, waiting for other jobs to finish...
       > 💥 maturin failed
       >   Caused by: Failed to build a native library through cargo
       >   Caused by: Cargo build finished with "exit status: 101": `env -u CARGO PYO3_BUILD_EXTENSION_MODULE="1" PYO3_ENVIRONMENT_SIGNATURE="cpython-3.13-64bit" PYO3_PYTHON="/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3.13" PYTHON_SYS_EXECUTABLE="/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3.13" "cargo" "rustc" "--jobs" "16" "--target" "x86_64-unknown-linux-gnu" "--message-format" "json-render-diagnostics" "--offline" "--manifest-path" "/build/impit-0.7.1/impit-python/Cargo.toml" "--release" "--lib" "--""-C" "strip=symbols"`
       For full logs, run:
         nix log /nix/store/mvcbsxh9a8zzszzxvgfndqiq5hrqam21-python3.13-impit-0.7.1.drv

```
