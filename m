From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] popt: fix cygwin build
Date: Tue, 30 Sep 2025 16:24:19 +0000
Message-ID: <447520.patch.a61e24c5a8bc@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/a61e24c5a8bc24b4de3634b2058c2d0b7a316b8c
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/popt/1.16-cygwin.patch | 11 --------
 pkgs/by-name/po/popt/1.16-vpath.patch  | 34 ----------------------
 pkgs/by-name/po/popt/package.nix       | 39 +++++++++++---------------
 3 files changed, 17 insertions(+), 67 deletions(-)
 delete mode 100644 pkgs/by-name/po/popt/1.16-cygwin.patch
 delete mode 100644 pkgs/by-name/po/popt/1.16-vpath.patch

diff --git a/pkgs/by-name/po/popt/1.16-cygwin.patch b/pkgs/by-name/po/popt/1.16-cygwin.patch
deleted file mode 100644
index 9c084f0b8eaa..000000000000
--- a/pkgs/by-name/po/popt/1.16-cygwin.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- origsrc/poptconfig.c	2009-05-20 08:18:07.000000000 -0500
-+++ src/poptconfig.c	2012-03-29 18:13:46.869286100 -0500
-@@ -42,7 +42,7 @@ extern int glob_pattern_p (const char *_
- /*@=declundef =exportheader =incondefs =protoparammatch =redecl =type @*/
- #endif	/* __LCLINT__ */
- 
--#if !defined(__GLIBC__)
-+#if !defined(__GLIBC__) && !defined(__CYGWIN__)
- /* Return nonzero if PATTERN contains any metacharacters.
-    Metacharacters can be quoted with backslashes if QUOTE is nonzero.  */
- static int
diff --git a/pkgs/by-name/po/popt/1.16-vpath.patch b/pkgs/by-name/po/popt/1.16-vpath.patch
deleted file mode 100644
index 4cfa1c8fb4db..000000000000
--- a/pkgs/by-name/po/popt/1.16-vpath.patch
+++ /dev/null
@@ -1,34 +0,0 @@
---- origsrc/Doxyfile.in	2008-04-26 16:57:32.000000000 -0500
-+++ src/Doxyfile.in	2012-03-29 18:15:56.649709100 -0500
-@@ -460,14 +460,14 @@ WARN_LOGFILE           =
- # with spaces.
- 
- INPUT                  = \
--                        ./popt.c \
--                        ./popt.h \
--                        ./poptconfig.c \
--                        ./popthelp.c \
--                        ./poptint.c \
--                        ./poptint.h \
--                        ./poptparse.c \
--			./system.h
-+                        @srcdir@/popt.c \
-+                        @srcdir@/popt.h \
-+                        @srcdir@/poptconfig.c \
-+                        @srcdir@/popthelp.c \
-+                        @srcdir@/poptint.c \
-+                        @srcdir@/poptint.h \
-+                        @srcdir@/poptparse.c \
-+			@srcdir@/system.h
- 
- # If the value of the INPUT tag contains directories, you can use the 
- # FILE_PATTERNS tag to specify one or more wildcard pattern (like *.cpp 
-@@ -658,7 +658,7 @@ HTML_HEADER            =
- # each generated HTML page. If it is left blank doxygen will generate a 
- # standard footer.
- 
--HTML_FOOTER            = footer_no_timestamp.html
-+HTML_FOOTER            = @srcdir@/footer_no_timestamp.html
- 
- # The HTML_STYLESHEET tag can be used to specify a user-defined cascading 
- # style sheet that is used by each HTML page. It can be used to 
diff --git a/pkgs/by-name/po/popt/package.nix b/pkgs/by-name/po/popt/package.nix
index dffe05a33b42..fdb3d2fcc714 100644
--- a/pkgs/by-name/po/popt/package.nix
+++ b/pkgs/by-name/po/popt/package.nix
@@ -17,29 +17,24 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
 
-  patches =
-    lib.optionals stdenv.hostPlatform.isCygwin [
-      ./1.16-cygwin.patch
-      ./1.16-vpath.patch
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isMinGW [
-      # Do not require <sys/ioctl.h>
-      (fetchpatch2 {
-        url = "https://aur.archlinux.org/cgit/aur.git/plain/get-w32-console-maxcols.mingw32.patch?h=mingw-w64-popt&id=63f2cdb0de116362c49681cef20f7a8b4355e85a";
-        sha256 = "zv43l1RBqNzT/JG+jQaMVFaFv+ZYPuIiAtKUDzJJBbc=";
-        stripLen = 1;
-        extraPrefix = "src/";
-      })
+  patches = lib.optionals stdenv.hostPlatform.isMinGW [
+    # Do not require <sys/ioctl.h>
+    (fetchpatch2 {
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/get-w32-console-maxcols.mingw32.patch?h=mingw-w64-popt&id=63f2cdb0de116362c49681cef20f7a8b4355e85a";
+      sha256 = "zv43l1RBqNzT/JG+jQaMVFaFv+ZYPuIiAtKUDzJJBbc=";
+      stripLen = 1;
+      extraPrefix = "src/";
+    })
 
-      # Do not try to detect setuid, it is not a thing.
-      (fetchpatch2 {
-        url = "https://github.com/rpm-software-management/popt/commit/905544c5d9767894edaf71a1e3ce5126944c5695.patch";
-        sha256 = "3PmcxeiEZ/Hof0zoVFSytEXvQ8gE8Sp5UdagExPVICU=";
-        stripLen = 1;
-        extraPrefix = "src/";
-        revert = true;
-      })
-    ];
+    # Do not try to detect setuid, it is not a thing.
+    (fetchpatch2 {
+      url = "https://github.com/rpm-software-management/popt/commit/905544c5d9767894edaf71a1e3ce5126944c5695.patch";
+      sha256 = "3PmcxeiEZ/Hof0zoVFSytEXvQ8gE8Sp5UdagExPVICU=";
+      stripLen = 1;
+      extraPrefix = "src/";
+      revert = true;
+    })
+  ];
 
   doCheck = false; # fails
 
