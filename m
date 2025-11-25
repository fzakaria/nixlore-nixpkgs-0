From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/24] removed extra comments
Date: Tue, 25 Nov 2025 18:48:58 +0000
Message-ID: <465019.patch.659240cd4b20@nixpkgs.nixlore.dev>
In-Reply-To: <465019@nixpkgs.nixlore.dev>
References: <465019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465019/commits/659240cd4b206cd21fecd9693144d488b49240b0
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../media_kit_libs_linux_donutware/default.nix               | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/compilers/dart/package-source-builders/media_kit_libs_linux_donutware/default.nix b/pkgs/development/compilers/dart/package-source-builders/media_kit_libs_linux_donutware/default.nix
index 913cf301bc82..382222d6c9f9 100644
--- a/pkgs/development/compilers/dart/package-source-builders/media_kit_libs_linux_donutware/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/media_kit_libs_linux_donutware/default.nix
@@ -6,7 +6,6 @@
 { version, src, ... }:
 
 let
-  # mimalloc required by media_kit_libs_linux
   mimalloc = fetchurl {
     url = "https://github.com/microsoft/mimalloc/archive/refs/tags/v2.1.2.tar.gz";
     hash = "sha256-Kxv/b3F/lyXHC/jXnkeG2hPeiicAWeS6C90mKue+Rus=";
@@ -17,9 +16,7 @@ stdenv.mkDerivation {
   inherit version src;
   inherit (src) passthru;
 
-  # Patch CMakeLists.txt to use our pre-downloaded mimalloc instead of downloading it
   postPatch = ''
-    # Replace the download_and_verify call with a copy command using sed
     sed -i '/download_and_verify(/,/)/{
       /download_and_verify(/c\  execute_process(COMMAND ''${CMAKE_COMMAND} -E copy ${mimalloc} ''${MIMALLOC_ARCHIVE})
       /MIMALLOC_URL/d
@@ -31,10 +28,8 @@ stdenv.mkDerivation {
 
   installPhase = ''
     runHook preInstall
-
     mkdir $out
     cp -r ./* $out/
-
     runHook postInstall
   '';
 }
