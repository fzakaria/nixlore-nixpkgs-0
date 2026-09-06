From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pyiceberg-core: 0.9.1 -> 0.10.1
Date: Sun, 06 Sep 2026 09:34:56 +0000
Message-ID: <560480.patch.6efc0df68515@nixpkgs.nixlore.dev>
In-Reply-To: <560480@nixpkgs.nixlore.dev>
References: <560480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560480/commits/6efc0df685156ac213c2d9c21ff13fce8292a536
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyiceberg-core/default.nix | 22 ++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyiceberg-core/default.nix b/pkgs/development/python-modules/pyiceberg-core/default.nix
index 593da5b3766c..99eeb33ac333 100644
--- a/pkgs/development/python-modules/pyiceberg-core/default.nix
+++ b/pkgs/development/python-modules/pyiceberg-core/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyiceberg-core";
-  version = "0.9.1";
+  version = "0.10.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -25,10 +25,14 @@ buildPythonPackage (finalAttrs: {
     owner = "apache";
     repo = "iceberg-rust";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PE19tUEk3VmJ9h4JiBVYgbAVuQ3EzSngESj+CZc7ODs=";
+    hash = "sha256-5l9pmXbQsiFCtDVop4Dq+FnAfiUBj4qFUMz7njx7/b0=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/bindings/python";
+  cargoRoot = "../..";
+
+  # The workspace root is outside of `sourceRoot`, hence not writable
+  env.CARGO_TARGET_DIR = "./target";
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs)
@@ -36,8 +40,9 @@ buildPythonPackage (finalAttrs: {
       version
       src
       sourceRoot
+      cargoRoot
       ;
-    hash = "sha256-aEk+K9dWwgkiE7Wx2J+rF3JLQ5deTqRm2sfFSphyALY=";
+    hash = "sha256-0ZdjkQfOotd/Clxc/g14kYgAh4bUcKaa1+YVIgGydoI=";
   };
 
   nativeBuildInputs = [
@@ -57,9 +62,16 @@ buildPythonPackage (finalAttrs: {
   ++ pyiceberg.optional-dependencies.pyarrow
   ++ pyiceberg.optional-dependencies.sql-sqlite;
 
+  disabledTestPaths = [
+    # Segfaults: the bundled `datafusion-ffi` 53.x is ABI-incompatible with the
+    # packaged `datafusion` 54.x
+    # https://github.com/apache/datafusion/issues/17374
+    "tests/test_datafusion_table_provider.py"
+  ];
+
   disabledTests = [
-    # AttributeError: 'function' object has no attribute 'cache_clear'
-    "test_read_manifest_entry"
+    # Same `datafusion-ffi` ABI mismatch as above
+    "test_cdc_write_and_read_via_datafusion"
   ];
 
   # Circular dependency on pyiceberg
