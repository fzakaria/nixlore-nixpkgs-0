From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter.buildFlutterApplication: Fix `Exec format error`
Date: Sun, 17 Aug 2025 19:10:41 +0000
Message-ID: <434533.patch.52b0a7f2b4e4@nixpkgs.nixlore.dev>
In-Reply-To: <434533@nixpkgs.nixlore.dev>
References: <434533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434533/commits/52b0a7f2b4e4f8e214517f1ebd51d4b06f775169
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does NOT fix the cross compilation of flutter applications, it only
fixes one issue which should allow for better error messages
---
 .../flutter/build-support/build-flutter-application.nix    | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
index 3b8c1941dfc6..1cbec9d5ebec 100644
--- a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
+++ b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
@@ -9,8 +9,7 @@
   glib,
   flutter,
   pkg-config,
-  jq,
-  yq,
+  buildPackages,
 }:
 
 # absolutely no mac support for now
@@ -112,9 +111,9 @@ let
 
         extraPackageConfigSetup = ''
           # https://github.com/flutter/flutter/blob/3.13.8/packages/flutter_tools/lib/src/dart/pub.dart#L755
-          if [ "$('${yq}/bin/yq' '.flutter.generate // false' pubspec.yaml)" = "true" ]; then
+          if [ "$('${lib.getExe buildPackages.yq}' '.flutter.generate // false' pubspec.yaml)" = "true" ]; then
             export TEMP_PACKAGES=$(mktemp)
-            '${jq}/bin/jq' '.packages |= . + [{
+            '${lib.getExe buildPackages.jq}' '.packages |= . + [{
               name: "flutter_gen",
               rootUri: "flutter_gen",
               languageVersion: "2.12",
