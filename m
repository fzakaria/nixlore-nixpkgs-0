From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bwbasic: fix build
Date: Sat, 25 Oct 2025 12:33:24 +0000
Message-ID: <455526.patch.fbaa9906e8c7@nixpkgs.nixlore.dev>
In-Reply-To: <455526@nixpkgs.nixlore.dev>
References: <455526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455526/commits/fbaa9906e8c750f322a9ee9676930c06d9828703
X-GitHub-Login: r-ryantm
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
