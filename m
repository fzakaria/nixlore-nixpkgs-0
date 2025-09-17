From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftbar: 2.0.0 -> 2.0.1
Date: Wed, 17 Sep 2025 11:48:37 +0000
Message-ID: <443713.patch.badab8c505f4@nixpkgs.nixlore.dev>
In-Reply-To: <443713@nixpkgs.nixlore.dev>
References: <443713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443713/commits/badab8c505f42079c8877e7d87f22458de81a931
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swiftbar/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sw/swiftbar/package.nix b/pkgs/by-name/sw/swiftbar/package.nix
index f73d2b08f5e2..d110a3c3a0ef 100644
--- a/pkgs/by-name/sw/swiftbar/package.nix
+++ b/pkgs/by-name/sw/swiftbar/package.nix
@@ -5,15 +5,15 @@
   makeWrapper,
 }:
 let
-  build = "520";
+  build = "536";
 in
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "swiftbar";
-  version = "2.0.0";
+  version = "2.0.1";
 
   src = fetchzip {
-    url = "https://github.com/swiftbar/SwiftBar/releases/download/v${version}/SwiftBar.v${version}.b${build}.zip";
-    hash = "sha256-eippK01Q+J9jdwvnGcnr7nw3KwyQQqh051lHN3Xmy+c=";
+    url = "https://github.com/swiftbar/SwiftBar/releases/download/v${finalAttrs.version}/SwiftBar.v${finalAttrs.version}.b${build}.zip";
+    hash = "sha256-K46XQvhLs8rnQ0psveL2dZ/+bTZnaeWVLtrUm29RQYU=";
     stripRoot = false;
   };
 
@@ -37,11 +37,11 @@ stdenvNoCC.mkDerivation rec {
   meta = {
     description = "Powerful macOS menu bar customization tool";
     homepage = "https://swiftbar.app";
-    changelog = "https://github.com/swiftbar/SwiftBar/releases/tag/v${version}";
+    changelog = "https://github.com/swiftbar/SwiftBar/releases/tag/v${finalAttrs.version}";
     mainProgram = "SwiftBar";
     license = lib.licenses.mit;
     platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [ matteopacini ];
   };
-}
+})
