From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvi: 1.81.6 -> 1.81.6-unstable-2024-12-28
Date: Sat, 15 Nov 2025 15:30:10 +0000
Message-ID: <461954.patch.afc5f2455cb3@nixpkgs.nixlore.dev>
In-Reply-To: <461954@nixpkgs.nixlore.dev>
References: <461954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461954/commits/afc5f2455cb3dc54baaaeb1164534b4b6810173b
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvi/darwin.patch | 87 ++++++++++++++++++++++++++++++++
 pkgs/by-name/nv/nvi/package.nix  | 82 +++++++++++++++++++-----------
 2 files changed, 140 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/nv/nvi/darwin.patch

diff --git a/pkgs/by-name/nv/nvi/darwin.patch b/pkgs/by-name/nv/nvi/darwin.patch
new file mode 100644
index 000000000000..35c47c0011ac
--- /dev/null
+++ b/pkgs/by-name/nv/nvi/darwin.patch
@@ -0,0 +1,87 @@
+This is taken from https://github.com/macports/macports-ports/tree/master/editors/nvi/files
+patch-common_key.h.diff, patch-dist_port.h.in.diff and part of patch-includes.diff
+
+diff --git a/common/key.h b/common/key.h
+index db9acbd..cca7565 100644
+--- a/common/key.h
++++ b/common/key.h
+@@ -207,19 +207,6 @@ extern KEYLIST keylist[];
+ 	(KEYS_WAITING(sp) &&						\
+ 	    FL_ISSET((sp)->wp->i_event[(sp)->wp->i_next].e_flags, CH_MAPPED))
+ 
+-/*
+- * Ex/vi commands are generally separated by whitespace characters.  We
+- * can't use the standard isspace(3) macro because it returns true for
+- * characters like ^K in the ASCII character set.  The 4.4BSD isblank(3)
+- * macro does exactly what we want, but it's not portable yet.
+- *
+- * XXX
+- * Note side effect, ch is evaluated multiple times.
+- */
+-#ifndef isblank
+-#define	isblank(ch)	((ch) == ' ' || (ch) == '\t')
+-#endif
+-
+ /* The "standard" tab width, for displaying things to users. */
+ #define	STANDARD_TAB	6
+ 
+diff --git a/common/util.c b/common/util.c
+index 999eaaf..ffb9262 100644
+--- a/common/util.c
++++ b/common/util.c
+@@ -17,6 +17,7 @@ static const char sccsid[] = "$Id: util.c,v 10.22 2001/06/25 15:19:12 skimo Exp
+ #include <sys/queue.h>
+ 
+ #include <bitstring.h>
++#include <ctype.h>
+ #include <errno.h>
+ #include <limits.h>
+ #include <stdio.h>
+diff --git a/dist/port.h.in b/dist/port.h.in
+index 08342b0..67c4a23 100644
+--- a/dist/port.h.in
++++ b/dist/port.h.in
+@@ -39,7 +39,7 @@
+ #define	gettimeofday(tv, tz)	gettimeofday(tv)
+ #endif
+ 
+-/* 
++/*
+  * XXX
+  * If we don't have mmap, we fake it with read and write, but we'll
+  * still need the header information.
+@@ -184,10 +184,6 @@
+ #endif
+ #endif
+ 
+-#ifndef HAVE_MEMCPY
+-#define memcpy memmove
+-#endif
+-
+ #ifdef NEED_FPRINTF_PROTO
+ extern  int     fprintf( FILE *, const char *, ... );
+ #endif
+diff --git a/ex/ex_shell.c b/ex/ex_shell.c
+index 00ce137..9681677 100644
+--- a/ex/ex_shell.c
++++ b/ex/ex_shell.c
+@@ -18,6 +18,7 @@ static const char sccsid[] = "$Id: ex_shell.c,v 10.42 2003/11/05 17:11:54 skimo
+ #include <sys/wait.h>
+ 
+ #include <bitstring.h>
++#include <ctype.h>
+ #include <errno.h>
+ #include <limits.h>
+ #include <signal.h>
+diff --git a/vi/v_match.c b/vi/v_match.c
+index 2cbebd7..dd282a9 100644
+--- a/vi/v_match.c
++++ b/vi/v_match.c
+@@ -18,6 +18,7 @@ static const char sccsid[] = "$Id: v_match.c,v 10.10 2001/06/25 15:19:32 skimo E
+ #include <sys/time.h>
+ 
+ #include <bitstring.h>
++#include <ctype.h>
+ #include <limits.h>
+ #include <stdio.h>
+ #include <string.h>
diff --git a/pkgs/by-name/nv/nvi/package.nix b/pkgs/by-name/nv/nvi/package.nix
index d8c3fe35c95f..4df90e08faff 100644
--- a/pkgs/by-name/nv/nvi/package.nix
+++ b/pkgs/by-name/nv/nvi/package.nix
@@ -1,50 +1,74 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  fetchpatch,
+  fetchgit,
+  autoconf,
+  automake,
+  pkg-config,
+  libtool,
+  perl,
+  universal-ctags,
+  groff,
   ncurses,
-  db,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "nvi";
-  version = "1.81.6";
+  version = "1.81.6-unstable-2024-12-28";
 
-  src = fetchurl {
-    url = "https://deb.debian.org/debian/pool/main/n/nvi/nvi_${version}.orig.tar.gz";
-    sha256 = "13cp9iz017bk6ryi05jn7drbv7a5dyr201zqd3r4r8srj644ihwb";
+  src = fetchgit {
+    url = "https://repo.or.cz/nvi.git";
+    rev = "957906b0e3bcc0f795cf8c6b7313fcc4ec338784";
+    hash = "sha256-aOLP1xb54oZZFrFG/fzdTCvQFQBaxfi2X0i4Zqd2NpI=";
   };
 
-  patches = [
-    # Fix runtime error with modern versions of db.
-    (fetchpatch {
-      url = "https://src.fedoraproject.org/rpms/nvi/raw/f33/f/nvi-03-db4.patch";
-      sha256 = "1vpnly3dcldwl8gwl0jrh5yh0vhgbdhsh6xn7lnwhrawlvk6d55y";
-    })
-
-    # Fix build with Glibc.
-    (fetchpatch {
-      url = "https://src.fedoraproject.org/rpms/nvi/raw/f33/f/nvi-20-glibc_has_grantpt.patch";
-      sha256 = "1ypqj263wh53m5rgiag5c4gy1rksj2waginny1lcj34n72p2dsml";
-    })
+  patches = lib.optionals stdenv.hostPlatform.isDarwin [
+    # This is taken from https://github.com/macports/macports-ports/tree/master/editors/nvi/files
+    # patch-common_key.h.diff, patch-dist_port.h.in.diff and part of patch-includes.diff
+    # Fixing issues:
+    # 1. isblank clash with macOS sdk _ctypes.h
+    # 2. memcpy redefined
+    # 3. missing some headers
+    ./darwin.patch
+  ];
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    pkg-config
+    libtool
+    perl
+    universal-ctags
+    groff
   ];
 
   buildInputs = [
     ncurses
-    db
   ];
 
+  postPatch = ''
+    substituteInPlace dist/distrib \
+      --replace-fail "'\`git describe\` '('\$date')" "${finalAttrs.version}"
+  '';
+
   preConfigure = ''
-    cd build.unix
+    cd dist
+    patchShebangs --build distrib
+    ./distrib
   '';
-  configureScript = "../dist/configure";
-  configureFlags = [ "vi_cv_path_preserve=/tmp" ];
 
-  meta = with lib; {
+  configureFlags = [
+    "vi_cv_path_preserve=/tmp"
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = {
     description = "Berkeley Vi Editor";
-    license = licenses.free;
-    platforms = platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/nvi.x86_64-darwin
+    homepage = "https://repo.or.cz/nvi.git";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
+    mainProgram = "vi";
+    maintainers = with lib.maintainers; [ aleksana ];
   };
-}
+})
