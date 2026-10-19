From: "blokyk" <courvoisier.zoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] dart.media_kit: init
Date: Mon, 19 Oct 2026 12:44:59 +0000
Message-ID: <575985.patch.00045e9c8eb9@nixpkgs.nixlore.dev>
In-Reply-To: <575985@nixpkgs.nixlore.dev>
References: <575985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575985/commits/00045e9c8eb98eb73af196169b353b48788d34f2
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mostly useful to avoid dependents from needing mpv-unwrapped at runtime

unfortunately, this doesn't solve media_kit_video needing mpv at
build-time, that one is a little thornier :(
---
 pkgs/by-name/mu/musicpod/package.nix          | 22 --------------
 pkgs/by-name/on/oneanime/package.nix          | 22 --------------
 .../dart/package-source-builders/default.nix  |  1 +
 .../media_kit/default.nix                     | 30 +++++++++++++++++++
 4 files changed, 31 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/development/compilers/dart/package-source-builders/media_kit/default.nix

diff --git a/pkgs/by-name/mu/musicpod/package.nix b/pkgs/by-name/mu/musicpod/package.nix
index 0f608d6830da..1ce057a2f993 100644
--- a/pkgs/by-name/mu/musicpod/package.nix
+++ b/pkgs/by-name/mu/musicpod/package.nix
@@ -4,7 +4,6 @@
   flutter341,
   fetchFromGitHub,
   alsa-lib,
-  mimalloc,
   mpv-unwrapped,
   libass,
   libnotify,
@@ -28,27 +27,6 @@ flutter341.buildFlutterApplication (finalAttrs: {
   };
 
   customSourceBuilders = {
-    # unofficial media_kit_libs_linux
-    media_kit_libs_linux =
-      { version, src, ... }:
-      stdenv.mkDerivation {
-        pname = "media_kit_libs_linux";
-        inherit version src;
-        inherit (src) passthru;
-
-        postPatch = ''
-          sed -i '/set(MIMALLOC "mimalloc-/,/add_custom_target/d' libs/linux/media_kit_libs_linux/linux/CMakeLists.txt
-          sed -i '/set(PLUGIN_NAME "media_kit_libs_linux_plugin")/i add_custom_target("MIMALLOC_TARGET" ALL DEPENDS ${mimalloc}/lib/mimalloc.o)' libs/linux/media_kit_libs_linux/linux/CMakeLists.txt
-        '';
-
-        installPhase = ''
-          runHook preInstall
-
-          cp --recursive . "$out"
-
-          runHook postInstall
-        '';
-      };
     # unofficial media_kit_video
     media_kit_video =
       { version, src, ... }:
diff --git a/pkgs/by-name/on/oneanime/package.nix b/pkgs/by-name/on/oneanime/package.nix
index ef7c325d2fda..80d8313e9aec 100644
--- a/pkgs/by-name/on/oneanime/package.nix
+++ b/pkgs/by-name/on/oneanime/package.nix
@@ -12,7 +12,6 @@
   libgbm,
   libpulseaudio,
   mpv-unwrapped,
-  mimalloc,
   imagemagick,
   runCommand,
   yq-go,
@@ -80,27 +79,6 @@ flutter347.buildFlutterApplication {
   gitHashes = lib.importJSON ./git-hashes.json;
 
   customSourceBuilders = {
-    # unofficial media_kit_libs_linux
-    media_kit_libs_linux =
-      { version, src, ... }:
-      stdenv.mkDerivation rec {
-        pname = "media_kit_libs_linux";
-        inherit version src;
-        inherit (src) passthru;
-
-        postPatch = ''
-          sed -i '/set(MIMALLOC "mimalloc-/,/add_custom_target/d' libs/linux/media_kit_libs_linux/linux/CMakeLists.txt
-          sed -i '/set(PLUGIN_NAME "media_kit_libs_linux_plugin")/i add_custom_target("MIMALLOC_TARGET" ALL DEPENDS ${mimalloc}/lib/mimalloc.o)' libs/linux/media_kit_libs_linux/linux/CMakeLists.txt
-        '';
-
-        installPhase = ''
-          runHook preInstall
-
-          cp -r . $out
-
-          runHook postInstall
-        '';
-      };
     # unofficial media_kit_video
     media_kit_video =
       { version, src, ... }:
diff --git a/pkgs/development/compilers/dart/package-source-builders/default.nix b/pkgs/development/compilers/dart/package-source-builders/default.nix
index a24eae957027..f4a11ffaf32a 100644
--- a/pkgs/development/compilers/dart/package-source-builders/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/default.nix
@@ -10,6 +10,7 @@
   handy_window = callPackage ./handy-window { };
   hotkey_manager_linux = callPackage ./hotkey_manager_linux { };
   matrix = callPackage ./matrix { };
+  media_kit = callPackage ./media_kit { };
   media_kit_libs_linux = callPackage ./media_kit_libs_linux { };
   olm = callPackage ./olm { };
   pdfium_dart = callPackage ./pdfium_dart { };
diff --git a/pkgs/development/compilers/dart/package-source-builders/media_kit/default.nix b/pkgs/development/compilers/dart/package-source-builders/media_kit/default.nix
new file mode 100644
index 000000000000..b911224fc0b7
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-source-builders/media_kit/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  mpv-unwrapped,
+}:
+
+{ version, src, ... }:
+
+stdenv.mkDerivation {
+  pname = "media_kit";
+  inherit version src;
+  inherit (src) passthru;
+
+  dontBuild = true;
+
+  postPatch = ''
+    pushd '${src.passthru.packageRoot}'
+    substituteInPlace lib/src/player/native/core/native_library.dart \
+      --replace-fail "Platform.environment['LIBMPV_LIBRARY_PATH']" '"${lib.getLib mpv-unwrapped}/lib/libmpv.so"'
+    popd
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r ./ -T "$out/"
+
+    runHook postInstall
+  '';
+}
