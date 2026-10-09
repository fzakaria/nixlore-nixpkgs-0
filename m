From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] swipeaerospace: 0.3.3 -> 0.4.2
Date: Fri, 09 Oct 2026 13:00:00 +0000
Message-ID: <572115.patch.3d20a6dca836@nixpkgs.nixlore.dev>
In-Reply-To: <572115@nixpkgs.nixlore.dev>
References: <572115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572115/commits/3d20a6dca836c21f6bdf48b1a79e70dd8a2db5a5
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/MediosZ/SwipeAeroSpace/releases/tag/v0.4.2
Diff: https://github.com/MediosZ/SwipeAeroSpace/compare/v0.3.3...v0.4.2
---
 pkgs/by-name/sw/swipeaerospace/package.nix | 71 ++++++++++++++++++++--
 1 file changed, 67 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sw/swipeaerospace/package.nix b/pkgs/by-name/sw/swipeaerospace/package.nix
index 6a9f87583341..e931a8cde099 100644
--- a/pkgs/by-name/sw/swipeaerospace/package.nix
+++ b/pkgs/by-name/sw/swipeaerospace/package.nix
@@ -37,6 +37,7 @@ let
       mkdir -p "$buildDir"
 
       swiftc \
+        -target ${stdenv.hostPlatform.darwinArch}-apple-macosx13.5 \
         -O \
         -swift-version 5 \
         -emit-library \
@@ -61,6 +62,61 @@ let
     '';
   });
 
+  tomlKit = stdenv.mkDerivation (finalAttrs: {
+    pname = "tomlkit";
+    version = "0.5.6";
+
+    src = fetchFromGitHub {
+      owner = "LebJe";
+      repo = "TOMLKit";
+      tag = finalAttrs.version;
+      hash = "sha256-vQkGqOjBi6WYOSeA7r5w/E6YzPWMHJz2hIYMLrsFums=";
+    };
+
+    strictDeps = true;
+    __structuredAttrs = true;
+    nativeBuildInputs = [
+      swift
+      darwin.autoSignDarwinBinariesHook
+    ];
+    dontConfigure = true;
+
+    buildPhase = ''
+      runHook preBuild
+
+      mkdir -p build
+      for source in Sources/CTOML/Sources/*.cpp; do
+        $CXX -O2 -std=c++17 -mmacosx-version-min=13.5 -DTOML_EXCEPTIONS=1 -I Sources/CTOML/include \
+          -c "$source" -o "build/$(basename "$source" .cpp).o"
+      done
+
+      swiftFiles=()
+      while IFS= read -r -d "" f; do
+        swiftFiles+=("$f")
+      done < <(find Sources/TOMLKit -name '*.swift' -print0)
+
+      swiftc -O -swift-version 5 -emit-library -emit-module \
+        -target ${stdenv.hostPlatform.darwinArch}-apple-macosx13.5 \
+        -module-name TOMLKit -emit-module-path build/TOMLKit.swiftmodule \
+        -I Sources/CTOML/include \
+        -Xlinker -install_name -Xlinker "$out/lib/libTOMLKit.dylib" \
+        "''${swiftFiles[@]}" build/*.o -lc++ -o build/libTOMLKit.dylib
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out/lib/swift/macosx" "$out/include"
+      cp build/libTOMLKit.dylib "$out/lib"
+      cp build/TOMLKit.* "$out/lib/swift/macosx"
+      cp -R Sources/CTOML/include/CTOML "$out/include"
+
+      runHook postInstall
+    '';
+  });
+
   infoPlist =
     version:
     lib.generators.toPlist { escape = true; } {
@@ -75,7 +131,7 @@ let
       CFBundlePackageType = "APPL";
       CFBundleShortVersionString = version;
       CFBundleSupportedPlatforms = [ "MacOSX" ];
-      CFBundleVersion = "21";
+      CFBundleVersion = "25";
       LSApplicationCategoryType = "public.app-category.developer-tools";
       LSMinimumSystemVersion = "13.5";
       LSUIElement = true;
@@ -84,7 +140,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "swipeaerospace";
-  version = "0.3.3";
+  version = "0.4.2";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -93,7 +149,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "MediosZ";
     repo = "SwipeAeroSpace";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lEWbZ/FvxtlY4VnFRk//tDeVrW9+udyJ+hbUsG61jhI=";
+    hash = "sha256-CfdoHNE/lJ9md0Xm6Pio9P3coTgQtEoIwZ/uOeHeEgI=";
   };
 
   nativeBuildInputs = [
@@ -102,7 +158,10 @@ stdenv.mkDerivation (finalAttrs: {
     darwin.autoSignDarwinBinariesHook
   ];
 
-  buildInputs = [ blueSocket ];
+  buildInputs = [
+    blueSocket
+    tomlKit
+  ];
 
   dontConfigure = true;
 
@@ -118,7 +177,10 @@ stdenv.mkDerivation (finalAttrs: {
     done < <(find SwipeAeroSpace -name '*.swift' -print0)
 
     swiftc \
+      -target ${stdenv.hostPlatform.darwinArch}-apple-macosx13.5 \
       -I${lib.getDev blueSocket}/lib/swift/${stdenv.hostPlatform.swift.platform} \
+      -I${tomlKit}/lib/swift/${stdenv.hostPlatform.swift.platform} \
+      -I${tomlKit}/include \
       -O \
       -swift-version 5 \
       -parse-as-library \
@@ -129,6 +191,7 @@ stdenv.mkDerivation (finalAttrs: {
       -framework SwiftUI \
       -framework ServiceManagement \
       -lSocket \
+      -lTOMLKit \
       "''${swiftFiles[@]}" \
       -o "$buildDir/SwipeAeroSpace"
 
