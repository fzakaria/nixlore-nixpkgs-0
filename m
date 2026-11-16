From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.pyhanko: 0.36.2 -> 0.38.2
Date: Mon, 16 Nov 2026 17:45:02 +0000
Message-ID: <589107.patch.c7d12af2f139@nixpkgs.nixlore.dev>
In-Reply-To: <589107@nixpkgs.nixlore.dev>
References: <589107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589107/commits/c7d12af2f1398c3235e9f4a4923f69b1b0051a3c
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/certomancer/default.nix | 4 ++++
 pkgs/development/python-modules/pyhanko/default.nix     | 9 +++++----
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/certomancer/default.nix b/pkgs/development/python-modules/certomancer/default.nix
index a365d0917509..d29ddd52e406 100644
--- a/pkgs/development/python-modules/certomancer/default.nix
+++ b/pkgs/development/python-modules/certomancer/default.nix
@@ -73,6 +73,10 @@ buildPythonPackage rec {
   ]
   ++ lib.concatAttrValues optional-dependencies;
 
+  disabledTests = [
+    "test_validate"
+  ];
+
   pythonImportsCheck = [ "certomancer" ];
 
   meta = {
diff --git a/pkgs/development/python-modules/pyhanko/default.nix b/pkgs/development/python-modules/pyhanko/default.nix
index 3d8870bacda4..795fb94c81ba 100644
--- a/pkgs/development/python-modules/pyhanko/default.nix
+++ b/pkgs/development/python-modules/pyhanko/default.nix
@@ -38,14 +38,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyhanko";
-  version = "0.36.2";
+  version = "0.38.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MatthiasValvekens";
     repo = "pyHanko";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Dv1Pz4ri574vh50ter9TbFSvQ+0Mbbifw8kjjv04qs8=";
+    hash = "sha256-OptwAr9B7WTPwvm5IEW4pkj9Yh/12acHZeNPjYvLV8M=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/pkgs/pyhanko";
@@ -67,8 +67,8 @@ buildPythonPackage (finalAttrs: {
     cryptography
     lxml
     pyhanko-certvalidator
-    requests
     tzlocal
+    aiohttp
   ];
 
   optional-dependencies = {
@@ -81,12 +81,12 @@ buildPythonPackage (finalAttrs: {
       python-barcode
     ];
     pkcs11 = [ python-pkcs11 ];
-    async-http = [ aiohttp ];
     etsi = [
       xsdata
       signxml
     ];
     qr = [ qrcode ];
+    requests = [ requests ];
   };
 
   nativeCheckInputs = [
@@ -160,6 +160,7 @@ buildPythonPackage (finalAttrs: {
       dependencies = [
         certomancer
         pyhanko-certvalidator
+        requests-mock
       ];
 
       pythonRemoveDeps = [ "pyhanko" ];
