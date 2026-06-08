From: "FlameFlag" <git@ps1.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stats: 2.12.7 -> 3.0.3
Date: Mon, 08 Jun 2026 10:58:55 +0000
Message-ID: <529479.patch.fc4dd33f627b@nixpkgs.nixlore.dev>
In-Reply-To: <529479@nixpkgs.nixlore.dev>
References: <529479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529479/commits/fc4dd33f627b3101e31ada4d4ce4f5febe98d870
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stats/package.nix | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
index 4df7b9d1ab34..0825a624f088 100644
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
 
