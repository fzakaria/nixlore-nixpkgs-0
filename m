From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] buildFlutterApplication: properly expand flutterFlags and flutterBuildFlags
Date: Sat, 05 Dec 2026 23:03:59 +0000
Message-ID: <598128.patch.c82b45ba617e@nixpkgs.nixlore.dev>
In-Reply-To: <598128@nixpkgs.nixlore.dev>
References: <598128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598128/commits/c82b45ba617e23e56583a2d576cb6d31d500dd7b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flutter/build-support/build-flutter-application.nix   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
index 06514735c87a..aecebcbae218 100644
--- a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
+++ b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
@@ -102,8 +102,8 @@ lib.extendMkDerivation {
           }/bin/dart"
 
           export HOME="$NIX_BUILD_TOP"
-          flutter config $flutterFlags --no-analytics &>/dev/null # mute first-run
-          flutter config $flutterFlags --enable-linux-desktop >/dev/null
+          flutter config "''${flutterFlags[@]}" --no-analytics &>/dev/null # mute first-run
+          flutter config "''${flutterFlags[@]}" --enable-linux-desktop >/dev/null
         '';
 
         pubGetScript =
@@ -206,7 +206,7 @@ lib.extendMkDerivation {
 
             mkdir -p build/flutter_assets/fonts
 
-            flutter build linux -v --split-debug-info="$debug" $flutterBuildFlags
+            flutter build linux -v --split-debug-info="$debug" "''${flutterBuildFlags[@]}"
 
             runHook postBuild
           '';
@@ -275,7 +275,7 @@ lib.extendMkDerivation {
 
             mkdir -p build/flutter_assets/fonts
 
-            flutter build web -v $flutterBuildFlags
+            flutter build web -v "''${flutterBuildFlags[@]}"
 
             runHook postBuild
           '';
