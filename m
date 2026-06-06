From: "Robert" <robertgorak91@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tradicted-trading-journal: fix formatting and add strictDeps + __structuredAttrs
Date: Sat, 06 Jun 2026 09:43:01 +0000
Message-ID: <528742.patch.c2e1cb41ba7c@nixpkgs.nixlore.dev>
In-Reply-To: <528742@nixpkgs.nixlore.dev>
References: <528742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528742/commits/c2e1cb41ba7cc23fd617f63b414f0d828da25b7c
X-GitHub-Login: tradicted
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/tr/tradicted-trading-journal/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/tradicted-trading-journal/package.nix b/pkgs/by-name/tr/tradicted-trading-journal/package.nix
index 7e3555ae8573..445c486ca1e3 100644
--- a/pkgs/by-name/tr/tradicted-trading-journal/package.nix
+++ b/pkgs/by-name/tr/tradicted-trading-journal/package.nix
@@ -1,6 +1,7 @@
-{ lib
-, appimageTools
-, fetchurl
+{
+  lib,
+  appimageTools,
+  fetchurl,
 }:
 
 appimageTools.wrapType2 {
@@ -12,11 +13,14 @@ appimageTools.wrapType2 {
     hash = "sha256-OzGwDiFrC4vdX+b1BBg5RQXyNW9ejlPFpODnoYEkt0g=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     description = "Free open-source desktop trading journal by Tradicted";
     homepage = "https://www.tradicted.com";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = [ ];
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
