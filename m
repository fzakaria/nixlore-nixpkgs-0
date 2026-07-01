From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tetex: migrate to by-name
Date: Wed, 01 Jul 2026 07:41:10 +0000
Message-ID: <537310.patch.1992c9070d65@nixpkgs.nixlore.dev>
In-Reply-To: <537310@nixpkgs.nixlore.dev>
References: <537310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537310/commits/1992c9070d65d8cfd8a2a79ef38785953aa11943
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tetex/clang.patch             | 13 +++
 pkgs/by-name/te/tetex/environment.patch       | 35 +++++++
 pkgs/by-name/te/tetex/extramembot.patch       | 12 +++
 pkgs/by-name/te/tetex/getline.patch           | 96 +++++++++++++++++++
 pkgs/by-name/te/tetex/package.nix             | 95 ++++++++++++++++++
 pkgs/by-name/te/tetex/setup-hook.sh           |  7 ++
 pkgs/tools/typesetting/tex/tetex/clang.patch  | 13 ---
 pkgs/tools/typesetting/tex/tetex/default.nix  | 95 ------------------
 .../typesetting/tex/tetex/environment.patch   | 35 -------
 .../typesetting/tex/tetex/extramembot.patch   | 12 ---
 .../tools/typesetting/tex/tetex/getline.patch | 96 -------------------
 .../tools/typesetting/tex/tetex/setup-hook.sh |  7 --
 pkgs/top-level/all-packages.nix               |  2 -
 13 files changed, 258 insertions(+), 260 deletions(-)
 create mode 100644 pkgs/by-name/te/tetex/clang.patch
 create mode 100644 pkgs/by-name/te/tetex/environment.patch
 create mode 100644 pkgs/by-name/te/tetex/extramembot.patch
 create mode 100644 pkgs/by-name/te/tetex/getline.patch
 create mode 100644 pkgs/by-name/te/tetex/package.nix
 create mode 100644 pkgs/by-name/te/tetex/setup-hook.sh
 delete mode 100644 pkgs/tools/typesetting/tex/tetex/clang.patch
 delete mode 100644 pkgs/tools/typesetting/tex/tetex/default.nix
 delete mode 100644 pkgs/tools/typesetting/tex/tetex/environment.patch
 delete mode 100644 pkgs/tools/typesetting/tex/tetex/extramembot.patch
 delete mode 100644 pkgs/tools/typesetting/tex/tetex/getline.patch
 delete mode 100644 pkgs/tools/typesetting/tex/tetex/setup-hook.sh

diff --git a/pkgs/by-name/te/tetex/clang.patch b/pkgs/by-name/te/tetex/clang.patch
new file mode 100644
index 000000000000..50d83f624437
--- /dev/null
+++ b/pkgs/by-name/te/tetex/clang.patch
@@ -0,0 +1,13 @@
+diff --git a/texk/ps2pkm/type1.c b/texk/ps2pkm/type1.c
+index 027bf1f..4dcbad0 100644
+--- a/texk/ps2pkm/type1.c
++++ b/texk/ps2pkm/type1.c
+@@ -800,7 +800,7 @@ static void PSFakePush(Num)
+ static DOUBLE PSFakePop ()
+ {
+   if (PSFakeTop >= 0) return(PSFakeStack[PSFakeTop--]);
+-  else Error0("PSFakePop : Stack empty\n");
++  else { CC; IfTrace0(TRUE, "PSFakePop : Stack empty\n"); errflag = TRUE; return 0; }
+   /*NOTREACHED*/
+ }
+  
diff --git a/pkgs/by-name/te/tetex/environment.patch b/pkgs/by-name/te/tetex/environment.patch
new file mode 100644
index 000000000000..6e652849b773
--- /dev/null
+++ b/pkgs/by-name/te/tetex/environment.patch
@@ -0,0 +1,35 @@
+diff -rc --exclude=texmf.in tetex-src-3.0.orig/texk/kpathsea/texmf.in-teTeX tetex-src-3.0/texk/kpathsea/texmf.in-teTeX
+*** tetex-src-3.0.orig/texk/kpathsea/texmf.in-teTeX	2006-01-27 17:33:11.000000000 +0100
+--- tetex-src-3.0/texk/kpathsea/texmf.in-teTeX	2006-01-27 17:38:35.000000000 +0100
+***************
+*** 104,109 ****
+--- 104,115 ----
+  %   TEXMFCONFIG = @texmf@-config
+  TEXMFCONFIG = $HOME/.texmf-config
+  
++ % TEXMFNIX is supposed to be unset. It's used by the Nix
++ % system to add trees during the build of nix-expressions.
++ 
++ % TEXMFNIXHOME, for packages in the user environment.
++ TEXMFNIXHOME = $HOME/.nix-profile/share/texmf-nix
++ 
+  % Now, list all the texmf trees. If you have multiple trees you can
+  % use shell brace notation, like this:
+  %   TEXMF = {$TEXMFHOME,!!$TEXMFLOCAL,!!$TEXMFMAIN}
+***************
+*** 111,117 ****
+  %
+  % For texconfig to work properly, TEXMFCONGIG and TEXMFVAR should be named
+  % explicitly and before all other trees.
+! TEXMF = {!!$TEXMFCONFIG,!!$TEXMFVAR,$TEXMFHOME,!!$TEXMFSYSCONFIG,!!$TEXMFSYSVAR,!!$TEXMFMAIN,!!$TEXMFLOCAL,!!$TEXMFDIST}
+  
+  % The system trees.  These are the trees that are shared by all the users.
+  SYSTEXMF = $TEXMFLOCAL;$TEXMFMAIN;$TEXMFDIST
+--- 117,123 ----
+  %
+  % For texconfig to work properly, TEXMFCONGIG and TEXMFVAR should be named
+  % explicitly and before all other trees.
+! TEXMF = {!!$TEXMFCONFIG,!!$TEXMFVAR,$TEXMFNIX,$TEXMFHOME,$TEXMFNIXHOME,!!$TEXMFSYSCONFIG,!!$TEXMFSYSVAR,!!$TEXMFMAIN,!!$TEXMFLOCAL,!!$TEXMFDIST}
+  
+  % The system trees.  These are the trees that are shared by all the users.
+  SYSTEXMF = $TEXMFLOCAL;$TEXMFMAIN;$TEXMFDIST
diff --git a/pkgs/by-name/te/tetex/extramembot.patch b/pkgs/by-name/te/tetex/extramembot.patch
new file mode 100644
index 000000000000..f6c954fcfa5c
--- /dev/null
+++ b/pkgs/by-name/te/tetex/extramembot.patch
@@ -0,0 +1,12 @@
+diff -up texlive-2007/texk/web2c/tex.ch.extramembot texlive-2007/texk/web2c/tex.ch
+--- texlive-2007/texk/web2c/tex.ch.extramembot	2006-12-19 02:11:11.000000000 +0100
++++ texlive-2007/texk/web2c/tex.ch	2011-11-30 12:03:32.052795763 +0100
+@@ -365,7 +365,7 @@ for i:=@'177 to @'377 do xchr[i]:=i;
+ {Initialize enc\TeX\ data.}
+ for i:=0 to 255 do mubyte_read[i]:=null;
+ for i:=0 to 255 do mubyte_write[i]:=0;
+-for i:=0 to 128 do mubyte_cswrite[i]:=null;
++for i:=0 to 127 do mubyte_cswrite[i]:=null;
+ mubyte_keep := 0; mubyte_start := false; 
+ write_noexpanding := false; cs_converting := false;
+ special_printing := false; message_printing := false;
diff --git a/pkgs/by-name/te/tetex/getline.patch b/pkgs/by-name/te/tetex/getline.patch
new file mode 100644
index 000000000000..c82c1b3ac360
--- /dev/null
+++ b/pkgs/by-name/te/tetex/getline.patch
@@ -0,0 +1,96 @@
+Glibc 2.10 has a `getline' symbol that clashes with teTeX's.
+Taken from http://lists.ibiblio.org/pipermail/sm-commit/2009-July/024831.html
+
+diff -rc -x '*~' tetex-src-3.0-orig/texk/dvipsk/afm2tfm.c tetex-src-3.0/texk/dvipsk/afm2tfm.c
+*** tetex-src-3.0-orig/texk/dvipsk/afm2tfm.c	2005-01-30 14:17:09.000000000 +0100
+--- tetex-src-3.0/texk/dvipsk/afm2tfm.c	2010-02-03 13:50:21.000000000 +0100
+***************
+*** 257,263 ****
+  }
+  
+  int
+! getline P1H(void) {
+     register char *p ;
+     register int c ;
+  
+--- 257,263 ----
+  }
+  
+  int
+! tetex_getline P1H(void) {
+     register char *p ;
+     register int c ;
+  
+***************
+*** 606,612 ****
+     ai = newchar() ;
+     ai->adobenum = -1 ;
+     ai->adobename = "||" ; /* boundary character name */
+!    while (getline()) {
+        switch(interest(paramstring())) {
+  case FontName:
+           fontname = paramnewstring() ;
+--- 606,612 ----
+     ai = newchar() ;
+     ai->adobenum = -1 ;
+     ai->adobename = "||" ; /* boundary character name */
+!    while (tetex_getline()) {
+        switch(interest(paramstring())) {
+  case FontName:
+           fontname = paramnewstring() ;
+***************
+*** 1882,1888 ****
+  
+     while (1) {
+        while (param == 0 || *param == 0) {
+!          if (getline() == 0)
+              error("! premature end in encoding file") ;
+           for (p=buffer; *p; p++)
+              if (*p == '%') {
+--- 1882,1888 ----
+  
+     while (1) {
+        while (param == 0 || *param == 0) {
+!          if (tetex_getline() == 0)
+              error("! premature end in encoding file") ;
+           for (p=buffer; *p; p++)
+              if (*p == '%') {
+***************
+*** 1973,1979 ****
+        p = gettoken() ;
+        if (strcmp(p, "]"))
+           error("! token 258 in encoding must be make-array (])") ;
+!       while (getline()) {
+           for (p=buffer; *p; p++)
+              if (*p == '%') {
+                 if (ignoreligkern == 0)
+--- 1973,1979 ----
+        p = gettoken() ;
+        if (strcmp(p, "]"))
+           error("! token 258 in encoding must be make-array (])") ;
+!       while (tetex_getline()) {
+           for (p=buffer; *p; p++)
+              if (*p == '%') {
+                 if (ignoreligkern == 0)
+diff -rc -x '*~' tetex-src-3.0-orig/texk/web2c/cpascal.h tetex-src-3.0/texk/web2c/cpascal.h
+*** tetex-src-3.0-orig/texk/web2c/cpascal.h	2004-08-28 22:49:59.000000000 +0200
+--- tetex-src-3.0/texk/web2c/cpascal.h	2010-02-03 13:51:04.000000000 +0100
+***************
+*** 240,245 ****
+--- 240,255 ----
+  #undef getname
+  #define getname vms_getname
+  #endif
++ 
++ /* Apparently POSIX 2008 has getline and glibc 2.9.90 exports it.
++  *    tangle, weave, et al. use that symbol; try to define it away so
++  *       something that a standard won't usurp.
++  * From http://tutimura.ath.cx/ptetex/?%C6%B0%BA%EE%CA%F3%B9%F0%2F134 */
++ #ifdef getline
++ #undef getline
++ #endif
++ #define getline web2c_getline
++ 
+  
+  /* Declarations for the routines we provide ourselves in lib/.  */
+  
diff --git a/pkgs/by-name/te/tetex/package.nix b/pkgs/by-name/te/tetex/package.nix
new file mode 100644
index 000000000000..f42138f5fdfa
--- /dev/null
+++ b/pkgs/by-name/te/tetex/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  flex,
+  bison,
+  zlib,
+  libpng12,
+  ncurses,
+  ed,
+  automake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tetex";
+  version = "3.0";
+
+  src = fetchurl {
+    url = "https://mirrors.ctan.org/obsolete/systems/unix/teTeX/${finalAttrs.version}/distrib/tetex-src-${finalAttrs.version}.tar.gz";
+    sha256 = "16v44465ipd9yyqri9rgxp6rbgs194k4sh1kckvccvdsnnp7w3ww";
+  };
+
+  texmf = fetchurl {
+    url = "https://mirrors.ctan.org/obsolete/systems/unix/teTeX/${finalAttrs.version}/distrib/tetex-texmf-${finalAttrs.version}.tar.gz";
+    sha256 = "1hj06qvm02a2hx1a67igp45kxlbkczjlg20gr8lbp73l36k8yfvc";
+  };
+
+  buildInputs = [
+    flex
+    bison
+    zlib
+    libpng12
+    ncurses
+    ed
+  ];
+
+  hardeningDisable = [ "format" ];
+
+  # fixes "error: conflicting types for 'calloc'", etc.
+  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    sed -i 57d texk/kpathsea/c-std.h
+  '';
+
+  preConfigure =
+    if stdenv.hostPlatform.isCygwin then
+      ''
+        find ./ -name "config.guess" -exec rm {} \; -exec ln -s ${automake}/share/automake-*/config.guess {} \;
+      ''
+    else
+      null;
+
+  patches = [
+    ./environment.patch
+    ./getline.patch
+    ./clang.patch
+    ./extramembot.patch
+  ];
+
+  setupHook = ./setup-hook.sh;
+
+  env = {
+    CFLAGS = "-std=gnu89";
+    CXXFLAGS = "-std=c++03";
+  };
+
+  configureFlags = [
+    "--disable-multiplatform"
+    "--without-x11"
+    "--without-xdvik"
+    "--without-oxdvik"
+    "--without-texinfo"
+    "--without-texi2html"
+    "--with-system-zlib"
+    "--with-system-pnglib"
+    "--with-system-ncurses"
+  ]
+  # couldn't get gsftopk working on darwin
+  ++ lib.optional stdenv.hostPlatform.isDarwin "--without-gsftopk";
+
+  postUnpack = ''
+    mkdir -p $out/share/texmf
+    mkdir -p $out/share/texmf-dist
+    gunzip < $texmf | (cd $out/share/texmf-dist && tar xvf -)
+
+    substituteInPlace ./tetex-src-3.0/configure --replace /usr/bin/install $(type -P install)
+  '';
+
+  meta = {
+    description = "Full-featured (La)TeX distribution";
+    homepage = "http://www.tug.org/tetex/";
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+    hydraPlatforms = [ ];
+  };
+})
diff --git a/pkgs/by-name/te/tetex/setup-hook.sh b/pkgs/by-name/te/tetex/setup-hook.sh
new file mode 100644
index 000000000000..5faef7fe5df5
--- /dev/null
+++ b/pkgs/by-name/te/tetex/setup-hook.sh
@@ -0,0 +1,7 @@
+addTeXMFPath () {
+    if test -d "$1/share/texmf-nix"; then
+        export TEXINPUTS="${TEXINPUTS}${TEXINPUTS:+:}$1/share/texmf-nix//:"
+    fi
+}
+
+addEnvHooks "$targetOffset" addTeXMFPath
diff --git a/pkgs/tools/typesetting/tex/tetex/clang.patch b/pkgs/tools/typesetting/tex/tetex/clang.patch
deleted file mode 100644
index 50d83f624437..000000000000
--- a/pkgs/tools/typesetting/tex/tetex/clang.patch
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
diff --git a/pkgs/tools/typesetting/tex/tetex/default.nix b/pkgs/tools/typesetting/tex/tetex/default.nix
deleted file mode 100644
index b5c09d0a2ccb..000000000000
--- a/pkgs/tools/typesetting/tex/tetex/default.nix
+++ /dev/null
@@ -1,95 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  flex,
-  bison,
-  zlib,
-  libpng,
-  ncurses,
-  ed,
-  automake,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "tetex";
-  version = "3.0";
-
-  src = fetchurl {
-    url = "https://mirrors.ctan.org/obsolete/systems/unix/teTeX/${version}/distrib/tetex-src-${version}.tar.gz";
-    sha256 = "16v44465ipd9yyqri9rgxp6rbgs194k4sh1kckvccvdsnnp7w3ww";
-  };
-
-  texmf = fetchurl {
-    url = "https://mirrors.ctan.org/obsolete/systems/unix/teTeX/${version}/distrib/tetex-texmf-${version}.tar.gz";
-    sha256 = "1hj06qvm02a2hx1a67igp45kxlbkczjlg20gr8lbp73l36k8yfvc";
-  };
-
-  buildInputs = [
-    flex
-    bison
-    zlib
-    libpng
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
-  };
-}
diff --git a/pkgs/tools/typesetting/tex/tetex/environment.patch b/pkgs/tools/typesetting/tex/tetex/environment.patch
deleted file mode 100644
index 6e652849b773..000000000000
--- a/pkgs/tools/typesetting/tex/tetex/environment.patch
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
diff --git a/pkgs/tools/typesetting/tex/tetex/extramembot.patch b/pkgs/tools/typesetting/tex/tetex/extramembot.patch
deleted file mode 100644
index f6c954fcfa5c..000000000000
--- a/pkgs/tools/typesetting/tex/tetex/extramembot.patch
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
diff --git a/pkgs/tools/typesetting/tex/tetex/getline.patch b/pkgs/tools/typesetting/tex/tetex/getline.patch
deleted file mode 100644
index c82c1b3ac360..000000000000
--- a/pkgs/tools/typesetting/tex/tetex/getline.patch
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
diff --git a/pkgs/tools/typesetting/tex/tetex/setup-hook.sh b/pkgs/tools/typesetting/tex/tetex/setup-hook.sh
deleted file mode 100644
index 5faef7fe5df5..000000000000
--- a/pkgs/tools/typesetting/tex/tetex/setup-hook.sh
+++ /dev/null
@@ -1,7 +0,0 @@
-addTeXMFPath () {
-    if test -d "$1/share/texmf-nix"; then
-        export TEXINPUTS="${TEXINPUTS}${TEXINPUTS:+:}$1/share/texmf-nix//:"
-    fi
-}
-
-addEnvHooks "$targetOffset" addTeXMFPath
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5c7efee4fdaa..7d3cdd136f86 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1581,8 +1581,6 @@ with pkgs;
 
   pgf = pgf2;
 
-  tetex = callPackage ../tools/typesetting/tex/tetex { libpng = libpng12; };
-
   texFunctions = callPackage ../tools/typesetting/tex/nix pkgs;
 
   # TeX Live; see https://nixos.org/nixpkgs/manual/#sec-language-texlive
