From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] python3Packages.pyqodeng-angr
Date: Tue, 21 Apr 2026 21:16:35 +0000
Message-ID: <512198.patch.835acbd3451b@nixpkgs.nixlore.dev>
In-Reply-To: <512198@nixpkgs.nixlore.dev>
References: <512198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512198/commits/835acbd3451b88f10cb9ded8fadd9d2cf60e0efb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqodeng-angr/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyqodeng-angr/default.nix b/pkgs/development/python-modules/pyqodeng-angr/default.nix
index 9c32a3014afe..995669c8d33c 100644
--- a/pkgs/development/python-modules/pyqodeng-angr/default.nix
+++ b/pkgs/development/python-modules/pyqodeng-angr/default.nix
@@ -25,9 +25,13 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace-quiet 'PySide6-Essentials' 'PySide6'
+      --replace-quiet 'PySide6-Essentials' 'PySide6' \
+      --replace-fail "'pyqode.qt', " ""
   '';
 
+  # pyqode-qt is replaced by qtpy in angr's fork
+  pythonRemoveDeps = [ "pyqode-qt" ];
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -46,7 +50,7 @@ buildPythonPackage rec {
     pyside6
   ];
 
-  pythonImportsCheck = [ "pyqodeng" ];
+  pythonImportsCheck = [ "pyqode.core" ];
 
   meta = {
     description = "Angr's fork of pyQode.core, used as part of angr management";
