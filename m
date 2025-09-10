From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gpxsee-qt5: drop
Date: Wed, 10 Sep 2025 01:52:57 +0000
Message-ID: <441640.patch.005fc1912eb2@nixpkgs.nixlore.dev>
In-Reply-To: <441640@nixpkgs.nixlore.dev>
References: <441640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441640/commits/005fc1912eb22f4b14a6a078b71136448c6ea200
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gpxsee/default.nix | 23 +++++------------------
 pkgs/top-level/aliases.nix                |  2 ++
 pkgs/top-level/all-packages.nix           |  6 +-----
 3 files changed, 8 insertions(+), 23 deletions(-)

diff --git a/pkgs/applications/misc/gpxsee/default.nix b/pkgs/applications/misc/gpxsee/default.nix
index 315ab5432e5d..2c01e96306de 100644
--- a/pkgs/applications/misc/gpxsee/default.nix
+++ b/pkgs/applications/misc/gpxsee/default.nix
@@ -6,17 +6,13 @@
   nix-update-script,
   qtbase,
   qttools,
-  qtlocation ? null, # qt5 only
-  qtpositioning ? null, # qt6 only
+  qtpositioning,
   qtserialport,
   qtsvg,
   wrapQtAppsHook,
   wrapGAppsHook3,
 }:
 
-let
-  isQt6 = lib.versions.major qtbase.version == "6";
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpxsee";
   version = "13.47";
@@ -29,20 +25,11 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   buildInputs = [
+    qtbase
+    qtpositioning
     qtserialport
-  ]
-  ++ (
-    if isQt6 then
-      [
-        qtbase
-        qtpositioning
-        qtsvg
-      ]
-    else
-      [
-        qtlocation
-      ]
-  );
+    qtsvg
+  ];
 
   nativeBuildInputs = [
     qmake
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 641ccf49c220..7a3192cd0831 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1113,6 +1113,8 @@ mapAliases {
   googler = throw "'googler' has been removed, as it no longer works and is abandoned upstream"; # Added 2025-04-01
   gpicview = throw "'gpicview' has been removed due to lack of maintenance upstream and depending on gtk2. Consider using 'loupe', 'gthumb' or 'image-roll' instead"; # Added 2024-09-15
   gprbuild-boot = gnatPackages.gprbuild-boot; # Added 2024-02-25;
+  gpxsee-qt5 = throw "gpxsee-qt5 was removed, use gpxsee instead"; # added 2025-09-09
+  gpxsee-qt6 = gpxsee; # added 2025-09-09
 
   gqview = throw "'gqview' has been removed due to lack of maintenance upstream and depending on gtk2. Consider using 'gthumb' instead";
   gr-framework = throw "gr-framework has been removed, as it was broken"; # Added 2025-08-25
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5c95e4fac78e..2ebeb2aa8991 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11764,11 +11764,7 @@ with pkgs;
     withDoc = true;
   };
 
-  gpxsee-qt5 = libsForQt5.callPackage ../applications/misc/gpxsee { };
-
-  gpxsee-qt6 = qt6Packages.callPackage ../applications/misc/gpxsee { };
-
-  gpxsee = gpxsee-qt5;
+  gpxsee = qt6Packages.callPackage ../applications/misc/gpxsee { };
 
   guvcview = libsForQt5.callPackage ../os-specific/linux/guvcview { };
 
