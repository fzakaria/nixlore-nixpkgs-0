From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tree-wide: Fix infrec related to Cargo and cargo-audit
Date: Wed, 05 Nov 2025 17:19:15 +0000
Message-ID: <458881.patch.4ec512a5f995@nixpkgs.nixlore.dev>
In-Reply-To: <458881@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881/commits/4ec512a5f9953138ef78b0bbbe23a0511e9f8f2b
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/hooks/default.nix     | 44 ++++++++++++-------
 pkgs/by-name/ca/cargo-audit/package.nix       | 10 ++++-
 pkgs/by-name/ca/cargo-auditable/builder.nix   |  5 ++-
 pkgs/development/compilers/rust/cargo.nix     |  7 +--
 .../compilers/rust/make-rust-platform.nix     |  1 +
 5 files changed, 45 insertions(+), 22 deletions(-)

diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index decd0a3238aa..a3d93a90d03c 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -30,23 +30,35 @@ lib.fix (self: {
     ];
   } ./cargo-audit-hook.sh;
 
-  cargoBuildHook = makeSetupHook {
-    name = "cargo-build-hook.sh";
-    substitutions = {
-      inherit (stdenv.targetPlatform.rust) rustcTargetSpec;
-      inherit (rust.envVars) setEnv;
+  cargoBuildHook = lib.makeOverridable (
+    {
+      withCargoAuditHook ? true,
+    }:
+    makeSetupHook {
+      name = "cargo-build-hook.sh";
+      substitutions = {
+        inherit (stdenv.targetPlatform.rust) rustcTargetSpec;
+        inherit (rust.envVars) setEnv;
 
-    };
-    propagatedBuildInputs = [
-      self.cargoAuditHook
-    ];
-    passthru.tests = {
-      test = tests.rust-hooks.cargoBuildHook;
-      ${if stdenv.hostPlatform.isLinux then "testCross" else null} =
-        pkgsCross.riscv64.tests.rust-hooks.cargoBuildHook;
-    };
-    meta.license = lib.licenses.mit;
-  } ./cargo-build-hook.sh;
+      };
+
+      # Modify bootstrap config if any are added here
+      propagatedBuildInputs = lib.optionals withCargoAuditHook [
+        self.cargoAuditHook
+      ];
+
+      passthru.bootstrap = self.cargoBuildHook.override {
+        withCargoAuditHook = false;
+      };
+
+      passthru.tests = {
+        test = tests.rust-hooks.cargoBuildHook;
+        ${if stdenv.hostPlatform.isLinux then "testCross" else null} =
+          pkgsCross.riscv64.tests.rust-hooks.cargoBuildHook;
+      };
+      meta.license = lib.licenses.mit;
+    } ./cargo-build-hook.sh
+  ) { };
 
   cargoCheckHook = makeSetupHook {
     name = "cargo-check-hook.sh";
diff --git a/pkgs/by-name/ca/cargo-audit/package.nix b/pkgs/by-name/ca/cargo-audit/package.nix
index d7827e46db66..16dedf2a5dc0 100644
--- a/pkgs/by-name/ca/cargo-audit/package.nix
+++ b/pkgs/by-name/ca/cargo-audit/package.nix
@@ -6,8 +6,14 @@
   openssl,
   zlib,
 }:
-
-rustPlatform.buildRustPackage (finalAttrs: {
+let
+  rustBootstrapPlatform = rustPlatform.overrideScope (
+    _: prev: {
+      cargoBuildHook = prev.cargoBuildHook.bootstrap;
+    }
+  );
+in
+rustBootstrapPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-audit";
   version = "0.22.1";
 
diff --git a/pkgs/by-name/ca/cargo-auditable/builder.nix b/pkgs/by-name/ca/cargo-auditable/builder.nix
index 348ff29ef61a..a0b8505fec18 100644
--- a/pkgs/by-name/ca/cargo-auditable/builder.nix
+++ b/pkgs/by-name/ca/cargo-auditable/builder.nix
@@ -7,7 +7,10 @@
   auditable-bootstrap,
 }:
 lib.extendMkDerivation {
-  constructDrv = rustPlatform.buildRustPackage.override { cargo-auditable = auditable-bootstrap; };
+  constructDrv = rustPlatform.buildRustPackage.override (prev: {
+    cargo-auditable = auditable-bootstrap;
+    cargoBuildHook = prev.cargoBuildHook.bootstrap;
+  });
 
   extendDrvArgs =
     finalAttrs:
diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
index a86e4a3d186d..f72d0e8b3119 100644
--- a/pkgs/development/compilers/rust/cargo.nix
+++ b/pkgs/development/compilers/rust/cargo.nix
@@ -19,9 +19,10 @@
 }:
 
 rustPlatform.buildRustPackage.override
-  {
-    cargo-auditable = cargo-auditable.bootstrap;
-  }
+  (prev: {
+    cargo-auditable = prev.cargo-auditable.bootstrap;
+    cargoBuildHook = prev.cargoBuildHook.bootstrap;
+  })
   {
     pname = "cargo";
     inherit (rustc.unwrapped) version src;
diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
index 1f69bb92e213..abecc481d237 100644
--- a/pkgs/development/compilers/rust/make-rust-platform.nix
+++ b/pkgs/development/compilers/rust/make-rust-platform.nix
@@ -64,6 +64,7 @@
             stdenv
             ;
         })
+        cargoAuditHook
         cargoBuildHook
         cargoCheckHook
         cargoInstallHook
