From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pyqtdatavisualization: remove superfluous disabled
Date: Sun, 11 Jan 2026 17:15:27 +0000
Message-ID: <479096.patch.1703fda906d8@nixpkgs.nixlore.dev>
In-Reply-To: <479096@nixpkgs.nixlore.dev>
References: <479096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479096/commits/1703fda906d84f507926ce1601e6a84f3ada7b5e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyqtdatavisualization/default.nix           | 3 ---
 pkgs/top-level/python-packages.nix                             | 1 -
 2 files changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyqtdatavisualization/default.nix b/pkgs/development/python-modules/pyqtdatavisualization/default.nix
index 7e3d80623290..ee71708cec33 100644
--- a/pkgs/development/python-modules/pyqtdatavisualization/default.nix
+++ b/pkgs/development/python-modules/pyqtdatavisualization/default.nix
@@ -5,7 +5,6 @@
   pyqt5,
   pyqt-builder,
   python,
-  pythonOlder,
   qtdatavis3d,
   setuptools,
   sip,
@@ -16,8 +15,6 @@ buildPythonPackage rec {
   version = "5.15.6";
   format = "pyproject";
 
-  disabled = pythonOlder "3.7";
-
   src = fetchPypi {
     pname = "PyQtDataVisualization";
     inherit version;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e1ebfb2d5e92..6d20b0ca075e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14355,7 +14355,6 @@ self: super: with self; {
           pyqt5
           pyqt-builder
           python
-          pythonOlder
           setuptools
           sip
           ;
