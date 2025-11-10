From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wml: 2.0.11 -> 2.32.0, adopt
Date: Mon, 10 Nov 2025 07:34:37 +0000
Message-ID: <460274.patch.611c679d7d33@nixpkgs.nixlore.dev>
In-Reply-To: <460274@nixpkgs.nixlore.dev>
References: <460274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460274/commits/611c679d7d3340509915b0c94b5f0c5d27cac1b9
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wm/wml/dynaloader.patch      |  11 --
 pkgs/by-name/wm/wml/no_bitvector.patch    |  10 --
 pkgs/by-name/wm/wml/package.nix           | 132 +++++++++++-----------
 pkgs/by-name/wm/wml/redhat-with-thr.patch |  19 ----
 4 files changed, 63 insertions(+), 109 deletions(-)
 delete mode 100644 pkgs/by-name/wm/wml/dynaloader.patch
 delete mode 100644 pkgs/by-name/wm/wml/no_bitvector.patch
 delete mode 100644 pkgs/by-name/wm/wml/redhat-with-thr.patch

diff --git a/pkgs/by-name/wm/wml/dynaloader.patch b/pkgs/by-name/wm/wml/dynaloader.patch
deleted file mode 100644
index 89b9f0427f9b..000000000000
--- a/pkgs/by-name/wm/wml/dynaloader.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/wml_backend/p3_eperl/configure	2009-10-03 19:12:29.000000000 -0500
-+++ b/wml_backend/p3_eperl/configure	2009-10-03 19:12:45.000000000 -0500
-@@ -678,7 +678,7 @@
- #define HAVE_PERL_DYNALOADER 1
- EOF
- 
--        perl_dla=$perl_archlib/auto/DynaLoader/DynaLoader.a
-+        perl_dla=$perl_archlib/CORE/libperl.so
-         ;;
-     * )
-         rc=no
\ No newline at end of file
diff --git a/pkgs/by-name/wm/wml/no_bitvector.patch b/pkgs/by-name/wm/wml/no_bitvector.patch
deleted file mode 100644
index d5fe926c4c7d..000000000000
--- a/pkgs/by-name/wm/wml/no_bitvector.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/wml_common/Makefile.in	2014-12-17 00:28:25.156736048 +0100
-+++ b/wml_common/Makefile.in	2014-12-17 00:28:30.501817958 +0100
-@@ -45,7 +45,6 @@
-      have_gd=0
- 
- SUBDIRS = \
--     bitvector \
-      filepathconvert \
-      gd \
-      getoptlong \
diff --git a/pkgs/by-name/wm/wml/package.nix b/pkgs/by-name/wm/wml/package.nix
index 3ad1b6c6922f..a6d8d773549f 100644
--- a/pkgs/by-name/wm/wml/package.nix
+++ b/pkgs/by-name/wm/wml/package.nix
@@ -1,92 +1,86 @@
 {
+  cmake,
+  fetchFromGitHub,
   lib,
-  fetchurl,
-  perlPackages,
-  ncurses,
   lynx,
-  makeWrapper,
+  makeBinaryWrapper,
+  ncurses,
+  pcre,
+  perl,
+  perlPackages,
+  stdenv,
 }:
-
-perlPackages.buildPerlPackage {
+let
+  shlomif-cmake-modules = fetchFromGitHub {
+    owner = "shlomif";
+    repo = "shlomif-cmake-modules";
+    rev = "2fa3e9be1a1df74ad0e10f0264bfa60e1e3a755c";
+    hash = "sha256-MNGpegbZRwfD8A3VHVNYrDULauLST3Nt18/3Ht6mpZw=";
+  };
+  perlDeps = with perlPackages; [
+    BitVector
+    CarpAlways
+    ClassXSAccessor
+    FileWhich
+    GD
+    ImageSize
+    ListMoreUtils
+    PathTiny
+    TermReadKey
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "wml";
-  version = "2.0.11";
+  version = "2.32.0";
 
-  src = fetchurl {
-    url = "http://thewml.org/distrib/wml-2.0.11.tar.gz";
-    sha256 = "0jjxpq91x7y2mgixz7ghqp01m24qa37wl3zz515rrzv7x8cyy4cf";
+  src = fetchFromGitHub {
+    owner = "thewml";
+    repo = "website-meta-language";
+    tag = "releases/wml-${finalAttrs.version}";
+    hash = "sha256-9ZiMGm0W2qS/7nL8NsmGBsuB5sNJvWuJaxE7CTdWo6s=";
   };
 
-  setOutputFlags = false;
+  sourceRoot = "${finalAttrs.src.name}/src";
 
-  # Getting lots of Non-ASCII character errors from pod2man.
-  # Inserting =encoding utf8 before the first =head occurrence.
-  # Wasn't able to fix mp4h.
-  preConfigure = ''
-    touch Makefile.PL
-    for i in wml_backend/p6_asubst/asubst.src wml_aux/freetable/freetable.src wml_docs/*.pod wml_include/des/*.src wml_include/fmt/*.src; do
-      sed -i '0,/^=head/{s/^=head/=encoding utf8\n=head/}' $i
-    done
-    sed -i 's/ doc / /g' wml_backend/p2_mp4h/Makefile.in
-    sed -i '/p2_mp4h\/doc/d' Makefile.in
+  # https://github.com/thewml/website-meta-language/commit/727806494dcb9d334ffb324aedbf6076e4796299
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'CMAKE_MINIMUM_REQUIRED(VERSION 3.0)' 'CMAKE_MINIMUM_REQUIRED(VERSION 3.15)'
   '';
 
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = with perlPackages; [
-    perl
-    TermReadKey
-    GD
-    BitVector
-    ncurses
+  nativeBuildInputs = [
+    cmake
     lynx
-    ImageSize
+    makeBinaryWrapper
   ];
 
-  patches = [
-    ./redhat-with-thr.patch
-    ./dynaloader.patch
-    ./no_bitvector.patch
+  buildInputs = perlDeps ++ [
+    ncurses
+    pcre
+    perl
   ];
 
-  # Workaround build failure on -fno-common toolchains:
-  #   ld: iselect_browse.o:(.bss+0x2020): multiple definition of `Line'; iselect_main.o:(.bss+0x100000): first defined here
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
-
-  hardeningDisable = [ "format" ];
-
-  postPatch = ''
-    substituteInPlace wml_frontend/wml.src \
-      --replace "File::PathConvert::realpath" "Cwd::realpath" \
-      --replace "File::PathConvert::abs2rel" "File::Spec->abs2rel" \
-      --replace "File::PathConvert" "File::Spec"
-
-    for i in wml_include/des/imgbg.src wml_include/des/imgdot.src; do
-      substituteInPlace $i \
-        --replace "WML::GD" "GD"
-    done
-
-    rm wml_test/t/11-wmk.t
+  preConfigure = ''
+    ln -s ${shlomif-cmake-modules}/shlomif-cmake-modules/Shlomif_Common.cmake cmake/
   '';
 
   preFixup = ''
-    wrapProgram $out/bin/wml \
-      --set PERL5LIB ${
-        with perlPackages;
-        makePerlPath [
-          BitVector
-          TermReadKey
-          ImageSize
-        ]
-      }
-  '';
-
-  enableParallelBuilding = false;
+    rm $out/bin/wmu
 
-  installTargets = [ "install" ];
+    for f in $(find $out/bin/ -type f -executable); do
+      wrapProgram "$f" \
+        --set PERL5LIB ${perlPackages.makePerlPath perlDeps}
+    done
+  '';
 
-  meta = with lib; {
+  meta = {
+    description = "Offline HTML preprocessor";
     homepage = "https://www.shlomifish.org/open-source/projects/website-meta-language/";
-    description = "Off-line HTML generation toolkit for Unix";
-    license = licenses.gpl2;
-    platforms = platforms.linux;
+    downloadPage = "https://github.com/thewml/website-meta-language/releases";
+    changelog = "https://github.com/thewml/website-meta-language/blob/${finalAttrs.src.tag}/src/ChangeLog";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ prince213 ];
+    mainProgram = "wml";
+    platforms = lib.platforms.linux;
   };
-}
+})
diff --git a/pkgs/by-name/wm/wml/redhat-with-thr.patch b/pkgs/by-name/wm/wml/redhat-with-thr.patch
deleted file mode 100644
index 4b06ccb3f56a..000000000000
--- a/pkgs/by-name/wm/wml/redhat-with-thr.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-Description: Fix FTBFS with Perl 5.16
- Patch taken from Fedora
-Debian-Bug: 676263
-Fedora-Bug: 839609
-Author: Jitka Plesnikova
-Origin: https://bugzilla.redhat.com/show_bug.cgi?id=839609
-
---- a/wml_backend/p3_eperl/eperl_perl5.h 2012-07-27 10:49:27.048508799 +0200
-+++ b/wml_backend/p3_eperl/eperl_perl5.h 2012-07-27 10:50:16.288714291 +0200
-@@ -72,9 +72,6 @@ 
- #  define PL_curstash curstash
- #endif
- 
--#ifndef WITH_THR
--#  define PL_defoutgv defoutgv
--#endif
- 
- /*  
-   Initialization of locales when building a new Perl interpreter.
\ No newline at end of file
