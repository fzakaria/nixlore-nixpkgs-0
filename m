From: "Zane van Iperen" <zane@zanevaniperen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] uasm: fix building with gcc > 13
Date: Mon, 23 Feb 2026 15:07:17 +0000
Message-ID: <493357.patch.2a7015603d1c@nixpkgs.nixlore.dev>
In-Reply-To: <493357@nixpkgs.nixlore.dev>
References: <493357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493357/commits/2a7015603d1cbd927f58da23cb2ea92a3143eda0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcc13Stdenv isn't cached pkgsStatic, which is particularly annoying.
Add the relevant flags to get it compiling with regular stdenv.
---
 pkgs/by-name/ua/uasm/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ua/uasm/package.nix b/pkgs/by-name/ua/uasm/package.nix
index a4e3051775fc..db7fa7d52860 100644
--- a/pkgs/by-name/ua/uasm/package.nix
+++ b/pkgs/by-name/ua/uasm/package.nix
@@ -1,14 +1,11 @@
 {
   lib,
-  gcc13Stdenv,
+  stdenv,
   fetchFromGitHub,
   testers,
   uasm,
 }:
 
-let
-  stdenv = gcc13Stdenv;
-in
 stdenv.mkDerivation rec {
   pname = "uasm";
   version = "2.57";
@@ -23,13 +20,16 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   makefile =
-    if gcc13Stdenv.hostPlatform.isDarwin then
+    if stdenv.hostPlatform.isDarwin then
       "Makefile-OSX-Clang-64.mak"
     else
       "Makefile-Linux-GCC-64.mak";
 
   makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
 
+  # Needed for compiling with GCC > 13
+  env.CFLAGS = "-std=c99 -Wno-incompatible-pointer-types -Wno-implicit-function-declaration -Wno-int-conversion";
+
   installPhase = ''
     runHook preInstall
 
