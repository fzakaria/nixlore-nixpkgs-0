From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/47] rPackages: unify and fix packages using R CMD config --ldflags
Date: Tue, 07 Jul 2026 15:56:25 +0000
Message-ID: <539315.patch.d7d3021eb744@nixpkgs.nixlore.dev>
In-Reply-To: <539315@nixpkgs.nixlore.dev>
References: <539315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539315/commits/d7d3021eb7441551c04de729c928ad195081bbdd
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 61 ++++++++++++--------------
 1 file changed, 27 insertions(+), 34 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 21300191e2c6..6954999748ee 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -478,12 +478,14 @@ let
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
@@ -497,13 +499,6 @@ let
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
@@ -1165,12 +1160,13 @@ let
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
@@ -1345,11 +1341,13 @@ let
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
@@ -1441,11 +1439,13 @@ let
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
@@ -1473,14 +1473,6 @@ let
     rbedrock = [ pkgs.zlib ];
     rcdd = [ pkgs.gmp ];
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
@@ -1652,12 +1644,13 @@ let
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
