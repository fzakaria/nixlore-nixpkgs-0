From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cargo-auditable: Move to by-name
Date: Mon, 24 Nov 2025 18:48:35 +0000
Message-ID: <464651.patch.ed2d4c551b46@nixpkgs.nixlore.dev>
In-Reply-To: <464651@nixpkgs.nixlore.dev>
References: <464651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464651/commits/ed2d4c551b46d4b836369400690cb92f2e9a2350
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-auditable/package.nix   | 85 +++++++++++++++++++
 pkgs/development/compilers/rust/1_91.nix      |  9 +-
 .../compilers/rust/cargo-auditable.nix        | 85 -------------------
 pkgs/development/compilers/rust/default.nix   |  3 +-
 pkgs/top-level/all-packages.nix               |  1 -
 5 files changed, 95 insertions(+), 88 deletions(-)
 create mode 100644 pkgs/by-name/ca/cargo-auditable/package.nix
 delete mode 100644 pkgs/development/compilers/rust/cargo-auditable.nix

diff --git a/pkgs/by-name/ca/cargo-auditable/package.nix b/pkgs/by-name/ca/cargo-auditable/package.nix
new file mode 100644
index 000000000000..cd1ca12f3a9b
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-auditable/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  buildPackages,
+  fetchFromGitHub,
+  makeRustPlatform,
+  installShellFiles,
+  stdenv,
+}:
+
+let
+  rustPlatform = makeRustPlatform {
+    inherit (buildPackages) rustc;
+    cargo = buildPackages.cargo.override {
+      auditable = false;
+    };
+  };
+
+  auditableBuilder = lib.extendMkDerivation {
+    constructDrv = rustPlatform.buildRustPackage.override { cargo-auditable = bootstrap; };
+
+    extendDrvArgs =
+      finalAttrs:
+      {
+        pname ? "cargo-auditable",
+        auditable ? true,
+        ...
+      }:
+      {
+        inherit auditable pname;
+        version = "0.6.5";
+
+        src = fetchFromGitHub {
+          owner = "rust-secure-code";
+          repo = "cargo-auditable";
+          tag = "v${finalAttrs.version}";
+          hash = "sha256-zjv2/qZM0vRyz45DeKRtPHaamv2iLtjpSedVTEXeDr8=";
+        };
+
+        cargoHash = "sha256-oTPGmoGlNfPVZ6qha/oXyPJp94fT2cNlVggbIGHf2bc=";
+
+        nativeBuildInputs = [
+          installShellFiles
+        ];
+
+        checkFlags = [
+          # requires wasm32-unknown-unknown target
+          "--skip=test_wasm"
+          # Seems to be a bug in tests of locked vs. semver compatible packages
+          # https://github.com/rust-secure-code/cargo-auditable/issues/235
+          "--skip=test_proc_macro"
+          "--skip=test_self_hosting"
+        ];
+
+        postInstall = ''
+          installManPage cargo-auditable/cargo-auditable.1
+        '';
+
+        passthru = {
+          inherit bootstrap;
+        };
+
+        meta = {
+          description = "Tool to make production Rust binaries auditable";
+          mainProgram = "cargo-auditable";
+          homepage = "https://github.com/rust-secure-code/cargo-auditable";
+          changelog = "https://github.com/rust-secure-code/cargo-auditable/blob/v${finalAttrs.version}/cargo-auditable/CHANGELOG.md";
+          license = with lib.licenses; [
+            mit # or
+            asl20
+          ];
+          maintainers = with lib.maintainers; [ RossSmyth ];
+          broken = stdenv.hostPlatform != stdenv.buildPlatform;
+        };
+      };
+  };
+
+  # cargo-auditable cannot be built with cargo-auditable until cargo-auditable is built
+  bootstrap = auditableBuilder {
+    pname = "cargo-auditable-bootstrap";
+    auditable = false;
+  };
+in
+auditableBuilder {
+  auditable = true;
+}
diff --git a/pkgs/development/compilers/rust/1_91.nix b/pkgs/development/compilers/rust/1_91.nix
index a5fee800afa4..c9d31d1899d4 100644
--- a/pkgs/development/compilers/rust/1_91.nix
+++ b/pkgs/development/compilers/rust/1_91.nix
@@ -8,6 +8,11 @@
 #    Check the version number in the src/llvm-project git submodule in:
 #    https://github.com/rust-lang/rust/blob/<version-tag>/.gitmodules
 
+# Note: The way this is structured is:
+# 1. Import default.nix, and apply arguments as needed for the file-defined function
+# 2. Implicitly, all arguments to this file are applied to the function that is imported.
+#    if you want to add an argument to default.nix's top-level function, but not the function
+#    it instantiates, add it to the `removeAttrs` call below.
 {
   stdenv,
   lib,
@@ -22,6 +27,7 @@
   wrapRustcWith,
   llvmPackages,
   llvm,
+  cargo-auditable,
   wrapCCWith,
   overrideCC,
   fetchpatch,
@@ -51,7 +57,7 @@ import ./default.nix
     llvmSharedForHost = llvmSharedFor pkgsBuildHost;
     llvmSharedForTarget = llvmSharedFor pkgsBuildTarget;
 
-    inherit llvmPackages;
+    inherit llvmPackages cargo-auditable;
 
     # For use at runtime
     llvmShared = llvmSharedFor pkgsHostTarget;
@@ -93,5 +99,6 @@ import ./default.nix
       "overrideCC"
       "pkgsHostTarget"
       "fetchpatch"
+      "cargo-auditable"
     ]
   )
diff --git a/pkgs/development/compilers/rust/cargo-auditable.nix b/pkgs/development/compilers/rust/cargo-auditable.nix
deleted file mode 100644
index e1cf713e819a..000000000000
--- a/pkgs/development/compilers/rust/cargo-auditable.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  lib,
-  buildPackages,
-  fetchFromGitHub,
-  makeRustPlatform,
-  installShellFiles,
-  stdenv,
-}:
-
-let
-  rustPlatform = makeRustPlatform {
-    inherit (buildPackages) rustc;
-    cargo = buildPackages.cargo.override {
-      auditable = false;
-    };
-  };
-
-  auditableBuilder = lib.extendMkDerivation {
-    constructDrv = rustPlatform.buildRustPackage.override { cargo-auditable = bootstrap; };
-
-    extendDrvArgs =
-      finalAttrs:
-      {
-        pname ? "cargo-auditable",
-        auditable ? true,
-        ...
-      }:
-      {
-        inherit auditable pname;
-        version = "0.6.5";
-
-        src = fetchFromGitHub {
-          owner = "rust-secure-code";
-          repo = "cargo-auditable";
-          tag = "v${finalAttrs.version}";
-          hash = "sha256-zjv2/qZM0vRyz45DeKRtPHaamv2iLtjpSedVTEXeDr8=";
-        };
-
-        cargoHash = "sha256-oTPGmoGlNfPVZ6qha/oXyPJp94fT2cNlVggbIGHf2bc=";
-
-        nativeBuildInputs = [
-          installShellFiles
-        ];
-
-        checkFlags = [
-          # requires wasm32-unknown-unknown target
-          "--skip=test_wasm"
-        ]
-        ++ lib.optionals (!auditable) [
-          "--skip=test_proc_macro"
-          "--skip=test_self_hosting"
-        ];
-
-        postInstall = ''
-          installManPage cargo-auditable/cargo-auditable.1
-        '';
-
-        passthru = {
-          inherit bootstrap;
-        };
-
-        meta = {
-          description = "Tool to make production Rust binaries auditable";
-          mainProgram = "cargo-auditable";
-          homepage = "https://github.com/rust-secure-code/cargo-auditable";
-          changelog = "https://github.com/rust-secure-code/cargo-auditable/blob/v${finalAttrs.version}/cargo-auditable/CHANGELOG.md";
-          license = with lib.licenses; [
-            mit # or
-            asl20
-          ];
-          maintainers = with lib.maintainers; [ RossSmyth ];
-          broken = stdenv.hostPlatform != stdenv.buildPlatform;
-        };
-      };
-  };
-
-  # cargo-auditable cannot be built with cargo-auditable until cargo-auditable is built
-  bootstrap = auditableBuilder {
-    pname = "cargo-auditable-bootstrap";
-    auditable = false;
-  };
-in
-auditableBuilder {
-  auditable = true;
-}
diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
index 460c99ef5e17..5324a9f84020 100644
--- a/pkgs/development/compilers/rust/default.nix
+++ b/pkgs/development/compilers/rust/default.nix
@@ -11,6 +11,7 @@
   llvmSharedForHost,
   llvmSharedForTarget,
   llvmPackages, # Exposed through rustc for LTO in Firefox
+  cargo-auditable,
 }:
 {
   stdenv,
@@ -125,7 +126,7 @@ in
             }
           else
             self.callPackage ./cargo_cross.nix { };
-        cargo-auditable = self.callPackage ./cargo-auditable.nix { };
+        inherit cargo-auditable;
         cargo-auditable-cargo-wrapper = self.callPackage ./cargo-auditable-cargo-wrapper.nix { };
         clippy-unwrapped = self.callPackage ./clippy.nix { };
         clippy = if !fastCross then self.clippy-unwrapped else self.callPackage ./clippy-wrapper.nix { };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e58ef7dbc20f..7dbb20fc9c09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5205,7 +5205,6 @@ with pkgs;
 
   inherit (rustPackages)
     cargo
-    cargo-auditable
     cargo-auditable-cargo-wrapper
     clippy
     rustc
