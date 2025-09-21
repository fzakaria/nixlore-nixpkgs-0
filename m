From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] megasync: 5.15.0.1 -> 5.16.0.2
Date: Sun, 21 Sep 2025 12:02:18 +0000
Message-ID: <444943.patch.2432c168c435@nixpkgs.nixlore.dev>
In-Reply-To: <444943@nixpkgs.nixlore.dev>
References: <444943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444943/commits/2432c168c435ac41995bdacb22ee1745b854b71e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/megasync/linux.nix             | 14 ++++++--------
 .../me/megasync/megasync-fix-zlib-link.patch   | 18 ++++++++++++++++++
 2 files changed, 24 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/me/megasync/megasync-fix-zlib-link.patch

diff --git a/pkgs/by-name/me/megasync/linux.nix b/pkgs/by-name/me/megasync/linux.nix
index 13d04afe0b0d..218bcc32e5b5 100644
--- a/pkgs/by-name/me/megasync/linux.nix
+++ b/pkgs/by-name/me/megasync/linux.nix
@@ -12,10 +12,8 @@
   unzip,
 
   # buildInputs
-  c-ares,
   cryptopp,
   curl,
-  ffmpeg,
   hicolor-icon-theme,
   icu,
   libmediainfo,
@@ -35,13 +33,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   inherit pname;
-  version = "5.15.0.1";
+  version = "5.16.0.2";
 
   src = fetchFromGitHub rec {
     owner = "meganz";
     repo = "MEGAsync";
     tag = "v${finalAttrs.version}_Linux";
-    hash = "sha256-CqeR1UmwrwUjr8QM2LCkZ4RaEU2bU1fq+QLCN7yfIJk=";
+    hash = "sha256-Bkye2Is3GbdnYYaS//AkNfrt8ppWP9zE58obcmUm0wE=";
     fetchSubmodules = false; # DesignTokensImporter cannot be fetched, see #1010 in github:meganz/megasync
     leaveDotGit = true;
     postFetch = ''
@@ -70,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     })
     ./megasync-fix-cmake-install-bindir.patch
     ./dont-fetch-clang-format.patch
+    ./megasync-fix-zlib-link.patch
   ];
 
   postPatch = ''
@@ -91,10 +90,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    c-ares
     cryptopp
     curl
-    ffmpeg
     hicolor-icon-theme
     icu
     libmediainfo
@@ -122,9 +119,10 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "USE_PDFIUM" false) # PDFIUM is not in nixpkgs
     (lib.cmakeBool "USE_FREEIMAGE" false) # freeimage is insecure
+    (lib.cmakeBool "USE_FFMPEG" false) # FFmpeg not needed without FreeImage
     (lib.cmakeBool "ENABLE_DESIGN_TOKENS_IMPORTER" false) # cannot be fetched
-    (lib.cmakeBool "USE_BREAKPAD" false)
-    (lib.cmakeBool "ENABLE_DESKTOP_APP_TESTS" false)
+    (lib.cmakeBool "USE_BREAKPAD" false) # Crash reporting disabled
+    (lib.cmakeBool "ENABLE_DESKTOP_APP_TESTS" false) # Skip desktop app tests
   ];
 
   preFixup = ''
diff --git a/pkgs/by-name/me/megasync/megasync-fix-zlib-link.patch b/pkgs/by-name/me/megasync/megasync-fix-zlib-link.patch
new file mode 100644
index 000000000000..5684dcf32fcf
--- /dev/null
+++ b/pkgs/by-name/me/megasync/megasync-fix-zlib-link.patch
@@ -0,0 +1,18 @@
+--- a/src/MEGASync/CMakeLists.txt
++++ b/src/MEGASync/CMakeLists.txt
+@@ -81,6 +81,7 @@ set_target_properties(MEGAsync
+ 
+ 
+ find_package(Qt5 REQUIRED COMPONENTS Widgets Core Gui Network Qml Quick QuickWidgets LinguistTools)
++find_package(ZLIB REQUIRED)
+ qt5_create_translation(QM_OUTPUT ${CMAKE_CURRENT_SOURCE_DIR} gui/translations/translation.source.ts
+     OPTIONS -locations none -no-ui-lines -no-obsolete)
+ 
+@@ -155,6 +156,7 @@ target_link_libraries(MEGAsync
+     Qt5::Qml
+     Qt5::Quick
+     Qt5::QuickWidgets
++    ZLIB::ZLIB
+ )
+ 
+ ## Adjust compilation flags for warnings and errors ##
