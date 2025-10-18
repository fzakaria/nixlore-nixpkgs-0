From: "Andrew Zah" <zah@andrewzah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsync2: 2.0.0-alpha-1-20230304 -> 2.0.0-alpha-1-20250926
Date: Sat, 18 Oct 2025 07:48:51 +0000
Message-ID: <453150.patch.75de7cb4cfbb@nixpkgs.nixlore.dev>
In-Reply-To: <453150@nixpkgs.nixlore.dev>
References: <453150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453150/commits/75de7cb4cfbbf1c5d7a9e2f808e3b68116bd73f2
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* This update also fixes the cmake 4 issue outlined in
  https://github.com/nixos/nixpkgs/issues/445447.
---
 pkgs/by-name/zs/zsync2/package.nix | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/zs/zsync2/package.nix b/pkgs/by-name/zs/zsync2/package.nix
index c39eee9baa76..ead4189ad33a 100644
--- a/pkgs/by-name/zs/zsync2/package.nix
+++ b/pkgs/by-name/zs/zsync2/package.nix
@@ -2,33 +2,24 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   pkg-config,
   libgcrypt,
   libcpr,
   libargs,
+  zlib,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "zsync2";
-  version = "2.0.0-alpha-1-20230304";
+  version = "2.0.0-alpha-1-20250926";
 
   src = fetchFromGitHub {
     owner = "AppImageCommunity";
     repo = "zsync2";
     rev = finalAttrs.version;
-    hash = "sha256-OCeMEXQmbc34MZ1NyOfAASdrUyeSQqqfvWqAszJN4x0=";
+    hash = "sha256-dbIe47cDaQJAOiHcLRwEbLgvrDUHOnPkYqDbkX74gZk=";
   };
 
-  patches = [
-    # Add missing cstdint includes
-    (fetchpatch {
-      url = "https://github.com/AppImageCommunity/zsync2/commit/e57e1fce68194fa920542fd334488de5123e4832.patch";
-      hash = "sha256-iLXxD6v+pSwFKmwAEyzbYUJ3DmtpvV/DYr8kcD+t5Cg=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace CMakeLists.txt \
       --replace-fail 'VERSION "2.0.0-alpha-1"' 'VERSION "${finalAttrs.version}"' \
@@ -46,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     libgcrypt
     libcpr
     libargs
+    zlib
   ];
 
   cmakeFlags = [
@@ -53,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "USE_SYSTEM_ARGS" true)
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+  env.NIX_CFLAGS_COMPILE = "-lz -Wno-error=incompatible-pointer-types";
 
   meta = {
     description = "Rewrite of the advanced file download/sync tool zsync";
