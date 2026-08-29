From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qgnomeplatform{,-qt6}: use top-level callPackage
Date: Sat, 29 Aug 2026 19:57:31 +0000
Message-ID: <557804.patch.b8fddee63499@nixpkgs.nixlore.dev>
In-Reply-To: <557804@nixpkgs.nixlore.dev>
References: <557804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557804/commits/b8fddee6349992bb07ffb477820da8df835eac5b
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qgnomeplatform/default.nix | 11 +++++++++--
 pkgs/top-level/all-packages.nix                       |  4 ++--
 2 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/qgnomeplatform/default.nix b/pkgs/development/libraries/qgnomeplatform/default.nix
index 2c31ce2f996c..7ec5da8babc7 100644
--- a/pkgs/development/libraries/qgnomeplatform/default.nix
+++ b/pkgs/development/libraries/qgnomeplatform/default.nix
@@ -9,13 +9,20 @@
   adwaita-qt6,
   glib,
   gtk3,
-  qtbase,
-  qtwayland,
+  qt5,
+  qt6,
   replaceVars,
   gsettings-desktop-schemas,
   useQt6 ? false,
 }:
 
+let
+  qt = if useQt6 then qt6 else qt5;
+  inherit (qt)
+    qtbase
+    qtwayland
+    ;
+in
 stdenv.mkDerivation rec {
   pname = "qgnomeplatform";
   version = "0.8.4";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 22cfe067e556..526b1769e586 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6505,9 +6505,9 @@ with pkgs;
     useQt6 = true;
   };
 
-  qgnomeplatform = libsForQt5.callPackage ../development/libraries/qgnomeplatform { };
+  qgnomeplatform = callPackage ../development/libraries/qgnomeplatform { };
 
-  qgnomeplatform-qt6 = qt6Packages.callPackage ../development/libraries/qgnomeplatform {
+  qgnomeplatform-qt6 = qgnomeplatform.override {
     useQt6 = true;
   };
 
