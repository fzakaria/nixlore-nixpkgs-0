From: "Dvd-Znf" <email@dvdznf.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supertux: 0.6.3 -> 0.7.0
Date: Sun, 15 Mar 2026 23:43:48 +0000
Message-ID: <500247.patch.dceeaa4d18bf@nixpkgs.nixlore.dev>
In-Reply-To: <500247@nixpkgs.nixlore.dev>
References: <500247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500247/commits/dceeaa4d18bf4e8f21b52aeb84edf30509d22029
X-GitHub-Login: Dvd-Znf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supertux/package.nix | 39 +++++-----------------------
 1 file changed, 6 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/su/supertux/package.nix b/pkgs/by-name/su/supertux/package.nix
index 49d2eee58529..57db6eef0b59 100644
--- a/pkgs/by-name/su/supertux/package.nix
+++ b/pkgs/by-name/su/supertux/package.nix
@@ -19,48 +19,19 @@
   openal,
   libogg,
   libvorbis,
+  physfs,
+  fmt,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "supertux";
-  version = "0.6.3";
+  version = "0.7.0";
 
   src = fetchurl {
     url = "https://github.com/SuperTux/supertux/releases/download/v${finalAttrs.version}/SuperTux-v${finalAttrs.version}-Source.tar.gz";
-    sha256 = "1xkr3ka2sxp5s0spp84iv294i29s1vxqzazb6kmjc0n415h0x57p";
+    hash = "sha256-MvxbmbmZTtWOWDQdbyHekldks4ElbhCFkRNt5TvDHaU=";
   };
 
-  postPatch = ''
-    sed '1i#include <memory>' -i external/partio_zip/zip_manager.hpp # gcc12
-    # Fix build with cmake 4. Remove for version >= 0.6.4.
-    # See <https://github.com/SuperTux/supertux/pull/3093>
-    substituteInPlace CMakeLists.txt --replace-fail \
-      'cmake_minimum_required(VERSION 3.1)' \
-      'cmake_minimum_required(VERSION 4.0)'
-    substituteInPlace external/physfs/CMakeLists.txt --replace-fail \
-      'cmake_minimum_required(VERSION 2.8.12)' \
-      'cmake_minimum_required(VERSION 4.0)'
-    substituteInPlace external/sexp-cpp/CMakeLists.txt --replace-fail \
-      'cmake_minimum_required(VERSION 3.0)' \
-      'cmake_minimum_required(VERSION 4.0)'
-    substituteInPlace external/squirrel/CMakeLists.txt --replace-fail \
-      'cmake_minimum_required(VERSION 2.8)' \
-      'cmake_minimum_required(VERSION 4.0)'
-    substituteInPlace external/tinygettext/CMakeLists.txt --replace-fail \
-      'cmake_minimum_required(VERSION 2.4)' \
-      'cmake_minimum_required(VERSION 4.0)'
-    substituteInPlace external/SDL_ttf/CMakeLists.txt --replace-fail \
-      'cmake_minimum_required(VERSION 3.0)' \
-      'cmake_minimum_required(VERSION 4.0)'
-    substituteInPlace external/discord-sdk/CMakeLists.txt --replace-fail \
-      'cmake_minimum_required (VERSION 3.2.0)' \
-      'cmake_minimum_required (VERSION 4.0)'
-    # Fix build with boost 1.89.
-    substituteInPlace CMakeLists.txt --replace-fail \
-      'find_package(Boost REQUIRED COMPONENTS filesystem system date_time locale)' \
-      'find_package(Boost REQUIRED COMPONENTS filesystem date_time locale)'
-  '';
-
   nativeBuildInputs = [
     pkg-config
     cmake
@@ -82,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
     openal
     libogg
     libvorbis
+    physfs
+    fmt
   ];
 
   cmakeFlags = [ "-DENABLE_BOOST_STATIC_LIBS=OFF" ];
