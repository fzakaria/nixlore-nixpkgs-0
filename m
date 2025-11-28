From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pyspead: modernize
Date: Fri, 28 Nov 2025 22:02:01 +0000
Message-ID: <466075.patch.ef0107e328d4@nixpkgs.nixlore.dev>
In-Reply-To: <466075@nixpkgs.nixlore.dev>
References: <466075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466075/commits/ef0107e328d4940a1930eec58522f235fd4c59bc
X-GitHub-Login: Merikei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyspread/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/py/pyspread/package.nix b/pkgs/by-name/py/pyspread/package.nix
index 72f41255827f..2a44490d8706 100644
--- a/pkgs/by-name/py/pyspread/package.nix
+++ b/pkgs/by-name/py/pyspread/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchPypi,
   copyDesktopItems,
   libsForQt5,
@@ -13,16 +13,18 @@ let
     wrapQtAppsHook
     ;
 in
-python3.pkgs.buildPythonApplication (finalAttrs: {
-  format = "setuptools";
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pyspread";
   version = "2.4";
+
   src = fetchPypi {
     pname = "pyspread";
     inherit (finalAttrs) version;
     hash = "sha256-MZlR2Rap5oMRfCmswg9W//FYFkSEki7eyMNhLoGZgJM=";
   };
 
+  pyproject = true;
+
   nativeBuildInputs = [
     copyDesktopItems
     wrapQtAppsHook
@@ -32,20 +34,18 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     qtsvg
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3Packages; [
     python-dateutil
     markdown2
     matplotlib
     numpy
     pyenchant
     pyqt5
-    setuptools
   ];
 
   strictDeps = true;
 
-  doCheck = false; # it fails miserably with a core dump
-
+  doCheck = true;
   pythonImportsCheck = [ "pyspread" ];
 
   desktopItems = [
@@ -55,7 +55,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       icon = "pyspread";
       desktopName = "Pyspread";
       genericName = "Spreadsheet";
-      comment = "A Python-oriented spreadsheet application";
+      comment = "Python-oriented spreadsheet application";
       categories = [
         "Office"
         "Development"
@@ -84,5 +84,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     license = with lib.licenses; [ gpl3Plus ];
     mainProgram = "pyspread";
     maintainers = with lib.maintainers; [ Merikei ];
+    platforms = lib.platforms.linux;
   };
 })
