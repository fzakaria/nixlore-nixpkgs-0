From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] filen-desktop: don't reference pkgs directly
Date: Fri, 27 Feb 2026 08:14:26 +0000
Message-ID: <494629.patch.e0d607aee6b5@nixpkgs.nixlore.dev>
In-Reply-To: <494629@nixpkgs.nixlore.dev>
References: <494629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494629/commits/e0d607aee6b5df3e6829142a73717275177b70d1
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filen-desktop/package.nix | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/fi/filen-desktop/package.nix b/pkgs/by-name/fi/filen-desktop/package.nix
index 3344aca439d2..abd50c5d20ea 100644
--- a/pkgs/by-name/fi/filen-desktop/package.nix
+++ b/pkgs/by-name/fi/filen-desktop/package.nix
@@ -1,11 +1,16 @@
 {
   lib,
-  pkgs,
   stdenv,
   buildNpmPackage,
   fetchFromGitHub,
   makeDesktopItem,
   desktopToDarwinBundle,
+  pkg-config,
+  electron,
+  makeWrapper,
+  pixman,
+  cairo,
+  pango,
 }:
 let
   packageName = "filen-desktop";
@@ -54,18 +59,18 @@ buildNpmPackage {
   };
 
   nativeBuildInputs = [
-    pkgs.pkg-config
-    pkgs.electron
-    pkgs.makeWrapper
+    pkg-config
+    electron
+    makeWrapper
   ]
   ++ lib.optionals stdenv.isDarwin [
     desktopToDarwinBundle
   ];
 
   buildInputs = [
-    pkgs.pixman
-    pkgs.cairo
-    pkgs.pango
+    pixman
+    cairo
+    pango
   ];
 
   # Override package-lock.json electron version to use what's given by nixpkgs
@@ -83,10 +88,10 @@ buildNpmPackage {
   # Create binary wrapper and desktopItem
   # desktopItem auto-creates the .app bundle for Darwin
   postInstall = ''
-    makeWrapper ${pkgs.electron}/bin/electron $out/bin/${packageName} \
+    makeWrapper ${electron}/bin/electron $out/bin/${packageName} \
       --set-default ELECTRON_IS_DEV 0 \
       --add-flags $out/lib/node_modules/@filen/desktop/dist/index.js \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ pkgs.stdenv.cc.cc.lib ]}"
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ stdenv.cc.cc.lib ]}"
 
     mkdir -p $out/share/applications
     cp ${desktopItem}/share/applications/* $out/share/applications/
