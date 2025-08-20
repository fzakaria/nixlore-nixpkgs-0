From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bchunk: switch from fetchurl to fetchFromGitHub
Date: Wed, 20 Aug 2025 20:54:27 +0000
Message-ID: <435393.patch.50024894dd10@nixpkgs.nixlore.dev>
In-Reply-To: <435393@nixpkgs.nixlore.dev>
References: <435393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435393/commits/50024894dd108d1144ad49acace4f15e1c63f99e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bc/bchunk/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bc/bchunk/package.nix b/pkgs/by-name/bc/bchunk/package.nix
index 02792a1b2355..9568f62898e7 100644
--- a/pkgs/by-name/bc/bchunk/package.nix
+++ b/pkgs/by-name/bc/bchunk/package.nix
@@ -1,16 +1,18 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "bchunk";
   version = "1.2.2";
 
-  src = fetchurl {
-    url = "http://he.fi/bchunk/${pname}-${version}.tar.gz";
-    sha256 = "12dxx98kbpc5z4dgni25280088bhlsb677rp832r82zzc1drpng7";
+  src = fetchFromGitHub {
+    owner = "hessu";
+    repo = "bchunk";
+    tag = "release/${finalAttrs.version}";
+    hash = "sha256-wFhBRLRwyC7FrGzadbssqLI9/UwfxBmFfOetaFJgsCo=";
   };
 
   makeFlags = lib.optionals stdenv.cc.isClang [
@@ -30,4 +32,4 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     mainProgram = "bchunk";
   };
-}
+})
