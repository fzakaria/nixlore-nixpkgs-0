From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyqtchart: drop libsForQt5.callPackage
Date: Tue, 01 Sep 2026 23:26:06 +0000
Message-ID: <558937.patch.f74cb6e7ac44@nixpkgs.nixlore.dev>
In-Reply-To: <558937@nixpkgs.nixlore.dev>
References: <558937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558937/commits/f74cb6e7ac44a43b4126f8969415500662d30e52
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqtchart/default.nix |  6 +++---
 pkgs/top-level/python-packages.nix                    | 11 +----------
 2 files changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/pyqtchart/default.nix b/pkgs/development/python-modules/pyqtchart/default.nix
index f8285036647c..496dfc14bcaf 100644
--- a/pkgs/development/python-modules/pyqtchart/default.nix
+++ b/pkgs/development/python-modules/pyqtchart/default.nix
@@ -5,7 +5,7 @@
   pyqt5,
   pyqt-builder,
   python,
-  qtcharts,
+  qt5,
   setuptools,
   sip,
 }:
@@ -46,12 +46,12 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     sip
-    qtcharts
+    qt5.qtcharts
     setuptools
     pyqt-builder
   ];
 
-  buildInputs = [ qtcharts ];
+  buildInputs = [ qt5.qtcharts ];
 
   propagatedBuildInputs = [ pyqt5 ];
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c9d621eeb05..fa38fc9d3a6d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15841,16 +15841,7 @@ self: super: with self; {
     inherit (pkgs) mesa;
   };
 
-  pyqtchart = pkgs.libsForQt5.callPackage ../development/python-modules/pyqtchart {
-    inherit (self)
-      buildPythonPackage
-      pyqt5
-      pyqt-builder
-      python
-      setuptools
-      sip
-      ;
-  };
+  pyqtchart = callPackage ../development/python-modules/pyqtchart { };
 
   pyqtdarktheme = callPackage ../development/python-modules/pyqtdarktheme { };
 
