From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] angr-management: 9.2.154 -> 9.2.212
Date: Tue, 21 Apr 2026 21:16:32 +0000
Message-ID: <512198.patch.833fb40a82d7@nixpkgs.nixlore.dev>
In-Reply-To: <512198@nixpkgs.nixlore.dev>
References: <512198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512198/commits/833fb40a82d782145e9058c9fbf5c2087245141e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/angr/angr-management/compare/v9.2.154...v9.2.212

Changelog: https://github.com/angr/angr-management/releases/tag/v9.2.212
---
 pkgs/by-name/an/angr-management/package.nix | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/an/angr-management/package.nix b/pkgs/by-name/an/angr-management/package.nix
index 28037d583dfd..3f53e62c351b 100644
--- a/pkgs/by-name/an/angr-management/package.nix
+++ b/pkgs/by-name/an/angr-management/package.nix
@@ -1,20 +1,20 @@
 {
   lib,
   fetchFromGitHub,
-  python312,
+  python312Packages,
   libxcb-cursor,
 }:
 
-python312.pkgs.buildPythonApplication (finalAttrs: {
+python312Packages.buildPythonApplication (finalAttrs: {
   pname = "angr-management";
-  version = "9.2.154";
+  version = "9.2.212";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "angr";
     repo = "angr-management";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZaQRXCt6u5FGApiXTToJdIXBnBLv3emo13YG5ip0lJA=";
+    hash = "sha256-u+VVvWDipjDyOyWMznZrm0lvf+2eB4rWGpABE+YwZP0=";
   };
 
   pythonRelaxDeps = [
@@ -23,12 +23,21 @@ python312.pkgs.buildPythonApplication (finalAttrs: {
     "qtawesome"
   ];
 
+  # pyside6-essentials is a virtual subset of pyside6 (satisfied by pyside6)
+  # pyqodeng is the upstream name but the package installs as pyqode.core
+  # qtconsole is vendorized inside angr-management
+  pythonRemoveDeps = [
+    "PySide6-Essentials"
+    "pyqodeng"
+    "qtconsole"
+  ];
+
   buildInputs = [ libxcb-cursor ];
 
-  build-system = with python312.pkgs; [ setuptools ];
+  build-system = with python312Packages; [ setuptools ];
 
   dependencies =
-    with python312.pkgs;
+    with python312Packages;
     (
       [
         # requirements from setup.cfg
