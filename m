From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] canokey-usbip: fix build failure with cmake 4
Date: Sun, 19 Oct 2025 00:18:33 +0000
Message-ID: <453371.patch.6ba62bccb999@nixpkgs.nixlore.dev>
In-Reply-To: <453371@nixpkgs.nixlore.dev>
References: <453371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453371/commits/6ba62bccb999b62d8805372e7f28858f6422c5fd
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- CMake 4 is no longer retro compatible with versions < 3.5
---
 pkgs/by-name/ca/canokey-usbip/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ca/canokey-usbip/package.nix b/pkgs/by-name/ca/canokey-usbip/package.nix
index ee1b53bc1222..4fde140277b4 100644
--- a/pkgs/by-name/ca/canokey-usbip/package.nix
+++ b/pkgs/by-name/ca/canokey-usbip/package.nix
@@ -21,6 +21,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     sed -i 's/COMMAND git describe.*\(>>.*\)/COMMAND echo ${finalAttrs.src.rev} \1/' canokey-core/CMakeLists.txt
+
+    # CMake 2.8.12 is deprecated and is no longer supported by CMake > 4
+    # https://github.com/NixOS/nixpkgs/issues/445447
+    substituteInPlace canokey-core/canokey-crypto/mbedtls/CMakeLists.txt --replace-fail \
+      "cmake_minimum_required(VERSION 2.8.12)" \
+      "cmake_minimum_required(VERSION 3.10)"
   '';
 
   nativeBuildInputs = [
@@ -31,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   env = {
     NIX_CFLAGS_COMPILE = toString [
       "-Wno-error=incompatible-pointer-types"
+      (lib.optionalString stdenv.cc.isClang "-Wno-error=documentation")
     ];
   };
 
