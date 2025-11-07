From: "Ricky Lopez" <ricky.lopez@flyzipline.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caffeine: 1.1.3 -> 1.1.4
Date: Fri, 07 Nov 2025 00:49:35 +0000
Message-ID: <459316.patch.26be5ba9f45d@nixpkgs.nixlore.dev>
In-Reply-To: <459316@nixpkgs.nixlore.dev>
References: <459316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459316/commits/26be5ba9f45de0af6a510ffea507641d9ab3e7ff
X-GitHub-Login: rickyelopez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds support for aarch64-darwin
---
 pkgs/by-name/ca/caffeine/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/caffeine/package.nix b/pkgs/by-name/ca/caffeine/package.nix
index 4d4c5c8682e9..f818dbabbd52 100644
--- a/pkgs/by-name/ca/caffeine/package.nix
+++ b/pkgs/by-name/ca/caffeine/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "caffeine";
-  version = "1.1.3";
+  version = "1.1.4";
 
   src = fetchurl {
     url = "https://github.com/IntelliScape/caffeine/releases/download/${finalAttrs.version}/Caffeine.dmg";
-    hash = "sha256-JA5auDKiXtCvQ67/0dZtxmPf6nwlJdkYwhTWEHmBoDs=";
+    hash = "sha256-GtNMMpmgyGaHPE/rQyw+ERhjda229DxfSBrp1G0G1yM=";
   };
 
   sourceRoot = ".";
@@ -32,7 +32,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://intelliscapesolutions.com/apps/caffeine";
     license = licenses.mit;
     maintainers = with maintainers; [ emilytrau ];
-    platforms = [ "x86_64-darwin" ];
+    platforms = [
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 })
