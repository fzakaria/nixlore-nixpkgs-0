From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/44] onlykey: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:55 +0000
Message-ID: <565437.patch.031400209c07@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/031400209c0723daa2b8c1f52bc18f82e69651af
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onlykey/package.nix | 29 ++++++++++++++++-------------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/on/onlykey/package.nix b/pkgs/by-name/on/onlykey/package.nix
index 98220dd8dd2d..fe0cd92560a3 100644
--- a/pkgs/by-name/on/onlykey/package.nix
+++ b/pkgs/by-name/on/onlykey/package.nix
@@ -4,6 +4,7 @@
   fetchpatch2,
   lib,
   makeDesktopItem,
+  copyDesktopItems,
   nix-update-script,
   nwjs,
 }:
@@ -27,17 +28,21 @@ buildNpmPackage (finalAttrs: {
     })
   ];
 
-  desktopItem = makeDesktopItem {
-    name = "onlykey";
-    exec = "onlykey";
-    icon = "onlykey";
-    desktopName = "OnlyKey";
-    comment = finalAttrs.meta.description;
-    categories = [
-      "Utility"
-    ];
-    terminal = false;
-  };
+  nativeBuildInputs = [ copyDesktopItems ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "onlykey";
+      exec = "onlykey";
+      icon = "onlykey";
+      desktopName = "OnlyKey";
+      comment = finalAttrs.meta.description;
+      categories = [
+        "Utility"
+      ];
+      terminal = false;
+    })
+  ];
 
   npmDepsHash = "sha256-DpjB95KEHfAc4GBxY40uUjlN7ifBMUncufVTmTXqDo8=";
 
@@ -84,8 +89,6 @@ buildNpmPackage (finalAttrs: {
     cp -r build "$out/share/onlykey"
     cp -r node_modules "$out/share/onlykey/node_modules"
 
-    ln -s "${finalAttrs.desktopItem}/share/applications" "$out/share/applications"
-
     mkdir -p "$out/share/icons/hicolor/128x128/apps"
     install -D resources/onlykey_logo_128.png "$out/share/icons/hicolor/128x128/apps/onlykey.png"
 
