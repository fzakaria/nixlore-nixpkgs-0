From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive.bin: inherit arguments from texlive
Date: Sat, 14 Mar 2026 20:00:29 +0000
Message-ID: <499903.patch.dfb412e54aa0@nixpkgs.nixlore.dev>
In-Reply-To: <499903@nixpkgs.nixlore.dev>
References: <499903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499903/commits/dfb412e54aa04c010762ccd6ac05091d97caf13c
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change allows texlive.override to work as expected.
---
 pkgs/tools/typesetting/tex/texlive/bin.nix    | 17 +++---
 .../tools/typesetting/tex/texlive/default.nix | 53 ++++++++++++++-----
 2 files changed, 50 insertions(+), 20 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index ab8dec7e63c1..fc2489ff46fc 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -16,7 +16,7 @@
   gd,
   libxaw,
   icu,
-  ghostscript,
+  ghostscript_headless,
   libxpm,
   libxmu,
   libxext,
@@ -29,7 +29,7 @@
   libpaper,
   graphite2,
   zziplib,
-  harfbuzz,
+  harfbuzzFull,
   potrace,
   gmp,
   mpfr,
@@ -44,11 +44,12 @@
   woff2,
   xxHash,
   makeWrapper,
-  useFixedHashes,
+  useFixedHashes ? true,
   asymptote,
   biber-ms,
   tlpdb,
   luajit,
+  ...
 }@args:
 
 # Useful resource covering build options:
@@ -411,7 +412,7 @@ rec {
     buildInputs = core.buildInputs ++ [
       core
       cairo
-      harfbuzz
+      harfbuzzFull
       icu
       graphite2
       libx11
@@ -607,7 +608,7 @@ rec {
     buildInputs = [
       core
       brotli
-      ghostscript
+      ghostscript_headless
       zlib
       freetype
       ttfautohint
@@ -637,7 +638,7 @@ rec {
       libpng
       freetype
       gd
-      ghostscript
+      ghostscript_headless
     ];
 
     preConfigure = ''
@@ -651,7 +652,7 @@ rec {
       "--disable-debug"
     ];
 
-    GS = "${ghostscript}/bin/gs";
+    GS = lib.getExe ghostscript_headless;
 
     enableParallelBuilding = true;
   };
@@ -750,7 +751,7 @@ rec {
     buildInputs = [
       core # kpathsea
       freetype
-      ghostscript
+      ghostscript_headless
       libx11
       libxaw
       libxi
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 155c2c801983..5596743df4e9 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -12,10 +12,9 @@
   writeShellScript,
   writeText,
   buildEnv,
-  callPackage,
   ghostscript_headless,
   git-latexdiff,
-  harfbuzz,
+  harfbuzzFull,
   makeWrapper,
   installShellFiles,
   python3,
@@ -45,18 +44,48 @@
   extraMirrors ? [ ],
   nixfmt,
   luajit,
-}:
+  # for bin.nix
+  perlPackages,
+  python3Packages,
+  pkg-config,
+  cmake,
+  ninja,
+  libpaper,
+  graphite2,
+  zziplib,
+  potrace,
+  gmp,
+  mpfr,
+  mupdf-headless,
+  brotli,
+  cairo,
+  pixman,
+  libxi,
+  libxfixes,
+  clisp,
+  biber,
+  woff2,
+  xxHash,
+  fetchzip,
+  fetchFromGitHub,
+  buildPackages,
+  texlive,
+  zlib,
+  libiconv,
+  libpng,
+  libx11,
+  freetype,
+  ttfautohint,
+  gd,
+  libxaw,
+  icu,
+  libxpm,
+  libxmu,
+  libxext,
+}@args:
 let
   # various binaries (compiled)
-  bin = callPackage ./bin.nix {
-    ghostscript = ghostscript_headless;
-    harfbuzz = harfbuzz.override {
-      withIcu = true;
-      withGraphite2 = true;
-    };
-    inherit useFixedHashes;
-    tlpdb = overriddenTlpdb;
-  };
+  bin = import ./bin.nix (args // { tlpdb = overriddenTlpdb; });
 
   tlpdb = import ./tlpdb.nix;
 
