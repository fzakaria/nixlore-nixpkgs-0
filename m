From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_serial-studio:_3.1.10-unstable-2025-12-12_=E2=86=92?= =?utf-8?q?_3.2.4?=
Date: Mon, 16 Mar 2026 19:38:13 +0000
Message-ID: <500491.patch.fc8d1962a284@nixpkgs.nixlore.dev>
In-Reply-To: <500491@nixpkgs.nixlore.dev>
References: <500491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500491/commits/fc8d1962a28450b0b86472e96e5b0963ea9a63ce
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../serial-studio/0001-CMake-Deploy-Fix.patch | 23 +++++++-------
 pkgs/by-name/se/serial-studio/package.nix     | 30 ++++++++++++++-----
 2 files changed, 33 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/se/serial-studio/0001-CMake-Deploy-Fix.patch b/pkgs/by-name/se/serial-studio/0001-CMake-Deploy-Fix.patch
index 3ea75fbf5d43..9bef968a5bb0 100644
--- a/pkgs/by-name/se/serial-studio/0001-CMake-Deploy-Fix.patch
+++ b/pkgs/by-name/se/serial-studio/0001-CMake-Deploy-Fix.patch
@@ -1,11 +1,11 @@
-diff --git a/app/CMakeLists.txt b/app/CMakeLists.txt
-index e69150cd..c4ce7975 100644
---- a/app/CMakeLists.txt
-+++ b/app/CMakeLists.txt
-@@ -392,17 +392,6 @@
-   set(deploy_tool_options_arg "-force-openssl --release --no-translations")
+diff --git i/app/CMakeLists.txt w/app/CMakeLists.txt
+index 1ab415ea..23792435 100644
+--- i/app/CMakeLists.txt
++++ w/app/CMakeLists.txt
+@@ -872,17 +872,6 @@ elseif(WIN32)
+   set(deploy_tool_options_arg "-force-openssl --release --no-translations --no-compiler-runtime")
  endif()
-
+ 
 -qt_generate_deploy_qml_app_script(
 -  TARGET ${PROJECT_EXECUTABLE}
 -  OUTPUT_SCRIPT deploy_script
@@ -17,9 +17,6 @@ index e69150cd..c4ce7975 100644
 -
 -install(SCRIPT ${deploy_script})
 -
- #-------------------------------------------------------------------------------
- # Packaging
- #-------------------------------------------------------------------------------
--- 
-2.47.2
-
+ #---------------------------------------------------------------------------------------------------
+ # CPack installer/package generation
+ #---------------------------------------------------------------------------------------------------
diff --git a/pkgs/by-name/se/serial-studio/package.nix b/pkgs/by-name/se/serial-studio/package.nix
index 1505a8941d8c..821c71849af7 100644
--- a/pkgs/by-name/se/serial-studio/package.nix
+++ b/pkgs/by-name/se/serial-studio/package.nix
@@ -4,29 +4,34 @@
   fetchFromGitHub,
   cmake,
   qt6,
+  expat,
+  zlib,
   pkg-config,
+  wrapGAppsHook3,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "serial-studio";
-  version = "3.1.10-unstable-2025-12-12";
+  version = "3.2.4";
 
   src = fetchFromGitHub {
     owner = "Serial-Studio";
     repo = "Serial-Studio";
-    rev = "b2e8b5430da59969dd697636677873f3f6c10c7c";
-    hash = "sha256-O/KAYKpVGn2Q0CPaReh564P5l+ilHuQYRJ4w5aFKZmg=";
-    fetchSubmodules = true;
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KY7ePFeO29jKnaFbP5IJo1Z/OqldTvmZUGuzZ+yqyK8=";
   };
 
   nativeBuildInputs = [
     cmake
     qt6.wrapQtAppsHook
     pkg-config
+    wrapGAppsHook3 # required for FileChooser
   ];
 
   buildInputs = [
+    expat
+    zlib
     qt6.qtbase
     qt6.qtdeclarative
     qt6.qtsvg
@@ -39,12 +44,23 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qt5compat
   ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "USE_SYSTEM_ZLIB" true)
+    (lib.cmakeBool "USE_SYSTEM_EXPAT" true)
+  ];
+
   patches = [ ./0001-CMake-Deploy-Fix.patch ];
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir -p $out/{Applications,bin}
     mv $out/Serial-Studio-GPL3.app $out/Applications
-    ln --symbolic $out/Applications/Serial-Studio-GPL3.app/Contents/MacOS/Serial-Studio-GPL3 $out/bin/serial-studio
+    ln -s $out/Applications/Serial-Studio-GPL3.app/Contents/MacOS/Serial-Studio-GPL3 $out/bin/serial-studio-gpl3
+  '';
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
   passthru.updateScript = nix-update-script {
@@ -53,8 +69,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Multi-purpose serial data visualization & processing program";
-    mainProgram = "serial-studio";
-    homepage = "https://serial-studio.github.io/";
+    mainProgram = "serial-studio-gpl3";
+    homepage = "https://serial-studio.com/";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ sikmir ];
     platforms = lib.platforms.unix;
