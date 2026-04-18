From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python3Packages.whitenoise: refactor
Date: Sat, 18 Apr 2026 18:20:21 +0000
Message-ID: <511199.patch.c55f0984b0cd@nixpkgs.nixlore.dev>
In-Reply-To: <511199@nixpkgs.nixlore.dev>
References: <511199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511199/commits/c55f0984b0cd950b380a97cccfb5f5e605f8d09b
X-GitHub-Login: svenpol08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/whitenoise/default.nix           | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/whitenoise/default.nix b/pkgs/development/python-modules/whitenoise/default.nix
index 2e8b496ce514..eb7145814487 100644
--- a/pkgs/development/python-modules/whitenoise/default.nix
+++ b/pkgs/development/python-modules/whitenoise/default.nix
@@ -9,7 +9,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "whitenoise";
   version = "6.12.0";
   pyproject = true;
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "evansd";
     repo = "whitenoise";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-qNya/3oI9413VUGaLPq4vtuLvq9mIGhaYBt+4OhrkOw=";
   };
 
@@ -25,13 +25,14 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependencies = [ brotli ];
+  optional-dependencies.brotli = [ brotli ];
 
   nativeCheckInputs = [
     django
     pytestCheckHook
     requests
-  ];
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.brotli;
 
   disabledTests = [
     # Test fails with AssertionError
@@ -43,8 +44,8 @@ buildPythonPackage rec {
   meta = {
     description = "Library to serve static file for WSGI applications";
     homepage = "https://whitenoise.readthedocs.io/";
-    changelog = "https://github.com/evansd/whitenoise/blob/${version}/docs/changelog.rst";
+    changelog = "https://github.com/evansd/whitenoise/blob/${finalAttrs.src.tag}/docs/changelog.rst";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
