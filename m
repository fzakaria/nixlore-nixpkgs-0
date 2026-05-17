From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] python3Packages.numcodecs: 0.16.3 -> 0.16.5
Date: Sun, 17 May 2026 21:11:22 +0000
Message-ID: <521373.patch.0d33bcce4ecd@nixpkgs.nixlore.dev>
In-Reply-To: <521373@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373/commits/0d33bcce4ecd82a7568ff200c6c65dfc3af9357b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numcodecs/default.nix      | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/numcodecs/default.nix b/pkgs/development/python-modules/numcodecs/default.nix
index c32b3e679805..ef6f77ba48fe 100644
--- a/pkgs/development/python-modules/numcodecs/default.nix
+++ b/pkgs/development/python-modules/numcodecs/default.nix
@@ -11,15 +11,18 @@
   py-cpuinfo,
 
   # dependencies
-  deprecated,
   numpy,
+  typing-extensions,
 
   # optional-dependencies
   crc32c,
+  google-crc32c,
+  pcodec,
   pyzstd,
 
   # tests
   msgpack,
+  python,
   pytestCheckHook,
   importlib-metadata,
   zstd,
@@ -27,12 +30,12 @@
 
 buildPythonPackage rec {
   pname = "numcodecs";
-  version = "0.16.3";
+  version = "0.16.5";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-U9cFhl+q8KeSfJc683d1MgAcj7tlPeEZwehEYIYU15k=";
+    hash = "sha256-DQ+2CFL4TAvZVDzE0que79N/yO/MQQrNR3fmKh0wAxg=";
   };
 
   build-system = [
@@ -43,14 +46,15 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    deprecated
     numpy
+    typing-extensions
   ];
 
   optional-dependencies = {
     crc32c = [ crc32c ];
+    google_crc32c = [ google-crc32c ];
     msgpack = [ msgpack ];
-    pyzstd = [ pyzstd ];
+    pcodec = [ pcodec ];
     # zfpy = [ zfpy ];
   };
 
@@ -61,12 +65,18 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     importlib-metadata
+    pyzstd
     zstd
   ]
   ++ lib.concatAttrValues optional-dependencies;
 
+  disabledTestPaths = [
+    # https://github.com/zarr-developers/numcodecs/issues/815
+    "numcodecs/tests/test_pcodec.py"
+  ];
+
   # https://github.com/NixOS/nixpkgs/issues/255262
-  preCheck = "pushd $out";
+  preCheck = "pushd $out/${python.sitePackages}";
   postCheck = "popd";
 
   meta = {
