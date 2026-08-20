From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyinstaller: modernize
Date: Thu, 20 Aug 2026 05:12:43 +0000
Message-ID: <554597.patch.53c63a8d13fb@nixpkgs.nixlore.dev>
In-Reply-To: <554597@nixpkgs.nixlore.dev>
References: <554597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554597/commits/53c63a8d13fb79708b78e5fbfce23a84688be318
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/pyinstaller/default.nix        | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pyinstaller/default.nix b/pkgs/development/python-modules/pyinstaller/default.nix
index 1de4e744dba6..71148df8d3c1 100644
--- a/pkgs/development/python-modules/pyinstaller/default.nix
+++ b/pkgs/development/python-modules/pyinstaller/default.nix
@@ -19,17 +19,16 @@
   # tests
   binutils,
   glibc,
-  pyinstaller,
-  testers,
+  versionCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyinstaller";
   version = "6.22.2";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-ibZaOtB9ndWDIlPje8RfMYctENf51cn9D91giKg4Kd0=";
   };
 
@@ -56,14 +55,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "PyInstaller" ];
 
-  passthru.tests.version = testers.testVersion {
-    package = pyinstaller;
-  };
+  nativeCheckInputs = [ versionCheckHook ];
 
   meta = {
     description = "Tool to bundle a python application with dependencies into a single package";
     homepage = "https://pyinstaller.org/";
-    changelog = "https://pyinstaller.org/en/v${version}/CHANGES.html";
+    changelog = "https://pyinstaller.org/en/v${finalAttrs.version}/CHANGES.html";
     downloadPage = "https://pypi.org/project/pyinstaller/";
     license = with lib.licenses; [
       mit
@@ -73,4 +70,4 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [ h7x4 ];
     mainProgram = "pyinstaller";
   };
-}
+})
