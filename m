From: =?utf-8?q?C=C3=A9sar_Andreu?= <cesarandreu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yacreader: use libarchive decompression backend for RAR5
Date: Thu, 18 Jun 2026 00:33:59 +0000
Message-ID: <532829.patch.346287841365@nixpkgs.nixlore.dev>
In-Reply-To: <532829@nixpkgs.nixlore.dev>
References: <532829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532829/commits/34628784136576425ad0f33c9c2a823bcaef3ed8
X-GitHub-Login: cesarandreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unarr 1.1.x does not support RAR5, so RAR5-compressed comics fail to
open. YACReader 10's libarchive backend (find_package(LibArchive))
reads RAR5, and nixpkgs already ships libarchive 3.8.7 with RAR5 read
support compiled into core.

libarchive is selected on Linux; Darwin keeps unarr because upstream
gates the libarchive backend behind a FATAL_ERROR on Apple.

Assisted-by: Claude Opus 4.8
---
 pkgs/by-name/ya/yacreader/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yacreader/package.nix b/pkgs/by-name/ya/yacreader/package.nix
index b678a634fa0d..d6ea60dd9fad 100644
--- a/pkgs/by-name/ya/yacreader/package.nix
+++ b/pkgs/by-name/ya/yacreader/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   ctestCheckHook,
   libGLU,
+  libarchive,
   libunarr,
   expat,
   libdeflate,
@@ -19,6 +20,12 @@
 }:
 let
   qtPackages = qt6Packages;
+
+  # libarchive reads RAR5 under a free license and already ships in nixpkgs core,
+  # so it is the Linux backend; it is Linux-only upstream, so Darwin keeps unarr.
+  # (YACReader's 7zip backend also reads RAR5, but only via a runtime 7z.so built
+  #  with the unfree unRAR codec, which would make this package unfree.)
+  useLibarchive = stdenv.hostPlatform.isLinux;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "yacreader";
@@ -50,10 +57,9 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   cmakeFlags = [
-    # force unarr backend on all platforms
     (lib.cmakeBool "BUILD_SERVER_STANDALONE" onlyServer)
     (lib.cmakeFeature "PDF_BACKEND" "poppler")
-    (lib.cmakeFeature "DECOMPRESSION_BACKEND" "unarr")
+    (lib.cmakeFeature "DECOMPRESSION_BACKEND" (if useLibarchive then "libarchive" else "unarr"))
   ];
 
   nativeBuildInputs = [
@@ -64,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libGLU
-    libunarr
+    (if useLibarchive then libarchive else libunarr)
     expat
     libdeflate
     lerc
