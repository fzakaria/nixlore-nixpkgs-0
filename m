From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] termcap: fix K&R-style prototypes for modern compilers
Date: Sat, 03 Jan 2026 16:07:33 +0000
Message-ID: <476638.patch.de692fa41dbf@nixpkgs.nixlore.dev>
In-Reply-To: <476638@nixpkgs.nixlore.dev>
References: <476638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476638/commits/de692fa41dbf87fac7c0558617d42ae6b4063928
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newer compilers reject K&R-style forward declarations and unprototyped callbacks in termcap's sources.

Add two small patches to make the function and callback prototypes explicit.

Reference: MSYS2 mingw-w64-termcap packaging.
---
 .../te/termcap/fix-termcap-prototypes.patch   | 31 +++++++++++++++++++
 .../te/termcap/fix-tparam1-prototype.patch    | 12 +++++++
 pkgs/by-name/te/termcap/package.nix           |  4 +++
 3 files changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/te/termcap/fix-termcap-prototypes.patch
 create mode 100644 pkgs/by-name/te/termcap/fix-tparam1-prototype.patch

diff --git a/pkgs/by-name/te/termcap/fix-termcap-prototypes.patch b/pkgs/by-name/te/termcap/fix-termcap-prototypes.patch
new file mode 100644
index 000000000000..cb9b896e1a0f
--- /dev/null
+++ b/pkgs/by-name/te/termcap/fix-termcap-prototypes.patch
@@ -0,0 +1,31 @@
+--- a/termcap.c
++++ b/termcap.c
+@@ -124,5 +124,5 @@
+ static char *term_entry;
+ 
+-static char *tgetst1 ();
++static char *tgetst1 (char *ptr, char **area);
+ 
+ /* Search entry BP for capability CAP.
+@@ -306,7 +306,7 @@
+ void
+ tputs (str, nlines, outfun)
+      register char *str;
+      int nlines;
+-     register int (*outfun) ();
++     register int (*outfun) (int);
+ {
+   register int padcount = 0;
+@@ -386,8 +386,8 @@
+ /* Forward declarations of static functions.  */
+ 
+-static int scan_file ();
+-static char *gobble_line ();
+-static int compare_contin ();
+-static int name_match ();
++static int scan_file (char *str, int fd, struct termcap_buffer *bufp);
++static char *gobble_line (int fd, struct termcap_buffer *bufp, char *append_end);
++static int compare_contin (char *str1, char *str2);
++static int name_match (char *line, char *name);
+ 
+ #ifdef VMS
diff --git a/pkgs/by-name/te/termcap/fix-tparam1-prototype.patch b/pkgs/by-name/te/termcap/fix-tparam1-prototype.patch
new file mode 100644
index 000000000000..4e83871d27bb
--- /dev/null
+++ b/pkgs/by-name/te/termcap/fix-tparam1-prototype.patch
@@ -0,0 +1,12 @@
+--- a/tparam.c
++++ b/tparam.c
+@@ -89,7 +89,7 @@
+ 
+    The fourth and following args to tparam serve as the parameter values.  */
+ 
+-static char *tparam1 ();
++static char *tparam1 (char *string, char *outstring, int len, char *up, char *left, int *argp);
+ 
+ /* VARARGS 2 */
+ char *
+
diff --git a/pkgs/by-name/te/termcap/package.nix b/pkgs/by-name/te/termcap/package.nix
index a0cf6eaadeb6..af6f79e469c6 100644
--- a/pkgs/by-name/te/termcap/package.nix
+++ b/pkgs/by-name/te/termcap/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation rec {
       url = "https://github.com/msys2/MINGW-packages/raw/c6691ad1bd9d4c6823a18068ca0683c3e32ea005/mingw-w64-termcap/0001-tparam-replace-write-with-fprintf.patch";
       hash = "sha256-R9XaLfa8fzQBt+M+uA1AFTvKYCeOWLUD/7GViazXwto=";
     })
+    # Fix K&R-style forward declaration that breaks with newer compilers.
+    ./fix-tparam1-prototype.patch
+    # Fix remaining K&R-style forward declarations and callback prototypes.
+    ./fix-termcap-prototypes.patch
   ];
 
   outputs = [
