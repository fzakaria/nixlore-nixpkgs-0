From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnucobol: fix build
Date: Sun, 07 Sep 2025 10:58:30 +0000
Message-ID: <440879.patch.26ff0be7718f@nixpkgs.nixlore.dev>
In-Reply-To: <440879@nixpkgs.nixlore.dev>
References: <440879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440879/commits/26ff0be7718f4cfe798ccfea2382bba4d003df68
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnucobol/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnucobol/package.nix b/pkgs/by-name/gn/gnucobol/package.nix
index fb420d14264f..4cd3bfbf57be 100644
--- a/pkgs/by-name/gn/gnucobol/package.nix
+++ b/pkgs/by-name/gn/gnucobol/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  autoconf269,
+  autoconf,
   automake,
   libtool,
   pkg-config,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
-    autoconf269
+    autoconf
     automake
     help2man
     libtool
@@ -75,6 +75,9 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i "/^843;/d" tests/testsuite
     # test 875 (INDEXED sample)
     sed -i "/^875;/d" tests/testsuite
+
+    # gnucobol.texi:2765: no matching `@end verbatim'
+    sed -i "214i @end verbatim" doc/cbrunt.tex
   '';
 
   preConfigure = ''
