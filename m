From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stats: 2.12.7 -> 3.0.3
Date: Tue, 16 Jun 2026 16:58:36 +0000
Message-ID: <532378.patch.ff602adfcab1@nixpkgs.nixlore.dev>
In-Reply-To: <532378@nixpkgs.nixlore.dev>
References: <532378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532378/commits/ff602adfcab1f0a639e85a161bb5946f34f0c797
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/exelban/stats/compare/v2.12.7...v3.0.3

Changelog: https://github.com/exelban/stats/releases/tag/v3.0.3
---
 pkgs/by-name/st/stats/package.nix | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
index ab288d597aed..0a7fa8ba3167 100644
--- a/pkgs/by-name/st/stats/package.nix
+++ b/pkgs/by-name/st/stats/package.nix
@@ -24,6 +24,7 @@ let
     "Bluetooth"
     "Sensors"
     "Clock"
+    "Remote"
   ];
   modules = lib.tail frameworks;
 
@@ -53,7 +54,7 @@ let
       # CFBundleVersion is extracted from upstream's Info.plist at build time
       Description = "Simple macOS system monitor in your menu bar";
       LSApplicationCategoryType = "public.app-category.utilities";
-      LSMinimumSystemVersion = "11.0";
+      LSMinimumSystemVersion = "12.0";
       LSUIElement = true;
       NSAppTransportSecurity = {
         NSAllowsArbitraryLoads = true;
@@ -67,13 +68,16 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "stats";
-  version = "2.12.7";
+  version = "3.0.3";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "exelban";
     repo = "Stats";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qx4FI+MnFknIrTOPP+8wyy1wqFMWyaunmags023ay6A=";
+    hash = "sha256-HYuS0mFzzln+EjYUmQgjCPFsF4aGP+4QWalDL0vt3OA=";
   };
 
   nativeBuildInputs = [
@@ -204,7 +208,7 @@ stdenv.mkDerivation (finalAttrs: {
     buildFramework CPU "Modules/CPU/bridge.h" \
       -lKit -framework IOKit
 
-    buildFramework GPU "" \
+    buildFramework GPU "Modules/GPU/bridge.h" \
       -lKit -framework IOKit -framework Metal
 
     buildFramework RAM "" \
@@ -258,6 +262,9 @@ stdenv.mkDerivation (finalAttrs: {
     buildFramework Clock "" \
       -lKit
 
+    buildFramework Remote "" \
+      -lKit
+
     echo "=== Building Stats app ==="
 
     statsSwiftFiles=()
@@ -312,12 +319,6 @@ stdenv.mkDerivation (finalAttrs: {
       --app-icon AppIcon \
       "Stats/Supporting Files/Assets.xcassets"
 
-    actool \
-      --compile "$app/Contents/Frameworks/Kit.framework/Resources" \
-      --platform macosx \
-      --minimum-deployment-target 14.0 \
-      "Kit/Supporting Files/Assets.xcassets"
-
     # Copy localization files
     find "Stats/Supporting Files" -name '*.lproj' -type d -exec cp -r {} "$app/Contents/Resources/" \;
 
@@ -336,7 +337,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    changelog = "https://github.com/exelban/stats/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/exelban/stats/releases/tag/${finalAttrs.src.tag}";
     description = "macOS system monitor in your menu bar";
     homepage = "https://github.com/exelban/stats";
     license = lib.licenses.mit;
