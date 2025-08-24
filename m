From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.fpdf2: modernize
Date: Sun, 24 Aug 2025 08:27:21 +0000
Message-ID: <436401.patch.6d174d69924f@nixpkgs.nixlore.dev>
In-Reply-To: <436401@nixpkgs.nixlore.dev>
References: <436401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436401/commits/6d174d69924fc253ccd914dc9c0d5ea948dfbc1d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fpdf2/default.nix          | 27 +++++++++----------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/fpdf2/default.nix b/pkgs/development/python-modules/fpdf2/default.nix
index 41e518d00490..f2c6bd602056 100644
--- a/pkgs/development/python-modules/fpdf2/default.nix
+++ b/pkgs/development/python-modules/fpdf2/default.nix
@@ -1,20 +1,17 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
-
-  setuptools,
-
+  camelot,
   defusedxml,
-  pillow,
+  fetchFromGitHub,
   fonttools,
-
-  pytestCheckHook,
+  lxml,
+  pillow,
   pytest-cov-stub,
+  pytestCheckHook,
   qrcode,
-  camelot,
+  setuptools,
   uharfbuzz,
-  lxml,
 }:
 
 buildPythonPackage rec {
@@ -29,21 +26,21 @@ buildPythonPackage rec {
     hash = "sha256-uLaVRseakLg7Q9QO4F6BM7vQIFeA44ry8cqDfas8oMA=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     defusedxml
-    pillow
     fonttools
+    pillow
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
+    camelot
+    lxml
     pytest-cov-stub
+    pytestCheckHook
     qrcode
-    camelot
     uharfbuzz
-    lxml
   ];
 
   disabledTestPaths = [
