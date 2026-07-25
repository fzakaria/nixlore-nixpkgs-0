From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencv4: drop gtk2 support for highgui
Date: Sat, 25 Jul 2026 01:32:22 +0000
Message-ID: <545459.patch.e589763ae036@nixpkgs.nixlore.dev>
In-Reply-To: <545459@nixpkgs.nixlore.dev>
References: <545459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545459/commits/e589763ae036ec2495f41a7a86ef0df6ea882530
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apriltag/package.nix        | 1 -
 pkgs/development/libraries/opencv/4.x.nix   | 6 ------
 pkgs/development/libraries/opencv/tests.nix | 3 +--
 pkgs/development/r-modules/default.nix      | 2 +-
 pkgs/top-level/python-packages.nix          | 1 -
 5 files changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ap/apriltag/package.nix b/pkgs/by-name/ap/apriltag/package.nix
index 6438f8e3bac8..b8f302fe1d56 100644
--- a/pkgs/by-name/ap/apriltag/package.nix
+++ b/pkgs/by-name/ap/apriltag/package.nix
@@ -9,7 +9,6 @@
 
 let
   opencv4WithGtk = python3Packages.opencv4.override {
-    enableGtk2 = true; # For GTK2 support
     enableGtk3 = true; # For GTK3 support
   };
 in
diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 85163117298f..1c4a1b08f1fd 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -54,8 +54,6 @@
   enableIpp ? false,
   enablePython ? false,
   pythonPackages,
-  enableGtk2 ? false,
-  gtk2,
   enableGtk3 ? false,
   gtk3,
   enableVtk ? false,
@@ -360,9 +358,6 @@ effectiveStdenv.mkDerivation {
   ++ optionals (effectiveStdenv.buildPlatform == effectiveStdenv.hostPlatform) [
     hdf5
   ]
-  ++ optionals enableGtk2 [
-    gtk2
-  ]
   ++ optionals enableGtk3 [
     gtk3
   ]
@@ -649,7 +644,6 @@ effectiveStdenv.mkDerivation {
       opencv4-tests = callPackage ./tests.nix {
         inherit
           enableGStreamer
-          enableGtk2
           enableGtk3
           runAccuracyTests
           runPerformanceTests
diff --git a/pkgs/development/libraries/opencv/tests.nix b/pkgs/development/libraries/opencv/tests.nix
index 09e2d08f97c5..fe9f73c42e83 100644
--- a/pkgs/development/libraries/opencv/tests.nix
+++ b/pkgs/development/libraries/opencv/tests.nix
@@ -1,6 +1,5 @@
 {
   enableGStreamer,
-  enableGtk2,
   enableGtk3,
   gst_all_1,
   lib,
@@ -76,7 +75,7 @@ runCommand "opencv4-tests"
       #"dnn" #- some caffe tests failed, probably because github workflow also downloads additional models
     ]
     ++ optionals (!isAarch64 && enableGStreamer) [ "gapi" ]
-    ++ optionals (enableGtk2 || enableGtk3) [ "highgui" ];
+    ++ optionals enableGtk3 [ "highgui" ];
 
     inherit runPerformanceTests;
 
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 78cfcb1a8470..182fb61463b8 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -3140,7 +3140,7 @@ let
     opencv =
       let
         opencvGtk = pkgs.opencv.override (old: {
-          enableGtk2 = true;
+          enableGtk3 = true;
         });
       in
       old.opencv.overrideAttrs (attrs: {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ca4b995a58d2..141bd30f880c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12235,7 +12235,6 @@ self: super: with self; {
       enableLto = !stdenv.hostPlatform.isLinux; # https://github.com/NixOS/nixpkgs/issues/343123
       enableUnfree = false; # prevents cache
       enableIpp = true;
-      enableGtk2 = true;
       enableGtk3 = true;
       enableVtk = true;
       enableFfmpeg = true;
