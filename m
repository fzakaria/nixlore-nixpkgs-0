From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bugdom: 1.3.4 -> 1.3.4-unstable-2025-03-08
Date: Mon, 30 Nov 2026 21:52:27 +0000
Message-ID: <595810.patch.f3d5f0596170@nixpkgs.nixlore.dev>
In-Reply-To: <595810@nixpkgs.nixlore.dev>
References: <595810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595810/commits/f3d5f0596170fc4360a5287b4ac82b6903b79307
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/bu/bugdom/package.nix | 29 +++++++++++++++--------------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/bu/bugdom/package.nix b/pkgs/by-name/bu/bugdom/package.nix
index 7935c0d9a91d..af6ce9552996 100644
--- a/pkgs/by-name/bu/bugdom/package.nix
+++ b/pkgs/by-name/bu/bugdom/package.nix
@@ -2,48 +2,47 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  SDL2,
+  sdl3,
   libGL,
   cmake,
   makeWrapper,
+  unstableGitUpdater,
+  xcbuild,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bugdom";
-  version = "1.3.4";
+  version = "1.3.4-unstable-2025-03-08";
 
   src = fetchFromGitHub {
     owner = "jorio";
     repo = "bugdom";
-    tag = finalAttrs.version;
-    hash = "sha256-0c7v5tSqYuqtLOFl4sqD7+naJNqX/wlKHVntkZQGJ8A=";
+    rev = "7d7ad9979a86a7a149a85611bb01b06a339f4805";
+    hash = "sha256-DGOKb2k4j6fuykQnLdys4knPf1hWxp3Q1yqS8jFoX3c=";
     fetchSubmodules = true;
   };
 
+  # CMake generates Info.plist read-only, plutil rewrites it in place
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # Expects SDL2.framework in specific location, which we don't have
-    # Passing this in cmakeFlags doesn't work because the path is hard-coded for Darwin
-    substituteInPlace cmake/FindSDL2.cmake \
-      --replace 'set(SDL2_LIBRARIES' 'set(SDL2_LIBRARIES "${SDL2}/lib/libSDL2.dylib") #'
-    # Expects plutil, which we don't have
-    sed -i '/plutil/d' CMakeLists.txt
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'COMMAND plutil' 'COMMAND chmod u+w ''${INFO_PLIST} COMMAND plutil'
   '';
 
   buildInputs = [
 
-    SDL2
+    sdl3
     libGL
   ];
 
   nativeBuildInputs = [
     cmake
     makeWrapper
-  ];
+  ]
+  # for plutil, which sets Info.plist keys after linking
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ xcbuild ];
 
   cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     "-DCMAKE_OSX_ARCHITECTURES=${stdenv.hostPlatform.darwinArch}"
-    # Expects SDL2.framework in specific location, which we don't have
-    "-DSDL2_INCLUDE_DIRS=${lib.getInclude SDL2}/include/SDL2"
   ];
 
   # The game data has nothing to strip, and strip segfaults on some of its textures
@@ -77,6 +76,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     description = "Port of Bugdom, a 1999 Macintosh game by Pangea Software, for modern operating systems";
     homepage = "https://github.com/jorio/Bugdom";
