From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] godot3: update mono glue in updateScript
Date: Tue, 08 Sep 2026 19:40:48 +0000
Message-ID: <561397.patch.914ad7620895@nixpkgs.nixlore.dev>
In-Reply-To: <561397@nixpkgs.nixlore.dev>
References: <561397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561397/commits/914ad76208953e1d2b4b951baf7a7e1c116604b4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This replaces the use of steam-run with patchelf, so unfree packages
aren't needed in evaluation.

(cherry picked from commit 99ad7f3c98551045056aaef71a9887789588a93b)
---
 pkgs/development/tools/godot/3/default.nix    | 35 +++++++++++++++----
 .../tools/godot/3/mono/update-glue-version.sh | 17 +++++----
 2 files changed, 39 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/tools/godot/3/default.nix b/pkgs/development/tools/godot/3/default.nix
index aa72be732963..858f1fae90fc 100644
--- a/pkgs/development/tools/godot/3/default.nix
+++ b/pkgs/development/tools/godot/3/default.nix
@@ -1,12 +1,14 @@
 {
   lib,
   stdenv,
+  _experimental-update-script-combinators,
   alsa-lib,
   alsa-plugins,
   autoPatchelfHook,
   fetchFromGitHub,
   freetype,
   installShellFiles,
+  libGL,
   libGLU,
   libpulseaudio,
   libx11,
@@ -24,6 +26,7 @@
   scons,
   testers,
   udev,
+  writeScriptBin,
   yasm,
   zlib,
 }:
@@ -177,12 +180,32 @@ stdenv.mkDerivation (finalAttrs: {
       package = finalAttrs.finalPackage;
     };
 
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--version-regex"
-        "(3\\..*)-stable"
-      ];
-    };
+    updateScript = _experimental-update-script-combinators.sequence [
+      (nix-update-script {
+        extraArgs = [
+          "--version-regex"
+          "(3\\..*)-stable"
+        ];
+      })
+      ./mono/update-glue-version.sh
+    ];
+
+    patch-godot-bin =
+      let
+        libPath = lib.makeLibraryPath [
+          libxcursor
+          libxinerama
+          libxext
+          libxrandr
+          libxrender
+          libx11
+          libxi
+          libGL
+        ];
+      in
+      writeScriptBin "patch-godot-bin" ''
+        patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" --set-rpath "${libPath}" "$1"
+      '';
   };
 
   meta = {
diff --git a/pkgs/development/tools/godot/3/mono/update-glue-version.sh b/pkgs/development/tools/godot/3/mono/update-glue-version.sh
index 6779b1f6b617..9bb5b56e8519 100755
--- a/pkgs/development/tools/godot/3/mono/update-glue-version.sh
+++ b/pkgs/development/tools/godot/3/mono/update-glue-version.sh
@@ -1,5 +1,5 @@
 #! /usr/bin/env nix-shell
-#! nix-shell -i bash -p steam-run unzip wget
+#! nix-shell -i bash -p unzip wget godot3.patch-godot-bin -I nixpkgs=.
 # shellcheck shell=bash
 
 # This script updates the hard-coded glue_version in:
@@ -10,27 +10,30 @@
 
 set -e
 
-[ -z "$1" ] && echo "Godot version not specified. Exiting." && exit 1
-
-gdversion=$1
+if [[ -z "$1" ]]; then
+  gdversion=$(nix-instantiate --eval --raw -A ${UPDATE_NIX_ATTR_PATH:-godot3}.version)
+else
+  gdversion=$1
+fi
 
 # Download and extract the official stable 64-bit X11 mono build of Godot.
 tmpdir="$(mktemp -d)"
 trap 'rm -rf -- "$tmpdir"' EXIT
 gddir="$tmpdir"/gd
 gluedir="$tmpdir"/glue
-mkdir -p "$gddir" "$gludir"
+mkdir -p "$gddir" "$gluedir"
 
 wget -O "$gddir"/Godot_v$gdversion-stable_mono_x11_64.zip "https://downloads.godotengine.org/?version=$gdversion&flavor=stable&slug=mono_x11_64.zip&platform=linux.64"
 unzip "$gddir"/Godot_v$gdversion-stable_mono_x11_64.zip -d "$gddir"
 
 # Generate the mono glue from the official build.
-steam-run "$gddir"/Godot_v$gdversion-stable_mono_x11_64/Godot_v$gdversion-stable_mono_x11.64 --generate-mono-glue "$gluedir"
+patch-godot-bin "$gddir"/Godot_v$gdversion-stable_mono_x11_64/Godot_v$gdversion-stable_mono_x11.64
+"$gddir"/Godot_v$gdversion-stable_mono_x11_64/Godot_v$gdversion-stable_mono_x11.64 --generate-mono-glue "$gluedir"
 
 # Extract the glue version.
 glueversion=$(grep -Po '(?<=get_cs_glue_version\(\) \{ return )[0-9]+(?=; \})' "$gluedir"/mono_glue.gen.cpp)
 
-patchdir=./patches/gen_cs_glue_version.py/
+patchdir="$(dirname "${BASH_SOURCE[0]}")"/patches/gen_cs_glue_version.py/
 patchprefix=hardcodeGlueVersion_
 newpatchname=$patchprefix$gdversion.patch
 
