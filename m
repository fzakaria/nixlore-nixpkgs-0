From: =?utf-8?q?L=C6=B0=C6=A1ng_Vi=E1=BB=87t_Ho=C3=A0ng?= <tcm4095@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calc: 2.15.0.2 -> 2.17.0.0
Date: Mon, 08 Jun 2026 02:53:57 +0000
Message-ID: <529364.patch.a1083f6e19b3@nixpkgs.nixlore.dev>
In-Reply-To: <529364@nixpkgs.nixlore.dev>
References: <529364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529364/commits/a1083f6e19b38defe549fb5590e25b2d4a78ecfb
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calc/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ca/calc/package.nix b/pkgs/by-name/ca/calc/package.nix
index f1448e4aed11..3df5bef99d58 100644
--- a/pkgs/by-name/ca/calc/package.nix
+++ b/pkgs/by-name/ca/calc/package.nix
@@ -2,23 +2,22 @@
   lib,
   stdenv,
   fetchurl,
-  makeWrapper,
+  man,
   ncurses,
   readline,
-  unixtools,
   enableReadline ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "calc";
-  version = "2.15.0.2";
+  version = "2.17.0.0";
 
   src = fetchurl {
     urls = [
       "https://github.com/lcn2/calc/releases/download/v${finalAttrs.version}/calc-${finalAttrs.version}.tar.bz2"
       "http://www.isthe.com/chongo/src/calc/calc-${finalAttrs.version}.tar.bz2"
     ];
-    hash = "sha256-dPEj32SiR7RhI9fBa9ny9+EEuuiXS2WswRcDVuOMJXc=";
+    hash = "sha256-Cso4Z8E5UBsoXCluuujZ+4Slppb5k6K+EDRPKKrqrDk=";
   };
 
   postPatch = ''
@@ -28,8 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   nativeBuildInputs = [
-    makeWrapper
-    unixtools.col
+    man
   ];
 
   buildInputs = lib.optionals enableReadline [
@@ -46,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     "CALC_INCDIR=/include"
     "MANDIR=/share/man/man1"
 
+    "EXTRA_CFLAGS=-Wno-error=format-security"
     # Handle LDFLAGS defaults in calc
     "DEFAULT_LIB_INSTALL_PATH=$(out)/lib"
   ]
