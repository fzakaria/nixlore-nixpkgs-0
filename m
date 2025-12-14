From: "Maxime Brunet" <max@brnt.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caffeine: Build from source
Date: Sun, 14 Dec 2025 18:06:02 +0000
Message-ID: <470804.patch.ff3a83476cde@nixpkgs.nixlore.dev>
In-Reply-To: <470804@nixpkgs.nixlore.dev>
References: <470804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470804/commits/ff3a83476cded325d47753ea8bf4bf565310499c
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caffeine/package.nix | 45 +++++++++++++++++++++-------
 1 file changed, 34 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ca/caffeine/package.nix b/pkgs/by-name/ca/caffeine/package.nix
index b123b8ba3267..881d85276502 100644
--- a/pkgs/by-name/ca/caffeine/package.nix
+++ b/pkgs/by-name/ca/caffeine/package.nix
@@ -1,28 +1,52 @@
 {
   lib,
-  stdenvNoCC,
-  fetchurl,
-  undmg,
+  stdenv,
+  fetchFromGitHub,
+  apple-sdk,
+  darwin,
+  xcbuildHook,
 }:
 
-stdenvNoCC.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "caffeine";
   version = "1.1.4";
 
-  src = fetchurl {
-    url = "https://github.com/IntelliScape/caffeine/releases/download/${finalAttrs.version}/Caffeine.dmg";
-    hash = "sha256-GtNMMpmgyGaHPE/rQyw+ERhjda229DxfSBrp1G0G1yM=";
+  src = fetchFromGitHub {
+    owner = "IntelliScape";
+    repo = "caffeine";
+    tag = finalAttrs.version;
+    hash = "sha256-AmBPY5ZVWBq2ZesNvvJ/Do5XgPjb5R1ESNJm7tx0M6k=";
   };
 
-  sourceRoot = ".";
+  # xcbuild routes image.png resources through CopyPNGFile, which requires the
+  # Apple-only copypng tool that is unavailable in the nixpkgs toolchain.
+  # Treat these PNGs as generic files so xcbuild copies them directly.
+  postPatch = ''
+    substituteInPlace Caffeine.xcodeproj/project.pbxproj \
+      --replace-fail \
+        "lastKnownFileType = image.png;" \
+        "lastKnownFileType = file;"
+  '';
+
+  nativeBuildInputs = [
+    xcbuildHook
+    darwin.autoSignDarwinBinariesHook
+  ];
+
+  buildInputs = [
+    apple-sdk
+  ];
 
-  nativeBuildInputs = [ undmg ];
+  xcbuildFlags = [
+    "-target Caffeine"
+    "-configuration Release"
+  ];
 
   installPhase = ''
     runHook preInstall
 
     mkdir -p $out/Applications
-    cp -r *.app $out/Applications
+    cp -r Products/Release/Caffeine.app $out/Applications
 
     runHook postInstall
   '';
@@ -36,6 +60,5 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       "x86_64-darwin"
       "aarch64-darwin"
     ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 })
