From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] minimal-bootstrap: Finish x86_64-linux support
Date: Tue, 09 Dec 2025 13:53:18 +0000
Message-ID: <469294.patch.7296e7958dd2@nixpkgs.nixlore.dev>
In-Reply-To: <469294@nixpkgs.nixlore.dev>
References: <469294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469294/commits/7296e7958dd264a91d1e9e22c11faf5a0d53ab29
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- bash upgraded to 5.2.37, which fixes broken logic in the configure script
  relating to strtoimax.
- heirloom stubs fixed to be static, which removes linker issues
- Fixed xz linker issues, stemming from configure script issues
- gnugrep uses broken Makefile from live-bootstrap; vendor a fixed version
---
 .../linux/minimal-bootstrap/bash/default.nix  |  4 +-
 .../linux/minimal-bootstrap/default.nix       |  2 +-
 .../minimal-bootstrap/gnugrep/default.nix     |  9 +----
 .../linux/minimal-bootstrap/gnugrep/main.mk   | 39 +++++++++++++++++++
 .../minimal-bootstrap/gnupatch/default.nix    |  1 +
 .../linux/minimal-bootstrap/heirloom/stubs.h  | 19 +++++++--
 .../linux/minimal-bootstrap/xz/default.nix    |  4 ++
 7 files changed, 63 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gnugrep/main.mk

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
index 758490eaf32c..5dc5bbcd8369 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
@@ -19,11 +19,11 @@
 }:
 let
   pname = "bash";
-  version = "5.2.15";
+  version = "5.2.37";
 
   src = fetchurl {
     url = "mirror://gnu/bash/bash-${version}.tar.gz";
-    sha256 = "132qng0jy600mv1fs95ylnlisx2wavkkgpb19c6kmz7lnmjhjwhk";
+    hash = "sha256-lZmyLs0dV4etfTt78MWfMSszltHigRdd0fikAU2mIf8=";
   };
 
   patches = [
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 7a3ed2181345..cc469eb20c24 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -171,7 +171,7 @@ lib.makeScope
 
       heirloom = callPackage ./heirloom {
         bash = bash_2_05;
-        tinycc = tinycc-bootstrappable;
+        tinycc = tinycc-mes;
       };
 
       heirloom-devtools = callPackage ./heirloom-devtools { tinycc = tinycc-mes; };
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnugrep/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnugrep/default.nix
index 8485f078179c..944f11e4e639 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnugrep/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnugrep/default.nix
@@ -13,13 +13,6 @@ let
     url = "mirror://gnu/grep/grep-${version}.tar.gz";
     sha256 = "05iayw5sfclc476vpviz67hdy03na0pz2kb5csa50232nfx34853";
   };
-
-  # Thanks to the live-bootstrap project!
-  # See https://github.com/fosslinux/live-bootstrap/blob/1bc4296091c51f53a5598050c8956d16e945b0f5/sysa/grep-2.4
-  makefile = fetchurl {
-    url = "https://github.com/fosslinux/live-bootstrap/raw/1bc4296091c51f53a5598050c8956d16e945b0f5/sysa/grep-2.4/mk/main.mk";
-    sha256 = "08an9ljlqry3p15w28hahm6swnd3jxizsd2188przvvsj093j91k";
-  };
 in
 bash.runCommand "${pname}-${version}"
   {
@@ -54,7 +47,7 @@ bash.runCommand "${pname}-${version}"
     cd grep-${version}
 
     # Configure
-    cp ${makefile} Makefile
+    cp ${./main.mk} Makefile
 
     # Build
     make CC="tcc -B ${tinycc.libs}/lib"
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnugrep/main.mk b/pkgs/os-specific/linux/minimal-bootstrap/gnugrep/main.mk
new file mode 100644
index 000000000000..30849303bab1
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnugrep/main.mk
@@ -0,0 +1,39 @@
+# SPDX-FileCopyrightText: 2021 Andrius Štikonas <andrius@stikonas.eu>
+# SPDX-FileCopyrightText: 2022 Samuel Tyler <samuel@samuelt.me>
+#
+# SPDX-License-Identifier: GPL-3.0-or-later
+
+PACKAGE=grep
+VERSION=2.4
+
+CC      = tcc
+LD      = tcc
+AR      = tcc -ar
+
+CFLAGS  = -DPACKAGE=\"$(PACKAGE)\" \
+          -DVERSION=\"$(VERSION)\" \
+          -DHAVE_DIRENT_H=1 \
+          -DHAVE_UNISTD_H=1 \
+          -DHAVE_STRERROR=1 \
+          -DSTDC_HEADERS=1
+
+.PHONY: all
+
+GREP_SRC = grep dfa kwset obstack regex stpcpy savedir getopt getopt1 search grepmat
+GREP_OBJECTS = $(addprefix src/, $(addsuffix .o, $(GREP_SRC)))
+
+all: grep egrep fgrep
+
+grep: $(GREP_OBJECTS)
+	$(CC) $(CFLAGS) $^ $(LDFLAGS) -o $@
+
+egrep: $(GREP_OBJECTS) src/egrepmat.c
+	$(CC) $(CFLAGS) $^ $(LDFLAGS) -o $@
+
+fgrep: $(GREP_OBJECTS) src/fgrepmat.c
+	$(CC) $(CFLAGS) $^ $(LDFLAGS) -o $@
+
+install: all
+	install -D grep $(DESTDIR)$(PREFIX)/bin/grep
+	install -D egrep $(DESTDIR)$(PREFIX)/bin/egrep
+	install -D fgrep $(DESTDIR)$(PREFIX)/bin/fgrep
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/default.nix
index d034ccbad4b1..c5d29cd76e5d 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/default.nix
@@ -38,6 +38,7 @@ let
     "-DSTDC_HEADERS"
     "-DHAVE_STRING_H"
     "-DHAVE_STDLIB_H"
+    "-DHAVE_VPRINTF"
   ];
 
   # Maintenance note: List of sources from Makefile.in
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/heirloom/stubs.h b/pkgs/os-specific/linux/minimal-bootstrap/heirloom/stubs.h
index 002855eaa079..65055d690e18 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/heirloom/stubs.h
+++ b/pkgs/os-specific/linux/minimal-bootstrap/heirloom/stubs.h
@@ -1,11 +1,11 @@
 #include <getopt.h>
 extern int optopt;
 
-int ftruncate(int fd, int offset) {
+static int ftruncate(int fd, int offset) {
   return -1;
 }
 
-int getsid (int pid) {
+static int getsid (int pid) {
   return -1;
 }
 
@@ -21,14 +21,25 @@ static int isblank(int c)
 int lstat (char const *file_name, struct stat *statbuf);
 
 #include <fcntl.h>
-int mkstemp(char *t)
+static int mkstemp(char *t)
 {
   mktemp(t);
   int fd = open(t, O_CREAT|O_RDWR|O_TRUNC, 0600);
   return fd;
 }
 
-#define strncasecmp(a,b,n) strncmp(strupr(a),strupr(b),n)
+static int strncasecmp(char *a, char *b, size_t n) {
+  while (n > 0 && (*a || *b)) {
+      if (toupper(*a) < toupper(*b)) {
+          return -1;
+      }
+      if (toupper(*a) > toupper(*b)) {
+          return 1;
+      }
+      a++; b++; n--;
+  }
+  return 0;
+}
 
 
 #define nlink_t unsigned long
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/xz/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/xz/default.nix
index d0c1e5eb6976..d1b5ddf62da0 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/xz/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/xz/default.nix
@@ -62,6 +62,10 @@ bash.runCommand "${pname}-${version}"
     export CC="tcc -B ${tinycc.libs}/lib"
     export AR="tcc -ar"
     export LD=tcc
+    # With a lower max_cmd_len (which is mistakenly detected by the
+    # configure script), libtool invokes ar in append mode. This is not
+    # supported by tinycc.
+    export lt_cv_sys_max_cmd_len=32768
     bash ./configure \
       --prefix=$out \
       --build=${buildPlatform.config} \
