From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] weasis: Add support for x86_64-darwin
Date: Wed, 20 Aug 2025 12:05:01 +0000
Message-ID: <435242.patch.cac41eef364c@nixpkgs.nixlore.dev>
In-Reply-To: <435242@nixpkgs.nixlore.dev>
References: <435242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435242/commits/cac41eef364c7ac3f00caa82df99df161287109f
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weasis/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/we/weasis/package.nix b/pkgs/by-name/we/weasis/package.nix
index 2939032bb654..36a94c147f32 100644
--- a/pkgs/by-name/we/weasis/package.nix
+++ b/pkgs/by-name/we/weasis/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchzip,
   jdk24,
+  unzip,
   copyDesktopItems,
   makeDesktopItem,
 }:
@@ -14,6 +15,7 @@ let
   platform = selectSystem {
     "x86_64-linux" = "linux-x86-64";
     "aarch64-linux" = "linux-aarch64";
+    "x86_64-darwin" = "macosx-x86-64";
     "aarch64-darwin" = "macosx-aarch64";
   };
 
@@ -29,7 +31,10 @@ stdenv.mkDerivation (finalAttrs: {
     stripRoot = false;
   };
 
-  nativeBuildInputs = [ copyDesktopItems ];
+  nativeBuildInputs = [
+    copyDesktopItems
+  ]
+  ++ lib.optional stdenv.isDarwin unzip;
 
   desktopItems = [
     (makeDesktopItem {
@@ -86,9 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
       epl20
     ];
     maintainers = [ ];
-    platforms = lib.platforms.linux ++ [
-      "aarch64-darwin"
-    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "Weasis";
   };
 })
