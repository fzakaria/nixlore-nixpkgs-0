From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pyqt3d: drop libsForQt5.callPackage
Date: Tue, 01 Sep 2026 23:26:05 +0000
Message-ID: <558937.patch.3a6eeaee14a6@nixpkgs.nixlore.dev>
In-Reply-To: <558937@nixpkgs.nixlore.dev>
References: <558937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558937/commits/3a6eeaee14a64e63f3eddc6d1e94376b84eab073
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqt3d/default.nix |  6 +++---
 pkgs/top-level/python-packages.nix                 | 11 +----------
 2 files changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/pyqt3d/default.nix b/pkgs/development/python-modules/pyqt3d/default.nix
index acc1e74c4af0..0d49d1e6d6b6 100644
--- a/pkgs/development/python-modules/pyqt3d/default.nix
+++ b/pkgs/development/python-modules/pyqt3d/default.nix
@@ -5,7 +5,7 @@
   pyqt5,
   pyqt-builder,
   python,
-  qt3d,
+  qt5,
   setuptools,
   sip,
 }:
@@ -46,12 +46,12 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     sip
-    qt3d
+    qt5.qt3d
     setuptools
     pyqt-builder
   ];
 
-  buildInputs = [ qt3d ];
+  buildInputs = [ qt5.qt3d ];
 
   propagatedBuildInputs = [ pyqt5 ];
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39e4bb0086f3..5c9d621eeb05 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15813,16 +15813,7 @@ self: super: with self; {
 
   pyqt-builder = callPackage ../development/python-modules/pyqt-builder { };
 
-  pyqt3d = pkgs.libsForQt5.callPackage ../development/python-modules/pyqt3d {
-    inherit (self)
-      buildPythonPackage
-      pyqt5
-      pyqt-builder
-      python
-      setuptools
-      sip
-      ;
-  };
+  pyqt3d = callPackage ../development/python-modules/pyqt3d { };
 
   pyqt5 = callPackage ../development/python-modules/pyqt/5.x.nix { inherit (pkgs) mesa; };
 
