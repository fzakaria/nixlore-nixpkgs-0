From: "Lalit Yalamanchili" <lalit.yalamanchili@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] helium: refactor according to @acid-bongs changes
Date: Sat, 20 Sep 2025 09:43:08 +0000
Message-ID: <444577.patch.175e04b6181b@nixpkgs.nixlore.dev>
In-Reply-To: <444577@nixpkgs.nixlore.dev>
References: <444577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444577/commits/175e04b6181b820f7f06b765039f24973991770f
X-GitHub-Login: lalityalamanchili
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helium/package.nix | 27 ++++++++++-----------------
 1 file changed, 10 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/he/helium/package.nix b/pkgs/by-name/he/helium/package.nix
index 9fd5d4ee8b37..68956ff774c3 100644
--- a/pkgs/by-name/he/helium/package.nix
+++ b/pkgs/by-name/he/helium/package.nix
@@ -3,36 +3,31 @@
   stdenvNoCC,
   fetchurl,
   undmg,
-  ...
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "helium";
   version = "0.4.6.1";
 
   src =
+    let
+      inherit (finalAttrs) version;
+    in
     {
       aarch64-darwin = fetchurl {
-        name = "helium_0.4.6.1_arm64-macos.dmg";
-        url = "https://github.com/imputnet/helium-macos/releases/download/0.4.6.1/helium_${finalAttrs.version}_arm64-macos.dmg";
+        name = "helium_${version}_arm64-macos.dmg";
+        url = "https://github.com/imputnet/helium-macos/releases/download/${version}/helium_${version}_arm64-macos.dmg";
         hash = "sha256-K9fnxc5sDAiDj008IzwLI4BBI5mrfz3FpuECF2s+5pw=";
       };
       x86_64-darwin = fetchurl {
-        name = "helium_0.4.6.1_x86_64-macos.dmg";
-        url = "https://github.com/imputnet/helium-macos/releases/download/0.4.6.1/helium_${finalAttrs.version}_x86_64-macos.dmg";
+        name = "helium_${version}_x86_64-macos.dmg";
+        url = "https://github.com/imputnet/helium-macos/releases/download/${version}/helium_${version}_x86_64-macos.dmg";
         hash = "sha256-VjhIMQBnagSQArmsF77bO2PwYZWzGOagBL134bUW6e4=";
       };
     }
     .${stdenvNoCC.system} or (throw "helium: ${stdenvNoCC.system} is unsupported.");
 
-  dontPatch = true;
-  dontConfigure = true;
-  dontBuild = true;
-  dontFixup = true;
-
   nativeBuildInputs = [ undmg ];
 
-  sourceRoot = "Helium.app";
-
   installPhase = ''
     runHook preInstall
 
@@ -45,13 +40,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   meta = {
     description = "Private, fast, and honest web browser based on Chromium";
     homepage = "https://helium.computer/";
-    license = lib.licenses.gpl3;
+    mainProgram = "Helium.app";
+    license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       lalit64
     ];
-    platforms = [
-      "aarch64-darwin"
-      "x86_64-darwin"
-    ];
+    platforms = lib.platforms.darwin;
   };
 })
