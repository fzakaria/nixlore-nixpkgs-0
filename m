From: "Andrew Plaza" <github@andrewplaza.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] apple-sdk: iOS cross-compilation support
Date: Tue, 21 Apr 2026 14:27:24 +0000
Message-ID: <512100.patch.86cc007b3c38@nixpkgs.nixlore.dev>
In-Reply-To: <512100@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100/commits/86cc007b3c38a562992655a562d79287f4c979e6
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extract the iOS SDK from a host Xcode (fetch-ios-sdk.nix), pick the
platform from hostPlatform.xcodePlatform, propagate common inputs on iOS.
---
 .../apple-sdk/common/derivation-options.nix   | 10 +++--
 .../ap/apple-sdk/common/fetch-ios-sdk.nix     | 41 +++++++++++++++++++
 .../ap/apple-sdk/common/propagate-inputs.nix  |  8 ++--
 .../ap/apple-sdk/common/propagate-xcrun.nix   |  3 +-
 pkgs/by-name/ap/apple-sdk/package.nix         | 34 +++++++++++----
 .../ap/apple-sdk/setup-hooks/sdk-hook.sh      |  3 +-
 6 files changed, 83 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/by-name/ap/apple-sdk/common/fetch-ios-sdk.nix

diff --git a/pkgs/by-name/ap/apple-sdk/common/derivation-options.nix b/pkgs/by-name/ap/apple-sdk/common/derivation-options.nix
index 9c99206a59e3..14fed7e0183a 100644
--- a/pkgs/by-name/ap/apple-sdk/common/derivation-options.nix
+++ b/pkgs/by-name/ap/apple-sdk/common/derivation-options.nix
@@ -1,13 +1,17 @@
-{ lib, config }:
+{
+  lib,
+  config,
+  sdkPlatform,
+}:
 
 self: super: {
   preBuild = super.preBuild or "" + ''
-    platformPath=$out/Platforms/MacOSX.platform
+    platformPath=$out/Platforms/${sdkPlatform}.platform
     sdkpath=$platformPath/Developer/SDKs
   '';
 
   preInstall = super.preInstall or "" + ''
-    platformPath=$out/Platforms/MacOSX.platform
+    platformPath=$out/Platforms/${sdkPlatform}.platform
     sdkpath=$platformPath/Developer/SDKs
   '';
 }
diff --git a/pkgs/by-name/ap/apple-sdk/common/fetch-ios-sdk.nix b/pkgs/by-name/ap/apple-sdk/common/fetch-ios-sdk.nix
new file mode 100644
index 000000000000..f3aa00252c31
--- /dev/null
+++ b/pkgs/by-name/ap/apple-sdk/common/fetch-ios-sdk.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenvNoCC,
+  buildPackages,
+}:
+
+{
+  sdkPlatform,
+  version,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "${sdkPlatform}-SDK";
+  inherit version;
+
+  src = buildPackages.darwin.xcode;
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    sdkPath="Contents/Developer/Platforms/${sdkPlatform}.platform/Developer/SDKs/${sdkPlatform}.sdk"
+
+    # Extract the iOS SDK from the nested Xcode.app such that it
+    # matches the fetched macOS SDKs
+    if [ ! -d "$sdkPath" ]; then
+      echo "Error: iOS SDK not found at $sdkPath in Xcode.app"
+      echo "Available platforms:"
+      ls -la Contents/Developer/Platforms/ || true
+      exit 1
+    fi
+
+    mkdir -p "$out"
+    cp -rd "$sdkPath"/* "$out/"
+    rm -rf "$out/usr/bin" "$out/usr/share" 2>/dev/null || true
+
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/by-name/ap/apple-sdk/common/propagate-inputs.nix b/pkgs/by-name/ap/apple-sdk/common/propagate-inputs.nix
index f6e9cf4e2ef2..8585b34f65e5 100644
--- a/pkgs/by-name/ap/apple-sdk/common/propagate-inputs.nix
+++ b/pkgs/by-name/ap/apple-sdk/common/propagate-inputs.nix
@@ -2,12 +2,10 @@
   lib,
   cups,
   darwin,
-  db,
   libiconv,
   ncurses,
   stdenv,
   stdenvNoCC,
-  xcbuild,
 }:
 
 let
@@ -28,7 +26,11 @@ let
     buildInputs = [ darwin.libresolv ]; # The `configure` script requires libresolv headers.
 
     # CUPS’s configure script fails to find `ar` when cross-compiling.
-    configureFlags = [ "ac_cv_path_AR=${stdenv.cc.targetPrefix}ar" ];
+    configureFlags = [
+      "ac_cv_path_AR=${stdenv.cc.targetPrefix}ar"
+    ]
+    # headers-only install, ios cross-compile cannot find tls libraries.
+    ++ lib.optional stdenv.hostPlatform.isiOS "--with-tls=no";
 
     installTargets = [ "install-headers" ];
 
diff --git a/pkgs/by-name/ap/apple-sdk/common/propagate-xcrun.nix b/pkgs/by-name/ap/apple-sdk/common/propagate-xcrun.nix
index ff0094df60e0..e65f2dac7a7e 100644
--- a/pkgs/by-name/ap/apple-sdk/common/propagate-xcrun.nix
+++ b/pkgs/by-name/ap/apple-sdk/common/propagate-xcrun.nix
@@ -4,12 +4,13 @@
   stdenv,
   stdenvNoCC,
   sdkVersion,
+  sdkPlatform,
 }:
 
 let
   plists = import ./plists.nix {
     inherit lib stdenvNoCC sdkVersion;
-    xcodePlatform = if stdenvNoCC.hostPlatform.isMacOS then "MacOSX" else "iPhoneOS";
+    xcodePlatform = sdkPlatform;
   };
   inherit (pkgsBuildHost) darwin cctools xcbuild;
 in
diff --git a/pkgs/by-name/ap/apple-sdk/package.nix b/pkgs/by-name/ap/apple-sdk/package.nix
index 04a0fdee1e0a..6a2586b87608 100644
--- a/pkgs/by-name/ap/apple-sdk/package.nix
+++ b/pkgs/by-name/ap/apple-sdk/package.nix
@@ -17,6 +17,7 @@ in
 
   # Required by various phases
   callPackage,
+  buildPackages,
   jq,
   llvm,
 }:
@@ -28,11 +29,15 @@ let
   sdkVersion = sdkInfo.version;
 
   fetchSDK = callPackage ./common/fetch-sdk.nix { };
+  sdkPlatform =
+    if stdenv.hostPlatform.xcodePlatform != null then stdenv.hostPlatform.xcodePlatform else "MacOSX";
 
   phases = lib.composeManyExtensions (
-    [
+    lib.optionals stdenv.hostPlatform.isMacOS [
       (callPackage ./common/add-core-symbolication.nix { })
-      (callPackage ./common/derivation-options.nix { })
+    ]
+    ++ [
+      (callPackage ./common/derivation-options.nix { inherit sdkPlatform; })
       (callPackage ./common/passthru-private-frameworks.nix { inherit sdkVersion; })
       (callPackage ./common/passthru-source-release-files.nix { })
       (callPackage ./common/remove-disallowed-packages.nix { })
@@ -41,7 +46,7 @@ let
     # Avoid infinite recursions by not propagating certain packages, so they can themselves build with the SDK.
     ++ lib.optionals (!enableBootstrap) [
       (callPackage ./common/propagate-inputs.nix { })
-      (callPackage ./common/propagate-xcrun.nix { inherit sdkVersion; })
+      (callPackage ./common/propagate-xcrun.nix { inherit sdkVersion sdkPlatform; })
     ]
     # This has to happen last.
     ++ [
@@ -54,7 +59,14 @@ stdenvNoCC.mkDerivation (
     pname = "apple-sdk";
     inherit (sdkInfo) version;
 
-    src = fetchSDK sdkInfo;
+    src =
+      if stdenv.hostPlatform.isiOS then
+        (callPackage ./common/fetch-ios-sdk.nix { }) {
+          inherit sdkPlatform;
+          version = sdkVersion;
+        }
+      else
+        fetchSDK sdkInfo;
 
     dontConfigure = true;
 
@@ -72,13 +84,17 @@ stdenvNoCC.mkDerivation (
           "--subst-var-by"
           "sdkVersion"
           (lib.escapeShellArgs (lib.splitVersion sdkVersion))
+          "--subst-var-by"
+          "sdkPlatform"
+          (lib.escapeShellArgs (lib.splitVersion sdkPlatform))
+
         ];
       })
     ];
 
     installPhase =
       let
-        sdkName = "MacOSX${lib.versions.majorMinor sdkVersion}.sdk";
+        sdkName = "${sdkPlatform}${lib.versions.majorMinor sdkVersion}.sdk";
         sdkMajor = lib.versions.major sdkVersion;
       in
       ''
@@ -87,8 +103,8 @@ stdenvNoCC.mkDerivation (
         mkdir -p "$sdkpath"
 
         cp -rd . "$sdkpath/${sdkName}"
-        ln -s "${sdkName}" "$sdkpath/MacOSX${sdkMajor}.sdk"
-        ln -s "${sdkName}" "$sdkpath/MacOSX.sdk"
+        ln -s "${sdkName}" "$sdkpath/${sdkPlatform}${sdkMajor}.sdk"
+        ln -s "${sdkName}" "$sdkpath/${sdkPlatform}.sdk"
 
         # Swift adds these locations to its search paths. Avoid spurious warnings by making sure they exist.
         mkdir -p "$platformPath/Developer/Library/Frameworks"
@@ -99,7 +115,9 @@ stdenvNoCC.mkDerivation (
       '';
 
     passthru = {
-      sdkroot = finalAttrs.finalPackage + "/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk";
+      sdkroot =
+        finalAttrs.finalPackage + "/Platforms/${sdkPlatform}.platform/Developer/SDKs/${sdkPlatform}.sdk";
+
       tests = callPackage ./tests { };
     };
 
diff --git a/pkgs/by-name/ap/apple-sdk/setup-hooks/sdk-hook.sh b/pkgs/by-name/ap/apple-sdk/setup-hooks/sdk-hook.sh
index 62fa8b339a71..016d12f0023e 100644
--- a/pkgs/by-name/ap/apple-sdk/setup-hooks/sdk-hook.sh
+++ b/pkgs/by-name/ap/apple-sdk/setup-hooks/sdk-hook.sh
@@ -4,6 +4,7 @@ getHostRole
 local sdkVersionVar=NIX_APPLE_SDK_VERSION${role_post}
 local developerDirVar=DEVELOPER_DIR${role_post}
 
+local platformVar=(@sdkPlatform@)
 local sdkVersionArr=(@sdkVersion@)
 local sdkVersion
 sdkVersion=$(printf "%02d%02d%02d" "${sdkVersionArr[0]-0}" "${sdkVersionArr[1]-0}" "${sdkVersionArr[2]-0}")
@@ -11,7 +12,7 @@ sdkVersion=$(printf "%02d%02d%02d" "${sdkVersionArr[0]-0}" "${sdkVersionArr[1]-0
 if [ "$sdkVersion" -gt "${!sdkVersionVar-000000}" ]; then
     export "$developerDirVar"='@out@'
     export "$sdkVersionVar"="$sdkVersion"
-    export "SDKROOT${role_post}"="${!developerDirVar}/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk"
+    export "SDKROOT${role_post}"="${!developerDirVar}/Platforms/${platformVar}.platform/Developer/SDKs/${platformVar}.sdk"
 fi
 
 unset -v role_post developerDirVar sdkVersion sdkVersionArr sdkVersionVar
