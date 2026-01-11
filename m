From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pyqtchart: remove superfluous disabled
Date: Sun, 11 Jan 2026 17:15:25 +0000
Message-ID: <479096.patch.f787c25df942@nixpkgs.nixlore.dev>
In-Reply-To: <479096@nixpkgs.nixlore.dev>
References: <479096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479096/commits/f787c25df942f9d4d0273a9c49fe444e9a855d57
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqtchart/default.nix | 3 ---
 pkgs/top-level/python-packages.nix                    | 1 -
 2 files changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyqtchart/default.nix b/pkgs/development/python-modules/pyqtchart/default.nix
index 57890f079cea..85641641f641 100644
--- a/pkgs/development/python-modules/pyqtchart/default.nix
+++ b/pkgs/development/python-modules/pyqtchart/default.nix
@@ -5,7 +5,6 @@
   pyqt5,
   pyqt-builder,
   python,
-  pythonOlder,
   qtcharts,
   setuptools,
   sip,
@@ -16,8 +15,6 @@ buildPythonPackage rec {
   version = "5.15.7";
   format = "pyproject";
 
-  disabled = pythonOlder "3.7";
-
   src = fetchPypi {
     pname = "PyQtChart";
     inherit version;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0ae730b7f5fe..09996cd2de4d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14341,7 +14341,6 @@ self: super: with self; {
       pyqt5
       pyqt-builder
       python
-      pythonOlder
       setuptools
       sip
       ;
