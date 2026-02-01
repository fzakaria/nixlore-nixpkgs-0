From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] bwbasic: fix build
Date: Sun, 01 Feb 2026 07:41:38 +0000
Message-ID: <485860.patch.b533d4fddd2f@nixpkgs.nixlore.dev>
In-Reply-To: <485860@nixpkgs.nixlore.dev>
References: <485860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485860/commits/b533d4fddd2f43df88b918d7f02b417bd72c1de6
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bw/bwbasic/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bw/bwbasic/package.nix b/pkgs/by-name/bw/bwbasic/package.nix
index cd905e96d633..9b3c6a441f93 100644
--- a/pkgs/by-name/bw/bwbasic/package.nix
+++ b/pkgs/by-name/bw/bwbasic/package.nix
@@ -1,12 +1,12 @@
 {
   lib,
-  gccStdenv,
+  stdenv,
   dos2unix,
   fetchurl,
   unzip,
 }:
 
-gccStdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "bwbasic";
   version = "3.40";
 
@@ -20,16 +20,18 @@ gccStdenv.mkDerivation (finalAttrs: {
     unzip
   ];
 
-  unpackPhase = ''
-    unzip $src
-  '';
+  sourceRoot = ".";
 
   postPatch = ''
     dos2unix configure
     patchShebangs configure
     chmod +x configure
+    substituteInPlace bwbasic.h \
+      --replace-fail "extern int putenv (const char *buffer)" "extern int putenv (char *buffer)"
   '';
 
+  env.NIX_CFLAGS_COMPILE = "-std=c89";
+
   hardeningDisable = [ "format" ];
 
   preInstall = ''
