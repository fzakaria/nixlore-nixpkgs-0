From: "MortenSlingsby" <morten.slingsby@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deltalake: 0.25.5 -> 1.1.2
Date: Thu, 04 Sep 2025 17:49:42 +0000
Message-ID: <440208.patch.72c55a08cfbf@nixpkgs.nixlore.dev>
In-Reply-To: <440208@nixpkgs.nixlore.dev>
References: <440208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440208/commits/72c55a08cfbfea30bd25402c00d596d227de8e08
X-GitHub-Login: MortenSlingsby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/deltalake/default.nix      | 25 ++++++++-----------
 1 file changed, 10 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/deltalake/default.nix b/pkgs/development/python-modules/deltalake/default.nix
index d889edd86b69..670bb3e4de8a 100644
--- a/pkgs/development/python-modules/deltalake/default.nix
+++ b/pkgs/development/python-modules/deltalake/default.nix
@@ -3,8 +3,8 @@
   buildPythonPackage,
   fetchPypi,
   rustPlatform,
+  arro3-core,
   pyarrow,
-  pyarrow-hotfix,
   openssl,
   stdenv,
   libiconv,
@@ -14,30 +14,32 @@
   pytest-benchmark,
   pytest-cov-stub,
   pytest-mock,
+  pytest-timeout,
   pandas,
+  deprecated,
   azure-storage-blob,
 }:
 
 buildPythonPackage rec {
   pname = "deltalake";
-  version = "0.25.5";
+  version = "1.1.2";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Fz5Lg/z/EPJkdK4RcWHD8r3V9EwwwgRjwktri1IOdlY=";
+    hash = "sha256-s/iWYoh2zARl3M+0DPdur5d8a1URl+jinaMPBFeruEE=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
-    hash = "sha256-6SGVKJu01MzZxJv29PZKea+Z2YwAnvzbdDlnA4R6Az0=";
+    hash = "sha256-JYstNjd/KC9xp2h72vkQfin/LXNTXeb0hLpGUiGgRlE=";
   };
 
   env.OPENSSL_NO_VENDOR = 1;
 
   dependencies = [
-    pyarrow
-    pyarrow-hotfix
+    arro3-core
+    deprecated
   ];
 
   buildInputs = [
@@ -64,26 +66,19 @@ buildPythonPackage rec {
     pytest-benchmark
     pytest-cov-stub
     pytest-mock
+    pytest-timeout
     azure-storage-blob
+    pyarrow
   ];
 
   preCheck = ''
     # For paths in test to work, we have to be in python dir
-    cp pyproject.toml python/
     cd python
 
     # In tests we want to use deltalake that we have built
     rm -rf deltalake
   '';
 
-  pytestFlags = [
-    "--benchmark-disable"
-  ];
-
-  disabledTestMarks = [
-    "integration"
-  ];
-
   meta = with lib; {
     description = "Native Rust library for Delta Lake, with bindings into Python";
     homepage = "https://github.com/delta-io/delta-rs";
