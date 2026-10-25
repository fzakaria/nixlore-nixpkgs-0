From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiptop: update source
Date: Sun, 25 Oct 2026 20:21:45 +0000
Message-ID: <578967.patch.6ab32f895b5b@nixpkgs.nixlore.dev>
In-Reply-To: <578967@nixpkgs.nixlore.dev>
References: <578967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578967/commits/6ab32f895b5be483a9a35373936714dec534836c
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiptop/package.nix | 36 +++++++++++-------------------
 1 file changed, 13 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/ti/tiptop/package.nix b/pkgs/by-name/ti/tiptop/package.nix
index 4c847c76d09a..caa2b3d0af7f 100644
--- a/pkgs/by-name/ti/tiptop/package.nix
+++ b/pkgs/by-name/ti/tiptop/package.nix
@@ -1,38 +1,26 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  fetchpatch,
+  fetchFromGitLab,
   libxml2,
   ncurses,
   bison,
   flex,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tiptop";
-  version = "2.3.1";
-
-  src = fetchurl {
-    url = "http://tiptop.gforge.inria.fr/releases/tiptop-${finalAttrs.version}.tar.gz";
-    sha256 = "10j1138y3cj3hsmfz4w0bmk90523b0prqwi9nhb4z8xvjnf49i2i";
+  version = "0-unstable-2026-05-21";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.inria.fr";
+    owner = "rohou";
+    repo = "tiptop";
+    rev = "e91f7d6099c1f97f6492237cad7addea591b530b";
+    hash = "sha256-doVgFir5J9h8k/AgOVk1vxTVzc66F6aZykFtTqinAco=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "reproducibility.patch";
-      url = "https://salsa.debian.org/debian/tiptop/raw/debian/2.3.1-1/debian/patches/0001-fix-reproducibility-of-build-process.patch";
-      sha256 = "116l7n3nl9lj691i7j8x0d0za1i6zpqgghw5d70qfpb17c04cblp";
-    })
-
-    # Pull upstream patch for ncurses-6.3
-    (fetchpatch {
-      name = "ncurses-6.3.patch";
-      url = "https://gitlab.inria.fr/rohou/tiptop/-/commit/a78234c27fdd62fed09430d998950e49e11a1832.patch";
-      sha256 = "1k55agdri7iw3gwm4snj3ps62qzmxlqr6s0868l8qamjw38z9g00";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace ./configure --replace -lcurses -lncurses
   '';
@@ -48,9 +36,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.NIX_CFLAGS_COMPILE = "-I${libxml2.dev}/include/libxml2";
 
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
   meta = {
     description = "Performance monitoring tool for Linux";
-    homepage = "http://tiptop.gforge.inria.fr";
+    homepage = "https://gitlab.inria.fr/rohou/tiptop";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
     maintainers = [ ];
