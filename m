From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libjxl: enable structuredAttrs, modernize
Date: Thu, 12 Nov 2026 12:30:19 +0000
Message-ID: <587169.patch.cb9e7911a35f@nixpkgs.nixlore.dev>
In-Reply-To: <587169@nixpkgs.nixlore.dev>
References: <587169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587169/commits/cb9e7911a35f6a9f69883c7e0cee0aea7a3c2f86
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The second substitution was already implemented upstream
in https://github.com/libjxl/libjxl/pull/3842
---
 pkgs/by-name/li/libjxl/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libjxl/package.nix b/pkgs/by-name/li/libjxl/package.nix
index 34ad966c8bc0..d74bdc3d896f 100644
--- a/pkgs/by-name/li/libjxl/package.nix
+++ b/pkgs/by-name/li/libjxl/package.nix
@@ -29,7 +29,7 @@ let
   loadersPath = "${gdk-pixbuf.binaryDir}/jxl-loaders.cache";
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libjxl";
   version = "0.13.0";
 
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "libjxl";
     repo = "libjxl";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-fVT+HIAMpXnr12uNVI624SeD9oRhBTp+LPd6k30ZHwM=";
     # There are various submodules in `third_party/`.
     fetchSubmodules = true;
@@ -145,9 +145,7 @@ stdenv.mkDerivation rec {
     shopt -u extglob
 
     substituteInPlace plugins/gdk-pixbuf/jxl.thumbnailer \
-      --replace '/usr/bin/gdk-pixbuf-thumbnailer' "$out/libexec/gdk-pixbuf-thumbnailer-jxl"
-    substituteInPlace CMakeLists.txt \
-      --replace 'sh$' 'sh( -e$|$)'
+      --replace-fail '/usr/bin/gdk-pixbuf-thumbnailer' "$out/libexec/gdk-pixbuf-thumbnailer-jxl"
   '';
 
   # Move `benchmark_xl` into a separate output to avoid a file collision
@@ -197,6 +195,8 @@ stdenv.mkDerivation rec {
     ".*bitSqueeze.*"
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/libjxl/libjxl";
     description = "JPEG XL image format reference implementation";
@@ -204,4 +204,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ nh2 ];
     platforms = lib.platforms.all;
   };
-}
+})
