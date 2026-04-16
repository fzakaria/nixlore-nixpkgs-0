From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python3Packages.argos-translate-files: modernize
Date: Thu, 16 Apr 2026 08:20:09 +0000
Message-ID: <510525.patch.a0943c1b1714@nixpkgs.nixlore.dev>
In-Reply-To: <510525@nixpkgs.nixlore.dev>
References: <510525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510525/commits/a0943c1b17141b043c5b3cd974c3418c7f307083
X-GitHub-Login: aiwao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fetch from GitHub
- And avoid recursive attribute sets.
- Enable checks
---
 .../argos-translate-files/default.nix         | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/argos-translate-files/default.nix b/pkgs/development/python-modules/argos-translate-files/default.nix
index 1e3b2e7661d7..9776dde15d7b 100644
--- a/pkgs/development/python-modules/argos-translate-files/default.nix
+++ b/pkgs/development/python-modules/argos-translate-files/default.nix
@@ -1,7 +1,8 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  pytestCheckHook,
   writableTmpDirAsHomeHook,
   setuptools,
   lxml,
@@ -10,14 +11,16 @@
   translatehtml,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "argos-translate-files";
   version = "1.4.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-9ufNuExfyW3gr8+pIpp6Ie03e0hE4l3l3kk6EiVH0x8=";
+  src = fetchFromGitHub {
+    owner = "LibreTranslate";
+    repo = "argos-translate-files";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XCrABdyly249dpam0pSwTWHoli/uijoUYKaHQhCqB7Y=";
   };
 
   build-system = [ setuptools ];
@@ -29,15 +32,14 @@ buildPythonPackage rec {
     translatehtml
   ];
 
+  doCheck = true;
+
   nativeCheckInputs = [
+    pytestCheckHook
     # pythonImportsCheck needs a home dir for argostranslatefiles
     writableTmpDirAsHomeHook
   ];
 
-  postPatch = ''
-    ln -s */requires.txt requirements.txt
-  '';
-
   pythonImportsCheck = [ "argostranslatefiles" ];
 
   meta = {
@@ -46,4 +48,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ misuzu ];
   };
-}
+})
