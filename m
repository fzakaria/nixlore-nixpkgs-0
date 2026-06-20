From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supermodel: 0-unstable-2026-03-01 -> 0.3a-20260528-git-77d28ee
Date: Sat, 20 Jun 2026 06:42:01 +0000
Message-ID: <533521.patch.a7465e96eb8a@nixpkgs.nixlore.dev>
In-Reply-To: <533521@nixpkgs.nixlore.dev>
References: <533521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533521/commits/a7465e96eb8a4c0b6b58097c316475f32b2d966c
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supermodel/package.nix | 62 ++++++++++++++++----------
 1 file changed, 39 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/su/supermodel/package.nix b/pkgs/by-name/su/supermodel/package.nix
index 2bff39fccd7a..53fdf990cf6d 100644
--- a/pkgs/by-name/su/supermodel/package.nix
+++ b/pkgs/by-name/su/supermodel/package.nix
@@ -1,44 +1,47 @@
 {
-  fetchFromGitHub,
   lib,
-  libGLU,
+  fetchFromGitHub,
+  stdenv,
+
+  # nativeBuildInputs
   SDL2,
-  SDL2_net,
+
+  # buildInputs
+  libGL,
+  libGLU,
   libx11,
-  stdenv,
+  SDL2_net,
   zlib,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "supermodel";
-  version = "0-unstable-2026-03-01";
+  version = "0.3a-20260528-git-77d28ee";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "trzy";
-    repo = "supermodel";
-    rev = "d6dec3dcf0922459801907950d966e5767c674de";
-    hash = "sha256-3FdLBGxmi4Xj7ao2nvjLleJSTXvKQrhUWvnQr8DK/RY=";
+    repo = "Supermodel";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uH4QGaS6Jm4c6L8Tu42qJvKHZPDNEkWXBG0tjMJ0Cvw=";
   };
 
-  # Game.h is missing #include <cstdint>, which GCC 15 no longer provides transitively.
-  postPatch = ''
-    sed -i '/^#include <memory>/a #include <cstdint>' Src/Game.h
-  '';
+  nativeBuildInputs = [
+    SDL2 # sdl2-config
+  ];
 
   buildInputs = [
+    libGL
     libGLU
-    SDL2
-    SDL2_net
     libx11
+    SDL2_net
     zlib
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=format-security";
-
   makefile = "Makefiles/Makefile.UNIX";
 
-  makeFlags = [ "NET_BOARD=1" ];
-
   installPhase = ''
     runHook preInstall
 
@@ -52,8 +55,6 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Sega Model 3 Arcade Emulator";
-    homepage = "https://github.com/trzy/supermodel";
-    license = lib.licenses.gpl3;
     longDescription = ''
       Supermodel requires specific files to be present in the $HOME directory of
       the user running the emulator. To ensure these files are present, move the
@@ -65,8 +66,23 @@ stdenv.mkDerivation {
       Then the emulator can be started with:
       <code>supermodel -game-xml-file=$out/share/supermodel/Config/Games.xml /path/to/romset</code>.
     '';
-    mainProgram = "supermodel";
+    homepage = "https://github.com/trzy/supermodel";
+    downloadPage = "https://github.com/trzy/Supermodel/releases";
+    changelog = "https://github.com/trzy/Supermodel/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      gpl3Plus
+
+      # Src/Pkgs/wglew.h
+      bsd3
+
+      # Src/Pkgs/imgui
+      mit
+
+      # Src/Pkgs/unzip.c
+      info-zip
+    ];
     maintainers = with lib.maintainers; [ msanft ];
+    mainProgram = "supermodel";
     platforms = lib.platforms.linux;
   };
-}
+})
