From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flutter: remove rec
Date: Wed, 13 Aug 2025 08:33:03 +0000
Message-ID: <433311.patch.02a40a83dea3@nixpkgs.nixlore.dev>
In-Reply-To: <433311@nixpkgs.nixlore.dev>
References: <433311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433311/commits/02a40a83dea39f4e598522d08ec9b5fa3c0ea9ea
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flutter/build-support/build-flutter-application.nix  | 5 ++++-
 pkgs/development/compilers/flutter/default.nix           | 2 +-
 pkgs/development/compilers/flutter/flutter-tools.nix     | 9 +++++----
 3 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
index 69c776102d7d..3b8c1941dfc6 100644
--- a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
+++ b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
@@ -39,7 +39,7 @@ let
   ++ flutterFlags;
 
   builderArgs =
-    rec {
+    let
       universal = args // {
         inherit flutterMode flutterFlags flutterBuildFlags;
 
@@ -125,6 +125,9 @@ let
           fi
         '';
       };
+    in
+    {
+      inherit universal;
 
       linux = universal // {
         outputs = universal.outputs or [ ] ++ [ "debug" ];
diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
index 192b6e61fd06..32e7581df049 100644
--- a/pkgs/development/compilers/flutter/default.nix
+++ b/pkgs/development/compilers/flutter/default.nix
@@ -96,7 +96,7 @@ let
     in
     (mkCustomFlutter args).overrideAttrs (
       prev: next: {
-        passthru = next.passthru // rec {
+        passthru = next.passthru // {
           inherit wrapFlutter mkCustomFlutter mkFlutter;
           buildFlutterApplication = callPackage ./build-support/build-flutter-application.nix {
             flutter = wrapFlutter (mkCustomFlutter args);
diff --git a/pkgs/development/compilers/flutter/flutter-tools.nix b/pkgs/development/compilers/flutter/flutter-tools.nix
index 4eb71e2afabe..00db44021a8c 100644
--- a/pkgs/development/compilers/flutter/flutter-tools.nix
+++ b/pkgs/development/compilers/flutter/flutter-tools.nix
@@ -27,14 +27,16 @@ let
       content_hash = "1111111111111111111111111111111111111111";
     };
   };
+
+  dartEntryPoints."flutter_tools.snapshot" = "bin/flutter_tools.dart";
 in
-buildDartApplication.override { inherit dart; } rec {
+buildDartApplication.override { inherit dart; } {
   pname = "flutter-tools";
-  inherit version;
+  inherit version dartEntryPoints;
   dartOutputType = "jit-snapshot";
 
   src = flutterSrc;
-  sourceRoot = "${src.name}/packages/flutter_tools";
+  sourceRoot = "${flutterSrc.name}/packages/flutter_tools";
   postUnpack = ''chmod -R u+w "$NIX_BUILD_TOP/source"'';
 
   inherit patches;
@@ -69,7 +71,6 @@ buildDartApplication.override { inherit dart; } rec {
     ln -s '${dart}' "$FLUTTER_ROOT/bin/cache/dart-sdk"
   '';
 
-  dartEntryPoints."flutter_tools.snapshot" = "bin/flutter_tools.dart";
   dartCompileFlags = [ "--define=NIX_FLUTTER_HOST_PLATFORM=${systemPlatform}" ];
 
   # The Dart wrapper launchers are useless for the Flutter tool - it is designed
