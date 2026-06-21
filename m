From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] rusty-v8: outsource as buildRustyV8 generic
Date: Sun, 21 Jun 2026 14:24:38 +0000
Message-ID: <533935.patch.f24778ac83f5@nixpkgs.nixlore.dev>
In-Reply-To: <533935@nixpkgs.nixlore.dev>
References: <533935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533935/commits/f24778ac83f513e328acc8b12ead62c833c5e7c9
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it easy for programs to use the correct version of rusty-v8
when they depend on it. The function is similarly structured as
`buildMozillaMach`, where the `version` number, `src` and `cargoHash`
are provided to this function, and it handles building the provided
rusty-v8 version. It adapts the build process depending on version where
needed.

This commit also updates the deno integration to ensure it is buildable
and updates its updater as well.
The adoption of this function for other packages happens in a separate
commit.

Assisted-by: opencode + deepseek-v4-flash
---
 pkgs/build-support/build-rusty-v8/default.nix | 228 ++++++++++++++++++
 .../build-rusty-v8/gn_inputs_fix.patch        | 105 ++++++++
 ...-__rust_no_alloc_shim_is_unstable_v2.patch |  13 +
 .../librusty_v8_no_downloads.patch            |  30 +++
 .../build-support/build-rusty-v8/llvm22.patch |  60 +++++
 pkgs/by-name/de/deno/package.nix              |  19 +-
 pkgs/by-name/de/deno/rusty-v8/default.nix     | 192 ---------------
 .../de/deno/rusty-v8/gn_inputs_fix.patch      | 105 --------
 ...-__rust_no_alloc_shim_is_unstable_v2.patch |  13 -
 .../rusty-v8/librusty_v8_no_downloads.patch   |  30 ---
 pkgs/by-name/de/deno/rusty-v8/llvm22.patch    |  60 -----
 pkgs/by-name/de/deno/update.sh                |  15 +-
 pkgs/top-level/all-packages.nix               |   2 +
 13 files changed, 465 insertions(+), 407 deletions(-)
 create mode 100644 pkgs/build-support/build-rusty-v8/default.nix
 create mode 100644 pkgs/build-support/build-rusty-v8/gn_inputs_fix.patch
 create mode 100644 pkgs/build-support/build-rusty-v8/librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch
 create mode 100644 pkgs/build-support/build-rusty-v8/librusty_v8_no_downloads.patch
 create mode 100644 pkgs/build-support/build-rusty-v8/llvm22.patch
 delete mode 100644 pkgs/by-name/de/deno/rusty-v8/default.nix
 delete mode 100644 pkgs/by-name/de/deno/rusty-v8/gn_inputs_fix.patch
 delete mode 100644 pkgs/by-name/de/deno/rusty-v8/librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch
 delete mode 100644 pkgs/by-name/de/deno/rusty-v8/librusty_v8_no_downloads.patch
 delete mode 100644 pkgs/by-name/de/deno/rusty-v8/llvm22.patch

diff --git a/pkgs/build-support/build-rusty-v8/default.nix b/pkgs/build-support/build-rusty-v8/default.nix
new file mode 100644
index 000000000000..77ebcab3e3a5
--- /dev/null
+++ b/pkgs/build-support/build-rusty-v8/default.nix
@@ -0,0 +1,228 @@
+/*
+  This is a convenience function to build the given version of rusty-v8.
+  Use it for example as follows:
+
+  librusty_v8 = pkgs.buildRustyV8 rec {
+    version = "149.3.0";
+    src = fetchFromGitHub {
+      owner = "denoland";
+      repo = "rusty_v8";
+      tag = "v${version}";
+      fetchSubmodules = true;
+      hash = "sha256-hQfSDpdQBeQrOerXi+fI6mGCXkFH2ro90eWZX7xcwjA=";
+    };
+    cargoHash = "sha256-ROz8f+o/OVNKSm4Hp1z4eCI2pmlNTUpBZ5447uvVXUk=";
+  };
+
+  By re-using the version in the git source, nix-update can automatically update this dependency.
+  Look for example in pkgs/by-name/de/deno/update.sh for how to do that.
+  You have to add `librusty_v8` to the package passthru attributes for the update to work.
+*/
+
+{
+  version,
+  src,
+  cargoHash,
+  extraPatches ? [ ],
+}:
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  rustc,
+  rustc-unwrapped,
+  rust-bindgen,
+  rust-analyzer,
+  rustfmt,
+  cargo,
+  clippy,
+  pkg-config,
+  glib,
+  glibc,
+  icu,
+  libffi,
+  python3,
+  gn,
+  ninja,
+  xcbuild,
+  apple-sdk_15,
+  symlinkJoin,
+
+  llvmPackages ? rustc.llvmPackages,
+}:
+
+let
+  rustToolchain = symlinkJoin {
+    name = "rusty-v8-rust-toolchain";
+    paths = [
+      rustc
+      rustc-unwrapped
+      rust-bindgen
+      rust-analyzer
+      rustfmt
+      cargo
+      clippy
+      llvmPackages.libclang.lib
+    ];
+    postBuild = ''
+      mkdir -p "$out/lib/rustlib/src/rust"
+      cp -r '${rustPlatform.rustcSrc}'/* "$out/lib/rustlib/src/rust/"
+      chmod u+w "$out/lib/rustlib/src/rust/library/"
+      ln -s '${rustPlatform.rustVendorSrc}' "$out/lib/rustlib/src/rust/library/vendor"
+    '';
+  };
+
+  clangBasePath = symlinkJoin {
+    name = "rusty-v8-llvm-toolchain";
+    paths = [
+      llvmPackages.clang-unwrapped.lib
+      llvmPackages.clang
+      llvmPackages.llvm
+      llvmPackages.lld
+    ];
+    postBuild =
+      if stdenv.targetPlatform.isDarwin then
+        ''
+          dir="$out/lib/clang/${lib.versions.major llvmPackages.clang.version}/lib/darwin/"
+          mkdir -p "$dir"
+          ln -s ${llvmPackages.compiler-rt}/lib/darwin/libclang_rt.osx* "$dir/libclang_rt.osx${stdenv.hostPlatform.extensions.staticLibrary}"
+        ''
+      else
+        ''
+          dir="$out/lib/clang/${lib.versions.major llvmPackages.clang.version}/lib/${stdenv.hostPlatform.config}/"
+          mkdir -p "$dir"
+          ln -s ${llvmPackages.compiler-rt}/lib/linux/libclang_rt.builtins-* "$dir/libclang_rt.builtins${stdenv.hostPlatform.extensions.staticLibrary}"
+        '';
+  };
+
+  # Patches enabled based on rusty-v8 version.
+  versionedPatches =
+    lib.optionals (lib.versionAtLeast version "130.0.0") [
+      ./librusty_v8_no_downloads.patch
+    ]
+    ++ lib.optionals (lib.versionAtLeast version "149.0.0") [
+      ./llvm22.patch
+    ]
+    ++ lib.optionals (lib.versionAtLeast version "149.0.0") [
+      ./gn_inputs_fix.patch
+    ]
+    ++ lib.optionals (stdenv.targetPlatform.isDarwin && lib.versionAtLeast version "140.0.0") [
+      ./librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch
+    ];
+in
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rusty-v8";
+  inherit version;
+
+  inherit src cargoHash;
+
+  patches = versionedPatches ++ extraPatches;
+
+  nativeBuildInputs = [
+    llvmPackages.clang
+    python3
+    pkg-config
+    llvmPackages.lld
+  ]
+  ++ lib.optionals stdenv.targetPlatform.isLinux [
+    glibc
+  ]
+  ++ lib.optionals stdenv.targetPlatform.isDarwin [
+    xcbuild
+  ];
+
+  buildInputs = [
+    glib
+    icu
+    libffi
+  ]
+  ++ lib.optionals stdenv.targetPlatform.isDarwin [
+    apple-sdk_15
+  ];
+
+  postPatch = ''
+    ln -sv ${rustToolchain} third_party/rust-toolchain
+  '';
+
+  env = {
+    V8_FROM_SOURCE = 1;
+    PYTHON = "python3";
+    NINJA = lib.getExe ninja;
+    GN = lib.getExe gn;
+    RUSTC_BOOTSTRAP = 1;
+    EXTRA_GN_ARGS = lib.concatStringsSep " " (
+      [
+        "use_system_libffi=true"
+        "use_sysroot=false" # prevent download of debian sysroot
+        "clang_version=\"${lib.versions.major llvmPackages.clang.version}\""
+        "rustc_version=\"${rustc.version}\""
+        "rust_sysroot_absolute=\"${rustToolchain}\""
+        "rust_bindgen_root=\"${rustToolchain}\""
+      ]
+      # For older rusty-v8 versions, the V8 build submodule does not handle
+      # the adler->adler2 Rust std lib transition natively.
+      ++ lib.optionals (lib.versionOlder version "149.0.0") [
+        "use_chromium_rust_toolchain=true"
+        "removed_rust_stdlib_libs=[\"adler\"]"
+        "added_rust_stdlib_libs=[\"adler2\"]"
+      ]
+      ++ lib.optional stdenv.targetPlatform.isDarwin "mac_deployment_target=\"${stdenv.targetPlatform.darwinMinVersion}\""
+    );
+    LIBCLANG_PATH = lib.makeLibraryPath [ llvmPackages.libclang ];
+    CLANG_BASE_PATH = clangBasePath;
+  };
+
+  buildFeatures = lib.optionals (lib.versionAtLeast version "149.0.0") [ "simdutf" ];
+
+  hardeningDisable = [
+    # rusty-v8 has its own default hardening flags, which are "extensive" for release builds as long as `use_custom_libcxx` stays true.
+    # Avoids many warnings about redefined macros (on build failures) and uses the upstream flag.
+    "libcxxhardeningfast"
+    # from Arch Linux: this uses malloc_usable_size, which is incompatible with fortification level 3
+    # https://gitlab.archlinux.org/archlinux/packaging/packages/deno/-/blob/cd9bdf9e67381da413142413646bd8648807510a/PKGBUILD#L49
+    "fortify3"
+  ];
+
+  # Don't run checks on hydra as they've been observed to be flakey for us and
+  # other distros CI: https://gitlab.alpinelinux.org/alpine/aports/-/blob/bec8b026686323b496365b825ad14fdf4473adf2/community/deno/APKBUILD#L79
+  # We haven't reproduced it on local machines, could be related to doing other
+  # builds simultaneously.
+  # A build with tests is included as part of `deno.passhtru.tests` via `librusty_v8.passthru.tests`
+  doCheck = false;
+  # Check related config is left in the main package so if someone uses
+  # `overrideAttrs` to always build with tests, it'll all work.
+  checkFlags = [
+    # These tests probably fail due to a more recent rustc version (upstream: 1.89.0, here: 1.93.0)
+    "--skip=ui"
+    "--skip=scope"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    cp target/*/release/gn_out/obj/librusty_v8${stdenv.hostPlatform.extensions.staticLibrary} $out
+
+    runHook postInstall
+  '';
+
+  requiredSystemFeatures = [ "big-parallel" ];
+
+  meta = {
+    description = "Rust bindings for the V8 JavaScript engine";
+    homepage = "https://github.com/denoland/rusty_v8";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      jk
+      ofalvai
+      mynacol
+    ];
+    maxSilent = 14400; # 4h, double the default of 7200s; sometimes needed for x86_64-darwin on hydra
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+  };
+})
diff --git a/pkgs/build-support/build-rusty-v8/gn_inputs_fix.patch b/pkgs/build-support/build-rusty-v8/gn_inputs_fix.patch
new file mode 100644
index 000000000000..19a8a7a86a0a
--- /dev/null
+++ b/pkgs/build-support/build-rusty-v8/gn_inputs_fix.patch
@@ -0,0 +1,105 @@
+Submodule build contains modified content
+diff --git a/build/toolchain/gcc_toolchain.gni b/build/toolchain/gcc_toolchain.gni
+index b9b5b0d76..4004f306e 100644
+--- a/build/toolchain/gcc_toolchain.gni
++++ b/build/toolchain/gcc_toolchain.gni
+@@ -712,7 +712,6 @@ template("single_gcc_toolchain") {
+             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
+         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $libname -- -Clinker=\"${invoker.cxx}\" {{source}} LDFLAGS RUSTENV {{rustenv}}"
+         rust_sysroot = rust_sysroot_relative
+-        inputs = rustc_wrapper_inputs
+       }
+ 
+       tool("rust_rlib") {
+@@ -745,7 +744,6 @@ template("single_gcc_toolchain") {
+             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
+         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link,metadata=$rmetaname -o $rlibname -- -Clinker=\"${invoker.cxx}\" {{source}} LDFLAGS RUSTENV {{rustenv}}"
+         rust_sysroot = rust_sysroot_relative
+-        inputs = rustc_wrapper_inputs
+       }
+ 
+       tool("rust_bin") {
+@@ -767,7 +765,6 @@ template("single_gcc_toolchain") {
+             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
+         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $exename -- -Clinker=\"${invoker.cxx}\" {{source}} LDFLAGS {{ldflags}} ${extra_ldflags} RUSTENV {{rustenv}}"
+         rust_sysroot = rust_sysroot_relative
+-        inputs = rustc_wrapper_inputs
+       }
+ 
+       tool("rust_cdylib") {
+@@ -790,7 +787,6 @@ template("single_gcc_toolchain") {
+             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
+         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $dllname -- -Clinker=\"${invoker.cxx}\" {{source}} LDFLAGS {{ldflags}} ${extra_ldflags} RUSTENV {{rustenv}}"
+         rust_sysroot = rust_sysroot_relative
+-        inputs = rustc_wrapper_inputs
+       }
+ 
+       tool("rust_dylib") {
+@@ -815,7 +811,6 @@ template("single_gcc_toolchain") {
+             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
+         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link,metadata=$rmetaname -o $dllname -- -Clinker=\"${invoker.cxx}\" {{source}} LDFLAGS {{ldflags}} ${extra_ldflags} RUSTENV {{rustenv}}"
+         rust_sysroot = rust_sysroot_relative
+-        inputs = rustc_wrapper_inputs
+       }
+ 
+       tool("rust_macro") {
+@@ -838,7 +833,6 @@ template("single_gcc_toolchain") {
+             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
+         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $dllname -- -Clinker=\"${invoker.cxx}\" {{source}} LDFLAGS {{ldflags}} ${extra_ldflags} RUSTENV {{rustenv}}"
+         rust_sysroot = rust_sysroot_relative
+-        inputs = rustc_wrapper_inputs
+       }
+     }
+ 
+diff --git a/build/toolchain/apple/toolchain.gni b/build/toolchain/apple/toolchain.gni
+index 0aa4e736f..e3f59728d 100644
+--- a/build/toolchain/apple/toolchain.gni
++++ b/build/toolchain/apple/toolchain.gni
+@@ -325,7 +325,6 @@ template("single_apple_toolchain") {
+             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
+         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $libname -- -Clinker=\"$_cxx\" {{source}} LDFLAGS $bin_flag RUSTENV {{rustenv}}"
+         rust_sysroot = rust_sysroot_relative
+-        inputs = rustc_wrapper_inputs
+       }
+ 
+       tool("rust_rlib") {
+@@ -359,7 +358,6 @@ template("single_apple_toolchain") {
+             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
+         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link,metadata=$rmetaname -o $rlibname -- -Clinker=\"$_cxx\" {{source}} LDFLAGS RUSTENV {{rustenv}}"
+         rust_sysroot = rust_sysroot_relative
+-        inputs = rustc_wrapper_inputs
+       }
+ 
+       tool("rust_bin") {
+@@ -392,7 +390,6 @@ template("single_apple_toolchain") {
+             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
+         command = "$linker_driver_env $rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $exename -- -Clinker=\"$linker_driver\" {{source}} LDFLAGS $linker_driver_args $bin_flag {{ldflags}} RUSTENV {{rustenv}}"
+         rust_sysroot = rust_sysroot_relative
+-        inputs = rustc_wrapper_inputs
+       }
+ 
+       tool("rust_cdylib") {
+@@ -427,7 +424,6 @@ template("single_apple_toolchain") {
+             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
+         command = "$linker_driver_env $rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $dllname -- -Clinker=\"$linker_driver\" {{source}} LDFLAGS $linker_driver_args $bin_flag {{ldflags}} RUSTENV {{rustenv}}"
+         rust_sysroot = rust_sysroot_relative
+-        inputs = rustc_wrapper_inputs
+       }
+ 
+       tool("rust_dylib") {
+@@ -464,7 +460,6 @@ template("single_apple_toolchain") {
+             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
+         command = "$linker_driver_env $rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link,metadata=$rmetaname -o $dllname -- -Clinker=\"$linker_driver\" {{source}} LDFLAGS $linker_driver_args {{ldflags}} RUSTENV {{rustenv}}"
+         rust_sysroot = rust_sysroot_relative
+-        inputs = rustc_wrapper_inputs
+       }
+ 
+       tool("rust_macro") {
+@@ -499,7 +494,6 @@ template("single_apple_toolchain") {
+             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
+         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $dllname -- -Clinker=\"${_cxx}\" {{source}} LDFLAGS $bin_flag {{ldflags}} RUSTENV {{rustenv}}"
+         rust_sysroot = rust_sysroot_relative
+-        inputs = rustc_wrapper_inputs
+       }
+     }
+ 
diff --git a/pkgs/build-support/build-rusty-v8/librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch b/pkgs/build-support/build-rusty-v8/librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch
new file mode 100644
index 000000000000..8a01b8beadb3
--- /dev/null
+++ b/pkgs/build-support/build-rusty-v8/librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch
@@ -0,0 +1,13 @@
+Submodule build contains modified content
+diff --git a/build/rust/allocator/lib.rs b/build/rust/allocator/lib.rs
+index 4b834e322..1970d664e 100644
+--- a/build/rust/allocator/lib.rs
++++ b/build/rust/allocator/lib.rs
+@@ -87,7 +87,6 @@ mod both_allocators {
+     /// rustc-generated shims we must define this symbol, since we are opting in
+     /// to unstable functionality. See https://github.com/rust-lang/rust/issues/123015
+     #[rustc_std_internal_symbol]
+-    #[linkage = "weak"]
+     fn __rust_no_alloc_shim_is_unstable_v2() {}
+ 
+     #[cfg(not(RUST_ALLOCATOR_NIGHTLY_CAPABILITY))]
diff --git a/pkgs/build-support/build-rusty-v8/librusty_v8_no_downloads.patch b/pkgs/build-support/build-rusty-v8/librusty_v8_no_downloads.patch
new file mode 100644
index 000000000000..90baaf8ac2fc
--- /dev/null
+++ b/pkgs/build-support/build-rusty-v8/librusty_v8_no_downloads.patch
@@ -0,0 +1,30 @@
+diff --git a/build.rs b/build.rs
+index 970e88bb..afb92e8a 100644
+--- a/build.rs
++++ b/build.rs
+@@ -251,7 +251,6 @@ fn build_v8(is_asan: bool) {
+     download_ninja_gn_binaries();
+   }
+ 
+-  download_rust_toolchain();
+ 
+   // `#[cfg(...)]` attributes don't work as expected from build.rs -- they refer to the configuration
+   // of the host system which the build.rs script will be running on. In short, `cfg!(target_<os/arch>)`
+@@ -461,17 +460,6 @@ fn maybe_clone_repo(dest: &str, repo: &str) {
+ }
+ 
+ fn maybe_install_sysroot(arch: &str) {
+-  let sysroot_path = format!("build/linux/debian_sid_{arch}-sysroot");
+-  if !PathBuf::from(sysroot_path).is_dir() {
+-    assert!(
+-      Command::new(python())
+-        .arg("./build/linux/sysroot_scripts/install-sysroot.py")
+-        .arg(format!("--arch={arch}"))
+-        .status()
+-        .unwrap()
+-        .success()
+-    );
+-  }
+ }
+ 
+ fn download_ninja_gn_binaries() {
diff --git a/pkgs/build-support/build-rusty-v8/llvm22.patch b/pkgs/build-support/build-rusty-v8/llvm22.patch
new file mode 100644
index 000000000000..aafc7e322e63
--- /dev/null
+++ b/pkgs/build-support/build-rusty-v8/llvm22.patch
@@ -0,0 +1,60 @@
+Submodule build contains modified content
+diff --git a/build/config/compiler/BUILD.gn b/build/config/compiler/BUILD.gn
+index 1b53cb1d4..724f867f5 100644
+--- a/build/config/compiler/BUILD.gn
++++ b/build/config/compiler/BUILD.gn
+@@ -1916,7 +1916,6 @@ ubsan_hardening("c_array_bounds") {
+   # the related warning about "unsafe-buffer-usage-in-static-sized-array",
+   # since we know that the array bounds sanitizing will catch any out-of-
+   # bounds accesses.
+-  cflags = [ "-Wno-unsafe-buffer-usage-in-static-sized-array" ]
+ }
+ 
+ # Enable UBSan subset to ensure we always hit `return` statement in non-void
+diff --git a/build/config/compiler/BUILD.gn b/build/config/compiler/BUILD.gn
+index 1b53cb1d4..51367ceb2 100644
+--- a/build/config/compiler/BUILD.gn
++++ b/build/config/compiler/BUILD.gn
+@@ -601,7 +601,6 @@ config("compiler") {
+     # Flags for diagnostics.
+     cflags += [ "-fcolor-diagnostics" ]
+     if (!is_win) {
+-      cflags += [ "-fdiagnostics-show-inlining-chain" ]
+     } else {
+       # Combine after https://github.com/llvm/llvm-project/pull/192241
+       cflags += [ "/clang:-fdiagnostics-show-inlining-chain" ]
+diff --git a/build/config/sanitizers/sanitizers.gni b/build/config/sanitizers/sanitizers.gni
+index 329a2fc8b..083b635e3 100644
+--- a/build/config/sanitizers/sanitizers.gni
++++ b/build/config/sanitizers/sanitizers.gni
+@@ -535,12 +535,6 @@ template("ubsan_hardening") {
+         "-fsanitize=${invoker.sanitizer}",
+         "-fsanitize-trap=${invoker.sanitizer}",
+ 
+-        # Prevents `__has_feature(undefined_behavior_sanitizer)`
+-        # from evaluating true. Configs defined here are intended to
+-        # be usable even in release builds, i.e. as widely as possible.
+-        # It's important not to have full-on UBSan workarounds activate
+-        # just because we built support for a specific sanitizer.
+-        "-fsanitize-ignore-for-ubsan-feature=${invoker.sanitizer}",
+       ]
+       if (defined(invoker.cflags)) {
+         cflags += invoker.cflags
+diff --git a/build/config/compiler/BUILD.gn b/build/config/compiler/BUILD.gn
+index ff8022f04..59699e1d4 100644
+--- a/build/config/compiler/BUILD.gn
++++ b/build/config/compiler/BUILD.gn
+@@ -625,13 +625,6 @@ config("compiler") {
+       ]
+     }
+ 
+-    # The performance improvement does not seem worth the risk. See
+-    # https://crbug.com/484082200 for background and https://crrev.com/c/7593035
+-    # for discussion.
+-    if (!is_wasm) {
+-      cflags += [ "-fno-lifetime-dse" ]
+-    }
+-
+     # TODO(hans): Remove this once Clang generates better optimized debug info
+     # by default. https://crbug.com/765793
+     cflags += [
diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index a9f21ad9ddc2..3371bfd2a1d3 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -1,7 +1,6 @@
 {
   stdenv,
   lib,
-  callPackage,
   fetchFromGitHub,
   rustPlatform,
   cmake,
@@ -10,7 +9,7 @@
   installShellFiles,
   makeBinaryWrapper,
   versionCheckHook,
-  librusty_v8 ? callPackage ./rusty-v8 { },
+  buildRustyV8,
   libffi,
   sqlite,
   lld,
@@ -30,6 +29,18 @@
 
 let
   canExecute = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  librusty_v8 = buildRustyV8 rec {
+    version = "149.3.0";
+    src = fetchFromGitHub {
+      owner = "denoland";
+      repo = "rusty_v8";
+      tag = "v${version}";
+      fetchSubmodules = true;
+      hash = "sha256-hQfSDpdQBeQrOerXi+fI6mGCXkFH2ro90eWZX7xcwjA=";
+    };
+    cargoHash = "sha256-ROz8f+o/OVNKSm4Hp1z4eCI2pmlNTUpBZ5447uvVXUk=";
+  };
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "deno";
@@ -255,7 +266,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
           || (stdenv.hostPlatform.isLinux && (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isx86_64));
       });
       # Also include librusty_v8 tests
-      librusty_v8-tests = librusty_v8.passthru.tests;
+      librusty_v8-tests = librusty_v8.overrideAttrs (fa: {
+        doCheck = true;
+      });
     };
     inherit librusty_v8;
   };
diff --git a/pkgs/by-name/de/deno/rusty-v8/default.nix b/pkgs/by-name/de/deno/rusty-v8/default.nix
deleted file mode 100644
index b59c0a9beb5e..000000000000
--- a/pkgs/by-name/de/deno/rusty-v8/default.nix
+++ /dev/null
@@ -1,192 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  fetchpatch,
-  rustPlatform,
-  rustc,
-  rustc-unwrapped,
-  rust-bindgen,
-  rust-analyzer,
-  rustfmt,
-  cargo,
-  clippy,
-  llvmPackages ? rustc.llvmPackages,
-  pkg-config,
-  stdenv,
-  glib,
-  glibc,
-  icu,
-  libffi,
-  python3,
-  gn,
-  ninja,
-  xcbuild,
-  apple-sdk_15,
-  symlinkJoin,
-  deno,
-}:
-let
-  rustToolchain = symlinkJoin {
-    name = "rusty-v8-rust-toolchain";
-    paths = [
-      rustc
-      rustc-unwrapped
-      rust-bindgen
-      rust-analyzer
-      rustfmt
-      cargo
-      clippy
-      llvmPackages.libclang.lib
-    ];
-    postBuild = ''
-      mkdir -p "$out/lib/rustlib/src/rust"
-      cp -r '${rustPlatform.rustcSrc}'/* "$out/lib/rustlib/src/rust/"
-      chmod u+w "$out/lib/rustlib/src/rust/library/"
-      ln -s '${rustPlatform.rustVendorSrc}' "$out/lib/rustlib/src/rust/library/vendor"
-    '';
-  };
-
-  clangBasePath = symlinkJoin {
-    name = "rusty-v8-llvm-toolchain";
-    paths = [
-      llvmPackages.clang-unwrapped.lib
-      llvmPackages.clang
-      llvmPackages.llvm
-      llvmPackages.lld
-    ];
-    postBuild =
-      if stdenv.targetPlatform.isDarwin then
-        ''
-          dir="$out/lib/clang/${lib.versions.major llvmPackages.clang.version}/lib/darwin/"
-          mkdir -p "$dir"
-          ln -s ${llvmPackages.compiler-rt}/lib/darwin/libclang_rt.osx* "$dir/libclang_rt.osx${stdenv.hostPlatform.extensions.staticLibrary}"
-        ''
-      else
-        ''
-          dir="$out/lib/clang/${lib.versions.major llvmPackages.clang.version}/lib/${stdenv.hostPlatform.config}/"
-          mkdir -p "$dir"
-          ln -s ${llvmPackages.compiler-rt}/lib/linux/libclang_rt.builtins-* "$dir/libclang_rt.builtins${stdenv.hostPlatform.extensions.staticLibrary}"
-        '';
-  };
-in
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "rusty-v8";
-  version = "149.3.0";
-
-  src = fetchFromGitHub {
-    owner = "denoland";
-    repo = "rusty_v8";
-    tag = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-hQfSDpdQBeQrOerXi+fI6mGCXkFH2ro90eWZX7xcwjA=";
-  };
-
-  patches = [
-    ./librusty_v8_no_downloads.patch
-    ./llvm22.patch
-    ./gn_inputs_fix.patch
-  ]
-  ++ lib.optionals stdenv.targetPlatform.isDarwin [
-    ./librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch
-  ];
-
-  cargoHash = "sha256-ROz8f+o/OVNKSm4Hp1z4eCI2pmlNTUpBZ5447uvVXUk=";
-
-  nativeBuildInputs = [
-    llvmPackages.clang
-    python3
-    pkg-config
-    llvmPackages.lld
-  ]
-  ++ lib.optionals stdenv.targetPlatform.isLinux [
-    glibc
-  ]
-  ++ lib.optionals stdenv.targetPlatform.isDarwin [
-    xcbuild
-  ];
-  buildInputs = [
-    glib
-    icu
-    libffi
-  ]
-  ++ lib.optionals stdenv.targetPlatform.isDarwin [
-    apple-sdk_15
-  ];
-
-  postPatch = ''
-    ln -sv ${rustToolchain} third_party/rust-toolchain
-  '';
-
-  env = {
-    V8_FROM_SOURCE = 1;
-    PYTHON = "python3";
-    NINJA = lib.getExe ninja;
-    GN = lib.getExe gn;
-    RUSTC_BOOTSTRAP = 1;
-    EXTRA_GN_ARGS = lib.concatStringsSep " " (
-      [
-        "use_system_libffi=true"
-        "use_sysroot=false" # prevent download of debian sysroot
-        "clang_version=\"${lib.versions.major llvmPackages.clang.version}\""
-        "rustc_version=\"${rustc.version}\""
-        "rust_sysroot_absolute=\"${rustToolchain}\""
-        "rust_bindgen_root=\"${rustToolchain}\""
-      ]
-      ++ lib.optional stdenv.targetPlatform.isDarwin "mac_deployment_target=\"${stdenv.targetPlatform.darwinMinVersion}\""
-    );
-    LIBCLANG_PATH = lib.makeLibraryPath [ llvmPackages.libclang ];
-    CLANG_BASE_PATH = clangBasePath;
-  };
-
-  buildFeatures = [ "simdutf" ];
-
-  hardeningDisable = [
-    # rusty-v8 has its own default hardening flags, which are "extensive" for release builds as long as `use_custom_libcxx` stays true.
-    # Avoids many warnings about redefined macros (on build failures) and uses the upstream flag.
-    "libcxxhardeningfast"
-    # from Arch Linux: this uses malloc_usable_size, which is incompatible with fortification level 3
-    # https://gitlab.archlinux.org/archlinux/packaging/packages/deno/-/blob/cd9bdf9e67381da413142413646bd8648807510a/PKGBUILD#L49
-    "fortify3"
-  ];
-
-  # Don't run checks on hydra as they've been observed to be flakey for us and
-  # other distros CI: https://gitlab.alpinelinux.org/alpine/aports/-/blob/bec8b026686323b496365b825ad14fdf4473adf2/community/deno/APKBUILD#L79
-  # We haven't reproduced it on local machines, could be related to doing other
-  # builds simultaneously.
-  # A build with tests is included as part of `deno.passhtru.tests` via `librusty_v8.passthru.tests`
-  doCheck = false;
-  # Check related config is left in the main package so if someone uses
-  # `overrideAttrs` to always build with tests, it'll all work.
-  checkFlags = [
-    # These tests probably fail due to a more recent rustc version (upstream: 1.89.0, here: 1.93.0)
-    "--skip=ui"
-    "--skip=scope"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    cp target/*/release/gn_out/obj/librusty_v8${stdenv.hostPlatform.extensions.staticLibrary} $out
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    tests = {
-      build-with-unit-tests = deno.passthru.librusty_v8.overrideAttrs (fa: {
-        doCheck = true;
-      });
-    };
-  };
-
-  requiredSystemFeatures = [ "big-parallel" ];
-
-  meta = {
-    description = "Rust bindings for the V8 JavaScript engine";
-    homepage = "https://github.com/denoland/rusty_v8";
-    license = lib.licenses.mit;
-    maintainers = deno.meta.maintainers;
-    maxSilent = 14400; # 4h, double the default of 7200s; sometimes needed for x86_64-darwin on hydra
-    platforms = deno.meta.platforms;
-  };
-})
diff --git a/pkgs/by-name/de/deno/rusty-v8/gn_inputs_fix.patch b/pkgs/by-name/de/deno/rusty-v8/gn_inputs_fix.patch
deleted file mode 100644
index 19a8a7a86a0a..000000000000
--- a/pkgs/by-name/de/deno/rusty-v8/gn_inputs_fix.patch
+++ /dev/null
@@ -1,105 +0,0 @@
-Submodule build contains modified content
-diff --git a/build/toolchain/gcc_toolchain.gni b/build/toolchain/gcc_toolchain.gni
-index b9b5b0d76..4004f306e 100644
---- a/build/toolchain/gcc_toolchain.gni
-+++ b/build/toolchain/gcc_toolchain.gni
-@@ -712,7 +712,6 @@ template("single_gcc_toolchain") {
-             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
-         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $libname -- -Clinker=\"${invoker.cxx}\" {{source}} LDFLAGS RUSTENV {{rustenv}}"
-         rust_sysroot = rust_sysroot_relative
--        inputs = rustc_wrapper_inputs
-       }
- 
-       tool("rust_rlib") {
-@@ -745,7 +744,6 @@ template("single_gcc_toolchain") {
-             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
-         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link,metadata=$rmetaname -o $rlibname -- -Clinker=\"${invoker.cxx}\" {{source}} LDFLAGS RUSTENV {{rustenv}}"
-         rust_sysroot = rust_sysroot_relative
--        inputs = rustc_wrapper_inputs
-       }
- 
-       tool("rust_bin") {
-@@ -767,7 +765,6 @@ template("single_gcc_toolchain") {
-             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
-         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $exename -- -Clinker=\"${invoker.cxx}\" {{source}} LDFLAGS {{ldflags}} ${extra_ldflags} RUSTENV {{rustenv}}"
-         rust_sysroot = rust_sysroot_relative
--        inputs = rustc_wrapper_inputs
-       }
- 
-       tool("rust_cdylib") {
-@@ -790,7 +787,6 @@ template("single_gcc_toolchain") {
-             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
-         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $dllname -- -Clinker=\"${invoker.cxx}\" {{source}} LDFLAGS {{ldflags}} ${extra_ldflags} RUSTENV {{rustenv}}"
-         rust_sysroot = rust_sysroot_relative
--        inputs = rustc_wrapper_inputs
-       }
- 
-       tool("rust_dylib") {
-@@ -815,7 +811,6 @@ template("single_gcc_toolchain") {
-             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
-         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link,metadata=$rmetaname -o $dllname -- -Clinker=\"${invoker.cxx}\" {{source}} LDFLAGS {{ldflags}} ${extra_ldflags} RUSTENV {{rustenv}}"
-         rust_sysroot = rust_sysroot_relative
--        inputs = rustc_wrapper_inputs
-       }
- 
-       tool("rust_macro") {
-@@ -838,7 +833,6 @@ template("single_gcc_toolchain") {
-             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
-         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $dllname -- -Clinker=\"${invoker.cxx}\" {{source}} LDFLAGS {{ldflags}} ${extra_ldflags} RUSTENV {{rustenv}}"
-         rust_sysroot = rust_sysroot_relative
--        inputs = rustc_wrapper_inputs
-       }
-     }
- 
-diff --git a/build/toolchain/apple/toolchain.gni b/build/toolchain/apple/toolchain.gni
-index 0aa4e736f..e3f59728d 100644
---- a/build/toolchain/apple/toolchain.gni
-+++ b/build/toolchain/apple/toolchain.gni
-@@ -325,7 +325,6 @@ template("single_apple_toolchain") {
-             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
-         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $libname -- -Clinker=\"$_cxx\" {{source}} LDFLAGS $bin_flag RUSTENV {{rustenv}}"
-         rust_sysroot = rust_sysroot_relative
--        inputs = rustc_wrapper_inputs
-       }
- 
-       tool("rust_rlib") {
-@@ -359,7 +358,6 @@ template("single_apple_toolchain") {
-             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
-         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link,metadata=$rmetaname -o $rlibname -- -Clinker=\"$_cxx\" {{source}} LDFLAGS RUSTENV {{rustenv}}"
-         rust_sysroot = rust_sysroot_relative
--        inputs = rustc_wrapper_inputs
-       }
- 
-       tool("rust_bin") {
-@@ -392,7 +390,6 @@ template("single_apple_toolchain") {
-             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
-         command = "$linker_driver_env $rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $exename -- -Clinker=\"$linker_driver\" {{source}} LDFLAGS $linker_driver_args $bin_flag {{ldflags}} RUSTENV {{rustenv}}"
-         rust_sysroot = rust_sysroot_relative
--        inputs = rustc_wrapper_inputs
-       }
- 
-       tool("rust_cdylib") {
-@@ -427,7 +424,6 @@ template("single_apple_toolchain") {
-             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
-         command = "$linker_driver_env $rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $dllname -- -Clinker=\"$linker_driver\" {{source}} LDFLAGS $linker_driver_args $bin_flag {{ldflags}} RUSTENV {{rustenv}}"
-         rust_sysroot = rust_sysroot_relative
--        inputs = rustc_wrapper_inputs
-       }
- 
-       tool("rust_dylib") {
-@@ -464,7 +460,6 @@ template("single_apple_toolchain") {
-             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
-         command = "$linker_driver_env $rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link,metadata=$rmetaname -o $dllname -- -Clinker=\"$linker_driver\" {{source}} LDFLAGS $linker_driver_args {{ldflags}} RUSTENV {{rustenv}}"
-         rust_sysroot = rust_sysroot_relative
--        inputs = rustc_wrapper_inputs
-       }
- 
-       tool("rust_macro") {
-@@ -499,7 +494,6 @@ template("single_apple_toolchain") {
-             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
-         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $dllname -- -Clinker=\"${_cxx}\" {{source}} LDFLAGS $bin_flag {{ldflags}} RUSTENV {{rustenv}}"
-         rust_sysroot = rust_sysroot_relative
--        inputs = rustc_wrapper_inputs
-       }
-     }
- 
diff --git a/pkgs/by-name/de/deno/rusty-v8/librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch b/pkgs/by-name/de/deno/rusty-v8/librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch
deleted file mode 100644
index 8a01b8beadb3..000000000000
--- a/pkgs/by-name/de/deno/rusty-v8/librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-Submodule build contains modified content
-diff --git a/build/rust/allocator/lib.rs b/build/rust/allocator/lib.rs
-index 4b834e322..1970d664e 100644
---- a/build/rust/allocator/lib.rs
-+++ b/build/rust/allocator/lib.rs
-@@ -87,7 +87,6 @@ mod both_allocators {
-     /// rustc-generated shims we must define this symbol, since we are opting in
-     /// to unstable functionality. See https://github.com/rust-lang/rust/issues/123015
-     #[rustc_std_internal_symbol]
--    #[linkage = "weak"]
-     fn __rust_no_alloc_shim_is_unstable_v2() {}
- 
-     #[cfg(not(RUST_ALLOCATOR_NIGHTLY_CAPABILITY))]
diff --git a/pkgs/by-name/de/deno/rusty-v8/librusty_v8_no_downloads.patch b/pkgs/by-name/de/deno/rusty-v8/librusty_v8_no_downloads.patch
deleted file mode 100644
index 90baaf8ac2fc..000000000000
--- a/pkgs/by-name/de/deno/rusty-v8/librusty_v8_no_downloads.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-diff --git a/build.rs b/build.rs
-index 970e88bb..afb92e8a 100644
---- a/build.rs
-+++ b/build.rs
-@@ -251,7 +251,6 @@ fn build_v8(is_asan: bool) {
-     download_ninja_gn_binaries();
-   }
- 
--  download_rust_toolchain();
- 
-   // `#[cfg(...)]` attributes don't work as expected from build.rs -- they refer to the configuration
-   // of the host system which the build.rs script will be running on. In short, `cfg!(target_<os/arch>)`
-@@ -461,17 +460,6 @@ fn maybe_clone_repo(dest: &str, repo: &str) {
- }
- 
- fn maybe_install_sysroot(arch: &str) {
--  let sysroot_path = format!("build/linux/debian_sid_{arch}-sysroot");
--  if !PathBuf::from(sysroot_path).is_dir() {
--    assert!(
--      Command::new(python())
--        .arg("./build/linux/sysroot_scripts/install-sysroot.py")
--        .arg(format!("--arch={arch}"))
--        .status()
--        .unwrap()
--        .success()
--    );
--  }
- }
- 
- fn download_ninja_gn_binaries() {
diff --git a/pkgs/by-name/de/deno/rusty-v8/llvm22.patch b/pkgs/by-name/de/deno/rusty-v8/llvm22.patch
deleted file mode 100644
index aafc7e322e63..000000000000
--- a/pkgs/by-name/de/deno/rusty-v8/llvm22.patch
+++ /dev/null
@@ -1,60 +0,0 @@
-Submodule build contains modified content
-diff --git a/build/config/compiler/BUILD.gn b/build/config/compiler/BUILD.gn
-index 1b53cb1d4..724f867f5 100644
---- a/build/config/compiler/BUILD.gn
-+++ b/build/config/compiler/BUILD.gn
-@@ -1916,7 +1916,6 @@ ubsan_hardening("c_array_bounds") {
-   # the related warning about "unsafe-buffer-usage-in-static-sized-array",
-   # since we know that the array bounds sanitizing will catch any out-of-
-   # bounds accesses.
--  cflags = [ "-Wno-unsafe-buffer-usage-in-static-sized-array" ]
- }
- 
- # Enable UBSan subset to ensure we always hit `return` statement in non-void
-diff --git a/build/config/compiler/BUILD.gn b/build/config/compiler/BUILD.gn
-index 1b53cb1d4..51367ceb2 100644
---- a/build/config/compiler/BUILD.gn
-+++ b/build/config/compiler/BUILD.gn
-@@ -601,7 +601,6 @@ config("compiler") {
-     # Flags for diagnostics.
-     cflags += [ "-fcolor-diagnostics" ]
-     if (!is_win) {
--      cflags += [ "-fdiagnostics-show-inlining-chain" ]
-     } else {
-       # Combine after https://github.com/llvm/llvm-project/pull/192241
-       cflags += [ "/clang:-fdiagnostics-show-inlining-chain" ]
-diff --git a/build/config/sanitizers/sanitizers.gni b/build/config/sanitizers/sanitizers.gni
-index 329a2fc8b..083b635e3 100644
---- a/build/config/sanitizers/sanitizers.gni
-+++ b/build/config/sanitizers/sanitizers.gni
-@@ -535,12 +535,6 @@ template("ubsan_hardening") {
-         "-fsanitize=${invoker.sanitizer}",
-         "-fsanitize-trap=${invoker.sanitizer}",
- 
--        # Prevents `__has_feature(undefined_behavior_sanitizer)`
--        # from evaluating true. Configs defined here are intended to
--        # be usable even in release builds, i.e. as widely as possible.
--        # It's important not to have full-on UBSan workarounds activate
--        # just because we built support for a specific sanitizer.
--        "-fsanitize-ignore-for-ubsan-feature=${invoker.sanitizer}",
-       ]
-       if (defined(invoker.cflags)) {
-         cflags += invoker.cflags
-diff --git a/build/config/compiler/BUILD.gn b/build/config/compiler/BUILD.gn
-index ff8022f04..59699e1d4 100644
---- a/build/config/compiler/BUILD.gn
-+++ b/build/config/compiler/BUILD.gn
-@@ -625,13 +625,6 @@ config("compiler") {
-       ]
-     }
- 
--    # The performance improvement does not seem worth the risk. See
--    # https://crbug.com/484082200 for background and https://crrev.com/c/7593035
--    # for discussion.
--    if (!is_wasm) {
--      cflags += [ "-fno-lifetime-dse" ]
--    }
--
-     # TODO(hans): Remove this once Clang generates better optimized debug info
-     # by default. https://crbug.com/765793
-     cflags += [
diff --git a/pkgs/by-name/de/deno/update.sh b/pkgs/by-name/de/deno/update.sh
index b29fad7471c4..97845924c8f6 100755
--- a/pkgs/by-name/de/deno/update.sh
+++ b/pkgs/by-name/de/deno/update.sh
@@ -1,10 +1,11 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p nix-update curl yq
 
-old_version="$(nix-instantiate --raw --eval -A deno.version)"
+set -euo pipefail
 
+# Update deno
+old_version="$(nix-instantiate --raw --eval -A deno.version)"
 nix-update deno
-
 new_version="$(nix-instantiate --raw --eval -A deno.version)"
 
 if [ "$old_version" = "$new_version" ]; then
@@ -12,7 +13,13 @@ if [ "$old_version" = "$new_version" ]; then
   exit 0
 fi
 
+# Extract v8 version from deno's Cargo.lock
 new_v8_version="$(curl -sL "https://raw.githubusercontent.com/denoland/deno/refs/tags/v$new_version/Cargo.lock" | \
-  tomlq -r ".package[] | select(.name == \"v8\") | .version")"
+  tomlq -r '.package[] | select(.name == "v8") | .version')"
+
+echo "Updating librusty_v8 to $new_v8_version"
+
+# Update librusty_v8 via nix-update on the passthru
+nix-update deno.librusty_v8 "--version=$new_v8_version" --override-filename pkgs/by-name/de/deno/package.nix
 
-nix-update deno.librusty_v8 "--version=$new_v8_version"
+echo "Updated deno to $new_version with rusty-v8 $new_v8_version"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc70e4476e16..27c3d3973495 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8738,6 +8738,8 @@ with pkgs;
   buildMozillaMach =
     opts: callPackage (import ../build-support/build-mozilla-mach/default.nix opts) { };
 
+  buildRustyV8 = opts: callPackage (import ../build-support/build-rusty-v8/default.nix opts) { };
+
   firefox-unwrapped = import ../applications/networking/browsers/firefox/packages/firefox.nix {
     inherit
       stdenv
