From: "Willy" <jemand771@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.checkpointBuildTools: refresh patches
Date: Mon, 16 Nov 2026 23:06:55 +0000
Message-ID: <589223.patch.e3a80943160e@nixpkgs.nixlore.dev>
In-Reply-To: <589223@nixpkgs.nixlore.dev>
References: <589223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589223/commits/e3a80943160e6bb5fc561f60c73b6e3242e9630e
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

created by initializing a fresh repo from `hello.src`, replaying the old patches through a combination of `patch` and manual edits, and taking the output of `git diff`
---
 .../hello-additionalFile.patch                | 29 +++++++--------
 .../checkpointBuild/hello-removeFile.patch    | 35 ++++++++-----------
 pkgs/test/checkpointBuild/hello.patch         |  6 ++--
 3 files changed, 30 insertions(+), 40 deletions(-)

diff --git a/pkgs/test/checkpointBuild/hello-additionalFile.patch b/pkgs/test/checkpointBuild/hello-additionalFile.patch
index 9debe6d1e767..080c397299de 100644
--- a/pkgs/test/checkpointBuild/hello-additionalFile.patch
+++ b/pkgs/test/checkpointBuild/hello-additionalFile.patch
@@ -1,14 +1,9 @@
-:100644 100644 0000000 0000000 M	Makefile.in
-:000000 100644 0000000 0000000 A	src/additionalFile.c
-:100644 100644 0000000 0000000 M	src/hello.c
-:100644 100644 0000000 0000000 M	src/system.h
-
 diff --git a/Makefile.in b/Makefile.in
-index 7bacfe1..b0f3a3d 100644
+index ef20e53..528ff02 100644
 --- a/Makefile.in
 +++ b/Makefile.in
-@@ -500,7 +500,7 @@ am_lib_libhello_a_OBJECTS = lib/libhello_a-basename-lgpl.$(OBJEXT) \
- 	lib/libhello_a-wctype-h.$(OBJEXT) $(am__objects_51) \
+@@ -519,7 +519,7 @@ am_lib_libhello_a_OBJECTS = lib/libhello_a-basename-lgpl.$(OBJEXT) \
+ 	lib/libhello_a-wctype-h.$(OBJEXT) $(am__objects_54) \
  	lib/libhello_a-xmalloc.$(OBJEXT) \
  	lib/libhello_a-xalloc-die.$(OBJEXT) \
 -	lib/libhello_a-xstriconv.$(OBJEXT)
@@ -16,12 +11,12 @@ index 7bacfe1..b0f3a3d 100644
  lib_libhello_a_OBJECTS = $(am_lib_libhello_a_OBJECTS)
  am_hello_OBJECTS = src/hello.$(OBJEXT)
  hello_OBJECTS = $(am_hello_OBJECTS)
-@@ -2557,7 +2557,7 @@ lib_libhello_a_SOURCES = lib/basename-lgpl.c lib/c-ctype.h \
- 	$(am__append_51) $(am__append_52) lib/version-etc.h \
- 	lib/version-etc.c lib/version-etc-fsf.c lib/wctype-h.c \
- 	$(am__append_53) lib/xmalloc.c lib/xalloc-die.c \
--	lib/xstriconv.h lib/xstriconv.c
-+	lib/xstriconv.h lib/xstriconv.c src/additionalFile.c
+@@ -2599,7 +2599,7 @@ lib_libhello_a_SOURCES = lib/basename-lgpl.c lib/c-ctype.h \
+ 	lib/unistd.c $(am__append_53) $(am__append_54) \
+ 	$(am__append_55) lib/version-etc.h lib/version-etc.c \
+ 	lib/version-etc-fsf.c lib/wctype-h.c $(am__append_56) \
+-	lib/xmalloc.c lib/xalloc-die.c lib/xstriconv.h lib/xstriconv.c
++	lib/xmalloc.c lib/xalloc-die.c lib/xstriconv.h lib/xstriconv.c src/additionalFile.c
  lib_libhello_a_CFLAGS = $(AM_CFLAGS) $(GL_CFLAG_GNULIB_WARNINGS) $(GL_CFLAG_ALLOW_WARNINGS)
  lib_libhello_a_LIBADD = $(gl_libhello_LIBOBJS)
  lib_libhello_a_DEPENDENCIES = $(gl_libhello_LIBOBJS)
@@ -38,10 +33,10 @@ index 0000000..34d683d
 +    return 0;
 +}
 diff --git a/src/hello.c b/src/hello.c
-index 2e7d38e..a8e36dc 100644
+index c6b4698..8f9e786 100644
 --- a/src/hello.c
 +++ b/src/hello.c
-@@ -146,7 +146,11 @@ main (int argc, char *argv[])
+@@ -145,7 +145,11 @@ main (int argc, char *argv[])
  #endif
  
    /* Having initialized gettext, get the default message. */
@@ -55,7 +50,7 @@ index 2e7d38e..a8e36dc 100644
    /* Even exiting has subtleties.  On exit, if any writes failed, change
       the exit status.  The /dev/full device on GNU/Linux can be used for
 diff --git a/src/system.h b/src/system.h
-index d39cdb9..dc425d2 100644
+index 97ad7a5..32b5147 100644
 --- a/src/system.h
 +++ b/src/system.h
 @@ -59,4 +59,6 @@
diff --git a/pkgs/test/checkpointBuild/hello-removeFile.patch b/pkgs/test/checkpointBuild/hello-removeFile.patch
index 836bd3056645..03df781c98a0 100644
--- a/pkgs/test/checkpointBuild/hello-removeFile.patch
+++ b/pkgs/test/checkpointBuild/hello-removeFile.patch
@@ -1,14 +1,9 @@
-:100644 100644 0000000 0000000 M	Makefile.in
-:100644 000000 0000000 0000000 D	src/additionalFile.c
-:100644 100644 0000000 0000000 M	src/hello.c
-:100755 100755 0000000 0000000 M	tests/hello-1
-
-diff --git b/Makefile.in a/Makefile.in
-index b0f3a3d..7bacfe1 100644
---- b/Makefile.in
-+++ a/Makefile.in
-@@ -500,7 +500,7 @@ am_lib_libhello_a_OBJECTS = lib/libhello_a-basename-lgpl.$(OBJEXT) \
- 	lib/libhello_a-wctype-h.$(OBJEXT) $(am__objects_51) \
+diff --git a/Makefile.in b/Makefile.in
+index 4f24c27..ef20e53 100644
+--- a/Makefile.in
++++ b/Makefile.in
+@@ -519,7 +519,7 @@ am_lib_libhello_a_OBJECTS = lib/libhello_a-basename-lgpl.$(OBJEXT) \
+ 	lib/libhello_a-wctype-h.$(OBJEXT) $(am__objects_54) \
  	lib/libhello_a-xmalloc.$(OBJEXT) \
  	lib/libhello_a-xalloc-die.$(OBJEXT) \
 -	lib/libhello_a-xstriconv.$(OBJEXT) src/additionalFile.$(OBJEXT)
@@ -16,12 +11,12 @@ index b0f3a3d..7bacfe1 100644
  lib_libhello_a_OBJECTS = $(am_lib_libhello_a_OBJECTS)
  am_hello_OBJECTS = src/hello.$(OBJEXT)
  hello_OBJECTS = $(am_hello_OBJECTS)
-@@ -2557,7 +2557,7 @@ lib_libhello_a_SOURCES = lib/basename-lgpl.c lib/c-ctype.h \
- 	$(am__append_51) $(am__append_52) lib/version-etc.h \
- 	lib/version-etc.c lib/version-etc-fsf.c lib/wctype-h.c \
- 	$(am__append_53) lib/xmalloc.c lib/xalloc-die.c \
--	lib/xstriconv.h lib/xstriconv.c src/additionalFile.c
-+	lib/xstriconv.h lib/xstriconv.c
+@@ -2599,7 +2599,7 @@ lib_libhello_a_SOURCES = lib/basename-lgpl.c lib/c-ctype.h \
+ 	lib/unistd.c $(am__append_53) $(am__append_54) \
+ 	$(am__append_55) lib/version-etc.h lib/version-etc.c \
+ 	lib/version-etc-fsf.c lib/wctype-h.c $(am__append_56) \
+-	lib/xmalloc.c lib/xalloc-die.c lib/xstriconv.h lib/xstriconv.c src/additionalFile.c
++	lib/xmalloc.c lib/xalloc-die.c lib/xstriconv.h lib/xstriconv.c
  lib_libhello_a_CFLAGS = $(AM_CFLAGS) $(GL_CFLAG_GNULIB_WARNINGS) $(GL_CFLAG_ALLOW_WARNINGS)
  lib_libhello_a_LIBADD = $(gl_libhello_LIBOBJS)
  lib_libhello_a_DEPENDENCIES = $(gl_libhello_LIBOBJS)
@@ -38,10 +33,10 @@ index 34d683d..0000000
 -    return 0;
 -}
 diff --git a/src/hello.c b/src/hello.c
-index a8e36dc..53722d9 100644
+index 8f9e786..ecab4a9 100644
 --- a/src/hello.c
 +++ b/src/hello.c
-@@ -126,6 +126,10 @@ parse_options (int argc, char *argv[], const char **greeting_msg)
+@@ -125,6 +125,10 @@ parse_options (int argc, char *argv[], const char **greeting_msg)
      }
  }
  
@@ -53,7 +48,7 @@ index a8e36dc..53722d9 100644
  main (int argc, char *argv[])
  {
 diff --git a/tests/hello-1 b/tests/hello-1
-index 96ffef8..f0b9f8d 100755
+index 46a4a0e..6c4be94 100755
 --- a/tests/hello-1
 +++ b/tests/hello-1
 @@ -21,7 +21,7 @@ export LANGUAGE LC_ALL LC_MESSAGES LANG
diff --git a/pkgs/test/checkpointBuild/hello.patch b/pkgs/test/checkpointBuild/hello.patch
index 3d0d50c2f20e..a3e49669d0c4 100644
--- a/pkgs/test/checkpointBuild/hello.patch
+++ b/pkgs/test/checkpointBuild/hello.patch
@@ -1,8 +1,8 @@
 diff --git a/src/hello.c b/src/hello.c
-index 182303c..453962f 100644
+index c6b4698..407bf9b 100644
 --- a/src/hello.c
 +++ b/src/hello.c
-@@ -57,7 +57,7 @@ main (int argc, char *argv[])
+@@ -145,7 +145,7 @@ main (int argc, char *argv[])
  #endif
  
    /* Having initialized gettext, get the default message. */
@@ -12,7 +12,7 @@ index 182303c..453962f 100644
    /* Even exiting has subtleties.  On exit, if any writes failed, change
       the exit status.  The /dev/full device on GNU/Linux can be used for
 diff --git a/tests/hello-1 b/tests/hello-1
-index 3b7a815..e15fa95 100755
+index 46a4a0e..6c4be94 100755
 --- a/tests/hello-1
 +++ b/tests/hello-1
 @@ -21,7 +21,7 @@ export LANGUAGE LC_ALL LC_MESSAGES LANG
