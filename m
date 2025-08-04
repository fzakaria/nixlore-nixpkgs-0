From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] solarus-launcher: un-vendor qlementine within nixpkgs; refactor
Date: Mon, 04 Aug 2025 20:31:25 +0000
Message-ID: <431017.patch.aa70f7ce1486@nixpkgs.nixlore.dev>
In-Reply-To: <431017@nixpkgs.nixlore.dev>
References: <431017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431017/commits/aa70f7ce1486889364d9d15e430e49a30fd0c402
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solarus-launcher/package.nix | 47 +++++---------------
 1 file changed, 11 insertions(+), 36 deletions(-)

diff --git a/pkgs/by-name/so/solarus-launcher/package.nix b/pkgs/by-name/so/solarus-launcher/package.nix
index ce8cd109a307..0e5d799a5cbf 100644
--- a/pkgs/by-name/so/solarus-launcher/package.nix
+++ b/pkgs/by-name/so/solarus-launcher/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  fetchFromGitHub,
   replaceVars,
   cmake,
   ninja,
@@ -16,38 +15,12 @@
   libvorbis,
   solarus,
   glm,
-  qt6Packages,
-  kdePackages,
+  qt6,
+  qlementine,
+  qlementine-icons,
+  qtappinstancemanager,
 }:
 
-let
-  qlementine-icons-src = fetchFromGitHub {
-    owner = "oclero";
-    repo = "qlementine-icons";
-    tag = "v1.8.0";
-    hash = "sha256-FPndzMEOQvYNYUbT2V6iDlwoYqOww38GW/T3zUID3g0=";
-  };
-
-  qlementine-src = fetchFromGitHub {
-    owner = "oclero";
-    repo = "qlementine";
-    tag = "v1.2.1";
-    hash = "sha256-CPQMmTXyUW+CyLjHYx+IdXY4I2mVPudOmAksjd+izPA=";
-  };
-
-  qtappinstancemanager-src = fetchFromGitHub {
-    owner = "oclero";
-    repo = "qtappinstancemanager";
-    tag = "v1.3.0";
-    hash = "sha256-/zvNR/RHNV19ZI8d+58sotWxY16q2a7wWIBuKO52H5M=";
-  };
-
-  inherit (qt6Packages)
-    qtbase
-    qttools
-    wrapQtAppsHook
-    ;
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "solarus-launcher";
   version = "2.0.0";
@@ -61,7 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     (replaceVars ./github-fetches.patch {
-      inherit qlementine-src qlementine-icons-src qtappinstancemanager-src;
+      qlementine-src = qlementine.src;
+      qlementine-icons-src = qlementine-icons.src;
+      qtappinstancemanager-src = qtappinstancemanager.src;
     })
   ];
 
@@ -69,8 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     ninja
-    qttools
-    wrapQtAppsHook
+    qt6.qttools
+    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
@@ -83,8 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
     libmodplug
     libvorbis
     solarus
-    qtbase
-    kdePackages.qtsvg
+    qt6.qtbase
+    qt6.qtsvg
     glm
   ];
 
