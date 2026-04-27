From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] idescriptor: 0.2.0 -> 0.5.0
Date: Mon, 27 Apr 2026 11:06:40 +0000
Message-ID: <513978.patch.f07455ebb688@nixpkgs.nixlore.dev>
In-Reply-To: <513978@nixpkgs.nixlore.dev>
References: <513978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513978/commits/f07455ebb688e7c02c9085c396918aea353ec8f3
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/idescriptor/package.nix | 35 +++++++++++++++++++++++--
 1 file changed, 33 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/id/idescriptor/package.nix b/pkgs/by-name/id/idescriptor/package.nix
index 279482cdaf16..6c337e1e735c 100644
--- a/pkgs/by-name/id/idescriptor/package.nix
+++ b/pkgs/by-name/id/idescriptor/package.nix
@@ -2,11 +2,14 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   buildGoModule,
   nix-update-script,
   copyDesktopItems,
   makeDesktopItem,
+  cargo,
   cmake,
+  corrosion,
   pkg-config,
   avahi-compat,
   ffmpeg,
@@ -25,19 +28,35 @@
   pugixml,
   qt6,
   lxqt,
+  rustPlatform,
+  rustc,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "idescriptor";
-  version = "0.3.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "iDescriptor";
     repo = "iDescriptor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tBTAJqXDqWAqrxQlEEi2kDcVqrB6WrBquxvKV2dkpQ4=";
+    hash = "sha256-AN3CVR9WWa9cG6C6q+hiDyTomT+RebHC1ghr6XyEtAo=";
     fetchSubmodules = true;
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/iDescriptor/iDescriptor/commit/fc73e3146dc4884cf9bc1f7879574ac832cc21e6.patch";
+      hash = "sha256-WqEpSY/fhbsMv0bgU2Ak5japUdohaN7zsNG1BbxJnKs=";
+    })
+  ];
+
+  cargoRoot = "src/rust";
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) src cargoRoot;
+    hash = "sha256-PJhMb+lMiu8ubOYVX8YVkQzeQMbBO+i6NQhvuyrCujk=";
+  };
+
   ipatool-go-modules =
     (buildGoModule {
       pname = "ipatool-go";
@@ -50,15 +69,19 @@ stdenv.mkDerivation (finalAttrs: {
     }).goModules;
 
   nativeBuildInputs = [
+    cargo
     cmake
     copyDesktopItems
     pkg-config
     go
     qt6.wrapQtAppsHook
+    rustPlatform.cargoSetupHook
+    rustc
   ];
 
   buildInputs = [
     avahi-compat
+    corrosion
     ffmpeg
     libheif
     libimobiledevice
@@ -83,9 +106,17 @@ stdenv.mkDerivation (finalAttrs: {
     lxqt.qtermwidget
   ];
 
+  cxx-qt-cmake = fetchFromGitHub {
+    owner = "kdab";
+    repo = "cxx-qt-cmake";
+    tag = "0.8.1";
+    hash = "sha256-kXSIU71iHn+SSGikGoNeMbBpSrDJ6hwhnHslmskm8nY=";
+  };
+
   cmakeFlags = [
     "-DPACKAGE_MANAGER_MANAGED=ON"
     "-DPACKAGE_MANAGER_HINT=nixpkgs"
+    "-DFETCHCONTENT_SOURCE_DIR_CXXQT=${finalAttrs.cxx-qt-cmake}"
   ];
 
   preConfigure = ''
