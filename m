From: "alden" <84120+alden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fooyin: refactor; add doCheck, doInstallCheck, updateScript
Date: Thu, 22 Oct 2026 00:40:48 +0000
Message-ID: <577141.patch.d4939a691209@nixpkgs.nixlore.dev>
In-Reply-To: <577141@nixpkgs.nixlore.dev>
References: <577141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577141/commits/d4939a69120948ecc71f0549f182a8073840803d
X-GitHub-Login: alden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fooyin/package.nix | 72 +++++++++++++++++-------------
 1 file changed, 42 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/fo/fooyin/package.nix b/pkgs/by-name/fo/fooyin/package.nix
index 68d7ae2caa37..d4f938ac8880 100644
--- a/pkgs/by-name/fo/fooyin/package.nix
+++ b/pkgs/by-name/fo/fooyin/package.nix
@@ -1,34 +1,37 @@
 {
-  stdenv,
   lib,
+  stdenv,
   fetchFromGitHub,
-  cmake,
-  pkg-config,
+  SDL2,
   alsa-lib,
+  cmake,
   ffmpeg,
+  flac,
+  game-music-emu,
+  gtest,
+  icu,
+  jack2,
   kdePackages,
   kdsingleapplication,
-  pipewire,
-  taglib,
-  libebur128,
-  libsndfile,
   libarchive,
-  libopenmpt,
-  soundtouch,
-  soxr,
-  libpulseaudio,
-  libprojectm,
   libcdio,
   libcdio-paranoia,
-  game-music-emu,
-  SDL2,
-  icu,
-  zlib,
-  jack2,
-  flac,
+  libebur128,
+  libopenmpt,
+  libprojectm,
+  libpulseaudio,
+  libsndfile,
+  libvorbis,
   mpg123,
+  nix-update-script,
   opusfile,
-  libvorbis,
+  pipewire,
+  pkg-config,
+  soundtouch,
+  soxr,
+  taglib,
+  versionCheckHook,
+  zlib,
   # Select bundled plugins to build. Leave empty for the default set, use none for no plugins, or use a semicolon/comma-separated list of plugin names to include or -name entries to exclude
   pluginSelection ? "",
 }:
@@ -37,8 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "fooyin";
   version = "0.14.0";
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "fooyin";
     repo = "fooyin";
@@ -46,6 +47,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-z1EtohIftZ7GN+uu28QrD2Ya8lfzE1TtreWh6dfEoI0=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    kdePackages.qttools
+    kdePackages.wrapQtAppsHook
+  ];
+
   buildInputs = [
     # list from fooyin's BUILD.md
     kdePackages.qcoro
@@ -80,13 +91,6 @@ stdenv.mkDerivation (finalAttrs: {
     libprojectm
   ];
 
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    kdePackages.qttools
-    kdePackages.wrapQtAppsHook
-  ];
-
   cmakeFlags = [
     (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
     # we need INSTALL_FHS to be true as the various artifacts are otherwise just dumped in the root
@@ -97,12 +101,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.LANG = "C.UTF-8";
 
+  doCheck = true;
+  checkInputs = [ gtest ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Customisable music player";
     homepage = "https://www.fooyin.org/";
     changelog = "https://github.com/fooyin/fooyin/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    downloadPage = "https://github.com/fooyin/fooyin";
-    mainProgram = "fooyin";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       peterhoeg
@@ -110,5 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
       keenanweaver
     ];
     platforms = lib.platforms.linux;
+    mainProgram = "fooyin";
+    downloadPage = "https://github.com/fooyin/fooyin";
   };
 })
