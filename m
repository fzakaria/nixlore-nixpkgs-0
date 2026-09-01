From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pyqtdatavisualization: drop libsForQt5.callPackage
Date: Tue, 01 Sep 2026 23:26:07 +0000
Message-ID: <558937.patch.c0e8576f533f@nixpkgs.nixlore.dev>
In-Reply-To: <558937@nixpkgs.nixlore.dev>
References: <558937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558937/commits/c0e8576f533fa6c2423b627a57019aa821d10467
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyqtdatavisualization/default.nix               |  6 +++---
 pkgs/top-level/python-packages.nix                  | 13 +------------
 2 files changed, 4 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/pyqtdatavisualization/default.nix b/pkgs/development/python-modules/pyqtdatavisualization/default.nix
index 3756cec91b9e..ea54fd43917a 100644
--- a/pkgs/development/python-modules/pyqtdatavisualization/default.nix
+++ b/pkgs/development/python-modules/pyqtdatavisualization/default.nix
@@ -5,7 +5,7 @@
   pyqt5,
   pyqt-builder,
   python,
-  qtdatavis3d,
+  qt5,
   setuptools,
   sip,
 }:
@@ -46,12 +46,12 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     sip
-    qtdatavis3d
+    qt5.qtdatavis3d
     setuptools
     pyqt-builder
   ];
 
-  buildInputs = [ qtdatavis3d ];
+  buildInputs = [ qt5.qtdatavis3d ];
 
   propagatedBuildInputs = [ pyqt5 ];
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fa38fc9d3a6d..d704bbae8420 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15845,18 +15845,7 @@ self: super: with self; {
 
   pyqtdarktheme = callPackage ../development/python-modules/pyqtdarktheme { };
 
-  pyqtdatavisualization =
-    pkgs.libsForQt5.callPackage ../development/python-modules/pyqtdatavisualization
-      {
-        inherit (self)
-          buildPythonPackage
-          pyqt5
-          pyqt-builder
-          python
-          setuptools
-          sip
-          ;
-      };
+  pyqtdatavisualization = callPackage ../development/python-modules/pyqtdatavisualization { };
 
   pyqtgraph = callPackage ../development/python-modules/pyqtgraph { };
 
