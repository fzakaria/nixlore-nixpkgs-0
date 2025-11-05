From: "qzylinra" <225773816+qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] flutter: remove unused code
Date: Wed, 05 Nov 2025 21:35:08 +0000
Message-ID: <458949.patch.a6e446d5cf3f@nixpkgs.nixlore.dev>
In-Reply-To: <458949@nixpkgs.nixlore.dev>
References: <458949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458949/commits/a6e446d5cf3f68273c9ef05979f0ddab95d751ba
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flutter/artifacts/fetch-artifacts.nix     |  4 ---
 .../compilers/flutter/engine/package.nix      |  2 +-
 .../compilers/flutter/engine/source.nix       | 19 +++-----------
 .../development/compilers/flutter/flutter.nix |  6 +----
 .../flutter/update/get-artifact-hashes.nix.in |  5 ++--
 .../flutter/update/get-engine-hashes.nix.in   |  2 +-
 .../flutter/update/get-pubspec-lock.nix.in    | 25 +++++++++++++------
 7 files changed, 26 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix b/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix
index e7a9cfc9be13..c26fa0a73d2d 100644
--- a/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix
+++ b/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix
@@ -73,8 +73,6 @@ runCommand "flutter-artifacts-${flutterPlatform}-${systemPlatform}"
       lndir -silent '${flutter'}' "$FLUTTER_ROOT"
       rm --recursive --force "$FLUTTER_ROOT/bin/cache"
       mkdir "$FLUTTER_ROOT/bin/cache"
-    ''
-    + lib.optionalString (lib.versionAtLeast flutter'.version "3.26") ''
       mkdir "$FLUTTER_ROOT/bin/cache/dart-sdk"
       lndir -silent '${flutter'}/bin/cache/dart-sdk' "$FLUTTER_ROOT/bin/cache/dart-sdk"
     ''
@@ -94,8 +92,6 @@ runCommand "flutter-artifacts-${flutterPlatform}-${systemPlatform}"
         }
 
       rm --recursive --force "$FLUTTER_ROOT/bin/cache/lockfile"
-    ''
-    + lib.optionalString (lib.versionAtLeast flutter'.version "3.26") ''
       rm --recursive --force "$FLUTTER_ROOT/bin/cache/dart-sdk"
     ''
     + ''
diff --git a/pkgs/development/compilers/flutter/engine/package.nix b/pkgs/development/compilers/flutter/engine/package.nix
index a1e5e73f0338..5814d29084a2 100644
--- a/pkgs/development/compilers/flutter/engine/package.nix
+++ b/pkgs/development/compilers/flutter/engine/package.nix
@@ -306,7 +306,7 @@ stdenv.mkDerivation (finalAttrs: {
     export TERM=dumb
   ''
   # ValueError: ZIP does not support timestamps before 1980
-  + lib.optionalString (lib.versionAtLeast flutterVersion "3.29") ''
+  + ''
     substituteInPlace src/flutter/build/zip.py \
       --replace-fail "zipfile.ZipFile(args.output, 'w', zipfile.ZIP_DEFLATED)" "zipfile.ZipFile(args.output, 'w', zipfile.ZIP_DEFLATED, strict_timestamps=False)"
   ''
diff --git a/pkgs/development/compilers/flutter/engine/source.nix b/pkgs/development/compilers/flutter/engine/source.nix
index acaa5b8be747..1d90f21c89c0 100644
--- a/pkgs/development/compilers/flutter/engine/source.nix
+++ b/pkgs/development/compilers/flutter/engine/source.nix
@@ -91,22 +91,9 @@ runCommand "flutter-engine-source-${version}-${buildPlatform.system}-${targetPla
       export -f clean_git
       export -f make_deterministic_repo
 
-    ''
-    + (
-      if lib.versionAtLeast flutterVersion "3.29" then
-        ''
-          mkdir --parents source
-          cp ${gclient} source/.gclient
-          cd source
-        ''
-      else
-        ''
-          mkdir --parents $out
-          cp ${gclient} $out/.gclient
-          cd $out
-        ''
-    )
-    + ''
+      mkdir --parents source
+      cp ${gclient} source/.gclient
+      cd source
       export PATH=$PATH:${tools.depot_tools}
       python3 ${tools.depot_tools}/gclient.py sync --no-history --shallow --nohooks -j $NIX_BUILD_CORES
     ''
diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index 3a5dc51d4fb8..40ad7183b9f8 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -3,11 +3,7 @@
   version,
   engineVersion,
   engineHashes ? { },
-  engineUrl ?
-    if lib.versionAtLeast version "3.29" then
-      "https://github.com/flutter/flutter.git@${engineVersion}"
-    else
-      "https://github.com/flutter/engine.git@${engineVersion}",
+  engineUrl ? "https://github.com/flutter/flutter.git@${engineVersion}",
   enginePatches ? [ ],
   engineRuntimeModes ? [
     "release"
diff --git a/pkgs/development/compilers/flutter/update/get-artifact-hashes.nix.in b/pkgs/development/compilers/flutter/update/get-artifact-hashes.nix.in
index 33693b2bae1b..8edff6a2e876 100644
--- a/pkgs/development/compilers/flutter/update/get-artifact-hashes.nix.in
+++ b/pkgs/development/compilers/flutter/update/get-artifact-hashes.nix.in
@@ -32,9 +32,8 @@ let
       systemPlatform:
       callPackage "${nixpkgsRoot}/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix" {
         flutter = flutterPackages."v${flutterCompactVersion}";
-        inherit flutterPlatform;
-        inherit systemPlatform;
-        hash = lib.fakeSha256;
+        inherit flutterPlatform systemPlatform;
+        hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
       }
     ) systemPlatforms)
   ) [ ] flutterPlatforms;
diff --git a/pkgs/development/compilers/flutter/update/get-engine-hashes.nix.in b/pkgs/development/compilers/flutter/update/get-engine-hashes.nix.in
index 2e33ae5cd2d1..c96a7b9adad2 100644
--- a/pkgs/development/compilers/flutter/update/get-engine-hashes.nix.in
+++ b/pkgs/development/compilers/flutter/update/get-engine-hashes.nix.in
@@ -25,7 +25,7 @@ let
         flutterVersion = version;
         version = engineVersion;
         url = "https://github.com/flutter/flutter.git@${engineVersion}";
-        hashes."${buildPlatform}"."${targetPlatform}" = lib.fakeSha256;
+        hashes."${buildPlatform}"."${targetPlatform}" = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
       }
     ) systemPlatforms)
   ) [ ] systemPlatforms;
diff --git a/pkgs/development/compilers/flutter/update/get-pubspec-lock.nix.in b/pkgs/development/compilers/flutter/update/get-pubspec-lock.nix.in
index 0060b81c98c6..e4894dffeff3 100644
--- a/pkgs/development/compilers/flutter/update/get-pubspec-lock.nix.in
+++ b/pkgs/development/compilers/flutter/update/get-pubspec-lock.nix.in
@@ -2,29 +2,40 @@
   flutterPackages,
   stdenv,
   cacert,
+  writableTmpDirAsHomeHook,
 }:
 let
   flutterCompactVersion = "@flutter_compact_version@";
   inherit (flutterPackages."v${flutterCompactVersion}") dart;
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   name = "pubspec-lock";
   src = @flutter_src@;
 
-  nativeBuildInputs = [ dart ];
+  sourceRoot = "${finalAttrs.src.name}/packages/flutter_tools";
+
+  nativeBuildInputs = [
+    dart
+    writableTmpDirAsHomeHook
+  ];
 
   outputHashAlgo = "sha256";
   outputHashMode = "recursive";
   outputHash = "@hash@";
 
   buildPhase = ''
-    cd ./packages/flutter_tools
+    runHook preBuild
+
+    dart --root-certs-file=${cacert}/etc/ssl/certs/ca-bundle.crt pub get -verbose
 
-    export HOME="$(mktemp -d)"
-    dart --root-certs-file=${cacert}/etc/ssl/certs/ca-bundle.crt pub get -v
+    runHook postBuild
   '';
 
   installPhase = ''
-    cp -r ./pubspec.lock $out
+    runHook preInstall
+
+    cp pubspec.lock $out
+
+    runHook postInstall
   '';
-}
+})
