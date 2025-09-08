From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiptop: 2.3.1 -> 2.3.2
Date: Mon, 08 Sep 2025 11:37:17 +0000
Message-ID: <441185.patch.97ffb3947c24@nixpkgs.nixlore.dev>
In-Reply-To: <441185@nixpkgs.nixlore.dev>
References: <441185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441185/commits/97ffb3947c245af34609c21db299877db9d9aa30
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiptop/package.nix | 31 ++++++++----------------------
 1 file changed, 8 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/ti/tiptop/package.nix b/pkgs/by-name/ti/tiptop/package.nix
index 91d51ce370ac..2573409bc1ef 100644
--- a/pkgs/by-name/ti/tiptop/package.nix
+++ b/pkgs/by-name/ti/tiptop/package.nix
@@ -2,39 +2,24 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   libxml2,
   ncurses,
   bison,
   flex,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "tiptop";
-  version = "2.3.1";
+  version = "2.3.2";
 
   src = fetchurl {
-    url = "${meta.homepage}/releases/${pname}-${version}.tar.gz";
-    sha256 = "10j1138y3cj3hsmfz4w0bmk90523b0prqwi9nhb4z8xvjnf49i2i";
+    url = "https://files.inria.fr/pacap/tiptop/tiptop-${finalAttrs.version}.tar.gz";
+    hash = "sha256-oUsbWepIVoROJ7xOIhKbeQa4gVr69QolrGCZja/Mk6c=";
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
-    substituteInPlace ./configure --replace -lcurses -lncurses
+    substituteInPlace ./configure \
+      --replace-fail -lcurses -lncurses
   '';
 
   nativeBuildInputs = [
@@ -50,9 +35,9 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Performance monitoring tool for Linux";
-    homepage = "http://tiptop.gforge.inria.fr";
+    homepage = "https://team.inria.fr/pacap/software/tiptop";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
     maintainers = [ ];
   };
-}
+})
