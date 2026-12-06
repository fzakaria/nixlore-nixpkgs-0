From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] arma3-unix-launcher: modernize
Date: Sun, 06 Dec 2026 20:55:41 +0000
Message-ID: <598455.patch.520f558ba86f@nixpkgs.nixlore.dev>
In-Reply-To: <598455@nixpkgs.nixlore.dev>
References: <598455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598455/commits/520f558ba86f66ff95d96d70cbe1d16031a3d4de
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../ar/arma3-unix-launcher/package.nix        | 50 +++++++++++++------
 1 file changed, 35 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ar/arma3-unix-launcher/package.nix b/pkgs/by-name/ar/arma3-unix-launcher/package.nix
index 9529c24486b7..5016165c6551 100644
--- a/pkgs/by-name/ar/arma3-unix-launcher/package.nix
+++ b/pkgs/by-name/ar/arma3-unix-launcher/package.nix
@@ -1,24 +1,29 @@
 {
   lib,
   stdenv,
+  fetchurl,
+  fetchFromGitHub,
   cmake,
   curl,
   curlpp,
-  srcOnly,
-  fetchFromGitHub,
-  fetchurl,
   fmt,
+  nix-update-script,
   nlohmann_json,
   qt5,
+  replaceVars,
   spdlog,
+  srcOnly,
   steam-run,
-  replaceVars,
   buildDayZLauncher ? false,
 }:
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "arma3-unix-launcher";
   version = "420";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "muttleyxd";
     repo = "arma3-unix-launcher";
@@ -61,26 +66,41 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    qt5.wrapQtAppsHook
     cmake
-    spdlog
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
     curl
     curlpp
+    fmt
+    qt5.qtbase
+    qt5.qtsvg
+    spdlog
+  ];
+
+  cmakeFlags = [
+    "-Wno-dev"
+    (lib.cmakeBool "BUILD_DAYZ_LAUNCHER" buildDayZLauncher)
   ];
 
-  cmakeFlags = [ "-Wno-dev" ] ++ lib.optionals buildDayZLauncher [ "-DBUILD_DAYZ_LAUNCHER=ON" ];
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=commit-(.*)" ]; };
 
   meta = {
-    homepage = "https://github.com/muttleyxd/arma3-unix-launcher/";
     description = "Clean, intuitive Arma 3 + DayZ SA Launcher";
-    license = with lib.licenses; [
-      # Launcher
-      mit
-      # Steamworks SDK
-      unfree
+    homepage = "https://github.com/muttleyxd/arma3-unix-launcher/";
+    license =
+      with lib.licenses;
+      AND [
+        mit
+        unfree
+      ];
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
     ];
     maintainers = with lib.maintainers; [ DrymarchonShaun ];
-    mainProgram = "arma3-unix-launcher";
-    platforms = with lib.platforms; linux ++ darwin;
+    platforms = [ "x86_64-linux" ];
+    mainProgram = if buildDayZLauncher then "dayz-linux-launcher" else "arma3-unix-launcher";
   };
 })
