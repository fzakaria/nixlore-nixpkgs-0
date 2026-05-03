From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] deno: Move rusty-v8 code to subfolder
Date: Sun, 03 May 2026 20:55:34 +0000
Message-ID: <516229.patch.5355f91652d6@nixpkgs.nixlore.dev>
In-Reply-To: <516229@nixpkgs.nixlore.dev>
References: <516229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516229/commits/5355f91652d6dd116d13e0b0d7c1b44f02ca3be0
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-__rust_no_alloc_shim_is_unstable_v2.patch |  13 --
 pkgs/by-name/de/deno/librusty_v8.nix          | 171 ------------------
 .../de/deno/librusty_v8_no_downloads.patch    |  30 ---
 ...librusty_v8_revert_-fno-lifetime-dse.patch |  19 --
 pkgs/by-name/de/deno/package.nix              |   2 +-
 pkgs/by-name/de/deno/rusty-v8/default.nix     | 171 ++++++++++++++++++
 ...-__rust_no_alloc_shim_is_unstable_v2.patch |  13 ++
 .../rusty-v8/librusty_v8_no_downloads.patch   |  30 +++
 ...librusty_v8_revert_-fno-lifetime-dse.patch |  19 ++
 9 files changed, 234 insertions(+), 234 deletions(-)
 delete mode 100644 pkgs/by-name/de/deno/librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch
 delete mode 100644 pkgs/by-name/de/deno/librusty_v8.nix
 delete mode 100644 pkgs/by-name/de/deno/librusty_v8_no_downloads.patch
 delete mode 100644 pkgs/by-name/de/deno/librusty_v8_revert_-fno-lifetime-dse.patch
 create mode 100644 pkgs/by-name/de/deno/rusty-v8/default.nix
 create mode 100644 pkgs/by-name/de/deno/rusty-v8/librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch
 create mode 100644 pkgs/by-name/de/deno/rusty-v8/librusty_v8_no_downloads.patch
 create mode 100644 pkgs/by-name/de/deno/rusty-v8/librusty_v8_revert_-fno-lifetime-dse.patch

diff --git a/pkgs/by-name/de/deno/librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch b/pkgs/by-name/de/deno/librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch
deleted file mode 100644
index 8a01b8beadb3..000000000000
--- a/pkgs/by-name/de/deno/librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch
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
diff --git a/pkgs/by-name/de/deno/librusty_v8.nix b/pkgs/by-name/de/deno/librusty_v8.nix
deleted file mode 100644
index ee70ced5226a..000000000000
--- a/pkgs/by-name/de/deno/librusty_v8.nix
+++ /dev/null
@@ -1,171 +0,0 @@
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
-  version = "147.4.0";
-
-  src = fetchFromGitHub {
-    owner = "denoland";
-    repo = "rusty_v8";
-    tag = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-cS9oBDY2+9RtdqPuOadNl0Lce89ESpBb1qPiWSHPiCg=";
-  };
-
-  patches = [
-    ./librusty_v8_no_downloads.patch
-    (fetchpatch {
-      name = "chromium-146-revert-Update-fsanitizer=array-bounds-config.patch";
-      # https://chromium-review.googlesource.com/c/chromium/src/+/7539408
-      url = "https://chromium.googlesource.com/chromium/src/+/acb47d9a6b56c4889a2ed4216e9968cfc740086c^!?format=TEXT";
-      decode = "base64 -d";
-      revert = true;
-      includes = [ "build/config/compiler/BUILD.gn" ];
-      hash = "sha256-0yEK66IEyS8xABDHY4W8oIvl4Ga1JfL1wxQy8PhXyqI=";
-    })
-    ./librusty_v8_revert_-fno-lifetime-dse.patch
-  ]
-  ++ lib.optionals stdenv.targetPlatform.isDarwin [
-    ./librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch
-  ];
-
-  cargoHash = "sha256-e/G9AevaJwqYdr8022kmv05Mwzi4Cishj9imLproNB0=";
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
-  ]
-  ++ lib.optionals stdenv.targetPlatform.isDarwin [
-    apple-sdk_15
-  ];
-
-  env = {
-    V8_FROM_SOURCE = 1;
-    PYTHON = "python3";
-    NINJA = lib.getExe ninja;
-    GN = lib.getExe gn;
-    RUSTC_BOOTSTRAP = 1;
-    EXTRA_GN_ARGS = lib.concatStringsSep " " (
-      [
-        "use_sysroot=false" # prevent download of debian sysroot
-        "clang_version=\"${lib.versions.major llvmPackages.clang.version}\""
-        "rustc_version=\"${rustc.version}\""
-        "rust_sysroot_absolute=\"${rustToolchain}\""
-        "rust_bindgen_root=\"${rustToolchain}\""
-        "use_chromium_rust_toolchain=true"
-        # To accomodate our newer rustc compiler
-        "removed_rust_stdlib_libs=[\"adler\"]"
-        "added_rust_stdlib_libs=[\"adler2\"]"
-      ]
-      ++ lib.optional stdenv.targetPlatform.isDarwin "mac_deployment_target=\"${stdenv.targetPlatform.darwinMinVersion}\""
-    );
-    LIBCLANG_PATH = lib.makeLibraryPath [ llvmPackages.libclang ];
-    CLANG_BASE_PATH = clangBasePath;
-  };
-
-  buildFeatures = [ "simdutf" ];
-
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
-  requiredSystemFeatures = [ "big-parallel" ];
-
-  meta = {
-    description = "Rust bindings for the V8 JavaScript engine";
-    homepage = "https://github.com/denoland/rusty_v8";
-    license = lib.licenses.mit;
-    maintainers = deno.meta.maintainers;
-    platforms = deno.meta.platforms;
-  };
-})
diff --git a/pkgs/by-name/de/deno/librusty_v8_no_downloads.patch b/pkgs/by-name/de/deno/librusty_v8_no_downloads.patch
deleted file mode 100644
index 90baaf8ac2fc..000000000000
--- a/pkgs/by-name/de/deno/librusty_v8_no_downloads.patch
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
diff --git a/pkgs/by-name/de/deno/librusty_v8_revert_-fno-lifetime-dse.patch b/pkgs/by-name/de/deno/librusty_v8_revert_-fno-lifetime-dse.patch
deleted file mode 100644
index 6035fa552d00..000000000000
--- a/pkgs/by-name/de/deno/librusty_v8_revert_-fno-lifetime-dse.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-Submodule build contains modified content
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
diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index 87c9bd465cd0..494a0111b55b 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -9,7 +9,7 @@
   protobuf,
   installShellFiles,
   makeBinaryWrapper,
-  librusty_v8 ? callPackage ./librusty_v8.nix { },
+  librusty_v8 ? callPackage ./rusty-v8 { },
   libffi,
   sqlite,
   lld,
diff --git a/pkgs/by-name/de/deno/rusty-v8/default.nix b/pkgs/by-name/de/deno/rusty-v8/default.nix
new file mode 100644
index 000000000000..ee70ced5226a
--- /dev/null
+++ b/pkgs/by-name/de/deno/rusty-v8/default.nix
@@ -0,0 +1,171 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchpatch,
+  rustPlatform,
+  rustc,
+  rustc-unwrapped,
+  rust-bindgen,
+  rust-analyzer,
+  rustfmt,
+  cargo,
+  clippy,
+  llvmPackages ? rustc.llvmPackages,
+  pkg-config,
+  stdenv,
+  glib,
+  glibc,
+  icu,
+  python3,
+  gn,
+  ninja,
+  xcbuild,
+  apple-sdk_15,
+  symlinkJoin,
+  deno,
+}:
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
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rusty-v8";
+  version = "147.4.0";
+
+  src = fetchFromGitHub {
+    owner = "denoland";
+    repo = "rusty_v8";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-cS9oBDY2+9RtdqPuOadNl0Lce89ESpBb1qPiWSHPiCg=";
+  };
+
+  patches = [
+    ./librusty_v8_no_downloads.patch
+    (fetchpatch {
+      name = "chromium-146-revert-Update-fsanitizer=array-bounds-config.patch";
+      # https://chromium-review.googlesource.com/c/chromium/src/+/7539408
+      url = "https://chromium.googlesource.com/chromium/src/+/acb47d9a6b56c4889a2ed4216e9968cfc740086c^!?format=TEXT";
+      decode = "base64 -d";
+      revert = true;
+      includes = [ "build/config/compiler/BUILD.gn" ];
+      hash = "sha256-0yEK66IEyS8xABDHY4W8oIvl4Ga1JfL1wxQy8PhXyqI=";
+    })
+    ./librusty_v8_revert_-fno-lifetime-dse.patch
+  ]
+  ++ lib.optionals stdenv.targetPlatform.isDarwin [
+    ./librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch
+  ];
+
+  cargoHash = "sha256-e/G9AevaJwqYdr8022kmv05Mwzi4Cishj9imLproNB0=";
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
+  buildInputs = [
+    glib
+    icu
+  ]
+  ++ lib.optionals stdenv.targetPlatform.isDarwin [
+    apple-sdk_15
+  ];
+
+  env = {
+    V8_FROM_SOURCE = 1;
+    PYTHON = "python3";
+    NINJA = lib.getExe ninja;
+    GN = lib.getExe gn;
+    RUSTC_BOOTSTRAP = 1;
+    EXTRA_GN_ARGS = lib.concatStringsSep " " (
+      [
+        "use_sysroot=false" # prevent download of debian sysroot
+        "clang_version=\"${lib.versions.major llvmPackages.clang.version}\""
+        "rustc_version=\"${rustc.version}\""
+        "rust_sysroot_absolute=\"${rustToolchain}\""
+        "rust_bindgen_root=\"${rustToolchain}\""
+        "use_chromium_rust_toolchain=true"
+        # To accomodate our newer rustc compiler
+        "removed_rust_stdlib_libs=[\"adler\"]"
+        "added_rust_stdlib_libs=[\"adler2\"]"
+      ]
+      ++ lib.optional stdenv.targetPlatform.isDarwin "mac_deployment_target=\"${stdenv.targetPlatform.darwinMinVersion}\""
+    );
+    LIBCLANG_PATH = lib.makeLibraryPath [ llvmPackages.libclang ];
+    CLANG_BASE_PATH = clangBasePath;
+  };
+
+  buildFeatures = [ "simdutf" ];
+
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
+    maintainers = deno.meta.maintainers;
+    platforms = deno.meta.platforms;
+  };
+})
diff --git a/pkgs/by-name/de/deno/rusty-v8/librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch b/pkgs/by-name/de/deno/rusty-v8/librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch
new file mode 100644
index 000000000000..8a01b8beadb3
--- /dev/null
+++ b/pkgs/by-name/de/deno/rusty-v8/librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch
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
diff --git a/pkgs/by-name/de/deno/rusty-v8/librusty_v8_no_downloads.patch b/pkgs/by-name/de/deno/rusty-v8/librusty_v8_no_downloads.patch
new file mode 100644
index 000000000000..90baaf8ac2fc
--- /dev/null
+++ b/pkgs/by-name/de/deno/rusty-v8/librusty_v8_no_downloads.patch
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
diff --git a/pkgs/by-name/de/deno/rusty-v8/librusty_v8_revert_-fno-lifetime-dse.patch b/pkgs/by-name/de/deno/rusty-v8/librusty_v8_revert_-fno-lifetime-dse.patch
new file mode 100644
index 000000000000..6035fa552d00
--- /dev/null
+++ b/pkgs/by-name/de/deno/rusty-v8/librusty_v8_revert_-fno-lifetime-dse.patch
@@ -0,0 +1,19 @@
+Submodule build contains modified content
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
