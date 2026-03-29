From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fooyin: 0.9.2 -> 0.11.1
Date: Sun, 29 Mar 2026 03:42:40 +0000
Message-ID: <504583.patch.17c6f78468cf@nixpkgs.nixlore.dev>
In-Reply-To: <504583@nixpkgs.nixlore.dev>
References: <504583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504583/commits/17c6f78468cf10d80246ac5a48ee234a007dae8e
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fooyin/fooyin/compare/v0.9.2...v0.11.1
Changelog: https://github.com/fooyin/fooyin/blob/v0.11.1/CHANGELOG.md
---
 pkgs/by-name/fo/fooyin/package.nix | 39 ++++++++++++------------------
 1 file changed, 16 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/fo/fooyin/package.nix b/pkgs/by-name/fo/fooyin/package.nix
index cdaf7c3925bd..32fae334adf9 100644
--- a/pkgs/by-name/fo/fooyin/package.nix
+++ b/pkgs/by-name/fo/fooyin/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   pkg-config,
   alsa-lib,
@@ -12,24 +11,30 @@
   pipewire,
   taglib,
   libebur128,
-  libvgm,
   libsndfile,
   libarchive,
   libopenmpt,
+  soundtouch,
+  soxr,
   game-music-emu,
   SDL2,
   icu,
+  zlib,
+  # Select bundled plugins to build. Leave empty for the default set, use none for no plugins, or use a semicolon/comma-separated list of plugin names to include or -name entries to exclude
+  pluginSelection ? "",
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fooyin";
-  version = "0.9.2";
+  version = "0.11.1";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
-    owner = "ludouzi";
+    owner = "fooyin";
     repo = "fooyin";
-    tag = "v" + finalAttrs.version;
-    hash = "sha256-sQ1zsQ/6OHGPkofiKhusCrpW2XnO+PpMvH1M2OG5Huw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-228hxjKkxE0ILzP8dnIS21R3AW9Y0+wutgcYlQdCgXc=";
   };
 
   buildInputs = [
@@ -41,17 +46,19 @@ stdenv.mkDerivation (finalAttrs: {
     ffmpeg
     icu
     kdsingleapplication
+    zlib
     # output plugins
     alsa-lib
     pipewire
     SDL2
     # input plugins
     libebur128
-    libvgm
     libsndfile
     libarchive
     libopenmpt
     game-music-emu
+    soundtouch
+    soxr
   ];
 
   nativeBuildInputs = [
@@ -66,29 +73,15 @@ stdenv.mkDerivation (finalAttrs: {
     # we need INSTALL_FHS to be true as the various artifacts are otherwise just dumped in the root
     # of $out and the fixupPhase cleans things up anyway
     (lib.cmakeBool "INSTALL_FHS" true)
+    (lib.cmakeFeature "PLUGIN_SELECTION" pluginSelection)
   ];
 
   env.LANG = "C.UTF-8";
 
-  # Remove after next release
-  patches = [
-    (fetchpatch {
-      name = "add-missing-header.patch";
-      url = "https://github.com/fooyin/fooyin/commit/7b171c0da2b9289468696424fe51f76e1c365bb5.patch";
-      hash = "sha256-Uvggz2F6DuWYAg20qi8uHkshzCnTLrchambQ/yDyIfA=";
-    })
-  ];
-
-  # Fix compatibility with Qt 6.10.1 - should be fixed in next release
-  postPatch = ''
-    substituteInPlace src/utils/starrating.cpp \
-      --replace-fail '.arg(alignment);' '.arg(alignment.toInt());'
-  '';
-
   meta = {
     description = "Customisable music player";
     homepage = "https://www.fooyin.org/";
-    changelog = "https://github.com/fooyin/fooyin/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/fooyin/fooyin/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     downloadPage = "https://github.com/fooyin/fooyin";
     mainProgram = "fooyin";
     license = lib.licenses.gpl3Only;
