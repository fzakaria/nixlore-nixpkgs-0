From: =?utf-8?q?Daniels_=C5=A0atcs?= <dev@dshatz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-auth: 2.57.0 -> 2.63.1
Date: Sat, 07 Nov 2026 18:07:49 +0000
Message-ID: <584613.patch.c642e04ecfcb@nixpkgs.nixlore.dev>
In-Reply-To: <584613@nixpkgs.nixlore.dev>
References: <584613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584613/commits/c642e04ecfcb93fab503ec85a7bf9ad52f98bf4e
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google-auth/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/google-auth/default.nix b/pkgs/development/python-modules/google-auth/default.nix
index c3300ac871c6..99499af889d5 100644
--- a/pkgs/development/python-modules/google-auth/default.nix
+++ b/pkgs/development/python-modules/google-auth/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "google-auth";
-  version = "2.57.0";
+  version = "2.63.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-cloud-python";
     tag = "google-auth-v${version}";
-    hash = "sha256-0g0uTpt03BrFLJ7vGptrUy3pVx8EAOKYV+uB2bJTJNQ=";
+    hash = "sha256-iaNJMB875H9LC2JZoA3G7uAwKxZO+YzV8pmwVhFMboI=";
   };
 
   sourceRoot = "${src.name}/packages/google-auth";
@@ -87,9 +87,6 @@ buildPythonPackage rec {
 
   disabledTestPaths = [
     "system_tests/"
-
-    # cryptography 44 compat issue
-    "tests/transport/test__mtls_helper.py::TestDecryptPrivateKey::test_success"
   ];
 
   pythonImportsCheck = [
