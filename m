From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termcap: fix build
Date: Mon, 12 Jan 2026 07:13:25 +0000
Message-ID: <479265.patch.c2f15e46c658@nixpkgs.nixlore.dev>
In-Reply-To: <479265@nixpkgs.nixlore.dev>
References: <479265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479265/commits/c2f15e46c65866536bdaa2d92c3997780b6b2681
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../te/termcap/function-declarations.patch    | 47 +++++++++++++++++++
 pkgs/by-name/te/termcap/package.nix           | 21 +++++----
 2 files changed, 60 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/te/termcap/function-declarations.patch

diff --git a/pkgs/by-name/te/termcap/function-declarations.patch b/pkgs/by-name/te/termcap/function-declarations.patch
new file mode 100644
index 000000000000..9783bd019123
--- /dev/null
+++ b/pkgs/by-name/te/termcap/function-declarations.patch
@@ -0,0 +1,47 @@
+--- a/termcap.c
++++ b/termcap.c
+@@ -126,7 +126,7 @@
+    for tgetnum, tgetflag and tgetstr to find.  */
+ static char *term_entry;
+ 
+-static char *tgetst1 ();
++static char *tgetst1 (char *ptr, char **area);
+ 
+ /* Search entry BP for capability CAP.
+    Return a pointer to the capability (in BP) if found,
+@@ -317,7 +317,7 @@
+ tputs (str, nlines, outfun)
+      register char *str;
+      int nlines;
+-     register int (*outfun) ();
++     register int (*outfun) (...);
+ {
+   register int padcount = 0;
+   register int speed;
+@@ -389,10 +389,10 @@
+ 
+ /* Forward declarations of static functions.  */
+ 
+-static int scan_file ();
+-static char *gobble_line ();
+-static int compare_contin ();
+-static int name_match ();
++static int scan_file (char *str, int fd, register struct termcap_buffer *bufp);
++static char *gobble_line (int fd, register struct termcap_buffer *bufp, char *append_end);
++static int compare_contin (register char *str1, register char *str2);
++static int name_match (char *line, char *name);
+ 
+ #ifdef VMS
+ 
+--- a/tparam.c
++++ b/tparam.c
+@@ -88,7 +88,8 @@
+ 
+    The fourth and following args to tparam serve as the parameter values.  */
+ 
+-static char *tparam1 ();
++static char *tparam1 (char *string, char *outstring, int len, char *up, char *left, register int *argp);
++
+ 
+ /* VARARGS 2 */
+ char *
diff --git a/pkgs/by-name/te/termcap/package.nix b/pkgs/by-name/te/termcap/package.nix
index a0cf6eaadeb6..74a1922a79f1 100644
--- a/pkgs/by-name/te/termcap/package.nix
+++ b/pkgs/by-name/te/termcap/package.nix
@@ -1,23 +1,25 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchzip,
   fetchpatch,
   autoreconfHook,
   enableStatic ? stdenv.hostPlatform.isStatic,
   enableShared ? !stdenv.hostPlatform.isStatic,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "termcap";
   version = "1.3.1";
 
-  src = fetchurl {
-    url = "mirror://gnu/termcap/termcap-${version}.tar.gz";
-    hash = "sha256-kaDiLlOHykRntbyxjt8cUbkwJi/UZtX9o5bdnSZxkQA=";
+  src = fetchzip {
+    url = "mirror://gnu/termcap/termcap-${finalAttrs.version}.tar.gz";
+    hash = "sha256-IO0rqQuhd+U3haNOY6w7tDRGNbNEwTgKyj2s+509RUo=";
   };
 
   patches = [
+    ./function-declarations.patch
+
     (fetchpatch {
       name = "0001-tparam-replace-write-with-fprintf.patch";
       url = "https://github.com/msys2/MINGW-packages/raw/c6691ad1bd9d4c6823a18068ca0683c3e32ea005/mingw-w64-termcap/0001-tparam-replace-write-with-fprintf.patch";
@@ -40,7 +42,7 @@ stdenv.mkDerivation rec {
     "AR=${stdenv.cc.targetPrefix}ar"
   ];
 
-  env.NIX_CFLAGS_COMPILE = toString (
+  env.NIX_CFLAGS_COMPILE = lib.concatStringsSep " " (
     [
       "-DSTDC_HEADERS"
     ]
@@ -73,7 +75,10 @@ stdenv.mkDerivation rec {
     description = "Terminal feature database";
     homepage = "https://www.gnu.org/software/termutils/";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ wegank ];
+    maintainers = with lib.maintainers; [
+      prince213
+      wegank
+    ];
     platforms = lib.platforms.all;
   };
-}
+})
