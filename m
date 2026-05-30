From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cargo-pgrx: expose generic helper as separate file
Date: Sat, 30 May 2026 17:50:06 +0000
Message-ID: <526051.patch.54929ad16a76@nixpkgs.nixlore.dev>
In-Reply-To: <526051@nixpkgs.nixlore.dev>
References: <526051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526051/commits/54929ad16a76b83f35c4a722cab86a4c67f01aaa
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it easier for downstream users to reuse the generic helper
to pin their own verions of cargo-pgrx.
---
 .../tools/rust/cargo-pgrx/default.nix         | 78 ++++---------------
 .../tools/rust/cargo-pgrx/generic.nix         | 68 ++++++++++++++++
 2 files changed, 81 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/development/tools/rust/cargo-pgrx/generic.nix

diff --git a/pkgs/development/tools/rust/cargo-pgrx/default.nix b/pkgs/development/tools/rust/cargo-pgrx/default.nix
index 0379bd23a3db..f33d2f4a3207 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/default.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/default.nix
@@ -1,70 +1,18 @@
 {
-  fetchCrate,
   lib,
-  openssl,
-  pkg-config,
-  rustPlatform,
+  callPackage,
 }:
 
-let
-  generic =
-    {
-      version,
-      hash,
-      cargoHash,
-    }:
-    rustPlatform.buildRustPackage {
-      pname = "cargo-pgrx";
-
-      inherit version;
-
-      src = fetchCrate {
-        inherit version hash;
-        pname = "cargo-pgrx";
-      };
-
-      inherit cargoHash;
-
-      nativeBuildInputs = [
-        pkg-config
-      ];
-
-      buildInputs = [
-        openssl
-      ];
-
-      preCheck = ''
-        export PGRX_HOME=$(mktemp -d)
-      '';
-
-      checkFlags = [
-        # requires pgrx to be properly initialized with cargo pgrx init
-        "--skip=object_utils::tests::parses_managed_postmasters"
-        # test name in versions < 0.18
-        "--skip=command::schema::tests::test_parse_managed_postmasters"
-      ];
-
-      meta = {
-        description = "Build Postgres Extensions with Rust";
-        homepage = "https://github.com/pgcentralfoundation/pgrx";
-        changelog = "https://github.com/pgcentralfoundation/pgrx/releases/tag/v${version}";
-        license = lib.licenses.mit;
-        maintainers = with lib.maintainers; [
-          happysalada
-          matthiasbeyer
-        ];
-        mainProgram = "cargo-pgrx";
-      };
+lib.mapAttrs (_: callPackage ./generic.nix { }) (
+  (import ./pinned.nix)
+  // {
+    # Default version for direct usage.
+    # Not to be used with buildPgrxExtension, where it should be pinned.
+    # When you make an extension use the latest version, *copy* this to a separate pinned attribute.
+    cargo-pgrx = {
+      version = "0.18.0";
+      hash = "sha256-sBezVDNnyqFQwvFm/CkhlY1zm7Ii2NQPeTfoUQu55e0=";
+      cargoHash = "sha256-/miOlhZ87fnKT1f+XVaWK4xAzHje8OGVlYl4iU0Sf34=";
     };
-in
-{
-  # Default version for direct usage.
-  # Not to be used with buildPgrxExtension, where it should be pinned.
-  # When you make an extension use the latest version, *copy* this to a separate pinned attribute.
-  cargo-pgrx = generic {
-    version = "0.18.0";
-    hash = "sha256-sBezVDNnyqFQwvFm/CkhlY1zm7Ii2NQPeTfoUQu55e0=";
-    cargoHash = "sha256-/miOlhZ87fnKT1f+XVaWK4xAzHje8OGVlYl4iU0Sf34=";
-  };
-}
-// lib.mapAttrs (_: generic) (import ./pinned.nix)
+  }
+)
diff --git a/pkgs/development/tools/rust/cargo-pgrx/generic.nix b/pkgs/development/tools/rust/cargo-pgrx/generic.nix
new file mode 100644
index 000000000000..6f3c6c9b0254
--- /dev/null
+++ b/pkgs/development/tools/rust/cargo-pgrx/generic.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  pkg-config,
+  openssl,
+}:
+
+lib.extendMkDerivation {
+  constructDrv = rustPlatform.buildRustPackage;
+  excludeDrvArgNames = [
+    "version"
+    "cargoHash"
+  ];
+  extendDrvArgs =
+    finalAttrs:
+    {
+      version,
+      hash,
+      cargoHash,
+    }:
+    {
+      pname = "cargo-pgrx";
+
+      inherit version;
+
+      src = fetchCrate {
+        inherit (finalAttrs)
+          pname
+          version
+          ;
+        inherit hash;
+      };
+
+      inherit cargoHash;
+
+      nativeBuildInputs = [
+        pkg-config
+      ];
+
+      buildInputs = [
+        openssl
+      ];
+
+      preCheck = ''
+        export PGRX_HOME=$(mktemp -d)
+      '';
+
+      checkFlags = [
+        # requires pgrx to be properly initialized with cargo pgrx init
+        "--skip=object_utils::tests::parses_managed_postmasters"
+        # test name in versions < 0.18
+        "--skip=command::schema::tests::test_parse_managed_postmasters"
+      ];
+
+      meta = {
+        description = "Build Postgres Extensions with Rust";
+        homepage = "https://github.com/pgcentralfoundation/pgrx";
+        changelog = "https://github.com/pgcentralfoundation/pgrx/releases/tag/v${finalAttrs.version}";
+        license = lib.licenses.mit;
+        maintainers = with lib.maintainers; [
+          happysalada
+          matthiasbeyer
+        ];
+        mainProgram = "cargo-pgrx";
+      };
+    };
+}
