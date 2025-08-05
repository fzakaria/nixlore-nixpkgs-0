From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] zombietrackergps: use callPackage
Date: Tue, 05 Aug 2025 04:20:00 +0000
Message-ID: <431086.patch.a836782af79d@nixpkgs.nixlore.dev>
In-Reply-To: <431086@nixpkgs.nixlore.dev>
References: <431086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431086/commits/a836782af79d98f6c4f46770d5127ac88b871ad2
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/zombietrackergps/default.nix | 14 +++++---------
 pkgs/top-level/all-packages.nix                    |  2 +-
 2 files changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/gis/zombietrackergps/default.nix b/pkgs/applications/gis/zombietrackergps/default.nix
index 3cc6bf69e45c..801095b6e7b1 100644
--- a/pkgs/applications/gis/zombietrackergps/default.nix
+++ b/pkgs/applications/gis/zombietrackergps/default.nix
@@ -1,14 +1,12 @@
 {
-  mkDerivation,
   lib,
+  stdenv,
   fetchFromGitLab,
   gitUpdater,
-  wrapQtAppsHook,
   cmake,
-  marble,
   libsForQt5,
 }:
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "zombietrackergps";
   version = "1.15";
 
@@ -21,20 +19,18 @@ mkDerivation rec {
     hash = "sha256-z/LFNRFdQQFxEWyAjcuGezRbTsv8z6Q6fK8NLjP4HNM=";
   };
 
-  buildInputs = [
+  buildInputs = with libsForQt5; [
     marble.dev
-  ]
-  ++ (with libsForQt5; [
     qtbase
     qtcharts
     qtsvg
     qtwebengine
     ldutils
-  ]);
+  ];
 
   nativeBuildInputs = [
     cmake
-    wrapQtAppsHook
+    libsForQt5.wrapQtAppsHook
   ];
 
   preConfigure = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a2b319170a0..4a80b413358e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11580,7 +11580,7 @@ with pkgs;
     wxGTK = wxGTK32;
   };
 
-  zombietrackergps = libsForQt5.callPackage ../applications/gis/zombietrackergps { };
+  zombietrackergps = callPackage ../applications/gis/zombietrackergps { };
 
   ### APPLICATIONS
 
