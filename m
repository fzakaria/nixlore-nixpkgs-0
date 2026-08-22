From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] breaktimer: bump electron to v42
Date: Sat, 22 Aug 2026 17:58:01 +0000
Message-ID: <555462.patch.dca902073762@nixpkgs.nixlore.dev>
In-Reply-To: <555462@nixpkgs.nixlore.dev>
References: <555462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555462/commits/dca902073762ccb9ffb5519b21ec9da38ffad440
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/breaktimer/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/br/breaktimer/package.nix b/pkgs/by-name/br/breaktimer/package.nix
index 361ce8d7e8be..bb6672bdb549 100644
--- a/pkgs/by-name/br/breaktimer/package.nix
+++ b/pkgs/by-name/br/breaktimer/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   buildNpmPackage,
   copyDesktopItems,
-  electron_41,
+  electron_42,
   fetchFromGitHub,
   jq,
   makeDesktopItem,
@@ -13,18 +13,18 @@
 }:
 
 let
-  electron = electron_41;
+  electron = electron_42;
   nodejs = nodejs_24;
   description = "Cross-platform desktop app for managing periodic breaks";
 in
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   pname = "breaktimer";
   version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "tom-james-watson";
     repo = "breaktimer-app";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-STDb6+brlVk/ZPUbw3cQOpe2r03WlFKEBgVLqJrsrHI=";
   };
 
@@ -124,10 +124,10 @@ buildNpmPackage rec {
   meta = {
     inherit description;
     homepage = "https://github.com/tom-james-watson/breaktimer-app";
-    changelog = "https://github.com/tom-james-watson/breaktimer-app/releases/tag/v${version}";
+    changelog = "https://github.com/tom-james-watson/breaktimer-app/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ proitheus ];
     mainProgram = "breaktimer";
     platforms = electron.meta.platforms;
   };
-}
+})
