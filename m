From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/24] moved file and made mimalloc inherited
Date: Tue, 25 Nov 2025 18:49:02 +0000
Message-ID: <465019.patch.876a6c3f786d@nixpkgs.nixlore.dev>
In-Reply-To: <465019@nixpkgs.nixlore.dev>
References: <465019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465019/commits/876a6c3f786d8e48bbb1077c749d8b84c3025aea
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../media_kit_libs_linux_donutware.nix        | 54 +++++++++++++++++++
 pkgs/by-name/fl/fladder/package.nix           |  7 ++-
 .../dart/package-source-builders/default.nix  |  1 -
 .../default.nix                               | 53 ------------------
 4 files changed, 57 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/by-name/fl/fladder/media_kit_libs_linux_donutware.nix
 delete mode 100644 pkgs/development/compilers/dart/package-source-builders/media_kit_libs_linux_donutware/default.nix

diff --git a/pkgs/by-name/fl/fladder/media_kit_libs_linux_donutware.nix b/pkgs/by-name/fl/fladder/media_kit_libs_linux_donutware.nix
new file mode 100644
index 000000000000..3fd29b784ed4
--- /dev/null
+++ b/pkgs/by-name/fl/fladder/media_kit_libs_linux_donutware.nix
@@ -0,0 +1,54 @@
+{
+  stdenv,
+  fetchurl,
+  lib,
+  writeScript,
+  libpulseaudio,
+  libGL,
+  libx11,
+  libgbm,
+  libdrm,
+  miMallocVersion,
+}:
+
+{ version, src, ... }:
+
+let
+  mimalloc = fetchurl {
+    url = "https://github.com/microsoft/mimalloc/archive/refs/tags/v${miMallocVersion}.tar.gz";
+    hash = "sha256-Kxv/b3F/lyXHC/jXnkeG2hPeiicAWeS6C90mKue+Rus=";
+  };
+in
+stdenv.mkDerivation {
+  pname = "media_kit_libs_linux";
+  inherit version src;
+  inherit (src) passthru;
+
+  setupHook = writeScript "media-kit-libs-linux-setup-hook" ''
+    mediaKitLibsLinuxFixupHook() {
+      runtimeDependencies+=('${lib.getLib libpulseaudio}')
+      runtimeDependencies+=('${lib.getLib libGL}')
+      runtimeDependencies+=('${lib.getLib libx11}')
+      runtimeDependencies+=('${lib.getLib libgbm}')
+      runtimeDependencies+=('${lib.getLib libdrm}')
+    }
+    preFixupHooks+=(mediaKitLibsLinuxFixupHook)
+  '';
+
+  postPatch = ''
+    sed -i '/download_and_verify(/,/)/{
+      /download_and_verify(/c\  execute_process(COMMAND ''${CMAKE_COMMAND} -E copy ${mimalloc} ''${MIMALLOC_ARCHIVE})
+      /MIMALLOC_URL/d
+      /MIMALLOC_MD5/d
+      /MIMALLOC_ARCHIVE/d
+      /^  )$/d
+    }' libs/linux/media_kit_libs_linux/linux/CMakeLists.txt
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir $out
+    cp -r ./* $out/
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
index d6156c9d884c..a83726fce896 100644
--- a/pkgs/by-name/fl/fladder/package.nix
+++ b/pkgs/by-name/fl/fladder/package.nix
@@ -52,10 +52,9 @@ flutter335.buildFlutterApplication rec {
     };
 
   customSourceBuilders = {
-    media_kit_libs_linux =
-      callPackage
-        ../../../development/compilers/dart/package-source-builders/media_kit_libs_linux_donutware/default.nix
-        { };
+    media_kit_libs_linux = callPackage ./media_kit_libs_linux_donutware.nix {
+      miMallocVersion = "2.1.2";
+    };
   };
 
   postInstall = ''
diff --git a/pkgs/development/compilers/dart/package-source-builders/default.nix b/pkgs/development/compilers/dart/package-source-builders/default.nix
index c286a4ee1e35..ad85f9d3a985 100644
--- a/pkgs/development/compilers/dart/package-source-builders/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/default.nix
@@ -11,7 +11,6 @@
   hotkey_manager_linux = callPackage ./hotkey_manager_linux { };
   matrix = callPackage ./matrix { };
   media_kit_libs_linux = callPackage ./media_kit_libs_linux { };
-  media_kit_libs_linux_donutware = callPackage ./media_kit_libs_linux_donutware { };
   olm = callPackage ./olm { };
   pdfrx = callPackage ./pdfrx { };
   printing = callPackage ./printing { };
diff --git a/pkgs/development/compilers/dart/package-source-builders/media_kit_libs_linux_donutware/default.nix b/pkgs/development/compilers/dart/package-source-builders/media_kit_libs_linux_donutware/default.nix
deleted file mode 100644
index 82bdf7816d97..000000000000
--- a/pkgs/development/compilers/dart/package-source-builders/media_kit_libs_linux_donutware/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  stdenv,
-  fetchurl,
-  lib,
-  writeScript,
-  libpulseaudio,
-  libGL,
-  libx11,
-  libgbm,
-  libdrm,
-}:
-
-{ version, src, ... }:
-
-let
-  mimalloc = fetchurl {
-    url = "https://github.com/microsoft/mimalloc/archive/refs/tags/v2.1.2.tar.gz";
-    hash = "sha256-Kxv/b3F/lyXHC/jXnkeG2hPeiicAWeS6C90mKue+Rus=";
-  };
-in
-stdenv.mkDerivation {
-  pname = "media_kit_libs_linux";
-  inherit version src;
-  inherit (src) passthru;
-
-  setupHook = writeScript "media-kit-libs-linux-setup-hook" ''
-    mediaKitLibsLinuxFixupHook() {
-      runtimeDependencies+=('${lib.getLib libpulseaudio}')
-      runtimeDependencies+=('${lib.getLib libGL}')
-      runtimeDependencies+=('${lib.getLib libx11}')
-      runtimeDependencies+=('${lib.getLib libgbm}')
-      runtimeDependencies+=('${lib.getLib libdrm}')
-    }
-    preFixupHooks+=(mediaKitLibsLinuxFixupHook)
-  '';
-
-  postPatch = ''
-    sed -i '/download_and_verify(/,/)/{
-      /download_and_verify(/c\  execute_process(COMMAND ''${CMAKE_COMMAND} -E copy ${mimalloc} ''${MIMALLOC_ARCHIVE})
-      /MIMALLOC_URL/d
-      /MIMALLOC_MD5/d
-      /MIMALLOC_ARCHIVE/d
-      /^  )$/d
-    }' libs/linux/media_kit_libs_linux/linux/CMakeLists.txt
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    mkdir $out
-    cp -r ./* $out/
-    runHook postInstall
-  '';
-}
