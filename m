From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/22] zotero: Cleanup build
Date: Fri, 23 Jan 2026 15:16:55 +0000
Message-ID: <483099.patch.ac3878869f5b@nixpkgs.nixlore.dev>
In-Reply-To: <483099@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099/commits/ac3878869f5b98c725221c9a016fde65599ab4c9
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove/format some remaining annoyances.

Co-authored-by: Alex Epelde <alex@epelde.net>
---
 pkgs/by-name/zo/zotero/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
index 13a0904db3d4..4d9160995f45 100644
--- a/pkgs/by-name/zo/zotero/package.nix
+++ b/pkgs/by-name/zo/zotero/package.nix
@@ -14,7 +14,6 @@
   firefox-esr-140-unwrapped,
   makeDesktopItem,
   copyDesktopItems,
-  makeWrapper,
   libGL,
   pciutils,
   wrapGAppsHook4,
@@ -175,7 +174,6 @@ buildNpmPackage (finalAttrs: {
     gawk
     rsync
     copyDesktopItems
-    makeWrapper
     wrapGAppsHook4
   ];
 
@@ -215,7 +213,9 @@ buildNpmPackage (finalAttrs: {
     done
   '';
 
-  #preBuild = "app/scripts/check_requirements";
+  #preBuild = ''
+  #  ./app/scripts/check_requirements
+  #'';
 
   buildPhase = ''
     runHook preBuild
@@ -294,7 +294,8 @@ buildNpmPackage (finalAttrs: {
     ln -s ../lib/zotero $out/bin/zotero
 
     # Install icons
-    for size in 32 64 128; do      install -Dm444 "app/linux/icons/icon''${size}.png" "$out/share/icons/hicolor/''${size}x''${size}/apps/zotero.png"
+    for size in 32 64 128; do
+      install -Dm444 "app/linux/icons/icon''${size}.png" "$out/share/icons/hicolor/''${size}x''${size}/apps/zotero.png"
     done
     install -Dm444 "app/linux/icons/symbolic.svg" "$out/share/icons/hicolor/scalable/apps/zotero-symbolic.svg"
   ''
