From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] buildRustyV8: add test that builds with checks
Date: Sun, 21 Jun 2026 14:24:39 +0000
Message-ID: <533935.patch.e3c61a0ca671@nixpkgs.nixlore.dev>
In-Reply-To: <533935@nixpkgs.nixlore.dev>
References: <533935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533935/commits/e3c61a0ca6712bd3ced84783f3e38f3ba0459405
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-rusty-v8/default.nix | 235 +++++++++---------
 1 file changed, 122 insertions(+), 113 deletions(-)

diff --git a/pkgs/build-support/build-rusty-v8/default.nix b/pkgs/build-support/build-rusty-v8/default.nix
index 77ebcab3e3a5..07a203a56ef1 100644
--- a/pkgs/build-support/build-rusty-v8/default.nix
+++ b/pkgs/build-support/build-rusty-v8/default.nix
@@ -109,120 +109,129 @@ let
     ++ lib.optionals (stdenv.targetPlatform.isDarwin && lib.versionAtLeast version "140.0.0") [
       ./librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch
     ];
-in
 
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "rusty-v8";
-  inherit version;
-
-  inherit src cargoHash;
-
-  patches = versionedPatches ++ extraPatches;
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
-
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
-      # For older rusty-v8 versions, the V8 build submodule does not handle
-      # the adler->adler2 Rust std lib transition natively.
-      ++ lib.optionals (lib.versionOlder version "149.0.0") [
-        "use_chromium_rust_toolchain=true"
-        "removed_rust_stdlib_libs=[\"adler\"]"
-        "added_rust_stdlib_libs=[\"adler2\"]"
-      ]
-      ++ lib.optional stdenv.targetPlatform.isDarwin "mac_deployment_target=\"${stdenv.targetPlatform.darwinMinVersion}\""
-    );
-    LIBCLANG_PATH = lib.makeLibraryPath [ llvmPackages.libclang ];
-    CLANG_BASE_PATH = clangBasePath;
-  };
+  derivation = rustPlatform.buildRustPackage (finalAttrs: {
+    pname = "rusty-v8";
+    inherit version;
+
+    inherit src cargoHash;
+
+    patches = versionedPatches ++ extraPatches;
 
-  buildFeatures = lib.optionals (lib.versionAtLeast version "149.0.0") [ "simdutf" ];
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
-  requiredSystemFeatures = [ "big-parallel" ];
-
-  meta = {
-    description = "Rust bindings for the V8 JavaScript engine";
-    homepage = "https://github.com/denoland/rusty_v8";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      jk
-      ofalvai
-      mynacol
+    nativeBuildInputs = [
+      llvmPackages.clang
+      python3
+      pkg-config
+      llvmPackages.lld
+    ]
+    ++ lib.optionals stdenv.targetPlatform.isLinux [
+      glibc
+    ]
+    ++ lib.optionals stdenv.targetPlatform.isDarwin [
+      xcbuild
     ];
-    maxSilent = 14400; # 4h, double the default of 7200s; sometimes needed for x86_64-darwin on hydra
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "x86_64-darwin"
-      "aarch64-darwin"
+
+    buildInputs = [
+      glib
+      icu
+      libffi
+    ]
+    ++ lib.optionals stdenv.targetPlatform.isDarwin [
+      apple-sdk_15
     ];
-  };
-})
+
+    postPatch = ''
+      ln -sv ${rustToolchain} third_party/rust-toolchain
+    '';
+
+    env = {
+      V8_FROM_SOURCE = 1;
+      PYTHON = "python3";
+      NINJA = lib.getExe ninja;
+      GN = lib.getExe gn;
+      RUSTC_BOOTSTRAP = 1;
+      EXTRA_GN_ARGS = lib.concatStringsSep " " (
+        [
+          "use_system_libffi=true"
+          "use_sysroot=false" # prevent download of debian sysroot
+          "clang_version=\"${lib.versions.major llvmPackages.clang.version}\""
+          "rustc_version=\"${rustc.version}\""
+          "rust_sysroot_absolute=\"${rustToolchain}\""
+          "rust_bindgen_root=\"${rustToolchain}\""
+        ]
+        # For older rusty-v8 versions, the V8 build submodule does not handle
+        # the adler->adler2 Rust std lib transition natively.
+        ++ lib.optionals (lib.versionOlder version "149.0.0") [
+          "use_chromium_rust_toolchain=true"
+          "removed_rust_stdlib_libs=[\"adler\"]"
+          "added_rust_stdlib_libs=[\"adler2\"]"
+        ]
+        ++ lib.optional stdenv.targetPlatform.isDarwin "mac_deployment_target=\"${stdenv.targetPlatform.darwinMinVersion}\""
+      );
+      LIBCLANG_PATH = lib.makeLibraryPath [ llvmPackages.libclang ];
+      CLANG_BASE_PATH = clangBasePath;
+    };
+
+    buildFeatures = lib.optionals (lib.versionAtLeast version "149.0.0") [ "simdutf" ];
+
+    hardeningDisable = [
+      # rusty-v8 has its own default hardening flags, which are "extensive" for release builds as long as `use_custom_libcxx` stays true.
+      # Avoids many warnings about redefined macros (on build failures) and uses the upstream flag.
+      "libcxxhardeningfast"
+      # from Arch Linux: this uses malloc_usable_size, which is incompatible with fortification level 3
+      # https://gitlab.archlinux.org/archlinux/packaging/packages/deno/-/blob/cd9bdf9e67381da413142413646bd8648807510a/PKGBUILD#L49
+      "fortify3"
+    ];
+
+    # Don't run checks on hydra as they've been observed to be flakey for us and
+    # other distros CI: https://gitlab.alpinelinux.org/alpine/aports/-/blob/bec8b026686323b496365b825ad14fdf4473adf2/community/deno/APKBUILD#L79
+    # We haven't reproduced it on local machines, could be related to doing other
+    # builds simultaneously.
+    # A build with tests is included as part of `deno.passhtru.tests` via `librusty_v8.passthru.tests`
+    doCheck = false;
+    # Check related config is left in the main package so if someone uses
+    # `overrideAttrs` to always build with tests, it'll all work.
+    checkFlags = [
+      # These tests probably fail due to a more recent rustc version (upstream: 1.89.0, here: 1.93.0)
+      "--skip=ui"
+      "--skip=scope"
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      cp target/*/release/gn_out/obj/librusty_v8${stdenv.hostPlatform.extensions.staticLibrary} $out
+
+      runHook postInstall
+    '';
+
+    passthru.tests = {
+      build-with-unit-tests = derivation.overrideAttrs (_: {
+        doCheck = true;
+      });
+    };
+
+    requiredSystemFeatures = [ "big-parallel" ];
+
+    meta = {
+      description = "Rust bindings for the V8 JavaScript engine";
+      homepage = "https://github.com/denoland/rusty_v8";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [
+        jk
+        ofalvai
+        mynacol
+      ];
+      maxSilent = 14400; # 4h, double the default of 7200s; sometimes needed for x86_64-darwin on hydra
+      platforms = [
+        "x86_64-linux"
+        "aarch64-linux"
+        "x86_64-darwin"
+        "aarch64-darwin"
+      ];
+    };
+  });
+
+in
+
+derivation
