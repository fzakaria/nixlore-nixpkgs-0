From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antiword: 0.37 -> 0.37-unstable-2026-06-03
Date: Sun, 20 Sep 2026 23:24:57 +0000
Message-ID: <565374.patch.1e3a70eacf67@nixpkgs.nixlore.dev>
In-Reply-To: <565374@nixpkgs.nixlore.dev>
References: <565374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565374/commits/1e3a70eacf670b18d8c25b20e045f28b99490811
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antiword/package.nix | 23 +++++++++--------------
 1 file changed, 9 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/an/antiword/package.nix b/pkgs/by-name/an/antiword/package.nix
index 2faeafacf987..9537357ebf22 100644
--- a/pkgs/by-name/an/antiword/package.nix
+++ b/pkgs/by-name/an/antiword/package.nix
@@ -1,33 +1,28 @@
 {
   lib,
-  fetchurl,
+  fetchFromGitHub,
   stdenv,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "antiword";
-  version = "0.37";
+  version = "0.37-unstable-2026-06-03";
 
-  src = fetchurl {
-    url = "http://www.winfield.demon.nl/linux/antiword-${finalAttrs.version}.tar.gz";
-    sha256 = "1b7mi1l20jhj09kyh0bq14qzz8vdhhyf35gzwsq43mn6rc7h0b4f";
+  src = fetchFromGitHub {
+    owner = "grobian";
+    repo = "antiword";
+    rev = "82515aad16ceedc1061ae3777acb99c90d3d3e08";
+    hash = "sha256-f3XklzP8ANgPI6JrHWUJpgKD4ZyQ5C8vQ/q0oHc63h4=";
   };
 
-  prePatch = ''
-    sed -i -e "s|/usr/local/bin|$out/bin|g" -e "s|/usr/share|$out/share|g" Makefile antiword.h
-    substituteInPlace Makefile --replace "gcc" '$(CC)'
-  '';
-
   patches = [ ./10_fix_buffer_overflow_wordole_c_CVE-2014-8123.patch ];
 
-  makeFlags = [
-    "CC=${stdenv.cc.targetPrefix}cc"
-  ];
+  makeFlags = [ "PREFIX=$(out)" ];
 
   installTargets = [ "global_install" ];
 
   meta = {
-    homepage = "http://www.winfield.demon.nl/";
+    homepage = "https://github.com/grobian/antiword";
     description = "Convert MS Word documents to plain text or PostScript";
     license = lib.licenses.gpl2;
 
