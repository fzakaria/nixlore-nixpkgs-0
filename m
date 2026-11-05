From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyiceberg-core: 0.10.1 -> 0.11.0
Date: Thu, 05 Nov 2026 23:57:33 +0000
Message-ID: <583822.patch.57009cbca5b4@nixpkgs.nixlore.dev>
In-Reply-To: <583822@nixpkgs.nixlore.dev>
References: <583822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583822/commits/57009cbca5b4be33bcca70f72c11f28915856c28
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyiceberg-core/default.nix | 24 +++++++------------
 1 file changed, 8 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/pyiceberg-core/default.nix b/pkgs/development/python-modules/pyiceberg-core/default.nix
index 40b1d2199a4d..641fc6bc0527 100644
--- a/pkgs/development/python-modules/pyiceberg-core/default.nix
+++ b/pkgs/development/python-modules/pyiceberg-core/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   rustPlatform,
   pkg-config,
+  aws-lc,
   zstd,
 
   # tests
@@ -19,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyiceberg-core";
-  version = "0.10.1";
+  version = "0.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "iceberg-rust";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5l9pmXbQsiFCtDVop4Dq+FnAfiUBj4qFUMz7njx7/b0=";
+    hash = "sha256-mNlMnIHEdp5HozBJ4wDHbg186HOg09btD4dhsLZmI/I=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/bindings/python";
@@ -43,7 +44,7 @@ buildPythonPackage (finalAttrs: {
       sourceRoot
       cargoRoot
       ;
-    hash = "sha256-0ZdjkQfOotd/Clxc/g14kYgAh4bUcKaa1+YVIgGydoI=";
+    hash = "sha256-HYrwozAfgqUa3eY9HCF5zumC3JsJFhYN6KnuDwVJHr8=";
   };
 
   nativeBuildInputs = [
@@ -52,7 +53,10 @@ buildPythonPackage (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = [ zstd ];
+  buildInputs = [
+    aws-lc
+    zstd
+  ];
 
   pythonImportsCheck = [ "pyiceberg_core" ];
 
@@ -66,18 +70,6 @@ buildPythonPackage (finalAttrs: {
   ++ pyiceberg.optional-dependencies.pyarrow
   ++ pyiceberg.optional-dependencies.sql-sqlite;
 
-  disabledTestPaths = [
-    # Segfaults: the bundled `datafusion-ffi` 53.x is ABI-incompatible with the
-    # packaged `datafusion` 54.x
-    # https://github.com/apache/datafusion/issues/17374
-    "tests/test_datafusion_table_provider.py"
-  ];
-
-  disabledTests = [
-    # Same `datafusion-ffi` ABI mismatch as above
-    "test_cdc_write_and_read_via_datafusion"
-  ];
-
   # Circular dependency on pyiceberg
   doCheck = false;
 
