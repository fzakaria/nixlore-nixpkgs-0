From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] qt6Packages.qtstyleplugin-kvantum: don't define with kdePackages.callPackage
Date: Thu, 04 Jun 2026 22:19:44 +0000
Message-ID: <528151.patch.d7a233807bef@nixpkgs.nixlore.dev>
In-Reply-To: <528151@nixpkgs.nixlore.dev>
References: <528151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528151/commits/d7a233807befa68e27cea6a72ef09140e07385c4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qtstyleplugin-kvantum/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix                              | 1 -
 pkgs/top-level/qt6-packages.nix                              | 3 +--
 3 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix b/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix
index 31a4e6ba0af0..ca0b7f9813b5 100644
--- a/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix
+++ b/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix
@@ -8,7 +8,7 @@
   qtbase,
   qtsvg,
   qtx11extras ? null, # Qt 5 only
-  kwindowsystem ? null, # Qt 6 only
+  kdePackages, # Qt 6 only
   qtwayland,
   libx11,
   libxext,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals isQt5 [ qtx11extras ]
   ++ lib.optionals (!isQt5) [
-    kwindowsystem
+    kdePackages.kwindowsystem
     qtwayland
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 91340d1eaaca..df58aaa0c50d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6266,7 +6266,6 @@ with pkgs;
         makeScopeWithSplicing'
         generateSplicesForMkScope
         pkgsHostTarget
-        kdePackages
         ;
     }
   );
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 3a1aa91f6ad3..680d5c26e3d7 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -11,7 +11,6 @@
   makeScopeWithSplicing',
   generateSplicesForMkScope,
   pkgsHostTarget,
-  kdePackages,
 }:
 
 let
@@ -111,7 +110,7 @@ makeScopeWithSplicing' {
 
       qtpbfimageplugin = callPackage ../development/libraries/qtpbfimageplugin { };
 
-      qtstyleplugin-kvantum = kdePackages.callPackage ../development/libraries/qtstyleplugin-kvantum { };
+      qtstyleplugin-kvantum = callPackage ../development/libraries/qtstyleplugin-kvantum { };
 
       qtutilities = callPackage ../development/libraries/qtutilities { };
 
