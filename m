From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] commandergenius: modernize
Date: Tue, 13 Oct 2026 01:28:01 +0000
Message-ID: <573441.patch.df22aa0d07b4@nixpkgs.nixlore.dev>
In-Reply-To: <573441@nixpkgs.nixlore.dev>
References: <573441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573441/commits/df22aa0d07b43cf74b1d5ccf742f7d3f6fd1cdee
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commandergenius/package.nix | 44 +++++++++++----------
 1 file changed, 23 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/co/commandergenius/package.nix b/pkgs/by-name/co/commandergenius/package.nix
index 2288eace9864..d07768a346d2 100644
--- a/pkgs/by-name/co/commandergenius/package.nix
+++ b/pkgs/by-name/co/commandergenius/package.nix
@@ -4,23 +4,24 @@
   fetchFromGitLab,
   SDL2,
   SDL2_image,
-  pkg-config,
-  libvorbis,
-  libGL,
+  SDL2_mixer,
+  SDL2_ttf,
   boost,
   cmake,
-  zlib,
   curl,
-  SDL2_mixer,
-  SDL2_ttf,
-  python3,
   libx11,
+  nix-update-script,
+  pkg-config,
+  zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "commandergenius";
   version = "3.6.4";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitLab {
     owner = "Dringgstein";
     repo = "Commander-Genius";
@@ -28,18 +29,24 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-pjSWAr3qYLWEwwu/ocXbB1smfPsJ7NAtbForPHenN9Q=";
   };
 
+  postPatch = ''
+    export NIX_CFLAGS_COMPILE+=" $(${lib.getDev SDL2}/bin/sdl2-config --cflags)"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
   buildInputs = [
     SDL2
     SDL2_image
     SDL2_mixer
     SDL2_ttf
-    libGL
     boost
-    libvorbis
-    zlib
     curl
-    python3
     libx11
+    zlib
   ];
 
   cmakeFlags = [
@@ -53,14 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  postPatch = ''
-    NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE $(sdl2-config --cflags)"
-  '';
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Modern Interpreter for the Commander Keen Games";
@@ -71,9 +71,11 @@ stdenv.mkDerivation (finalAttrs: {
       made for it. All of the original data files
       are required to do so
     '';
-    homepage = "https://github.com/gerstrong/Commander-Genius";
-    maintainers = with lib.maintainers; [ hce ];
+    homepage = "https://clonekeenplus.sourceforge.io/";
+    changelog = "https://gitlab.com/Dringgstein/Commander-Genius/-/releases/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ hce ];
     platforms = lib.platforms.linux;
+    mainProgram = "CGeniusExe";
   };
 })
