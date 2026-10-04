From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rectangle: 1.100 -> 2.0.2
Date: Sun, 04 Oct 2026 23:36:18 +0000
Message-ID: <570317.patch.ceeefb982b4c@nixpkgs.nixlore.dev>
In-Reply-To: <570317@nixpkgs.nixlore.dev>
References: <570317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570317/commits/ceeefb982b4c8f1ddd4f73bab8ee9d673abe428f
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/re/rectangle/package.nix | 49 +++++++++++----------------
 1 file changed, 20 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/re/rectangle/package.nix b/pkgs/by-name/re/rectangle/package.nix
index 1f421204969c..d69aac301038 100644
--- a/pkgs/by-name/re/rectangle/package.nix
+++ b/pkgs/by-name/re/rectangle/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  apple-sdk_26,
   fetchFromGitHub,
   darwin,
   actool,
@@ -43,7 +44,7 @@ let
       {
         CFBundleInfoDictionaryVersion = "6.0";
         CFBundlePackageType = "APPL";
-        LSMinimumSystemVersion = "10.15";
+        LSMinimumSystemVersion = "14.0";
         NSMainStoryboardFile = "Main";
         NSPrincipalClass = "NSApplication";
       }
@@ -121,25 +122,16 @@ let
       SUPublicEDKey = "lpt9M3PhocbZ3MZiLH+crEqRfU11kfoNzGxSqiEIdvM=";
       SUScheduledCheckInterval = 172800;
     };
-
-  launcherInfoPlist = mkAppPlist {
-    CFBundleExecutable = "RectangleLauncher";
-    CFBundleIdentifier = "com.knollsoft.RectangleLauncher";
-    CFBundleName = "RectangleLauncher";
-    CFBundleShortVersionString = "1.0";
-    CFBundleVersion = "1";
-    LSBackgroundOnly = true;
-  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rectangle";
-  version = "1.100";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "rxhanson";
     repo = "Rectangle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QfOsZ7VR750zat2xuZba3/HiJ6LID2Qxc7tmW9cAgFA=";
+    hash = "sha256-A/wQd68hXckjW7YrS9FnX91cvC0qgFg/AMNe9nnlWgU=";
   };
 
   nativeBuildInputs = [
@@ -150,6 +142,22 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ];
 
+  buildInputs = [
+    apple-sdk_26
+  ];
+
+  postPatch = ''
+    # Requires the macOS 27 SDK, whose Swift interfaces are too new for our Swift
+    substituteInPlace Rectangle/AppDelegate.swift \
+      --replace-fail "newMenuItem.preferredImageVisibility = .visible" ""
+
+    # Annotate the closure type, otherwise the type checker times out
+    substituteInPlace Rectangle/MultiWindow/GridTiling.swift \
+      --replace-fail \
+        "let candidates = (0..<stages.count).map { step in" \
+        "let candidates = (0..<stages.count).map { (step: Int) -> Int in"
+  '';
+
   dontConfigure = true;
 
   buildPhase = ''
@@ -216,14 +224,6 @@ stdenv.mkDerivation (finalAttrs: {
       -Xlinker -rpath -Xlinker "@executable_path/../Frameworks" \
       "''${rectSwiftFiles[@]}" -o "$buildDir/Rectangle"
 
-    nixLog "compiling RectangleLauncher"
-    swiftc "''${commonSwiftFlags[@]}" -emit-executable \
-      -module-name RectangleLauncher \
-      -parse-as-library \
-      -framework AppKit \
-      RectangleLauncher/AppDelegate.swift \
-      -o "$buildDir/RectangleLauncher"
-
     runHook postBuild
   '';
 
@@ -284,15 +284,6 @@ stdenv.mkDerivation (finalAttrs: {
       --app-icon AppIcon --output-partial-info-plist /dev/null \
       Rectangle/Assets.xcassets
 
-    # RectangleLauncher.app
-    ${mkAppBundle {
-      name = "RectangleLauncher";
-      binary = "$buildDir/RectangleLauncher";
-      sourceDir = "RectangleLauncher";
-      plist = launcherInfoPlist;
-      destDir = "$app/Contents/Library/LoginItems";
-    }}
-
     makeWrapper "$app/Contents/MacOS/Rectangle" "$out/bin/rectangle"
 
     runHook postInstall
