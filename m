From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages: unify and fix packages using R CMD config --ldflags
Date: Wed, 15 Jul 2026 17:32:12 +0000
Message-ID: <542307.patch.193763e18fcd@nixpkgs.nixlore.dev>
In-Reply-To: <542307@nixpkgs.nixlore.dev>
References: <542307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542307/commits/193763e18fcdacfb56d998d6f5ae7b2a7fd1a36a
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 61 ++++++++++++--------------
 1 file changed, 27 insertions(+), 34 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index d8393cdcf898..39b419d78f36 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -476,12 +476,14 @@ let
       pkgs.hostname
     ];
     Rhpc = with pkgs; [
-      zlib
-      bzip2.dev
-      icu
-      xz.dev
       mpi
-      pcre.dev
+      # deps for `R CMD config --ldflags`
+      bzip2
+      icu
+      libdeflate
+      xz
+      zlib
+      zstd
     ];
     Rigraphlib = [ pkgs.cmake ];
     Rlibeemd = [ pkgs.gsl ]; # for gsl-config
@@ -492,13 +494,6 @@ let
     Rpoppler = [ pkgs.pkg-config ];
     Rsubbotools = [ pkgs.gsl ]; # for gsl-config
     Rsymphony = [ pkgs.pkg-config ];
-    SAVE = with pkgs; [
-      zlib
-      bzip2
-      icu
-      xz
-      pcre
-    ];
     SQLFormatteR = with pkgs; [
       cargo
       rustc
@@ -1156,12 +1151,13 @@ let
     archive = [ pkgs.libarchive ];
     arrangements = with pkgs; [ gmp.dev ];
     asciicast = with pkgs; [
-      bzip2.dev
-      icu.dev
+      # deps for `R CMD config --ldflags`
+      bzip2
+      icu
       libdeflate
-      xz.dev
-      zlib.dev
-      zstd.dev
+      xz
+      zlib
+      zstd
     ];
     audio = [ pkgs.portaudio ];
     bamsignals = with pkgs; [
@@ -1335,11 +1331,13 @@ let
     libstable4u = [ pkgs.gsl ];
     libstableR = [ pkgs.gsl ];
     littler = with pkgs; [
+      # deps for `R CMD config --ldflags`
+      bzip2
+      icu
+      libdeflate
       xz
       zlib
-      bzip2
       zstd
-      icu
     ];
     lpsymphony = with pkgs; [
       symphony
@@ -1431,11 +1429,13 @@ let
     ];
     rJPSGCS = [ pkgs.zlib.dev ];
     rJava = with pkgs; [
-      zlib
+      # deps for `R CMD config --ldflags`
       bzip2
+      icu
+      libdeflate
       xz
       zstd
-      icu
+      zlib
     ];
     raer = with pkgs; [
       zlib.dev
@@ -1464,14 +1464,6 @@ let
     rcdd = [ pkgs.gmp ];
     rcontroll = [ pkgs.gsl.dev ];
     redux = [ pkgs.hiredis ];
-    registr = with pkgs; [
-      icu.dev
-      zlib.dev
-      bzip2.dev
-      xz.dev
-      libdeflate
-      zstd.dev
-    ];
     resultant = with pkgs; [
       gmp
       mpfr
@@ -1646,12 +1638,13 @@ let
     units = [ pkgs.udunits ];
     unix = lib.optionals stdenv.hostPlatform.isLinux [ pkgs.libapparmor ];
     unrtf = with pkgs; [
-      bzip2.dev
-      icu.dev
+      # deps from $(LIBS) (same as `R CMD config --ldflags`)
+      bzip2
+      icu
       libdeflate
-      xz.dev
-      zlib.dev
-      zstd.dev
+      xz
+      zlib
+      zstd
     ];
     vapour = [ pkgs.proj ];
     vcfR = with pkgs; [ zlib.dev ];
