From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] tetex: drop
Date: Fri, 23 Oct 2026 15:32:29 +0000
Message-ID: <577920.patch.3ba26f8224ce@nixpkgs.nixlore.dev>
In-Reply-To: <577920@nixpkgs.nixlore.dev>
References: <577920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577920/commits/3ba26f8224ce33e96926a86ac54776526c0510e2
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- unmaintained upstream since 2006
- `texliveTeTeX` should be a 1:1 replacement for *most* consumers
  - ns-3 doc building is broken currently anyways, but `epspdf` is part of texliveMedium too, no need for `tetex`
  - `usblogo` uses tetex to build pdf docs, this still works
  - `grafana-reporter` still builds, but is untested at runtime. It should however just work.
---
 pkgs/by-name/gr/grafana-reporter/package.nix |   4 +-
 pkgs/by-name/ns/ns-3/package.nix             |   6 +-
 pkgs/by-name/te/tetex/clang.patch            |  13 ---
 pkgs/by-name/te/tetex/environment.patch      |  35 -------
 pkgs/by-name/te/tetex/extramembot.patch      |  12 ---
 pkgs/by-name/te/tetex/getline.patch          |  96 ------------------
 pkgs/by-name/te/tetex/package.nix            | 101 -------------------
 pkgs/by-name/te/tetex/setup-hook.sh          |   7 --
 pkgs/by-name/uc/ucblogo/package.nix          |   4 +-
 pkgs/top-level/aliases.nix                   |   1 +
 10 files changed, 7 insertions(+), 272 deletions(-)
 delete mode 100644 pkgs/by-name/te/tetex/clang.patch
 delete mode 100644 pkgs/by-name/te/tetex/environment.patch
 delete mode 100644 pkgs/by-name/te/tetex/extramembot.patch
 delete mode 100644 pkgs/by-name/te/tetex/getline.patch
 delete mode 100644 pkgs/by-name/te/tetex/package.nix
 delete mode 100644 pkgs/by-name/te/tetex/setup-hook.sh

diff --git a/pkgs/by-name/gr/grafana-reporter/package.nix b/pkgs/by-name/gr/grafana-reporter/package.nix
index 43174f51ae32..00a526957a84 100644
--- a/pkgs/by-name/gr/grafana-reporter/package.nix
+++ b/pkgs/by-name/gr/grafana-reporter/package.nix
@@ -3,7 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   fetchpatch2,
-  tetex,
+  texliveTeTeX,
   makeWrapper,
 }:
 buildGoModule (finalAttrs: {
@@ -31,7 +31,7 @@ buildGoModule (finalAttrs: {
 
   postInstall = ''
     wrapProgram $out/bin/grafana-reporter \
-      --prefix PATH : ${lib.makeBinPath [ tetex ]}
+      --prefix PATH : ${lib.makeBinPath [ texliveTeTeX ]}
   '';
 
   meta = {
diff --git a/pkgs/by-name/ns/ns-3/package.nix b/pkgs/by-name/ns/ns-3/package.nix
index 91bf292685e0..175bb064996d 100644
--- a/pkgs/by-name/ns/ns-3/package.nix
+++ b/pkgs/by-name/ns/ns-3/package.nix
@@ -33,10 +33,9 @@
   doxygen ? null,
   graphviz ? null,
   imagemagick ? null,
-  # for manual, tetex is used to get the eps2pdf binary
-  # texlive to get latexmk. building manual still fails though
+  # for manual, texlive is used to get latexmk and the
+  # epstopdf binary. building manual still fails though
   dia,
-  tetex ? null,
   ghostscript ? null,
   texliveMedium ? null,
 
@@ -93,7 +92,6 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals withManual [
       dia
-      tetex
       ghostscript
       imagemagick
       texliveMedium
diff --git a/pkgs/by-name/te/tetex/clang.patch b/pkgs/by-name/te/tetex/clang.patch
deleted file mode 100644
index 50d83f624437..000000000000
--- a/pkgs/by-name/te/tetex/clang.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/texk/ps2pkm/type1.c b/texk/ps2pkm/type1.c
-index 027bf1f..4dcbad0 100644
---- a/texk/ps2pkm/type1.c
-+++ b/texk/ps2pkm/type1.c
-@@ -800,7 +800,7 @@ static void PSFakePush(Num)
- static DOUBLE PSFakePop ()
- {
-   if (PSFakeTop >= 0) return(PSFakeStack[PSFakeTop--]);
--  else Error0("PSFakePop : Stack empty\n");
-+  else { CC; IfTrace0(TRUE, "PSFakePop : Stack empty\n"); errflag = TRUE; return 0; }
-   /*NOTREACHED*/
- }
-  
diff --git a/pkgs/by-name/te/tetex/environment.patch b/pkgs/by-name/te/tetex/environment.patch
deleted file mode 100644
index 6e652849b773..000000000000
--- a/pkgs/by-name/te/tetex/environment.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-diff -rc --exclude=texmf.in tetex-src-3.0.orig/texk/kpathsea/texmf.in-teTeX tetex-src-3.0/texk/kpathsea/texmf.in-teTeX
-*** tetex-src-3.0.orig/texk/kpathsea/texmf.in-teTeX	2006-01-27 17:33:11.000000000 +0100
---- tetex-src-3.0/texk/kpathsea/texmf.in-teTeX	2006-01-27 17:38:35.000000000 +0100
-***************
-*** 104,109 ****
---- 104,115 ----
-  %   TEXMFCONFIG = @texmf@-config
-  TEXMFCONFIG = $HOME/.texmf-config
-  
-+ % TEXMFNIX is supposed to be unset. It's used by the Nix
-+ % system to add trees during the build of nix-expressions.
-+ 
-+ % TEXMFNIXHOME, for packages in the user environment.
-+ TEXMFNIXHOME = $HOME/.nix-profile/share/texmf-nix
-+ 
-  % Now, list all the texmf trees. If you have multiple trees you can
-  % use shell brace notation, like this:
-  %   TEXMF = {$TEXMFHOME,!!$TEXMFLOCAL,!!$TEXMFMAIN}
-***************
-*** 111,117 ****
-  %
-  % For texconfig to work properly, TEXMFCONGIG and TEXMFVAR should be named
-  % explicitly and before all other trees.
-! TEXMF = {!!$TEXMFCONFIG,!!$TEXMFVAR,$TEXMFHOME,!!$TEXMFSYSCONFIG,!!$TEXMFSYSVAR,!!$TEXMFMAIN,!!$TEXMFLOCAL,!!$TEXMFDIST}
-  
-  % The system trees.  These are the trees that are shared by all the users.
-  SYSTEXMF = $TEXMFLOCAL;$TEXMFMAIN;$TEXMFDIST
---- 117,123 ----
-  %
-  % For texconfig to work properly, TEXMFCONGIG and TEXMFVAR should be named
-  % explicitly and before all other trees.
-! TEXMF = {!!$TEXMFCONFIG,!!$TEXMFVAR,$TEXMFNIX,$TEXMFHOME,$TEXMFNIXHOME,!!$TEXMFSYSCONFIG,!!$TEXMFSYSVAR,!!$TEXMFMAIN,!!$TEXMFLOCAL,!!$TEXMFDIST}
-  
-  % The system trees.  These are the trees that are shared by all the users.
-  SYSTEXMF = $TEXMFLOCAL;$TEXMFMAIN;$TEXMFDIST
diff --git a/pkgs/by-name/te/tetex/extramembot.patch b/pkgs/by-name/te/tetex/extramembot.patch
deleted file mode 100644
index f6c954fcfa5c..000000000000
--- a/pkgs/by-name/te/tetex/extramembot.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff -up texlive-2007/texk/web2c/tex.ch.extramembot texlive-2007/texk/web2c/tex.ch
---- texlive-2007/texk/web2c/tex.ch.extramembot	2006-12-19 02:11:11.000000000 +0100
-+++ texlive-2007/texk/web2c/tex.ch	2011-11-30 12:03:32.052795763 +0100
-@@ -365,7 +365,7 @@ for i:=@'177 to @'377 do xchr[i]:=i;
- {Initialize enc\TeX\ data.}
- for i:=0 to 255 do mubyte_read[i]:=null;
- for i:=0 to 255 do mubyte_write[i]:=0;
--for i:=0 to 128 do mubyte_cswrite[i]:=null;
-+for i:=0 to 127 do mubyte_cswrite[i]:=null;
- mubyte_keep := 0; mubyte_start := false; 
- write_noexpanding := false; cs_converting := false;
- special_printing := false; message_printing := false;
diff --git a/pkgs/by-name/te/tetex/getline.patch b/pkgs/by-name/te/tetex/getline.patch
deleted file mode 100644
index c82c1b3ac360..000000000000
--- a/pkgs/by-name/te/tetex/getline.patch
+++ /dev/null
@@ -1,96 +0,0 @@
-Glibc 2.10 has a `getline' symbol that clashes with teTeX's.
-Taken from http://lists.ibiblio.org/pipermail/sm-commit/2009-July/024831.html
-
-diff -rc -x '*~' tetex-src-3.0-orig/texk/dvipsk/afm2tfm.c tetex-src-3.0/texk/dvipsk/afm2tfm.c
-*** tetex-src-3.0-orig/texk/dvipsk/afm2tfm.c	2005-01-30 14:17:09.000000000 +0100
---- tetex-src-3.0/texk/dvipsk/afm2tfm.c	2010-02-03 13:50:21.000000000 +0100
-***************
-*** 257,263 ****
-  }
-  
-  int
-! getline P1H(void) {
-     register char *p ;
-     register int c ;
-  
---- 257,263 ----
-  }
-  
-  int
-! tetex_getline P1H(void) {
-     register char *p ;
-     register int c ;
-  
-***************
-*** 606,612 ****
-     ai = newchar() ;
-     ai->adobenum = -1 ;
-     ai->adobename = "||" ; /* boundary character name */
-!    while (getline()) {
-        switch(interest(paramstring())) {
-  case FontName:
-           fontname = paramnewstring() ;
---- 606,612 ----
-     ai = newchar() ;
-     ai->adobenum = -1 ;
-     ai->adobename = "||" ; /* boundary character name */
-!    while (tetex_getline()) {
-        switch(interest(paramstring())) {
-  case FontName:
-           fontname = paramnewstring() ;
-***************
-*** 1882,1888 ****
-  
-     while (1) {
-        while (param == 0 || *param == 0) {
-!          if (getline() == 0)
-              error("! premature end in encoding file") ;
-           for (p=buffer; *p; p++)
-              if (*p == '%') {
---- 1882,1888 ----
-  
-     while (1) {
-        while (param == 0 || *param == 0) {
-!          if (tetex_getline() == 0)
-              error("! premature end in encoding file") ;
-           for (p=buffer; *p; p++)
-              if (*p == '%') {
-***************
-*** 1973,1979 ****
-        p = gettoken() ;
-        if (strcmp(p, "]"))
-           error("! token 258 in encoding must be make-array (])") ;
-!       while (getline()) {
-           for (p=buffer; *p; p++)
-              if (*p == '%') {
-                 if (ignoreligkern == 0)
---- 1973,1979 ----
-        p = gettoken() ;
-        if (strcmp(p, "]"))
-           error("! token 258 in encoding must be make-array (])") ;
-!       while (tetex_getline()) {
-           for (p=buffer; *p; p++)
-              if (*p == '%') {
-                 if (ignoreligkern == 0)
-diff -rc -x '*~' tetex-src-3.0-orig/texk/web2c/cpascal.h tetex-src-3.0/texk/web2c/cpascal.h
-*** tetex-src-3.0-orig/texk/web2c/cpascal.h	2004-08-28 22:49:59.000000000 +0200
---- tetex-src-3.0/texk/web2c/cpascal.h	2010-02-03 13:51:04.000000000 +0100
-***************
-*** 240,245 ****
---- 240,255 ----
-  #undef getname
-  #define getname vms_getname
-  #endif
-+ 
-+ /* Apparently POSIX 2008 has getline and glibc 2.9.90 exports it.
-+  *    tangle, weave, et al. use that symbol; try to define it away so
-+  *       something that a standard won't usurp.
-+  * From http://tutimura.ath.cx/ptetex/?%C6%B0%BA%EE%CA%F3%B9%F0%2F134 */
-+ #ifdef getline
-+ #undef getline
-+ #endif
-+ #define getline web2c_getline
-+ 
-  
-  /* Declarations for the routines we provide ourselves in lib/.  */
-  
diff --git a/pkgs/by-name/te/tetex/package.nix b/pkgs/by-name/te/tetex/package.nix
deleted file mode 100644
index c90b15260d68..000000000000
--- a/pkgs/by-name/te/tetex/package.nix
+++ /dev/null
@@ -1,101 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  flex,
-  bison,
-  zlib,
-  libpng12,
-  ncurses,
-  ed,
-  automake,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "tetex";
-  version = "3.0";
-
-  src = fetchurl {
-    url = "https://mirrors.ctan.org/obsolete/systems/unix/teTeX/${finalAttrs.version}/distrib/tetex-src-${finalAttrs.version}.tar.gz";
-    sha256 = "16v44465ipd9yyqri9rgxp6rbgs194k4sh1kckvccvdsnnp7w3ww";
-  };
-
-  texmf = fetchurl {
-    url = "https://mirrors.ctan.org/obsolete/systems/unix/teTeX/${finalAttrs.version}/distrib/tetex-texmf-${finalAttrs.version}.tar.gz";
-    sha256 = "1hj06qvm02a2hx1a67igp45kxlbkczjlg20gr8lbp73l36k8yfvc";
-  };
-
-  buildInputs = [
-    flex
-    bison
-    zlib
-    libpng12
-    ncurses
-    ed
-  ];
-
-  hardeningDisable = [ "format" ];
-
-  # fixes "error: conflicting types for 'calloc'", etc.
-  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    sed -i 57d texk/kpathsea/c-std.h
-  '';
-
-  preConfigure =
-    if stdenv.hostPlatform.isCygwin then
-      ''
-        find ./ -name "config.guess" -exec rm {} \; -exec ln -s ${automake}/share/automake-*/config.guess {} \;
-      ''
-    else
-      null;
-
-  patches = [
-    ./environment.patch
-    ./getline.patch
-    ./clang.patch
-    ./extramembot.patch
-  ];
-
-  setupHook = ./setup-hook.sh;
-
-  env = {
-    CFLAGS = "-std=gnu89";
-    CXXFLAGS = "-std=c++03";
-  };
-
-  configureFlags = [
-    "--disable-multiplatform"
-    "--without-x11"
-    "--without-xdvik"
-    "--without-oxdvik"
-    "--without-texinfo"
-    "--without-texi2html"
-    "--with-system-zlib"
-    "--with-system-pnglib"
-    "--with-system-ncurses"
-  ]
-  # couldn't get gsftopk working on darwin
-  ++ lib.optional stdenv.hostPlatform.isDarwin "--without-gsftopk";
-
-  postUnpack = ''
-    mkdir -p $out/share/texmf
-    mkdir -p $out/share/texmf-dist
-    gunzip < $texmf | (cd $out/share/texmf-dist && tar xvf -)
-
-    substituteInPlace ./tetex-src-3.0/configure --replace /usr/bin/install $(type -P install)
-  '';
-
-  meta = {
-    description = "Full-featured (La)TeX distribution";
-    homepage = "http://www.tug.org/tetex/";
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-    hydraPlatforms = [ ];
-    license =
-      with lib.licenses;
-      AND [
-        gpl2Plus # Bundles some GPL2+ dependencies
-        free # Package itself is miscellaneously free
-      ];
-  };
-})
diff --git a/pkgs/by-name/te/tetex/setup-hook.sh b/pkgs/by-name/te/tetex/setup-hook.sh
deleted file mode 100644
index 5faef7fe5df5..000000000000
--- a/pkgs/by-name/te/tetex/setup-hook.sh
+++ /dev/null
@@ -1,7 +0,0 @@
-addTeXMFPath () {
-    if test -d "$1/share/texmf-nix"; then
-        export TEXINPUTS="${TEXINPUTS}${TEXINPUTS:+:}$1/share/texmf-nix//:"
-    fi
-}
-
-addEnvHooks "$targetOffset" addTeXMFPath
diff --git a/pkgs/by-name/uc/ucblogo/package.nix b/pkgs/by-name/uc/ucblogo/package.nix
index dd64a4581d8b..2c2af232cfb6 100644
--- a/pkgs/by-name/uc/ucblogo/package.nix
+++ b/pkgs/by-name/uc/ucblogo/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   wxwidgets_3_2,
   texinfo,
-  tetex,
+  texliveTeTeX,
   wrapGAppsHook3,
   autoconf-archive,
   autoreconfHook,
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
     autoconf-archive
     texinfo
-    tetex
+    texliveTeTeX
     wrapGAppsHook3
   ];
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 61d4f5512889..80f895506970 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2643,6 +2643,7 @@ mapAliases {
   terraform_plugins_test = throw "'terraform_plugins_test' has been renamed to/replaced by 'terraform.tests.terraform_plugins_test'"; # Added 2026-08-29
   testVersion = throw "'testVersion' has been renamed to/replaced by 'testers.testVersion'"; # Converted to throw 2025-10-27
   tet = throw "'tet' has been removed for lack of maintenance"; # Added 2025-10-12
+  tetex = warnAlias "'tetex' has been removed as it was unmaintained upstream since 2006. Consider updating to a more maintained TeX implementation." texliveTeTeX; # Added 2026-10-23
   tewi-font = throw "'tewi-font' has been removed because it was removed from upstream"; # Added 2025-12-18
   texinfo4 = throw "'texinfo4' has been removed in favor of the latest version"; # Added 2025-06-08
   texinfo6 = throw "'texinfo6' has been removed in favor of the latest version"; # Added 2025-12-17
