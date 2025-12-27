From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadps4: 0.12.5 -> 0.13.0
Date: Sat, 27 Dec 2025 09:09:58 +0000
Message-ID: <474524.patch.f3a7eb9e4c9b@nixpkgs.nixlore.dev>
In-Reply-To: <474524@nixpkgs.nixlore.dev>
References: <474524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474524/commits/f3a7eb9e4c9b4e26a374811143bfc42d4f8d49b3
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/shadps4-emu/shadPS4/releases/tag/v.0.13.0
Diff: https://github.com/shadps4-emu/shadPS4/compare/v.0.12.5...v.0.13.0
---
 pkgs/by-name/sh/shadps4/package.nix | 63 ++++++++++++++++++++++++-----
 1 file changed, 53 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index dfbaee7d32e7..70ce23705a25 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -2,29 +2,44 @@
   lib,
   stdenv,
   fetchFromGitHub,
+
   nixosTests,
   alsa-lib,
   boost,
   cmake,
   cryptopp,
+  game-music-emu,
   glslang,
   ffmpeg,
+  flac,
+  fluidsynth,
   fmt,
   half,
   jack2,
   libdecor,
+  libGL,
   libpulseaudio,
   libunwind,
   libusb1,
-  magic-enum,
+  libvorbis,
+  libxmp,
   libgbm,
+  libx11,
+  libxcb,
+  libxcursor,
+  libxext,
+  libxi,
+  libxrandr,
+  libxscrnsaver,
+  libxtst,
+  magic-enum,
+  mpg123,
   pipewire,
   pkg-config,
   pugixml,
   rapidjson,
   renderdoc,
   robin-map,
-  sdl3,
   sndio,
   stb,
   toml11,
@@ -33,7 +48,6 @@
   vulkan-loader,
   vulkan-memory-allocator,
   xbyak,
-  xorg,
   xxHash,
   zlib-ng,
   zydis,
@@ -42,39 +56,68 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shadps4";
-  version = "0.12.5";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "shadps4-emu";
     repo = "shadPS4";
     tag = "v.${finalAttrs.version}";
-    hash = "sha256-H/GOnArWxMe/90qgyLb9fXbeJabUOV8CjLtpGokoStQ=";
+    hash = "sha256-zc3zhFTphty/vwioFEOfhgXttpD9MG2F7+YJYcW0H2w=";
     fetchSubmodules = true;
+
+    leaveDotGit = true;
+    postFetch = ''
+      cd "$out"
+      git rev-parse --short=8 HEAD > $out/COMMIT
+      date -u -d "@$(git log -1 --pretty=%ct)" "+%Y-%m-%dT%H:%M:%SZ" > $out/SOURCE_DATE_EPOCH
+      find "$out" -name .git -print0 | xargs -0 rm -rf
+    '';
   };
 
+  postPatch = ''
+    substituteInPlace src/common/scm_rev.cpp.in \
+      --replace-fail @APP_VERSION@ ${finalAttrs.version} \
+      --replace-fail @GIT_REV@ $(cat COMMIT) \
+      --replace-fail @GIT_BRANCH@ ${finalAttrs.version} \
+      --replace-fail @GIT_DESC@ nixpkgs \
+      --replace-fail @BUILD_DATE@ $(cat SOURCE_DATE_EPOCH)
+  '';
+
   buildInputs = [
     alsa-lib
     boost
     cryptopp
+    game-music-emu
     glslang
     ffmpeg
+    flac
+    fluidsynth
     fmt
     half
     jack2
     libdecor
+    libGL
     libpulseaudio
     libunwind
     libusb1
-    xorg.libX11
-    xorg.libXext
-    magic-enum
+    libvorbis
+    libxmp
+    libx11
+    libxcb
+    libxcursor
+    libxext
+    libxi
+    libxrandr
+    libxscrnsaver
+    libxtst
     libgbm
+    magic-enum
+    mpg123
     pipewire
     pugixml
     rapidjson
     renderdoc
     robin-map
-    sdl3
     sndio
     stb
     toml11
@@ -114,7 +157,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   runtimeDependencies = [
     vulkan-loader
-    xorg.libXi
+    libxi
   ];
 
   passthru = {
