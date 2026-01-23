From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/22] zotero: Fix empty dropdown menus, missing libpci warnings
Date: Fri, 23 Jan 2026 15:16:54 +0000
Message-ID: <483099.patch.c50276c24324@nixpkgs.nixlore.dev>
In-Reply-To: <483099@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099/commits/c50276c24324f4797e9c506bf577fb9cbd49595b
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alex Epelde <alex@epelde.net>
---
 pkgs/by-name/zo/zotero/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
index 38df69d24022..13a0904db3d4 100644
--- a/pkgs/by-name/zo/zotero/package.nix
+++ b/pkgs/by-name/zo/zotero/package.nix
@@ -14,6 +14,10 @@
   firefox-esr-140-unwrapped,
   makeDesktopItem,
   copyDesktopItems,
+  makeWrapper,
+  libGL,
+  pciutils,
+  wrapGAppsHook4,
   nix-update-script,
   xvfb-run,
   doCheck ? false,
@@ -171,6 +175,8 @@ buildNpmPackage (finalAttrs: {
     gawk
     rsync
     copyDesktopItems
+    makeWrapper
+    wrapGAppsHook4
   ];
 
   patches = [
@@ -296,6 +302,15 @@ buildNpmPackage (finalAttrs: {
     runHook postInstall
   '';
 
+  preFixup = lib.optionalString (!stdenv.targetPlatform.isDarwin) ''
+    gappsWrapperArgs+=(--suffix LD_LIBRARY_PATH : ${
+      lib.makeLibraryPath [
+        libGL
+        pciutils
+      ]
+    })
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
