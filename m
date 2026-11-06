From: "Mix" <32300164+mnixry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] powertop-macos: build from source
Date: Fri, 06 Nov 2026 04:09:57 +0000
Message-ID: <583860.patch.0978963f6144@nixpkgs.nixlore.dev>
In-Reply-To: <583860@nixpkgs.nixlore.dev>
References: <583860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583860/commits/0978963f6144fc31242d874b56c646a1ec02046d
X-GitHub-Login: mnixry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's build.sh is a single swiftc invocation, which the Swift 6.3
toolchain in Nixpkgs can handle; the only macro used is @Observable,
whose plugin ships with the toolchain. Replace the prebuilt release zip
with the tagged source, compile the asset catalog with actool, and drop
the binaryNativeCode provenance.

swiftc defaults to the build host's macOS version, so pass the target
triple explicitly to keep the deployment target at 14.0, matching
upstream's LSMinimumSystemVersion.

Assisted-by: Claude Code:claude-opus-5-5
---
 pkgs/by-name/po/powertop-macos/package.nix | 65 +++++++++++++++++-----
 1 file changed, 50 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/po/powertop-macos/package.nix b/pkgs/by-name/po/powertop-macos/package.nix
index 0497926c56ed..8dcbf6c191e8 100644
--- a/pkgs/by-name/po/powertop-macos/package.nix
+++ b/pkgs/by-name/po/powertop-macos/package.nix
@@ -1,41 +1,77 @@
 {
-  fetchurl,
+  actool,
+  fetchFromGitHub,
   lib,
   makeWrapper,
   nix-update-script,
   rcodesign,
-  stdenvNoCC,
-  unzip,
+  stdenv,
+  swift,
 }:
 
-stdenvNoCC.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "powertop-macos";
   version = "1.4.4";
 
   strictDeps = true;
   __structuredAttrs = true;
 
-  src = fetchurl {
-    url = "https://github.com/kDolphin/PowerTop/releases/download/v${finalAttrs.version}/PowerTop.zip";
-    hash = "sha256-sRfQzBWx94oFudxXQqzmUIRGLYZTuSLI7sp/NyeBop0=";
+  src = fetchFromGitHub {
+    owner = "kDolphin";
+    repo = "PowerTop";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GZT/FfaDOymdREv6maQ7rBERJl5z20pEGG9xeygBSlw=";
   };
 
   nativeBuildInputs = [
+    actool
     makeWrapper
     rcodesign
-    unzip
+    swift
   ];
 
   dontConfigure = true;
-  dontBuild = true;
-  sourceRoot = ".";
+
+  # Mirrors upstream's build.sh, which hardcodes Xcode paths and an arm64 target.
+  buildPhase = ''
+    runHook preBuild
+
+    shopt -s globstar
+
+    # Without -target, swiftc defaults to the build host's macOS major version.
+    swiftc \
+      -target ${stdenv.hostPlatform.swift.triple} \
+      -O \
+      -parse-as-library \
+      -module-name PowerTop \
+      -framework AppKit \
+      -framework CoreFoundation \
+      -framework Foundation \
+      -framework IOKit \
+      -framework ServiceManagement \
+      -framework SwiftUI \
+      PowerTop/**/*.swift \
+      -o PowerTop-bin
+
+    runHook postBuild
+  '';
 
   installPhase = ''
     runHook preInstall
 
     app="$out/Applications/PowerTop.app"
-    mkdir -p "$out/Applications"
-    cp -R PowerTop.app "$app"
+    mkdir -p "$app/Contents/"{MacOS,Resources}
+
+    install -Dm755 PowerTop-bin "$app/Contents/MacOS/PowerTop"
+    cp PowerTop/Info.plist "$app/Contents/Info.plist"
+    cp -R PowerTop/*.lproj "$app/Contents/Resources/"
+
+    actool --compile "$app/Contents/Resources" \
+      --platform macosx \
+      --minimum-deployment-target ${stdenv.hostPlatform.darwinMinVersion} \
+      --app-icon AppIcon \
+      --output-partial-info-plist /dev/null \
+      PowerTop/Assets.xcassets
 
     makeWrapper "$app/Contents/MacOS/PowerTop" "$out/bin/powertop-macos"
 
@@ -46,7 +82,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     ${lib.getExe rcodesign} sign "$out/Applications/PowerTop.app"
   '';
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     changelog = "https://github.com/kDolphin/PowerTop/releases/tag/v${finalAttrs.version}";
@@ -55,7 +91,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mnixry ];
     mainProgram = "powertop-macos";
-    platforms = [ "aarch64-darwin" ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = lib.platforms.darwin;
   };
 })
