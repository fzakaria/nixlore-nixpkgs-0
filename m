From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter: add stamp file
Date: Tue, 07 Apr 2026 11:18:00 +0000
Message-ID: <507570.patch.21d807357b46@nixpkgs.nixlore.dev>
In-Reply-To: <507570@nixpkgs.nixlore.dev>
References: <507570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507570/commits/21d807357b46ddea393e09c0695ac9a5d7aeee2f
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/flutter/flutter.nix | 39 +++++++++++++++----
 .../compilers/flutter/host-artifacts.nix      | 21 ++++++----
 pkgs/development/compilers/flutter/scope.nix  |  2 +
 pkgs/development/compilers/flutter/stamps.nix | 26 +++++++++++++
 4 files changed, 72 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/development/compilers/flutter/stamps.nix

diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index eaa6ef2f5bf3..2dba6ac308a9 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -1,5 +1,6 @@
 {
   scope,
+  stamps,
   lib,
   stdenv,
   dart,
@@ -191,7 +192,10 @@ stdenv.mkDerivation (finalAttrs: {
           channel = channel;
           repositoryUrl = "https://github.com/flutter/flutter.git";
           frameworkRevision = "nixpkgs000000000000000000000000000000000";
+          engineContentHash = "nixpkgs000000000000000000000000000000000";
           frameworkCommitDate = "1970-01-01 00:00:00";
+          engineCommitDate = "1970-01-01 00:00:00";
+          engineBuildDate = "1970-01-01 00:00:00";
           engineRevision = engineVersion;
           dartSdkVersion = dartVersion;
         };
@@ -199,18 +203,31 @@ stdenv.mkDerivation (finalAttrs: {
     } bin/cache/flutter.version.json
     jq --arg version "$(jq --raw-output .version ${dart}/bin/resources/devtools/version.json)" '. + {devToolsVersion: $version}' bin/cache/flutter.version.json | sponge bin/cache/flutter.version.json
     echo "${engineVersion}" > bin/cache/engine.stamp
+    touch bin/cache/engine.realm
+    cp ${
+      writeTextFile {
+        name = "engine_stamp.json";
+        text = builtins.toJSON {
+          content_hash = "nixpkgs000000000000000000000000000000000";
+          git_revision = "nixpkgs000000000000000000000000000000000";
+          build_date = "1970-01-01 00:00:00";
+          build_time_ms = 0;
+          git_revision_date = "1970-01-01 00:00:00";
+        };
+      }
+    } bin/cache/engine_stamp.json
+    ${lib.concatStringsSep "" (
+      lib.mapAttrsToList (name: value: ''
+        echo "${value}" > bin/cache/${name}
+      '') stamps
+    )}
   ''
   # Suppress a small error now that `.gradle`'s location changed.
   # Location changed because of the patch "gradle-flutter-tools-wrapper.patch".
   + ''
     mkdir --parents packages/flutter_tools/gradle/.gradle
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
+  ''
+  + ''
     ${lib.concatMapStrings (artifact: ''
       ${lib.optionalString (
         artifact.target == "bin/cache/flutter_web_sdk"
@@ -250,6 +267,12 @@ stdenv.mkDerivation (finalAttrs: {
       fi
     '') artifacts}
 
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
     cp --recursive . $out
     ln --symbolic --force ${dart} $out/bin/cache/dart-sdk
   ''
@@ -315,7 +338,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     $out/bin/flutter config --android-studio-dir $HOME
     $out/bin/flutter config --android-sdk $HOME
-    $out/bin/flutter --version | fgrep --quiet '${builtins.substring 0 10 engineVersion}'
+    $out/bin/flutter --version | grep -F --quiet '${builtins.substring 0 10 engineVersion}'
 
     runHook postInstallCheck
   '';
diff --git a/pkgs/development/compilers/flutter/host-artifacts.nix b/pkgs/development/compilers/flutter/host-artifacts.nix
index 444e5cabd764..d81c08aca440 100644
--- a/pkgs/development/compilers/flutter/host-artifacts.nix
+++ b/pkgs/development/compilers/flutter/host-artifacts.nix
@@ -9,6 +9,7 @@
   fetchurl,
   hostPlatform ? stdenv.hostPlatform,
   supportedTargetFlutterPlatforms,
+  stamps,
 }:
 
 let
@@ -33,12 +34,12 @@ let
   artifacts = {
     universal = [
       {
-        path = "flutter/fonts/3012db47f3130e62f7cc0beabff968a33cbec8d8/fonts.zip";
+        path = lib.removePrefix "flutter_infra_release/" stamps."material_fonts.stamp";
         target = "bin/cache/artifacts/material_fonts";
         hash = "sha256-5W+o6btFif3pZL495FHz5bJR5KHq+x3JjZSt0DTdWoY=";
       }
       {
-        path = "gradle-wrapper/fd5c1f2c013565a3bea56ada6df9d2b8e96d56aa/gradle-wrapper.tgz";
+        path = lib.removePrefix "flutter_infra_release/" stamps."gradle_wrapper.stamp";
         target = "bin/cache/artifacts/gradle_wrapper";
         hash = "sha256-MelCi68aKy9IXxEQxYmfhSZJsz1Goumwf50XdS1QGQo=";
       }
@@ -179,32 +180,36 @@ let
         target = "bin/cache/artifacts/engine/ios-release";
       }
       {
-        path = "ios-usb-dependencies/libimobiledevice/0bf0f9e941c85d06ce4b5909d7a61b3a4f2a6a05/libimobiledevice.zip";
+        path = "ios-usb-dependencies/libimobiledevice/${
+          stamps."libimobiledevice.stamp"
+        }/libimobiledevice.zip";
         target = "bin/cache/artifacts/libimobiledevice";
         hash = "sha256-EPzWDY5SYegep6DB9ESd/ApklzLtE8reEllMUPzmkLg=";
       }
       {
-        path = "ios-usb-dependencies/libusbmuxd/19d6bec393c9f9b31ccb090059f59268da32e281/libusbmuxd.zip";
+        path = "ios-usb-dependencies/libusbmuxd/${stamps."libusbmuxd.stamp"}/libusbmuxd.zip";
         target = "bin/cache/artifacts/libusbmuxd";
         hash = "sha256-RQT0Kq8rKKgokp1haASMZ8K84+M2ZbaJcs/MunZ7/L0=";
       }
       {
-        path = "ios-usb-dependencies/libplist/cf5897a71ea412ea2aeb1e2f6b5ea74d4fabfd8c/libplist.zip";
+        path = "ios-usb-dependencies/libplist/${stamps."libplist.stamp"}/libplist.zip";
         target = "bin/cache/artifacts/libplist";
         hash = "sha256-cx5758EQb/0SkrVusXGFzH2dUChzFd5dFpMKxlxKbS8=";
       }
       {
-        path = "ios-usb-dependencies/openssl/22dbb176deef7d9a80f5c94f57a4b518ea935f50/openssl.zip";
+        path = "ios-usb-dependencies/openssl/${stamps."openssl.stamp"}/openssl.zip";
         target = "bin/cache/artifacts/openssl";
         hash = "sha256-erz3j0oIZm2IqvFD41APkTgz7YZaaDReokMwGhFCsmA=";
       }
       {
-        path = "ios-usb-dependencies/libimobiledeviceglue/050ff3bf8fdab6ce53a2ddc6ae49b11b1c02a168/libimobiledeviceglue.zip";
+        path = "ios-usb-dependencies/libimobiledeviceglue/${
+          stamps."libimobiledeviceglue.stamp"
+        }/libimobiledeviceglue.zip";
         target = "bin/cache/artifacts/libimobiledeviceglue";
         hash = "sha256-4rXsfBxIaByVcIuzs05G5RergFZrgaBs1XBmu7ibwAA=";
       }
       {
-        path = "ios-usb-dependencies/ios-deploy/7a29ab0b6d611f2bf5de4b6f929a82a091866307/ios-deploy.zip";
+        path = "ios-usb-dependencies/ios-deploy/${stamps."ios-deploy.stamp"}/ios-deploy.zip";
         target = "bin/cache/artifacts/ios-deploy";
         hash = "sha256-1p6agbzur4xFai4ZzzjHp4ZvRv+VWcPygBgBYQdQ2Vw=";
       }
diff --git a/pkgs/development/compilers/flutter/scope.nix b/pkgs/development/compilers/flutter/scope.nix
index ab7369a5513d..f6907ef078b9 100644
--- a/pkgs/development/compilers/flutter/scope.nix
+++ b/pkgs/development/compilers/flutter/scope.nix
@@ -94,6 +94,8 @@ lib.makeScope newScope (
         inherit outputs;
       };
 
+    stamps = import ./stamps.nix;
+
     host-artifacts = self.callPackage ./host-artifacts.nix { };
 
     all-artifacts = self.callPackage ./all-artifacts.nix { };
diff --git a/pkgs/development/compilers/flutter/stamps.nix b/pkgs/development/compilers/flutter/stamps.nix
new file mode 100644
index 000000000000..418373895d8d
--- /dev/null
+++ b/pkgs/development/compilers/flutter/stamps.nix
@@ -0,0 +1,26 @@
+let
+  engineContentHash = "nixpkgs000000000000000000000000000000000";
+in
+{
+  "gradle_wrapper.stamp" =
+    "flutter_infra_release/gradle-wrapper/fd5c1f2c013565a3bea56ada6df9d2b8e96d56aa/gradle-wrapper.tgz";
+  "ios-deploy.stamp" = "7a29ab0b6d611f2bf5de4b6f929a82a091866307";
+  "libimobiledevice.stamp" = "0bf0f9e941c85d06ce4b5909d7a61b3a4f2a6a05";
+  "libimobiledeviceglue.stamp" = "050ff3bf8fdab6ce53a2ddc6ae49b11b1c02a168";
+  "libplist.stamp" = "cf5897a71ea412ea2aeb1e2f6b5ea74d4fabfd8c";
+  "openssl.stamp" = "22dbb176deef7d9a80f5c94f57a4b518ea935f50";
+  "material_fonts.stamp" =
+    "flutter_infra_release/flutter/fonts/3012db47f3130e62f7cc0beabff968a33cbec8d8/fonts.zip";
+  "libusbmuxd.stamp" = "19d6bec393c9f9b31ccb090059f59268da32e281";
+  "android-internal-build-artifacts.stamp" = engineContentHash;
+  "android-sdk.stamp" = engineContentHash;
+  "engine-dart-sdk.stamp" = engineContentHash;
+  "engine.stamp" = engineContentHash;
+  "flutter_sdk.stamp" = engineContentHash;
+  "flutter_web_sdk.stamp" = engineContentHash;
+  "font-subset.stamp" = engineContentHash;
+  "ios-sdk.stamp" = engineContentHash;
+  "linux-sdk.stamp" = engineContentHash;
+  "macos-sdk.stamp" = engineContentHash;
+  "engine_stamp.stamp" = engineContentHash;
+}
