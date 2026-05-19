From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] openttd: support Darwin
Date: Tue, 19 May 2026 03:13:09 +0000
Message-ID: <521793.patch.18d5a45a2e77@nixpkgs.nixlore.dev>
In-Reply-To: <521793@nixpkgs.nixlore.dev>
References: <521793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521793/commits/18d5a45a2e774bf6208e995cc61f994529cd88db
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openttd: support Darwin

Build OpenTTD from its tagged source with the separately packaged game assets. Add maintainer metadata and platform adjustments for Darwin.

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/op/openttd/opengfx.nix | 45 ++------------
 pkgs/by-name/op/openttd/openmsx.nix |  1 +
 pkgs/by-name/op/openttd/opensfx.nix |  1 +
 pkgs/by-name/op/openttd/package.nix | 93 +++++++++++++++++++++--------
 4 files changed, 74 insertions(+), 66 deletions(-)

diff --git a/pkgs/by-name/op/openttd/opengfx.nix b/pkgs/by-name/op/openttd/opengfx.nix
index 2bad2e8ea284..8362beca672e 100644
--- a/pkgs/by-name/op/openttd/opengfx.nix
+++ b/pkgs/by-name/op/openttd/opengfx.nix
@@ -1,45 +1,8 @@
 {
-  stdenv,
-  fetchFromGitHub,
-  openttd-nml,
-  openttd-grfcodec,
-  python3,
-  coreutils,
-  gnutar,
+  fetchzip,
 }:
 
-stdenv.mkDerivation {
-  pname = "openttd-opengfx";
-  version = "8.0";
-
-  src = fetchFromGitHub {
-    owner = "OpenTTD";
-    repo = "OpenGFX";
-    tag = "8.0";
-    hash = "sha256-5kM+MlI+9xXX0igK6bywU1ebINjzUpvZwMes5/LqfmY=";
-  };
-
-  nativeBuildInputs = [
-    openttd-nml
-    openttd-grfcodec
-    python3
-    coreutils
-    gnutar
-  ];
-
-  preBuild = ''
-    printf '8.0\t20230404\t0\t' > .ottdrev
-  '';
-
-  makeFlags = [
-    "bundle_tar"
-    "MD5SUM=md5sum"
-    "CP_FLAGS=-rf"
-    "TAR=tar"
-  ];
-
-  installPhase = ''
-    mkdir -p $out
-    cp *.tar $out/
-  '';
+fetchzip {
+  url = "https://cdn.openttd.org/opengfx-releases/8.0/opengfx-8.0-all.zip";
+  hash = "sha256-aqLEZ3EptxBZrYQd1IG6B1rSRJJTGIijKu2NIqpAYRA=";
 }
diff --git a/pkgs/by-name/op/openttd/openmsx.nix b/pkgs/by-name/op/openttd/openmsx.nix
index 806c2b599f64..deb9630e1e48 100644
--- a/pkgs/by-name/op/openttd/openmsx.nix
+++ b/pkgs/by-name/op/openttd/openmsx.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation {
   ];
 
   postPatch = ''
+    patchShebangs scripts
     substituteInPlace scripts/md5list.py \
       --replace-fail "md5call = [\"md5\", \"-r\"]" "md5call = [\"md5sum\"]"
   '';
diff --git a/pkgs/by-name/op/openttd/opensfx.nix b/pkgs/by-name/op/openttd/opensfx.nix
index eea0c134edfc..124184aa00f1 100644
--- a/pkgs/by-name/op/openttd/opensfx.nix
+++ b/pkgs/by-name/op/openttd/opensfx.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation {
   ];
 
   postPatch = ''
+    patchShebangs scripts
     substituteInPlace Makefile.in \
       --replace-fail \
         'ifneq ("$(shell which $(MD5SUM) 2>/dev/null)","")' \
diff --git a/pkgs/by-name/op/openttd/package.nix b/pkgs/by-name/op/openttd/package.nix
index 32579b5b808f..257876ad996e 100644
--- a/pkgs/by-name/op/openttd/package.nix
+++ b/pkgs/by-name/op/openttd/package.nix
@@ -1,17 +1,18 @@
 {
   lib,
   stdenv,
-  fetchzip,
-  fetchpatch,
+  fetchFromGitHub,
   cmake,
   pkg-config,
-  SDL2,
   libpng,
   zlib,
   xz,
+  curl,
+
+  # Linux-only graphics/font stack (OpenTTD uses Cocoa/CoreText on Darwin)
+  SDL2,
   freetype,
   fontconfig,
-  curl,
   icu,
   harfbuzz,
   expat,
@@ -20,7 +21,9 @@
   withOpenGFX ? true,
   withOpenSFX ? true,
   withOpenMSX ? true,
-  withFluidSynth ? true,
+
+  # FluidSynth is unused on Darwin (CoreMIDI handles music there)
+  withFluidSynth ? !stdenv.hostPlatform.isDarwin,
   fluidsynth,
   soundfont-fluid,
   soundfont-name ? "FluidR3_GM2-2",
@@ -33,26 +36,17 @@
   pulseaudio,
   alsa-lib,
   libjack2,
+  apple-sdk,
   makeWrapper,
   buildPackages,
+  callPackage,
   versionCheckHook,
 }:
 
 let
-  opengfx = fetchzip {
-    url = "https://cdn.openttd.org/opengfx-releases/8.0/opengfx-8.0-all.zip";
-    hash = "sha256-aqLEZ3EptxBZrYQd1IG6B1rSRJJTGIijKu2NIqpAYRA=";
-  };
-
-  opensfx = fetchzip {
-    url = "https://cdn.openttd.org/opensfx-releases/1.0.3/opensfx-1.0.3-all.zip";
-    hash = "sha256-QmfXizrRTu/fUcVOY7tCndv4t4BVW+fb0yUi8LgSYzM=";
-  };
-
-  openmsx = fetchzip {
-    url = "https://cdn.openttd.org/openmsx-releases/0.4.2/openmsx-0.4.2-all.zip";
-    hash = "sha256-ysNFIvo7iaLN8XoaeZuZQFLpBZlYUDLDg7rH6TabaHY=";
-  };
+  opengfx = callPackage ./opengfx.nix { };
+  opensfx = callPackage ./opensfx.nix { };
+  openmsx = callPackage ./openmsx.nix { };
 
   # OpenTTD builds and uses some of its own tools during the build and we need those to be available for cross-compilation.
   # Build the tools for buildPlatform with minimal dependencies, using the "OPTION_TOOLS_ONLY" flag.
@@ -70,9 +64,11 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "openttd";
   version = "15.3";
 
-  src = fetchzip {
-    url = "https://cdn.openttd.org/openttd-releases/${finalAttrs.version}/openttd-${finalAttrs.version}-source.tar.xz";
-    hash = "sha256-xDpDEeWdAWMyA/I+ioQR98vwrL9WXYd5AjswJ4NuVMY=";
+  src = fetchFromGitHub {
+    owner = "OpenTTD";
+    repo = "OpenTTD";
+    tag = finalAttrs.version;
+    hash = "sha256-KVOCFZaSmdmG270YEcJpGe6AjqAKpYNhkv9IjXxmrM8=";
   };
 
   nativeBuildInputs = [
@@ -85,19 +81,24 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    SDL2
     libpng
     xz
     zlib
+    curl
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    SDL2
     freetype
     fontconfig
-    curl
     icu
     harfbuzz
     expat
     glib
     pcre2
   ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk
+  ]
   ++ lib.optionals withFluidSynth [
     fluidsynth
     soundfont-fluid
@@ -117,10 +118,32 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # macOS defaults OPTION_INSTALL_FHS to OFF (for .app bundle builds), but
+    # nixpkgs installs to the Nix store which needs a standard FHS layout so
+    # that all data lands under $out/share/games/openttd/ before we symlink
+    # it into the bundle's Contents/Resources/.
+    (lib.cmakeBool "OPTION_INSTALL_FHS" true)
+  ];
+
   postPatch = ''
+    printf '${finalAttrs.version}\t20250101\t0\t\t1\t1' > .ottdrev
+  ''
+  + lib.optionalString withFluidSynth ''
     substituteInPlace src/music/fluidsynth.cpp \
       --replace-fail "/usr/share/soundfonts/default.sf2" \
                      "${soundfont-fluid}/share/soundfonts/${soundfont-name}.sf2"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # PackageBundle.cmake unconditionally installs a fixup_bundle() rule that
+      # expects a .app bundle at $CMAKE_INSTALL_PREFIX/../MacOS/openttd.  With
+      # OPTION_INSTALL_FHS=ON we install to a standard FHS tree, so there is no bundle :(
+      substituteInPlace cmake/InstallAndPackage.cmake \
+        --replace-fail \
+          'include(PackageBundle)' \
+          'if(NOT OPTION_INSTALL_FHS)
+      include(PackageBundle)
+    endif()'
   '';
 
   postInstall =
@@ -132,6 +155,26 @@ stdenv.mkDerivation (finalAttrs: {
     ''
     + lib.optionalString withOpenMSX ''
       tar -xf ${openmsx}/*.tar -C $out/share/games/openttd/baseset
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      APP="$out/Applications/OpenTTD.app/Contents"
+      mkdir -p "$APP/MacOS" "$APP/Resources"
+
+      mv "$out/bin/openttd" "$APP/MacOS/openttd"
+      ln -s "../Applications/OpenTTD.app/Contents/MacOS/openttd" "$out/bin/openttd"
+
+      # Expose FHS data through Resources so CFBundle-based path lookup finds it.
+      for d in lang baseset ai game scripts; do
+        ln -s "$out/share/games/openttd/$d" "$APP/Resources/$d"
+      done
+
+      cp "$src/os/macosx/openttd.icns" "$APP/Resources/OpenTTD.icns"
+
+      cp "$src/os/macosx/Info.plist.in" "$APP/Info.plist"
+      substituteInPlace "$APP/Info.plist" \
+        --replace-fail $'\x24{CPACK_BUNDLE_NAME}' 'OpenTTD' \
+        --replace-fail '#CPACK_PACKAGE_VERSION#' '${finalAttrs.version}' \
+        --replace-fail $'\x24{CURRENT_YEAR}' '2025'
     '';
 
   meta = {
@@ -150,7 +193,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.openttd.org/";
     changelog = "https://cdn.openttd.org/openttd-releases/${finalAttrs.version}/changelog.md";
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [
       jcumming
       fpletz
