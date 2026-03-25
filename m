From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaup: unstable-2019-10-16 -> 0-unstable-2026-03-25
Date: Wed, 25 Mar 2026 16:50:18 +0000
Message-ID: <503432.patch.583b8e446c0a@nixpkgs.nixlore.dev>
In-Reply-To: <503432@nixpkgs.nixlore.dev>
References: <503432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503432/commits/583b8e446c0abd82983c268a4ab4e0de6a41775f
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaup/package.nix | 41 ++++++++++++++++++++++----------
 1 file changed, 28 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ya/yaup/package.nix b/pkgs/by-name/ya/yaup/package.nix
index 4657ce380840..cdf2ccd66a44 100644
--- a/pkgs/by-name/ya/yaup/package.nix
+++ b/pkgs/by-name/ya/yaup/package.nix
@@ -2,34 +2,26 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   intltool,
   pkg-config,
   wrapGAppsHook3,
   gtk3,
   miniupnpc,
+  makeDesktopItem,
+  copyDesktopItems,
 }:
 
 stdenv.mkDerivation {
   pname = "yaup";
-  version = "unstable-2019-10-16";
+  version = "0-unstable-2026-03-25";
 
   src = fetchFromGitHub {
     owner = "Holarse-Linuxgaming";
     repo = "yaup";
-    rev = "7ee3fdbd8c1ecf0a0e6469c47560e26082808250";
-    hash = "sha256-RWnNjpgXRYncz9ID8zirENffy1UsfHD1H6Mmd8DKN4k=";
+    rev = "7135987a17208dab1b980ba5de55114abe217b63";
+    hash = "sha256-1P95cbGy8H+iXs/i7B4eTDzOPXJUJVBTOECsUZX9wG4=";
   };
 
-  patches = [
-    # Fix build with miniupnpc 2.2.8
-    # https://github.com/Holarse-Linuxgaming/yaup/pull/6
-    (fetchpatch2 {
-      url = "https://github.com/Holarse-Linuxgaming/yaup/commit/c92134e305932785a60bd72131388f507b4d1853.patch?full_index=1";
-      hash = "sha256-Exqkfp9VYIf9JpAc10cO8NuEAWvI5Houi7CLXV5zBDY=";
-    })
-  ];
-
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     # Replace GNU ld's --export-dynamic with macOS linker equivalent
     substituteInPlace src/Makefile.in \
@@ -37,6 +29,7 @@ stdenv.mkDerivation {
   '';
 
   nativeBuildInputs = [
+    copyDesktopItems
     intltool
     pkg-config
     wrapGAppsHook3
@@ -47,6 +40,28 @@ stdenv.mkDerivation {
     miniupnpc
   ];
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "yaup";
+      desktopName = "Yaup";
+      genericName = "UPnP Portmapper";
+      comment = "Yet Another UPnP Portmapper";
+      icon = "yaup";
+      exec = "yaup";
+      categories = [
+        "Network"
+        "Utility"
+      ];
+      keywords = [
+        "Port forwarding"
+      ];
+    })
+  ];
+
+  postInstall = ''
+    install -Dm644 src/yaup-dark.png $out/share/icons/hicolor/512x512/apps/yaup.png
+  '';
+
   meta = {
     homepage = "https://github.com/Holarse-Linuxgaming/yaup";
     description = "Yet Another UPnP Portmapper";
