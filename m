From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-auth: 2.47.0 -> 2.50.0
Date: Fri, 01 May 2026 16:23:16 +0000
Message-ID: <515529.patch.7c6993e05e14@nixpkgs.nixlore.dev>
In-Reply-To: <515529@nixpkgs.nixlore.dev>
References: <515529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515529/commits/7c6993e05e141f8eadd2faa778d0a52d2527bbd7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/googleapis/google-cloud-python/compare/google-auth-v2.47.0...google-auth-v2.50.0

Changelog: https://github.com/googleapis/google-cloud-python/blob/google-auth-v2.50.0/packages/google-auth/CHANGELOG.md
---
 .../python-modules/google-auth/default.nix    | 35 ++++++++++++-------
 1 file changed, 22 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/google-auth/default.nix b/pkgs/development/python-modules/google-auth/default.nix
index 7b3539a3de72..229941de5daf 100644
--- a/pkgs/development/python-modules/google-auth/default.nix
+++ b/pkgs/development/python-modules/google-auth/default.nix
@@ -7,8 +7,10 @@
   cryptography,
   flask,
   freezegun,
+  gitUpdater,
   grpcio,
   mock,
+  packaging,
   pyasn1-modules,
   pyjwt,
   pyopenssl,
@@ -20,25 +22,28 @@
   responses,
   rsa,
   setuptools,
+  urllib3,
 }:
 
 buildPythonPackage rec {
   pname = "google-auth";
-  version = "2.47.0";
+  version = "2.50.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
-    repo = "google-auth-library-python";
-    tag = "v${version}";
-    hash = "sha256-kgiqKeS8NTlz56yYKE8U/eKFQjHD6CJHOH5IKLgOeDk=";
+    repo = "google-cloud-python";
+    tag = "google-auth-v${version}";
+    hash = "sha256-Z3TsDEtDDfXO23gOlmEM5O4a9qS2+fTB7g0vJ4dOFH4=";
   };
 
+  sourceRoot = "${src.name}/packages/google-auth";
+
   build-system = [ setuptools ];
 
   dependencies = [
+    cryptography
     pyasn1-modules
-    rsa
   ];
 
   optional-dependencies = {
@@ -46,20 +51,23 @@ buildPythonPackage rec {
       aiohttp
       requests
     ];
+    cryptography = [ cryptography ];
     enterprise_cert = [
-      cryptography
       pyopenssl
     ];
     pyopenssl = [
-      cryptography
       pyopenssl
     ];
     pyjwt = [
-      cryptography
       pyjwt
     ];
     reauth = [ pyu2f ];
     requests = [ requests ];
+    rsa = [ rsa ];
+    urllib3 = [
+      packaging
+      urllib3
+    ];
   };
 
   pythonRelaxDeps = [ "cachetools" ];
@@ -78,10 +86,7 @@ buildPythonPackage rec {
   ++ lib.concatAttrValues optional-dependencies;
 
   disabledTestPaths = [
-    "samples/"
     "system_tests/"
-    # Requires a running aiohttp event loop
-    "tests_async/"
 
     # cryptography 44 compat issue
     "tests/transport/test__mtls_helper.py::TestDecryptPrivateKey::test_success"
@@ -94,14 +99,18 @@ buildPythonPackage rec {
 
   __darwinAllowLocalNetworking = true;
 
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "google-auth-v";
+  };
+
   meta = {
     description = "Google Auth Python Library";
     longDescription = ''
       This library simplifies using Google's various server-to-server
       authentication mechanisms to access Google APIs.
     '';
-    homepage = "https://github.com/googleapis/google-auth-library-python";
-    changelog = "https://github.com/googleapis/google-auth-library-python/blob/${src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-auth";
+    changelog = "https://github.com/googleapis/google-cloud-python/blob/${src.tag}/packages/google-auth/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.sarahec ];
   };
