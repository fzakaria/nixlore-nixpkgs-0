From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] lomiri: use kdePackages instead of qt6Packages
Date: Thu, 04 Jun 2026 22:19:41 +0000
Message-ID: <528151.patch.8f9eef5be5d9@nixpkgs.nixlore.dev>
In-Reply-To: <528151@nixpkgs.nixlore.dev>
References: <528151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528151/commits/8f9eef5be5d9cb5a49584a2bd960b9df476386cb
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index 3583b3f622c6..72df5830284c 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -5,11 +5,11 @@
   ayatana-indicator-datetime,
   useQt6 ? false,
   libsForQt5,
-  qt6Packages,
+  kdePackages,
 }:
 
 let
-  qtPackages = if useQt6 then qt6Packages else libsForQt5;
+  qtPackages = if useQt6 then kdePackages else libsForQt5;
   packages =
     self:
     let
@@ -61,9 +61,9 @@ let
       #### Core Apps
       # Yoinked from the real lomiri package, referenced by other packages
       lomiri.passthru.shellPlugindirSuffix =
-        assert lib.asserts.assertMsg (lib.strings.hasPrefix "lib/" qt6Packages.qtbase.qtQmlPrefix)
-          "Assumption that qtbase.qtQmlPrefix (${qt6Packages.qtbase.qtQmlPrefix}) starts with 'lib/' no longer holds, lomiri & its dependencies needs to be adjusted!";
-        lib.strings.removePrefix "lib/" qt6Packages.qtbase.qtQmlPrefix;
+        assert lib.asserts.assertMsg (lib.strings.hasPrefix "lib/" kdePackages.qtbase.qtQmlPrefix)
+          "Assumption that qtbase.qtQmlPrefix (${kdePackages.qtbase.qtQmlPrefix}) starts with 'lib/' no longer holds, lomiri & its dependencies needs to be adjusted!";
+        lib.strings.removePrefix "lib/" kdePackages.qtbase.qtQmlPrefix;
 
       morph-browser = callPackage ./applications/morph-browser {
         # get_target_property() called with non-existent target "Qt6::qdoc".
