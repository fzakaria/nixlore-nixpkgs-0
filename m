From: "torstenboettjer" <torsten.boettjer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rescile-ce: format
Date: Wed, 08 Jul 2026 16:31:17 +0000
Message-ID: <539662.patch.141df9dc875a@nixpkgs.nixlore.dev>
In-Reply-To: <539662@nixpkgs.nixlore.dev>
References: <539662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539662/commits/141df9dc875a5555ebdd5bd283cf98374a230ce2
X-GitHub-Login: torstenboettjer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rescile-ce/package.nix | 38 ++++++++++++++++----------
 1 file changed, 23 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/re/rescile-ce/package.nix b/pkgs/by-name/re/rescile-ce/package.nix
index 71b05fd66893..9664e6ff8cf3 100644
--- a/pkgs/by-name/re/rescile-ce/package.nix
+++ b/pkgs/by-name/re/rescile-ce/package.nix
@@ -1,9 +1,9 @@
-{ lib
-, stdenv
-, fetchurl
-, patchelf
-, testers
-,
+{
+  lib,
+  stdenv,
+  fetchurl,
+  patchelf,
+  testers,
 }:
 
 let
@@ -11,13 +11,18 @@ let
 
   # Map Nix host platforms to the upstream pre-built binaries
   platform =
-    if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64 then {
-      url = "https://updates.rescile.com/v${version}/rescile-ce-linux-amd64";
-      hash = "sha256-NJyCGTFhNk2rm04WyVKxZ/1n/P+61BU/BkW56gR50zc=";
-    } else if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then {
-      url = "https://updates.rescile.com/v${version}/rescile-ce-darwin-arm64";
-      hash = "sha256-Pwjlajyl+YJ2X1fgYgbJOvV4hAdH7LUDEXkakYmFReE=";
-    } else throw "Unsupported platform: ${stdenv.hostPlatform.system}";
+    if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64 then
+      {
+        url = "https://updates.rescile.com/v${version}/rescile-ce-linux-amd64";
+        hash = "sha256-NJyCGTFhNk2rm04WyVKxZ/1n/P+61BU/BkW56gR50zc=";
+      }
+    else if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then
+      {
+        url = "https://updates.rescile.com/v${version}/rescile-ce-darwin-arm64";
+        hash = "sha256-Pwjlajyl+YJ2X1fgYgbJOvV4hAdH7LUDEXkakYmFReE=";
+      }
+    else
+      throw "Unsupported platform: ${stdenv.hostPlatform.system}";
 
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -67,8 +72,11 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://rescile.com";
     license = lib.licenses.unfreeRedistributable;
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    maintainers = with lib.maintainers; [ ]; # Add your GitHub handle here if you are maintaining it!
-    platforms = [ "x86_64-linux" "aarch64-darwin" ];
+    maintainers = [ ]; # Add your GitHub handle here if you are maintaining it!
+    platforms = [
+      "x86_64-linux"
+      "aarch64-darwin"
+    ];
     mainProgram = "rescile-ce";
   };
 })
