From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pyqt3d: remove superfluous disabled
Date: Sun, 11 Jan 2026 17:15:26 +0000
Message-ID: <479096.patch.ada5dc2a479b@nixpkgs.nixlore.dev>
In-Reply-To: <479096@nixpkgs.nixlore.dev>
References: <479096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479096/commits/ada5dc2a479bea018cf4adaf10e514c01c44d644
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqt3d/default.nix | 3 ---
 pkgs/top-level/python-packages.nix                 | 1 -
 2 files changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyqt3d/default.nix b/pkgs/development/python-modules/pyqt3d/default.nix
index c87af815d288..07f1b2cdf29c 100644
--- a/pkgs/development/python-modules/pyqt3d/default.nix
+++ b/pkgs/development/python-modules/pyqt3d/default.nix
@@ -5,7 +5,6 @@
   pyqt5,
   pyqt-builder,
   python,
-  pythonOlder,
   qt3d,
   setuptools,
   sip,
@@ -16,8 +15,6 @@ buildPythonPackage rec {
   version = "5.15.7";
   format = "pyproject";
 
-  disabled = pythonOlder "3.7";
-
   src = fetchPypi {
     pname = "PyQt3D";
     inherit version;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 09996cd2de4d..e1ebfb2d5e92 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14298,7 +14298,6 @@ self: super: with self; {
       pyqt5
       pyqt-builder
       python
-      pythonOlder
       setuptools
       sip
       ;
