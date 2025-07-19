From: "fumnanya" <fmowete@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mochi: add mainProgram
Date: Sat, 19 Jul 2025 20:52:39 +0000
Message-ID: <426758.patch.bc705ee9194c@nixpkgs.nixlore.dev>
In-Reply-To: <426758@nixpkgs.nixlore.dev>
References: <426758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426758/commits/bc705ee9194c0e5c158cb541e33115e0a4a86f86
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mochi/package.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mo/mochi/package.nix b/pkgs/by-name/mo/mochi/package.nix
index 0c43f48ddd76..b853970d329e 100644
--- a/pkgs/by-name/mo/mochi/package.nix
+++ b/pkgs/by-name/mo/mochi/package.nix
@@ -5,11 +5,13 @@
   lib,
   stdenvNoCC,
   xorg,
+  makeWrapper,
 }:
 
 let
   pname = "mochi";
   version = "1.18.11";
+  appName = "Mochi";
 
   linux = appimageTools.wrapType2 rec {
     inherit pname version meta;
@@ -32,23 +34,32 @@ let
   };
 
   darwin = stdenvNoCC.mkDerivation {
-    inherit pname version meta;
+    inherit
+      pname
+      version
+      meta
+      appName
+      ;
 
     src = fetchurl {
       url = "https://mochi.cards/releases/Mochi-${version}.dmg";
       hash = "sha256-Bv0EFBZVZMxHCvdDHfBdL267cwyeciBqZhrKgppxtm4=";
     };
 
-    sourceRoot = "Mochi.app";
+    sourceRoot = "${appName}.app";
     nativeBuildInputs = [
       _7zz
+      makeWrapper
     ];
 
     installPhase = ''
       runHook preInstall
 
-      mkdir -p $out/Applications/Mochi.app
-      cp -r . $out/Applications/Mochi.app
+      # 7zz extracts all the entitlements, which trips the signature
+      find . -name '*com.apple.cs*' -exec rm {} \;
+      mkdir -p $out/{Applications/${appName}.app,bin}
+      cp -r . $out/Applications/${appName}.app
+      makeWrapper $out/Applications/${appName}.app/Contents/MacOS/${appName} $out/bin/${pname}
 
       runHook postInstall
     '';
@@ -62,6 +73,7 @@ let
     description = "Simple markdown-powered SRS app";
     homepage = "https://mochi.cards/";
     changelog = "https://mochi.cards/changelog.html";
+    mainProgram = "mochi";
     license = lib.licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [ poopsicles ];
