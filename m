From: "fumnanya" <fmowete@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] bad commit so i can test nixpkgs-review
Date: Sat, 19 Jul 2025 20:52:41 +0000
Message-ID: <426758.patch.cbe3fac74d4b@nixpkgs.nixlore.dev>
In-Reply-To: <426758@nixpkgs.nixlore.dev>
References: <426758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426758/commits/cbe3fac74d4b79093900794e087a707f67d53a6e
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mochi/package.nix | 34 ++++++++-----------------------
 1 file changed, 8 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/mo/mochi/package.nix b/pkgs/by-name/mo/mochi/package.nix
index 56cbc585dd38..245ad919933f 100644
--- a/pkgs/by-name/mo/mochi/package.nix
+++ b/pkgs/by-name/mo/mochi/package.nix
@@ -2,16 +2,15 @@
   _7zz,
   appimageTools,
   fetchurl,
+  fetchzip,
   lib,
   stdenvNoCC,
   xorg,
-  makeWrapper,
 }:
 
 let
   pname = "mochi";
   version = "1.19.0";
-  appName = "Mochi";
 
   linux = appimageTools.wrapType2 rec {
     inherit pname version meta;
@@ -34,46 +33,29 @@ let
   };
 
   darwin = stdenvNoCC.mkDerivation {
-    inherit
-      pname
-      version
-      meta
-      appName
-      ;
+    inherit pname version meta;
 
-    src = fetchurl {
+    src = fetchzip {
       url = "https://mochi.cards/releases/Mochi-${version}.dmg";
-      hash = "sha256-2y9gwO+l2Hs5+Le87vROYb7Nq2G/gYu0DUHJFfQ+Imw=";
+      hash = "sha256-q7kdrNVRsgbnG5IxWHq5ArS5BH4ieTAmlzixfxxdbEg=";
+      stripRoot = false;
+      nativeBuildInputs = [ _7zz ];
     };
 
-    sourceRoot = "${appName}.app";
-    nativeBuildInputs = [
-      _7zz
-      makeWrapper
-    ];
-
     installPhase = ''
       runHook preInstall
 
-      # 7zz extracts all the entitlements, which trips the signature
-      find . -name '*com.apple.cs*' -exec rm {} \;
-      mkdir -p $out/{Applications/${appName}.app,bin}
-      cp -r . $out/Applications/${appName}.app
-      makeWrapper $out/Applications/${appName}.app/Contents/MacOS/${appName} $out/bin/${pname}
+      mkdir -p $out/Applications
+      cp -r *.app $out/Applications
 
       runHook postInstall
     '';
-
-    dontUpdateAutotoolsGnuConfigScripts = true;
-    dontConfigure = true;
-    dontFixup = true;
   };
 
   meta = {
     description = "Simple markdown-powered SRS app";
     homepage = "https://mochi.cards/";
     changelog = "https://mochi.cards/changelog.html";
-    mainProgram = "mochi";
     license = lib.licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [ poopsicles ];
