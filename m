From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildFlutterApplication: add darwin support
Date: Sat, 07 Nov 2026 16:08:44 +0000
Message-ID: <584551.patch.428ee93fd5c7@nixpkgs.nixlore.dev>
In-Reply-To: <584551@nixpkgs.nixlore.dev>
References: <584551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584551/commits/428ee93fd5c71e6c41fdf5463e1825c4e9b6abba
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.1 Sol)
---
 doc/languages-frameworks/dart.section.md      |  50 +++++
 doc/redirects.json                            |   3 +
 .../dart/build-dart-application/default.nix   |   1 +
 .../hooks/dart-fixup-hook.sh                  |  17 +-
 .../build-dart-application/hooks/default.nix  |   2 +
 .../dart/pub2nix/pubspec-lock.nix             |   8 +-
 .../dart/package-source-builders/default.nix  |  20 +-
 .../file_picker/default.nix                   |   2 +-
 .../package-source-builders/fvp/default.nix   |  27 ++-
 .../media_kit/default.nix                     |   7 +-
 .../media_kit_libs_macos_video/default.nix    |  22 ++
 .../media_kit_video/default.nix               |  50 +++++
 .../sentry_flutter/default.nix                |  30 ++-
 .../sqlite3/default.nix                       | 113 ++++++-----
 .../sqlite3_flutter_libs/default.nix          |  28 ++-
 .../build-flutter-application.nix             | 188 +++++++++++++++++-
 .../flutter/build-support/setup-macos.rb      | 102 ++++++++++
 .../development/compilers/flutter/default.nix |  15 ++
 .../flutter/tests/macos-pubspec.lock.json     |  88 ++++++++
 .../compilers/flutter/tests/macos.nix         | 175 ++++++++++++++++
 20 files changed, 871 insertions(+), 77 deletions(-)
 create mode 100644 pkgs/development/compilers/dart/package-source-builders/media_kit_libs_macos_video/default.nix
 create mode 100644 pkgs/development/compilers/dart/package-source-builders/media_kit_video/default.nix
 create mode 100644 pkgs/development/compilers/flutter/build-support/setup-macos.rb
 create mode 100644 pkgs/development/compilers/flutter/tests/macos-pubspec.lock.json
 create mode 100644 pkgs/development/compilers/flutter/tests/macos.nix

diff --git a/doc/languages-frameworks/dart.section.md b/doc/languages-frameworks/dart.section.md
index 7c210ac1e4c6..dcb219cc3444 100644
--- a/doc/languages-frameworks/dart.section.md
+++ b/doc/languages-frameworks/dart.section.md
@@ -100,6 +100,9 @@ mkdir -p .dart_tool && cp --no-preserve=all "$packageConfig" .dart_tool/package_
 
 The function `buildFlutterApplication` builds Flutter applications.
 
+`targetFlutterPlatform` defaults to `"linux"` on Linux and `"macos"` on Darwin.
+It can also be set to `"web"` on either platform.
+
 See the [Dart documentation](#ssec-dart-applications) for more details on required files and arguments.
 
 `flutter` in Nixpkgs always points to `flutterPackages.stable`, which is the latest packaged version. To avoid unforeseen breakage during upgrade, packages in Nixpkgs should use a specific flutter version, such as `flutter335` and `flutter338`, instead of using `flutter` directly.
@@ -130,6 +133,53 @@ flutter335.buildFlutterApplication (finalAttrs: {
 })
 ```
 
+### macOS applications {#ssec-dart-flutter-macos}
+
+Build a macOS application from a source directory containing `pubspec.lock.json`:
+
+```nix
+{ flutter347, lib }:
+
+flutter347.buildFlutterApplication {
+  pname = "example";
+  version = "1.0.0";
+  src = ./.;
+  pubspecLock = lib.importJSON ./pubspec.lock.json;
+}
+```
+
+On Darwin, this expression builds for macOS by default, installs the application in `$out/Applications`, and creates `$out/bin/example` to launch it.
+
+To build macOS applications, you need the full Apple Xcode toolchain because Nixpkgs' `xcbuild` does not implement the commands Flutter uses, including Swift package resolution.
+Because Xcode is unfree, [enable unfree packages](#sec-allow-unfree) in your Nixpkgs configuration before building.
+Xcode also requires a manual download from Apple.
+Attempting to build the Xcode package prints a download link and instructions for importing it into the Nix store.
+The builder uses `darwin.xcode_27` by default; override the builder's `xcode` argument to select another version.
+
+For sandboxed builds, set `sandbox = relaxed` in the Nix configuration so the builder can add a sandbox rule for Xcode's access to the LaunchServices file-type database (`com.apple.lsd.mapdb`).
+Nix rejects this custom rule with `sandbox = true`.
+The build otherwise remains sandboxed; the builder does not set `__noChroot`.
+
+As with other Dart applications, supply pub dependencies through `pubspecLock`.
+For native plugin dependencies, Flutter selects CocoaPods, Swift Package Manager, or both according to the SDK and project settings.
+The builder preserves existing Podfiles, local pod declarations, and install hooks, so projects can retain their native dependency setup.
+Shared Dart package source builders connect supported plugins to Nixpkgs libraries, including MDK, mpv, and SQLite.
+For plugins that need additional native dependencies, supply those dependencies through Nix to keep builds offline.
+
+If the application's Xcode project references remote Swift packages, use `swiftPackages` to map their repository URLs to Nix-fetched source directories.
+The builder replaces those remote references with local references while preserving the selected products.
+Provide dependencies of those Swift packages locally too, so Swift Package Manager does not need to download them during the build.
+
+When adding native build steps in `preBuild`, use the Nix compiler and SDK available in that hook.
+The builder switches to the full Xcode toolchain when the Flutter build starts and targets the Nix host architecture.
+To satisfy the toolchain's minimum macOS version, the builder raises deployment targets to the minimum required by Xcode or Nix stdenv while preserving higher project targets.
+Use `flutterMode` to select a build mode other than the default `release`, as on Linux, and `flutterBuildFlags` to select project-specific flavors, such as `production`.
+The builder writes Dart debug information to the `debug` output.
+
+To sign applications without an Apple developer identity, the builder uses ad hoc signing and overrides upstream team and provisioning-profile settings while preserving application sandbox entitlements.
+For hardened applications, helpers, and app extensions, it retains hardened runtime and adds the `com.apple.security.cs.disable-library-validation` entitlement so their ad hoc signed frameworks load without an Apple Team ID.
+Applications that require provisioned Apple capabilities, such as iCloud, need a separate signing setup.
+
 ### Usage with nix-shell {#ssec-dart-flutter-nix-shell}
 
 Flutter-specific `nix-shell` usage notes are included here. See the [Dart documentation](#ssec-dart-applications-nix-shell) for general `nix-shell` instructions.
diff --git a/doc/redirects.json b/doc/redirects.json
index 817904ebb262..4a62c55ace4b 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -3397,6 +3397,9 @@
   "ssec-dart-flutter": [
     "index.html#ssec-dart-flutter"
   ],
+  "ssec-dart-flutter-macos": [
+    "index.html#ssec-dart-flutter-macos"
+  ],
   "ssec-dart-flutter-nix-shell": [
     "index.html#ssec-dart-flutter-nix-shell"
   ],
diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
index a1233007414c..4faec0718f52 100644
--- a/pkgs/build-support/dart/build-dart-application/default.nix
+++ b/pkgs/build-support/dart/build-dart-application/default.nix
@@ -84,6 +84,7 @@ lib.extendMkDerivation {
 
       pubspecLockFile = builtins.toJSON pubspecLock;
       pubspecLockData = pub2nix.readPubspecLock {
+        targetFlutterPlatform = args.targetFlutterPlatform or null;
         inherit
           src
           packageRoot
diff --git a/pkgs/build-support/dart/build-dart-application/hooks/dart-fixup-hook.sh b/pkgs/build-support/dart/build-dart-application/hooks/dart-fixup-hook.sh
index 60bd74871c92..8fc9a7dfaad2 100644
--- a/pkgs/build-support/dart/build-dart-application/hooks/dart-fixup-hook.sh
+++ b/pkgs/build-support/dart/build-dart-application/hooks/dart-fixup-hook.sh
@@ -22,12 +22,21 @@ dartFixupHook() {
         wrapProgramArgs+=("$extraWrapProgramArgs")
     fi
 
-    if [ ${#wrapProgramArgs[@]} -ne 0 ]; then
-        for f in "$out"/bin/*; do
+    for f in "$out"/bin/*; do
+        if [[ @isDarwin@ == true && -L "$f" ]]; then
+            echo "Wrapping $f..."
+            # macOS locates application resources relative to the executable
+            # path. Execute the bundle binary directly, rather than moving
+            # the symlink to bin/.name-wrapped and launching through it.
+            local executable
+            executable=$(realpath "$f")
+            unlink "$f"
+            eval "makeWrapper \"\$executable\" \"\$f\" ${wrapProgramArgs[@]}"
+        elif [ ${#wrapProgramArgs[@]} -ne 0 ]; then
             echo "Wrapping $f..."
             eval "wrapProgram \"$f\" ${wrapProgramArgs[@]}"
-        done
-    fi
+        fi
+    done
 
     echo "Finished dartFixupHook"
 }
diff --git a/pkgs/build-support/dart/build-dart-application/hooks/default.nix b/pkgs/build-support/dart/build-dart-application/hooks/default.nix
index e14dcccfef3a..af414767d17b 100644
--- a/pkgs/build-support/dart/build-dart-application/hooks/default.nix
+++ b/pkgs/build-support/dart/build-dart-application/hooks/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   makeSetupHook,
   dart,
   yq,
@@ -29,6 +30,7 @@
   } ./dart-install-hook.sh;
   dartFixupHook = makeSetupHook {
     name = "dart-fixup-hook";
+    substitutions.isDarwin = lib.boolToString stdenv.hostPlatform.isDarwin;
     meta.license = lib.licenses.mit;
   } ./dart-fixup-hook.sh;
 }
diff --git a/pkgs/build-support/dart/pub2nix/pubspec-lock.nix b/pkgs/build-support/dart/pub2nix/pubspec-lock.nix
index 2a6973c90043..8ca09a918dc2 100644
--- a/pkgs/build-support/dart/pub2nix/pubspec-lock.nix
+++ b/pkgs/build-support/dart/pub2nix/pubspec-lock.nix
@@ -32,6 +32,9 @@
   #
   # The passthru of the source derivation should be propagated.
   customSourceBuilders ? { },
+
+  # Flutter plugins can have additional native dependencies for their target.
+  targetFlutterPlatform ? null,
 }:
 
 let
@@ -134,7 +137,10 @@ let
     );
 
   sourceBuilders =
-    callPackage ../../../development/compilers/dart/package-source-builders { } // customSourceBuilders;
+    callPackage ../../../development/compilers/dart/package-source-builders {
+      inherit targetFlutterPlatform;
+    }
+    // customSourceBuilders;
 
   dependencySources = lib.filterAttrs (name: src: src != null) (
     builtins.mapAttrs (
diff --git a/pkgs/development/compilers/dart/package-source-builders/default.nix b/pkgs/development/compilers/dart/package-source-builders/default.nix
index 44e83d9a4017..480524cece6a 100644
--- a/pkgs/development/compilers/dart/package-source-builders/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/default.nix
@@ -1,4 +1,7 @@
-{ callPackage }:
+{
+  callPackage,
+  targetFlutterPlatform ? null,
+}:
 
 {
   file_picker = callPackage ./file_picker { };
@@ -7,12 +10,19 @@
   flutter_vodozemac = callPackage ./flutter_vodozemac { };
   flutter_volume_controller = callPackage ./flutter_volume_controller { };
   flutter_webrtc = callPackage ./flutter_webrtc { };
-  fvp = callPackage ./fvp { };
+  fvp = callPackage ./fvp { inherit targetFlutterPlatform; };
   handy_window = callPackage ./handy-window { };
   hotkey_manager_linux = callPackage ./hotkey_manager_linux { };
   matrix = callPackage ./matrix { };
-  media_kit = callPackage ./media_kit { };
+  media_kit = callPackage ./media_kit { inherit targetFlutterPlatform; };
   media_kit_libs_linux = callPackage ./media_kit_libs_linux { };
+  media_kit_libs_macos_video =
+    if targetFlutterPlatform == "macos" then
+      callPackage ./media_kit_libs_macos_video { }
+    else
+      ({ src, ... }: src);
+  media_kit_video =
+    if targetFlutterPlatform == "macos" then callPackage ./media_kit_video { } else ({ src, ... }: src);
   olm = callPackage ./olm { };
   pdfium_dart = callPackage ./pdfium_dart { };
   pdfium_flutter = callPackage ./pdfium_flutter { };
@@ -21,8 +31,8 @@
   rhttp = callPackage ./rhttp { };
   sentry_flutter = callPackage ./sentry_flutter { };
   sqlcipher_flutter_libs = callPackage ./sqlcipher_flutter_libs { };
-  sqlite3 = callPackage ./sqlite3 { };
-  sqlite3_flutter_libs = callPackage ./sqlite3_flutter_libs { };
+  sqlite3 = callPackage ./sqlite3 { inherit targetFlutterPlatform; };
+  sqlite3_flutter_libs = callPackage ./sqlite3_flutter_libs { inherit targetFlutterPlatform; };
   system_tray = callPackage ./system-tray { };
   super_native_extensions = callPackage ./super_native_extensions { };
   volume_controller = callPackage ./volume_controller { };
diff --git a/pkgs/development/compilers/dart/package-source-builders/file_picker/default.nix b/pkgs/development/compilers/dart/package-source-builders/file_picker/default.nix
index ca15844f3c21..a7350820d568 100644
--- a/pkgs/development/compilers/dart/package-source-builders/file_picker/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/file_picker/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation {
   inherit version src;
   inherit (src) passthru;
 
-  postPatch = lib.optionalString (lib.versionOlder version "10.3.0") ''
+  postPatch = lib.optionalString (stdenv.hostPlatform.isLinux && lib.versionOlder version "10.3.0") ''
     substituteInPlace lib/src/linux/file_picker_linux.dart \
         --replace-fail "isExecutableOnPath('zenity')" "'${lib.getExe zenity}'"
   '';
diff --git a/pkgs/development/compilers/dart/package-source-builders/fvp/default.nix b/pkgs/development/compilers/dart/package-source-builders/fvp/default.nix
index 89886d91fc30..3220d6c4b293 100644
--- a/pkgs/development/compilers/dart/package-source-builders/fvp/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/fvp/default.nix
@@ -1,6 +1,8 @@
 {
+  lib,
   stdenv,
   mdk-sdk,
+  targetFlutterPlatform ? null,
 }:
 
 { version, src, ... }:
@@ -10,16 +12,29 @@ stdenv.mkDerivation {
   inherit version src;
   inherit (src) passthru;
 
-  postPatch = ''
-    sed -i 's|.*libc++.so.1.*|${mdk-sdk}/lib/libc++.so.1|' ./linux/CMakeLists.txt
-    substituteInPlace ./linux/CMakeLists.txt \
-      --replace-fail "fvp_setup_deps()" "include(${mdk-sdk}/lib/cmake/FindMDK.cmake)"
-  '';
+  postPatch =
+    (lib.optionalString stdenv.hostPlatform.isLinux ''
+      sed -i 's|.*libc++.so.1.*|${mdk-sdk}/lib/libc++.so.1|' ./linux/CMakeLists.txt
+      substituteInPlace ./linux/CMakeLists.txt \
+        --replace-fail "fvp_setup_deps()" "include(${mdk-sdk}/lib/cmake/FindMDK.cmake)"
+    '')
+    + lib.optionalString (targetFlutterPlatform == "macos") ''
+      for podspec in darwin/fvp.podspec macos/fvp.podspec; do
+        if [ -f "$podspec" ]; then
+          sed -i "/s.dependency 'mdk'/d" "$podspec"
+          substituteInPlace "$podspec" \
+            --replace-fail "s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES' }" \
+              "s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'HEADER_SEARCH_PATHS' => '${mdk-sdk}/include', 'OTHER_LDFLAGS' => '\$(inherited) ${mdk-sdk}/lib/mdk.framework/mdk -Wl,-rpath,${mdk-sdk}/lib' }"
+        fi
+      done
+      substituteInPlace lib/src/lib.dart \
+        --replace-fail "name = 'mdk.framework/mdk';" "name = Platform.isMacOS ? '${mdk-sdk}/lib/mdk.framework/mdk' : 'mdk.framework/mdk';"
+    '';
 
   installPhase = ''
     runHook preInstall
 
-    cp -r . $out
+    cp -rL . $out
 
     runHook postInstall
   '';
diff --git a/pkgs/development/compilers/dart/package-source-builders/media_kit/default.nix b/pkgs/development/compilers/dart/package-source-builders/media_kit/default.nix
index b911224fc0b7..6586f8c0200a 100644
--- a/pkgs/development/compilers/dart/package-source-builders/media_kit/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/media_kit/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   mpv-unwrapped,
+  targetFlutterPlatform ? null,
 }:
 
 { version, src, ... }:
@@ -13,10 +14,12 @@ stdenv.mkDerivation {
 
   dontBuild = true;
 
-  postPatch = ''
+  postPatch = lib.optionalString (stdenv.hostPlatform.isLinux || targetFlutterPlatform == "macos") ''
     pushd '${src.passthru.packageRoot}'
     substituteInPlace lib/src/player/native/core/native_library.dart \
-      --replace-fail "Platform.environment['LIBMPV_LIBRARY_PATH']" '"${lib.getLib mpv-unwrapped}/lib/libmpv.so"'
+      --replace-fail "Platform.environment['LIBMPV_LIBRARY_PATH']" '"${lib.getLib mpv-unwrapped}/lib/libmpv.${
+        if stdenv.hostPlatform.isDarwin then "dylib" else "so"
+      }"'
     popd
   '';
 
diff --git a/pkgs/development/compilers/dart/package-source-builders/media_kit_libs_macos_video/default.nix b/pkgs/development/compilers/dart/package-source-builders/media_kit_libs_macos_video/default.nix
new file mode 100644
index 000000000000..230e0226e439
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-source-builders/media_kit_libs_macos_video/default.nix
@@ -0,0 +1,22 @@
+{ stdenvNoCC }:
+
+{ version, src, ... }:
+
+stdenvNoCC.mkDerivation {
+  pname = "media_kit_libs_macos_video";
+  inherit version src;
+  inherit (src) passthru;
+  dontBuild = true;
+  postPatch = ''
+    # The Dart and video plugin adapters use Nixpkgs' libmpv directly.
+    substituteInPlace '${src.passthru.packageRoot}/macos/media_kit_libs_macos_video.podspec' \
+      --replace-fail 'system("make")' ""
+    sed -i '/s.vendored_frameworks/d' \
+      '${src.passthru.packageRoot}/macos/media_kit_libs_macos_video.podspec'
+  '';
+  installPhase = ''
+    runHook preInstall
+    cp -r . "$out"
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/development/compilers/dart/package-source-builders/media_kit_video/default.nix b/pkgs/development/compilers/dart/package-source-builders/media_kit_video/default.nix
new file mode 100644
index 000000000000..edb6aa34e714
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-source-builders/media_kit_video/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenvNoCC,
+  mpv-unwrapped,
+}:
+
+{ version, src, ... }:
+
+stdenvNoCC.mkDerivation {
+  pname = "media_kit_video";
+  inherit version src;
+  inherit (src) passthru;
+  dontBuild = true;
+
+  postPatch = ''
+    pushd '${src.passthru.packageRoot}/macos'
+    mkdir -p Headers/mpv
+    cp ${lib.getDev mpv-unwrapped}/include/mpv/*.h Headers/mpv/
+    find -L Classes/plugin -name '*.swift' \
+      -exec sed -i '1i import Cocoa\nimport CoreVideo\nimport OpenGL' {} +
+    # Keep the upstream plugin sources, but use Nixpkgs' headers and library.
+    cat > media_kit_video.podspec <<'EOF_PODSPEC'
+    Pod::Spec.new do |s|
+      s.name = 'media_kit_video'
+      s.version = '0.0.1'
+      s.summary = 'Native video implementation for media_kit'
+      s.homepage = 'https://github.com/media-kit/media-kit'
+      s.license = { :file => '../LICENSE' }
+      s.author = 'media_kit contributors'
+      s.source = { :path => '.' }
+      s.platform = :osx, '10.15'
+      s.swift_version = '5.0'
+      s.dependency 'FlutterMacOS'
+      s.source_files = 'Classes/plugin/**/*.swift', 'Headers/**/*.h'
+      s.frameworks = 'Cocoa', 'CoreVideo', 'OpenGL'
+      s.pod_target_xcconfig = {
+        'DEFINES_MODULE' => 'YES',
+        'OTHER_LDFLAGS' => '$(inherited) ${lib.getLib mpv-unwrapped}/lib/libmpv.dylib'
+      }
+    end
+    EOF_PODSPEC
+    popd
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    cp -r . "$out"
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/development/compilers/dart/package-source-builders/sentry_flutter/default.nix b/pkgs/development/compilers/dart/package-source-builders/sentry_flutter/default.nix
index 5e3c2de4057f..2e869e438c1d 100644
--- a/pkgs/development/compilers/dart/package-source-builders/sentry_flutter/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/sentry_flutter/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  writeText,
 }:
 
 { version, src, ... }:
@@ -14,16 +15,37 @@ let
     fetchSubmodules = true;
     hash = "sha256-1jyJGiIrX0TsRDzAeg3IuE1Vf5STAaG8JVxdbmPMXGQ=";
   };
+  sentry-cocoa =
+    assert version == "9.30.0" || throw "sentry_flutter: missing Darwin SDK source pin for ${version}";
+    fetchFromGitHub {
+      owner = "getsentry";
+      repo = "sentry-cocoa";
+      tag = "8.58.4";
+      hash = "sha256-l2V965SYfsfh6M578/wuKVm6qz9kC7qUI8A9lCmLbhA=";
+    };
+
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sentry_flutter";
   inherit version src;
   inherit (src) passthru;
 
-  postPatch = lib.optionalString (lib.versionAtLeast version "8.10.0") ''
-    sed -i "s|GIT_REPOSITORY.*|SOURCE_DIR "${sentry-native}"|" sentry-native/sentry-native.cmake
-    sed -i '/GIT_TAG/d' sentry-native/sentry-native.cmake
-  '';
+  postPatch =
+    lib.optionalString (stdenv.hostPlatform.isLinux && lib.versionAtLeast version "8.10.0") ''
+      sed -i "s|GIT_REPOSITORY.*|SOURCE_DIR "${sentry-native}"|" sentry-native/sentry-native.cmake
+      sed -i '/GIT_TAG/d' sentry-native/sentry-native.cmake
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # Upstream SwiftPM uses a precompiled Sentry framework. CocoaPods can build
+      # the same SDK from the pinned source supplied by Nix.
+      rm macos/sentry_flutter/Package.swift
+    '';
+
+  setupHook = lib.optionalString stdenv.hostPlatform.isDarwin (
+    writeText "sentry-cocoa-hook" ''
+      export NIX_FLUTTER_COCOAPODS="''${NIX_FLUTTER_COCOAPODS:+$NIX_FLUTTER_COCOAPODS:}Sentry/HybridSDK=${sentry-cocoa}"
+    ''
+  );
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix b/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix
index 8f92004ade96..2dc685d120b3 100644
--- a/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix
@@ -4,43 +4,48 @@
   writeScript,
   fetchurl,
   sqlite,
+  sqlcipher,
+  targetFlutterPlatform ? null,
 }:
 { version, src, ... }:
 let
-  sqlcipher =
-    let
-      system-alias = {
-        aarch64-linux = "arm64.linux";
-        x86_64-linux = "x64.linux";
-      };
-    in
-    stdenv.mkDerivation {
-      name = "libsqlcipher.so";
-      src = fetchurl {
-        url = "https://github.com/simolus3/sqlite3.dart/releases/download/sqlite3-${version}/libsqlcipher.${
-          system-alias.${stdenv.hostPlatform.system} or (throw ''
-            Unsupported system for pub 'sqlite3' ('sqlcipher' dependency)
-            Please add the system alias mapping if it exists, note that you will also have to add used version hashes for that system below'')
-        }.so";
-        sha256 =
-          {
-            _3_7_0-aarch64-linux = "sha256-XzJyz2ThlbdsvsiORjJuTO2bzi4YbUuwqvC/dspnLvA=";
-            _3_7_0-x86_64-linux = "sha256-ncTXhpLnz7shUSvmBkmLknrRpxPAexho/wMEp1Sja3I=";
-            _3_5_0-aarch64-linux = "sha256-m2Op1KowdxErQ9nFa1+0TIshwjBSdXdrnlsyO4mULos=";
-            _3_5_0-x86_64-linux = "sha256-GH+3MhYXTwWD7WmEHzc8wecYcaOcCXsy93UWiEjh6Eo=";
-            _3_5_2-aarch64-linux = "sha256-LMKxM9hJXdCGytVuYSro3iYbMuDwDk6fcqvzVYHD7s0=";
-            _3_5_2-x86_64-linux = "sha256-RdsYQ+ujyR16Ip72A7u2o7uavqtDC72V26pAJAxxOAk=";
-          }
-          .${"_" + (lib.replaceStrings [ "." ] [ "_" ] version) + "-" + stdenv.hostPlatform.system}
-            or (throw ''
-              Unsupported version of pub 'sqlite3' ('sqlcipher' dependency '${version}')
-              Please add sha256 here. If the sha256
-              is the same with existing versions, add an alias here.
-            '');
+  sqlcipherLibrary =
+    if stdenv.hostPlatform.isDarwin then
+      sqlcipher
+    else
+      let
+        system-alias = {
+          aarch64-linux = "arm64.linux";
+          x86_64-linux = "x64.linux";
+        };
+      in
+      stdenv.mkDerivation {
+        name = "libsqlcipher.so";
+        src = fetchurl {
+          url = "https://github.com/simolus3/sqlite3.dart/releases/download/sqlite3-${version}/libsqlcipher.${
+            system-alias.${stdenv.hostPlatform.system} or (throw ''
+              Unsupported system for pub 'sqlite3' ('sqlcipher' dependency)
+              Please add the system alias mapping if it exists, note that you will also have to add used version hashes for that system below'')
+          }.so";
+          sha256 =
+            {
+              _3_7_0-aarch64-linux = "sha256-XzJyz2ThlbdsvsiORjJuTO2bzi4YbUuwqvC/dspnLvA=";
+              _3_7_0-x86_64-linux = "sha256-ncTXhpLnz7shUSvmBkmLknrRpxPAexho/wMEp1Sja3I=";
+              _3_5_0-aarch64-linux = "sha256-m2Op1KowdxErQ9nFa1+0TIshwjBSdXdrnlsyO4mULos=";
+              _3_5_0-x86_64-linux = "sha256-GH+3MhYXTwWD7WmEHzc8wecYcaOcCXsy93UWiEjh6Eo=";
+              _3_5_2-aarch64-linux = "sha256-LMKxM9hJXdCGytVuYSro3iYbMuDwDk6fcqvzVYHD7s0=";
+              _3_5_2-x86_64-linux = "sha256-RdsYQ+ujyR16Ip72A7u2o7uavqtDC72V26pAJAxxOAk=";
+            }
+            .${"_" + (lib.replaceStrings [ "." ] [ "_" ] version) + "-" + stdenv.hostPlatform.system}
+              or (throw ''
+                Unsupported version of pub 'sqlite3' ('sqlcipher' dependency '${version}')
+                Please add sha256 here. If the sha256
+                is the same with existing versions, add an alias here.
+              '');
+        };
+        unpackPhase = ":";
+        installPhase = "mkdir -p $out/lib && cp $src $out/lib/libsqlcipher.so";
       };
-      unpackPhase = ":";
-      installPhase = "mkdir -p $out/lib && cp $src $out/lib/libsqlcipher.so";
-    };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sqlite3";
@@ -50,26 +55,42 @@ stdenv.mkDerivation (finalAttrs: {
   setupHook = writeScript "${finalAttrs.pname}-setup-hook" ''
     sqliteFixupHook() {
       runtimeDependencies+=('${lib.getLib sqlite}')
-      ${lib.optionalString (lib.versionAtLeast version "3.5.0") "runtimeDependencies+=('${lib.getLib sqlcipher}')"}
+      ${lib.optionalString (lib.versionAtLeast version "3.5.0") "runtimeDependencies+=('${lib.getLib sqlcipherLibrary}')"}
     }
 
     preFixupHooks+=(sqliteFixupHook)
   '';
 
   postPatch =
-    if lib.versionAtLeast version "3.5.0" then
-      ''
-        substituteInPlace lib/src/hook/compile/description.dart \
-          --replace-fail "return fromGitHub(LibraryType.sqlite3);" "return LookupSystem('sqlite3');"
+    (
+      if lib.versionAtLeast version "3.5.0" then
+        ''
+          substituteInPlace lib/src/hook/compile/description.dart \
+            --replace-fail "return fromGitHub(LibraryType.sqlite3);" "return LookupSystem('${
+              if stdenv.hostPlatform.isDarwin then "${lib.getLib sqlite}/lib/libsqlite3.dylib" else "sqlite3"
+            }');"
 
-        substituteInPlace lib/src/hook/compile/description.dart \
-          --replace-fail "return fromGitHub(LibraryType.sqlcipher);" "return LookupSystem('sqlcipher');"
-      ''
-    else
-      lib.optionalString (lib.versionAtLeast version "3.2.0") ''
-        substituteInPlace lib/src/hook/description.dart \
-          --replace-fail "return PrecompiledFromGithubAssets(LibraryType.sqlite3);" "return LookupSystem('sqlite3');"
-      '';
+          substituteInPlace lib/src/hook/compile/description.dart \
+            --replace-fail "return fromGitHub(LibraryType.sqlcipher);" "return LookupSystem('${
+              if stdenv.hostPlatform.isDarwin then
+                "${lib.getLib sqlcipherLibrary}/lib/libsqlcipher.dylib"
+              else
+                "sqlcipher"
+            }');"
+        ''
+      else
+        lib.optionalString (lib.versionAtLeast version "3.2.0") ''
+          substituteInPlace lib/src/hook/description.dart \
+            --replace-fail "return PrecompiledFromGithubAssets(LibraryType.sqlite3);" "return LookupSystem('${
+              if stdenv.hostPlatform.isDarwin then "${lib.getLib sqlite}/lib/libsqlite3.dylib" else "sqlite3"
+            }');"
+        ''
+    )
+    + lib.optionalString (targetFlutterPlatform == "macos" && lib.versionOlder version "3.0.0") ''
+      substituteInPlace lib/src/ffi/load_library.dart \
+        --replace-fail 'result = DynamicLibrary.process();' "result = DynamicLibrary.open('${lib.getLib sqlite}/lib/libsqlite3.dylib');" \
+        --replace-fail "'/usr/lib/libsqlite3.dylib'" "'${lib.getLib sqlite}/lib/libsqlite3.dylib'"
+    '';
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/default.nix b/pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/default.nix
index 1a25574fe992..7506cbcd073f 100644
--- a/pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/default.nix
@@ -1,6 +1,8 @@
 {
   lib,
   stdenv,
+  sqlite,
+  targetFlutterPlatform ? null,
 }:
 
 { version, src, ... }:
@@ -10,9 +12,29 @@ stdenv.mkDerivation {
   inherit version src;
   inherit (src) passthru;
 
-  postPatch = lib.optionalString (lib.versionOlder version "0.6.0") ''
-    cp ${./CMakeLists.txt} linux/CMakeLists.txt
-  '';
+  postPatch =
+    (lib.optionalString (stdenv.hostPlatform.isLinux && lib.versionOlder version "0.6.0") ''
+      cp ${./CMakeLists.txt} linux/CMakeLists.txt
+    '')
+    + lib.optionalString (targetFlutterPlatform == "macos" && lib.versionOlder version "0.6.0") ''
+      # Adapt both upstream build definitions; Flutter selects which one to use.
+      # Preload SQLite so the app sandbox does not block a later Dart FFI dlopen.
+      for podspec in darwin/sqlite3_flutter_libs.podspec macos/sqlite3_flutter_libs.podspec; do
+        if [ -f "$podspec" ]; then
+          sed -i \
+            -e "/s.dependency 'sqlite3'/c\\    s.osx.pod_target_xcconfig = { 'OTHER_LDFLAGS' => '\$(inherited) -Wl,-needed_library,${lib.getLib sqlite}/lib/libsqlite3.dylib' }" \
+            -e "/s.dependency 'sqlite3\\//d" "$podspec"
+        fi
+      done
+      manifest=darwin/sqlite3_flutter_libs/Package.swift
+      if [ -f "$manifest" ]; then
+        sed -i '\|.package(url: "https://github.com/simolus3/CSQLite.git"|d' "$manifest"
+        substituteInPlace "$manifest" \
+          --replace-fail 'dependencies: ["CSQLite"],' 'dependencies: [],' \
+          --replace-fail 'resources: []' \
+            'resources: [], linkerSettings: [.unsafeFlags(["-Wl,-needed_library,${lib.getLib sqlite}/lib/libsqlite3.dylib"])]'
+      fi
+    '';
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
index 53ad58b8b303..c461465a4b8c 100644
--- a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
+++ b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
@@ -1,8 +1,10 @@
 {
   lib,
+  stdenv,
   callPackage,
   runCommand,
   makeWrapper,
+  writeText,
   wrapGAppsHook3,
   buildDartApplication,
   cacert,
@@ -10,16 +12,52 @@
   flutter,
   pkg-config,
   buildPackages,
+  cocoapods,
+  gitMinimal,
+  darwin,
+  rsync,
+  writeShellScriptBin,
+  xcode ? darwin.xcode_27,
 }:
 
-# absolutely no mac support for now
+let
+  defaultTargetFlutterPlatform = if stdenv.hostPlatform.isDarwin then "macos" else "linux";
+  projectRuby = cocoapods.wrappedRuby;
+  writableRsync = writeShellScriptBin "rsync" ''
+    # Embedding vendored frameworks must not preserve read-only store permissions.
+    exec ${lib.getExe rsync} --chmod=u+w "$@"
+  '';
+  podTools = writeShellScriptBin "pod" ''
+    # Flutter chooses CocoaPods only when the project or its plugins need it.
+    # Prepare its generated Podfile immediately before installation.
+    for arg in "$@"; do
+      if [ "$arg" = install ]; then
+        ${projectRuby}/bin/ruby ${./setup-macos.rb} \
+          ${lib.escapeShellArg stdenv.hostPlatform.darwinMinVersion} --podfile
+        break
+      fi
+    done
+    exec ${cocoapods}/bin/pod "$@"
+  '';
+  xcodeTools = writeShellScriptBin "xcrun" ''
+    if [ "$1" = xcodebuild ]; then
+      shift
+      # SwiftPM's sandbox cannot be nested inside the Nix sandbox.
+      exec "${xcode}/Contents/Developer/usr/bin/xcodebuild" \
+        -IDEPackageSupportDisableManifestSandbox=1 \
+        -IDEPackageSupportDisablePluginExecutionSandbox=1 "$@"
+    fi
+    exec /usr/bin/xcrun "$@"
+  '';
+in
 
 lib.extendMkDerivation {
+  excludeDrvArgNames = [ "swiftPackages" ];
   constructDrv =
     argsFn:
     let
       evalArgs = lib.fix argsFn;
-      targetFlutterPlatform = evalArgs.targetFlutterPlatform or "linux";
+      targetFlutterPlatform = evalArgs.targetFlutterPlatform or defaultTargetFlutterPlatform;
 
       minimalFlutter = flutter.override {
         supportedTargetFlutterPlatforms = [
@@ -47,8 +85,9 @@ lib.extendMkDerivation {
     finalAttrs:
     args@{
       pubGetScript ? null,
+      swiftPackages ? { },
       flutterBuildFlags ? [ ],
-      targetFlutterPlatform ? "linux",
+      targetFlutterPlatform ? defaultTargetFlutterPlatform,
       extraWrapProgramArgs ? "",
       flutterMode ? null,
       ...
@@ -67,7 +106,8 @@ lib.extendMkDerivation {
       ++ (args.flutterBuildFlags or [ ])
       ++ flutterFlags;
 
-      universal = args // {
+      universal = removeAttrs args [ "swiftPackages" ] // {
+        inherit targetFlutterPlatform;
         flutterMode = flutterMode';
         flutterFlags = flutterFlags;
         flutterBuildFlags = flutterBuildFlags';
@@ -97,7 +137,15 @@ lib.extendMkDerivation {
 
           export HOME="$NIX_BUILD_TOP"
           flutter config $flutterFlags --no-analytics &>/dev/null # mute first-run
-          flutter config $flutterFlags --enable-linux-desktop >/dev/null
+          ${lib.optionalString
+            (builtins.elem targetFlutterPlatform [
+              "linux"
+              "macos"
+            ])
+            ''
+              flutter config $flutterFlags --enable-${targetFlutterPlatform}-desktop >/dev/null
+            ''
+          }
         '';
 
         pubGetScript =
@@ -230,6 +278,136 @@ lib.extendMkDerivation {
         '';
       };
 
+      macos =
+        assert stdenv.hostPlatform.isDarwin;
+        universal
+        // {
+          outputs = (universal.outputs or [ ]) ++ [ "debug" ];
+
+          nativeBuildInputs = (universal.nativeBuildInputs or [ ]) ++ [
+            cocoapods
+            gitMinimal
+            darwin.DarwinTools
+          ];
+
+          sdkSetupScript = universal.sdkSetupScript;
+
+          # Xcode uses LaunchServices to identify .xcworkspace bundles.
+          sandboxProfile = (universal.sandboxProfile or "") + ''
+            (allow mach-lookup (global-name "com.apple.lsd.mapdb"))
+          '';
+
+          dontDartBuild = true;
+          buildPhase =
+            universal.buildPhase or ''
+              runHook preBuild
+
+              # xcbuild cannot build modern Flutter Xcode projects. Use the full
+              # Xcode toolchain, including its Swift compiler and SDK.
+              export DEVELOPER_DIR="${xcode}/Contents/Developer"
+              export PATH="${podTools}/bin:${writableRsync}/bin:${xcodeTools}/bin:$DEVELOPER_DIR/usr/bin:$DEVELOPER_DIR/Toolchains/XcodeDefault.xctoolchain/usr/bin:$PATH"
+              export NIX_FLUTTER_SWIFT_PACKAGES=${
+                writeText "flutter-swift-packages.json" (builtins.toJSON (lib.mapAttrs (_: toString) swiftPackages))
+              }
+              export SDKROOT=macosx
+              export FLUTTER_XCODE_ARCHS="''${FLUTTER_XCODE_ARCHS:-${stdenv.hostPlatform.darwinArch}}"
+              # Xcode's LD setting expects a compiler driver, whereas stdenv's
+              # LD names the linker itself. Let Xcode select its own tools.
+              unset CC CXX LD LDPLUSPLUS AR AS NM RANLIB STRIP
+              # Foundation uses the account's home directory unless this is set;
+              # Nix build users have /var/empty as their home.
+              export CFFIXED_USER_HOME="$NIX_BUILD_TOP"
+              export XDG_CACHE_HOME="$NIX_BUILD_TOP/.cache"
+              export CLANG_MODULE_CACHE_PATH="$NIX_BUILD_TOP/clang-module-cache"
+              export SWIFTPM_MODULECACHE_OVERRIDE="$NIX_BUILD_TOP/swift-module-cache"
+              export COCOAPODS_DISABLE_STATS=true
+              # Xcode projects and podspecs can contain Unicode under Nix's C locale.
+              export RUBYOPT="''${RUBYOPT:+$RUBYOPT }-EUTF-8"
+              export FLUTTER_XCODE_CODE_SIGN_IDENTITY=-
+              export FLUTTER_XCODE_CODE_SIGNING_REQUIRED=NO
+              export FLUTTER_XCODE_DEVELOPMENT_TEAM=
+              export FLUTTER_XCODE_PROVISIONING_PROFILE=
+              export FLUTTER_XCODE_PROVISIONING_PROFILE_SPECIFIER=
+              export FLUTTER_XCODE_OTHER_CODE_SIGN_FLAGS=--deep
+
+              mkdir -p build/flutter_assets/fonts "$debug"
+              ${projectRuby}/bin/ruby ${./setup-macos.rb} \
+                ${lib.escapeShellArg stdenv.hostPlatform.darwinMinVersion}
+              flutter build macos -v --split-debug-info="$debug" $flutterBuildFlags
+
+              runHook postBuild
+            '';
+
+          dontDartInstall = true;
+          installPhase =
+            universal.installPhase or ''
+              runHook preInstall
+
+              mkdir -p "$out/Applications" "$out/bin"
+              # Configuration names may contain a flavor, and bundle names need
+              # not match pname. Only inspect the top-level build products.
+              shopt -s nullglob
+              apps=(build/macos/Build/Products/*/*.app)
+              if [ "''${#apps[@]}" -ne 1 ]; then
+                echo "Expected one macOS application bundle, found ''${#apps[@]}" >&2
+                exit 1
+              fi
+              appName=$(basename "''${apps[0]}")
+              mv "''${apps[0]}" "$out/Applications/$appName"
+              executable=$(/usr/libexec/PlistBuddy -c 'Print :CFBundleExecutable' \
+                "$out/Applications/$appName/Contents/Info.plist")
+              ln -s "$out/Applications/$appName/Contents/MacOS/$executable" "$out/bin/$pname"
+
+              runHook postInstall
+            '';
+
+          doInstallCheck = universal.doInstallCheck or true;
+          installCheckPhase =
+            universal.installCheckPhase or ''
+              runHook preInstallCheck
+
+              apps=("$out/Applications/"*.app)
+              test "''${#apps[@]}" -gt 0
+              for app in "''${apps[@]}"; do
+                executable=$(/usr/libexec/PlistBuddy -c 'Print :CFBundleExecutable' "$app/Contents/Info.plist")
+                test -x "$app/Contents/MacOS/$executable"
+                /usr/bin/codesign --verify --deep --strict "$app"
+              done
+
+              runHook postInstallCheck
+            '';
+
+          postFixup =
+            (universal.postFixup or "")
+            + "\n"
+            + ''
+              # Flutter thins and edits the prebuilt engine framework. Refresh
+              # nested signatures after all fixups, preserving app entitlements.
+              for app in "$out/Applications/"*.app; do
+                /usr/bin/codesign --force --deep --sign - \
+                  --preserve-metadata=entitlements,flags,runtime "$app"
+                # Ad-hoc signatures have no Apple Team ID. Hardened apps must
+                # allow their Nix-built frameworks while retaining other flags.
+                while IFS= read -r -d "" bundle; do
+                  if /usr/bin/codesign --display --verbose "$bundle" 2>&1 | grep -q 'flags=.*runtime'; then
+                    entitlements=$(mktemp)
+                    /usr/bin/codesign --display --entitlements - --xml "$bundle" > "$entitlements" 2>/dev/null
+                    if [ ! -s "$entitlements" ]; then
+                      echo '<?xml version="1.0"?><plist version="1.0"><dict/></plist>' > "$entitlements"
+                    fi
+                    /usr/libexec/PlistBuddy -c 'Set :com.apple.security.cs.disable-library-validation true' "$entitlements" 2>/dev/null || \
+                      /usr/libexec/PlistBuddy -c 'Add :com.apple.security.cs.disable-library-validation bool true' "$entitlements"
+                    /usr/bin/codesign --force --sign - --entitlements "$entitlements" \
+                      --preserve-metadata=flags,runtime "$bundle"
+                  else
+                    /usr/bin/codesign --force --sign - \
+                      --preserve-metadata=entitlements,flags,runtime "$bundle"
+                  fi
+                done < <(find "$app" -depth -type d \( -name '*.app' -o -name '*.appex' \) -print0)
+              done
+            '';
+        };
+
       web = universal // {
         dontDartBuild = true;
         buildPhase =
diff --git a/pkgs/development/compilers/flutter/build-support/setup-macos.rb b/pkgs/development/compilers/flutter/build-support/setup-macos.rb
new file mode 100644
index 000000000000..1f3d7bfb1663
--- /dev/null
+++ b/pkgs/development/compilers/flutter/build-support/setup-macos.rb
@@ -0,0 +1,102 @@
+# Preserve the project's dependency manager configuration. Native libraries are
+# supplied by Nix; CocoaPods and SwiftPM integrate the plugins into Xcode.
+require 'json'
+require 'open3'
+require 'fileutils'
+require 'tempfile'
+require 'xcodeproj'
+
+module NixFlutterMacOS
+  def self.clamp_deployment_targets(project, minimum)
+    [project, *project.targets].each do |target|
+      target.build_configurations.each do |config|
+        current = config.build_settings['MACOSX_DEPLOYMENT_TARGET']
+        next unless current.to_s.match?(/\A\d+(\.\d+)*\z/)
+        if Gem::Version.new(current) < Gem::Version.new(minimum)
+          config.build_settings['MACOSX_DEPLOYMENT_TARGET'] = minimum
+        end
+      end
+    end
+    project.save
+  end
+end
+
+if $PROGRAM_NAME == __FILE__
+  nix_minimum = ARGV.fetch(0)
+  sdk, status = Open3.capture2('xcrun', '--sdk', 'macosx', '--show-sdk-path')
+  abort 'Could not locate the macOS SDK' unless status.success?
+  settings = JSON.parse(File.read(File.join(sdk.strip, 'SDKSettings.json')))
+  sdk_minimum = settings.fetch('SupportedTargets').fetch('macosx').fetch('MinimumDeploymentTarget')
+  minimum = [nix_minimum, sdk_minimum].max_by { |version| Gem::Version.new(version) }
+  swift_packages = JSON.parse(File.read(ENV.fetch('NIX_FLUTTER_SWIFT_PACKAGES')))
+  Dir.glob('macos/**/*.xcodeproj').each do |path|
+    project = Xcodeproj::Project.open(path)
+    project.root_object.package_references.to_a.each do |reference|
+      next unless reference.isa == 'XCRemoteSwiftPackageReference'
+      local_path = swift_packages[reference.repositoryURL]
+      next unless local_path
+      replacement = project.new(Xcodeproj::Project::Object::XCLocalSwiftPackageReference)
+      replacement.relative_path = local_path
+      project.root_object.package_references << replacement
+      project.objects.grep(Xcodeproj::Project::Object::XCSwiftPackageProductDependency).each do |product|
+        product.package = nil if product.package == reference
+      end
+      reference.remove_from_project
+    end
+    NixFlutterMacOS.clamp_deployment_targets(project, minimum)
+  end
+
+  exit unless ARGV[1] == '--podfile'
+  podfile = File.join(Dir.pwd, 'Podfile')
+  abort 'CocoaPods install requested without a Podfile' unless File.exist?(podfile)
+  original = File.binread(podfile)
+  exit if original.include?('# nixpkgs Flutter CocoaPods setup')
+
+  # Use an empty local spec repository instead of contacting the default CDN.
+  # Native dependencies of supported plugins have already been supplied by Nix.
+  root = File.join(ENV.fetch('NIX_BUILD_TOP'), 'flutter-cocoapods')
+  repo = File.join(root, 'specs')
+  FileUtils.mkdir_p(repo)
+  abort 'Could not initialize the local CocoaPods repository' unless system('git', 'init', '--quiet', repo)
+
+  # Some shared Darwin podspecs refer to Flutter as well as FlutterMacOS.
+  # This supplies metadata only, matching Flutter's own engine placeholder.
+  placeholder = File.join(root, 'Flutter')
+  FileUtils.mkdir_p(placeholder)
+  File.write(File.join(placeholder, 'Flutter.podspec.json'), JSON.generate({
+    name: 'Flutter', version: '1.0.0', summary: 'Flutter engine placeholder',
+    homepage: 'https://flutter.dev', license: {type: 'BSD'},
+    authors: {'Flutter Dev Team' => 'flutter-dev@googlegroups.com'},
+    source: {path: '.'}, platforms: {osx: minimum},
+    vendored_frameworks: 'path/to/nothing'
+  }))
+
+  # Preserve existing Podfile declarations and hooks. Atomically replace files
+  # that may have been copied with read-only permissions from the Flutter SDK.
+  Tempfile.create(['.Podfile', '.nix'], File.dirname(podfile)) do |file|
+    native_pods = ENV.fetch('NIX_FLUTTER_COCOAPODS', '').split(':').map { |entry| entry.split('=', 2) }.to_h
+    native_pods['Flutter'] = placeholder
+    registrations = native_pods.map { |name, path| "pod #{name.dump}, :path => #{path.dump}" }.join("\n")
+    file.write("# nixpkgs Flutter CocoaPods setup\nsource #{"file://#{repo}".dump}\n#{original}\n#{registrations}\n")
+    file.write <<~RUBY
+      require #{__FILE__.dump}
+      target_definitions.each_value do |target|
+        platform = target.platform
+        if platform && platform.name == :osx && Gem::Version.new(platform.deployment_target || '0') < Gem::Version.new(#{minimum.dump})
+          target.set_platform(:osx, #{minimum.dump})
+        end
+      end
+      nix_original_post_install = method(:post_install!)
+      define_singleton_method(:post_install!) do |installer|
+        nix_original_post_install.call(installer)
+        projects = [installer.pods_project, *installer.aggregate_targets.map(&:user_project)]
+        projects.concat(installer.generated_projects) if installer.respond_to?(:generated_projects)
+        projects.compact.uniq.each do |project|
+          NixFlutterMacOS.clamp_deployment_targets(project, #{minimum.dump})
+        end
+      end
+    RUBY
+    file.flush
+    File.rename(file.path, podfile)
+  end
+end
diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
index 59453eb93b8d..cbaf3ccb3435 100644
--- a/pkgs/development/compilers/flutter/default.nix
+++ b/pkgs/development/compilers/flutter/default.nix
@@ -98,6 +98,21 @@ let
           buildFlutterApplication = callPackage ./build-support/build-flutter-application.nix {
             flutter = wrapFlutter (mkCustomFlutter args);
           };
+          tests =
+            lib.optionalAttrs (stdenv.hostPlatform.isDarwin && lib.versions.majorMinor version == "3.47")
+              {
+                macos = callPackage ./tests/macos.nix {
+                  flutter347 = wrapFlutter prev.finalPackage;
+                };
+                macos-cocoapods = callPackage ./tests/macos.nix {
+                  flutter347 = wrapFlutter prev.finalPackage;
+                  pluginIntegration = "cocoapods";
+                };
+                macos-mixed = callPackage ./tests/macos.nix {
+                  flutter347 = wrapFlutter prev.finalPackage;
+                  pluginIntegration = "mixed";
+                };
+              };
         };
       }
     );
diff --git a/pkgs/development/compilers/flutter/tests/macos-pubspec.lock.json b/pkgs/development/compilers/flutter/tests/macos-pubspec.lock.json
new file mode 100644
index 000000000000..ebe5608908ff
--- /dev/null
+++ b/pkgs/development/compilers/flutter/tests/macos-pubspec.lock.json
@@ -0,0 +1,88 @@
+{
+  "packages": {
+    "characters": {
+      "dependency": "direct main",
+      "description": {
+        "name": "characters",
+        "sha256": "faf38497bda5ead2a8c7615f4f7939df04333478bf32e4173fcb06d428b5716b",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.4.1"
+    },
+    "collection": {
+      "dependency": "direct main",
+      "description": {
+        "name": "collection",
+        "sha256": "2f5709ae4d3d59dd8f7cd309b4e023046b57d8a6c82130785d2b0e5868084e76",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.19.1"
+    },
+    "flutter": {
+      "dependency": "direct main",
+      "description": "flutter",
+      "source": "sdk",
+      "version": "0.0.0"
+    },
+    "material_color_utilities": {
+      "dependency": "direct main",
+      "description": {
+        "name": "material_color_utilities",
+        "sha256": "9c337007e82b1889149c82ed242ed1cb24a66044e30979c44912381e9be4c48b",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.13.0"
+    },
+    "meta": {
+      "dependency": "direct main",
+      "description": {
+        "name": "meta",
+        "sha256": "c82594181e3312f3d0695fc95aaaf7758d75b8d4ae2bbecf223b9fd5109a059d",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.18.3"
+    },
+    "nix_legacy_plugin": {
+      "dependency": "direct main",
+      "description": {
+        "path": "legacy_plugin",
+        "relative": true
+      },
+      "source": "path",
+      "version": "0.0.1"
+    },
+    "nix_test_plugin": {
+      "dependency": "direct main",
+      "description": {
+        "path": "plugin",
+        "relative": true
+      },
+      "source": "path",
+      "version": "0.0.1"
+    },
+    "sky_engine": {
+      "dependency": "transitive",
+      "description": "flutter",
+      "source": "sdk",
+      "version": "0.0.0"
+    },
+    "vector_math": {
+      "dependency": "direct main",
+      "description": {
+        "name": "vector_math",
+        "sha256": "1d774bbdf6b72a0b12122fc1560c9c2d2a67db5a4a4cc2bd8a5c990ab20e3188",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.4.0"
+    }
+  },
+  "sdks": {
+    "dart": ">=3.13.3 <4.0.0",
+    "flutter": ">=3.47.4"
+  }
+}
diff --git a/pkgs/development/compilers/flutter/tests/macos.nix b/pkgs/development/compilers/flutter/tests/macos.nix
new file mode 100644
index 000000000000..2e1ac4a43b79
--- /dev/null
+++ b/pkgs/development/compilers/flutter/tests/macos.nix
@@ -0,0 +1,175 @@
+{
+  lib,
+  runCommand,
+  flutter347,
+  writableTmpDirAsHomeHook,
+  pluginIntegration ? "swiftpm",
+}:
+
+let
+  flutter = flutter347.override {
+    supportedTargetFlutterPlatforms = [
+      "universal"
+      "macos"
+    ];
+  };
+  src =
+    runCommand "flutter-macos-test-source"
+      {
+        nativeBuildInputs = [
+          flutter
+          writableTmpDirAsHomeHook
+        ];
+      }
+      ''
+        flutter config --no-analytics >/dev/null
+        flutter create --empty --no-pub --platforms=macos --project-name=nix_flutter_test source
+        flutter create --template=plugin --no-pub --platforms=macos --project-name=nix_test_plugin source/plugin
+        flutter create --template=plugin --no-pub --platforms=macos --project-name=nix_legacy_plugin source/legacy_plugin
+        cp -r source "$out"
+        cat > "$out/pubspec.yaml" <<'EOF'
+        name: nix_flutter_test
+        version: 0.1.0+1
+        environment:
+          sdk: ^3.13.3
+        dependencies:
+          flutter:
+            sdk: flutter
+          nix_test_plugin:
+            path: plugin
+          nix_legacy_plugin:
+            path: legacy_plugin
+        flutter:
+          uses-material-design: true
+        EOF
+        cat > "$out/plugin/pubspec.yaml" <<'EOF'
+        name: nix_test_plugin
+        version: 0.0.1
+        environment:
+          sdk: ^3.13.3
+          flutter: '>=3.47.4'
+        dependencies:
+          flutter:
+            sdk: flutter
+        flutter:
+          plugin:
+            platforms:
+              macos:
+                pluginClass: NixTestPlugin
+        EOF
+        cat > "$out/legacy_plugin/pubspec.yaml" <<'EOF'
+        name: nix_legacy_plugin
+        version: 0.0.1
+        environment:
+          sdk: ^3.13.3
+          flutter: '>=3.47.4'
+        dependencies:
+          flutter:
+            sdk: flutter
+        flutter:
+          plugin:
+            platforms:
+              macos:
+                pluginClass: NixLegacyPlugin
+        EOF
+        ${lib.optionalString (pluginIntegration == "mixed") ''
+          # Exercise CocoaPods fallback while the other plugin uses SwiftPM.
+          rm "$out/legacy_plugin/macos/nix_legacy_plugin/Package.swift"
+        ''}
+        echo 'library;' > "$out/legacy_plugin/lib/nix_legacy_plugin.dart"
+        echo 'library;' > "$out/plugin/lib/nix_test_plugin.dart"
+        # Exercise bundle and executable names that differ from pname and contain spaces.
+        substituteInPlace "$out/macos/Runner/Configs/AppInfo.xcconfig" \
+          --replace-fail 'PRODUCT_NAME = nix_flutter_test' 'PRODUCT_NAME = Flutter Test'
+      '';
+in
+flutter347.buildFlutterApplication {
+  pname = "flutter-macos-test";
+  version = "0.1.0";
+  inherit src;
+  pubspecLock = lib.importJSON ./macos-pubspec.lock.json;
+
+  preBuild = ''
+    # Native hooks use the Nix toolchain before Flutter selects full Xcode.
+    cat > native-check.cc <<'EOF'
+    #include <cstdint>
+    #include <vector>
+    int main() { return std::vector<std::uint64_t>{42}.front() != 42; }
+    EOF
+    $CXX native-check.cc -o native-check
+    ./native-check
+
+    # An upstream App Store profile must not override ad hoc signing.
+    cat >> macos/Runner/Configs/AppInfo.xcconfig <<'EOF'
+    CODE_SIGN_STYLE = Manual
+    PROVISIONING_PROFILE_SPECIFIER[sdk=macosx*] = NixFixture App Store Profile
+    EOF
+    flutter config --${
+      lib.optionalString (pluginIntegration == "cocoapods") "no-"
+    }enable-swift-package-manager
+  ''
+  + lib.optionalString (pluginIntegration == "cocoapods") ''
+    export FLUTTER_XCODE_ENABLE_HARDENED_RUNTIME=YES
+    install -m644 ${flutter}/packages/flutter_tools/templates/cocoapods/Podfile-macos macos/Podfile
+    mkdir fixture-pod
+    echo 'int nix_fixture(void) { return 1; }' > fixture-pod/fixture.c
+    cat > fixture-pod/NixFixture.podspec <<'EOF'
+    Pod::Spec.new do |s|
+      s.name = 'NixFixture'
+      s.version = '1.0.0'
+      s.summary = 'Test a custom local native dependency'
+      s.homepage = 'https://example.org'
+      s.license = 'MIT'
+      s.author = 'Nixpkgs'
+      s.source = { :path => '.' }
+      s.platform = :osx, '10.15'
+      s.source_files = 'fixture.c'
+    end
+    EOF
+    cat >> macos/Podfile <<'EOF'
+    pod 'NixFixture', :path => '../fixture-pod'
+    fixture_original_post_install = method(:post_install!)
+    define_singleton_method(:post_install!) do |installer|
+      fixture_original_post_install.call(installer)
+      File.write(File.join(ENV.fetch('NIX_BUILD_TOP'), 'fixture-post-install'), 'preserved')
+    end
+    EOF
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    test -d "$out/Applications/Flutter Test.app/Contents/Frameworks/App.framework"
+    test -x "$out/bin/$pname"
+    test ! -L "$out/bin/$pname"
+    grep -Fq \
+      "$out/Applications/Flutter Test.app/Contents/MacOS/Flutter Test" "$out/bin/$pname"
+    test -x \
+      "$out/Applications/Flutter Test.app/Contents/MacOS/Flutter Test"
+    /usr/bin/codesign --verify --deep "$out/Applications/Flutter Test.app"
+    /usr/bin/codesign --display --entitlements - --xml "$out/Applications/Flutter Test.app" > entitlements.plist
+    test "$(/usr/libexec/PlistBuddy -c 'Print :com.apple.security.app-sandbox' entitlements.plist)" = true
+
+    ${lib.optionalString (pluginIntegration == "swiftpm") ''
+      test ! -e macos/Podfile
+    ''}
+    ${lib.optionalString (pluginIntegration != "swiftpm") ''
+      test -d macos/Pods
+      grep -q nix_legacy_plugin macos/Podfile.lock
+    ''}
+    ${lib.optionalString (pluginIntegration == "mixed") ''
+      grep -q nix-test-plugin macos/Flutter/ephemeral/Packages/FlutterGeneratedPluginSwiftPackage/Package.swift
+    ''}
+    ${lib.optionalString (pluginIntegration == "cocoapods") ''
+      test "$(/usr/libexec/PlistBuddy -c 'Print :com.apple.security.cs.disable-library-validation' entitlements.plist)" = true
+      /usr/bin/codesign --display --verbose "$out/Applications/Flutter Test.app" 2>&1 | grep -q 'flags=.*runtime'
+      grep -q NixFixture macos/Podfile.lock
+      test "$(cat "$NIX_BUILD_TOP/fixture-post-install")" = preserved
+    ''}
+    runHook postInstallCheck
+  '';
+
+  meta.platforms = [ "aarch64-darwin" ];
+  meta.hydraPlatforms = [ ];
+}
