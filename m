From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] raycast: 1.104.24 -> 2.0.5.0
Date: Sun, 23 Aug 2026 21:45:35 +0000
Message-ID: <555865.patch.9ef4b20ce659@nixpkgs.nixlore.dev>
In-Reply-To: <555865@nixpkgs.nixlore.dev>
References: <555865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555865/commits/9ef4b20ce659c3ff0a646be5de3d7afec15f79f8
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Raycast 2.0 is out of beta and replaces the previous stable release

https://www.raycast.com/new
---
 pkgs/by-name/ra/raycast/package.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ra/raycast/package.nix b/pkgs/by-name/ra/raycast/package.nix
index 6113908e4aec..08367d5d6ca1 100644
--- a/pkgs/by-name/ra/raycast/package.nix
+++ b/pkgs/by-name/ra/raycast/package.nix
@@ -10,14 +10,17 @@
   undmg,
 }:
 
-stdenvNoCC.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation {
   pname = "raycast";
-  version = "1.104.24";
+  version = "2.0.5.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchurl {
     name = "Raycast.dmg";
-    url = "https://releases.raycast.com/releases/${finalAttrs.version}/download?build=arm";
-    hash = "sha256-kn9bZYSeASKj23NYiWX76OIRXCTonAbUCATyYhPdGgo=";
+    url = "https://x-r2.raycast-releases.com/Raycast_2.0.5.0_7ecbc62a97_arm64.dmg";
+    hash = "sha256-8/EJVGTfTVqN+4U9vT84TLpo137RWnD2YtFTtYK7tH0=";
   };
 
   dontPatch = true;
@@ -32,8 +35,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/Applications/Raycast.app
-    cp -R . $out/Applications/Raycast.app
+    mkdir -p "$out/Applications/Raycast.app"
+    cp -R . "$out/Applications/Raycast.app"
+    mkdir -p "$out/bin"
+    ln -s "$out/Applications/Raycast.app/Contents/MacOS/Raycast" "$out/bin/raycast"
 
     runHook postInstall
   '';
@@ -64,6 +69,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Control your tools with a few keystrokes";
     homepage = "https://raycast.app/";
     license = lib.licenses.unfree;
+    mainProgram = "raycast";
     maintainers = with lib.maintainers; [
       lovesegfault
       stepbrobd
@@ -75,4 +81,4 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
-})
+}
