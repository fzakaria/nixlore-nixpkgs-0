From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] checkinstall: 1.6.2 -> 1.8.3
Date: Wed, 07 Oct 2026 20:36:48 +0000
Message-ID: <571491.patch.cd6079162316@nixpkgs.nixlore.dev>
In-Reply-To: <571491@nixpkgs.nixlore.dev>
References: <571491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571491/commits/cd6079162316daf1803e762c0efc517c6c0be154
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

checkinstall 1.6.2 dates from 2009. Its installwatch library no longer
sees most file operations on current glibc, so releaseTools.debBuild
produced packages that were nearly empty.

Move to Stephen Gelman's maintained fork, which Debian now packages as
upstream. Most of our local patches are upstream or obsolete there. The
fork fixes CVE-2020-25031 (Launchpad bug 1861281) in 27d034e ("Keep a
symlink's mode off the file it points at"), so drop knownVulnerabilities.
Correct the license to GPL-2.0-only, which is what checkinstall.in grants.

Also:
- backport f253861 from upstream main, so access() no longer copies the
  file it asks about into the package;
- add filter-access-family.patch: installwatch logs faccessat() and
  euidaccess() as of 1.8.0, but checkinstall only filtered access() lines
  out of the file list, so every program a shell looked up during
  `make install` (make, sed, cat, ...) ended up in the package;
- rebase empty-dirs.patch;
- run the upstream test suite in installCheckPhase.

Co-authored-by: Colin <colin@uninsane.org>
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ch/checkinstall/empty-dirs.patch |  79 ++++-----
 pkgs/by-name/ch/checkinstall/etc-dirs.patch   |  25 ---
 .../checkinstall/filter-access-family.patch   |  15 ++
 .../by-name/ch/checkinstall/glibc-check.patch |  71 --------
 .../ch/checkinstall/missing-functions.patch   | 162 ------------------
 pkgs/by-name/ch/checkinstall/package.nix      | 111 +++++++-----
 .../ch/checkinstall/readlink-types.patch      |  19 --
 pkgs/by-name/ch/checkinstall/scandir.patch    |  75 --------
 .../ch/checkinstall/set-buildroot.patch       |  15 --
 .../ch/checkinstall/use-old-memcpy.patch      |  12 --
 10 files changed, 109 insertions(+), 475 deletions(-)
 delete mode 100644 pkgs/by-name/ch/checkinstall/etc-dirs.patch
 create mode 100644 pkgs/by-name/ch/checkinstall/filter-access-family.patch
 delete mode 100644 pkgs/by-name/ch/checkinstall/glibc-check.patch
 delete mode 100644 pkgs/by-name/ch/checkinstall/missing-functions.patch
 delete mode 100644 pkgs/by-name/ch/checkinstall/readlink-types.patch
 delete mode 100644 pkgs/by-name/ch/checkinstall/scandir.patch
 delete mode 100644 pkgs/by-name/ch/checkinstall/set-buildroot.patch
 delete mode 100644 pkgs/by-name/ch/checkinstall/use-old-memcpy.patch

diff --git a/pkgs/by-name/ch/checkinstall/empty-dirs.patch b/pkgs/by-name/ch/checkinstall/empty-dirs.patch
index 9a3e29c84c12..ca4ecfc95848 100644
--- a/pkgs/by-name/ch/checkinstall/empty-dirs.patch
+++ b/pkgs/by-name/ch/checkinstall/empty-dirs.patch
@@ -1,49 +1,30 @@
-diff -rc checkinstall-orig/checkinstall checkinstall/checkinstall
-*** checkinstall-orig/checkinstall	2009-03-12 13:40:24.000000000 +0100
---- checkinstall/checkinstall	2009-03-27 14:51:55.000000000 +0100
-***************
-*** 1635,1644 ****
-  
-  	# Find regular files first
-  	[ $DEBUG -gt 0 ] && echo "debug: BASE_TMP_DIR: $BASE_TMP_DIR"
-! 	cat /${TMP_DIR}/newfiles.tmp | egrep -v '^[-0-9][0-9]*[[:space:]]*(unlink|access)' | cut -f 3 | egrep -v "^(/dev|$BASE_TMP_DIR|/tmp)" | sort -u > /${TMP_DIR}/newfiles
-  
-  	# symlinks are next
-! 	cat /${TMP_DIR}/newfiles.tmp | egrep -v '^[-0-9][0-9]*[[:space:]]*(unlink|access)' | cut -f 4 | egrep -v "^(/dev|$BASE_TMP_DIR|/tmp)" | grep -v "#success" | sort -u  >> /${TMP_DIR}/newfiles
-          # Create another list of modified files that exclude all files the
-          # install script wanted to create but did not, e.g because they already
-          # existed.
---- 1635,1648 ----
-  
-  	# Find regular files first
-  	[ $DEBUG -gt 0 ] && echo "debug: BASE_TMP_DIR: $BASE_TMP_DIR"
-! 	cat /${TMP_DIR}/newfiles.tmp | egrep -v '^[-0-9][0-9]*[[:space:]]*(unlink|access|mkdir)' | cut -f 3 | egrep -v "^(/dev|$BASE_TMP_DIR|/tmp)" | sort -u > /${TMP_DIR}/newfiles
-  
-  	# symlinks are next
-! 	cat /${TMP_DIR}/newfiles.tmp | egrep -v '^[-0-9][0-9]*[[:space:]]*(unlink|access|mkdir)' | cut -f 4 | egrep -v "^(/dev|$BASE_TMP_DIR|/tmp)" | grep -v "#success" | sort -u  >> /${TMP_DIR}/newfiles
-!         
-! 	# And finally newly created directories.
-! 	cat /${TMP_DIR}/newfiles.tmp | egrep '^0[[:space:]]+mkdir[[:space:]]+' | cut -f 3 | egrep -v "^(/dev|$BASE_TMP_DIR|/tmp)" | sort -u >> /${TMP_DIR}/newfiles
-!         
-          # Create another list of modified files that exclude all files the
-          # install script wanted to create but did not, e.g because they already
-          # existed.
-***************
-*** 1738,1746 ****
-  	cd /
-  
-  	( cat /${TMP_DIR}/newfiles | while read i; do 
-! 	      if [ ! -d "${TRANSLROOT}${i}" -o -L "${TRANSLROOT}${i}" ]; then
-! 	      echo ".${i}"
-! 	   fi
-  	done ) > /${TMP_DIR}/newfiles-tar
-  
-          # Here it gets tricky: we need to copy all new files to our build dir,
---- 1742,1748 ----
-  	cd /
-  
-  	( cat /${TMP_DIR}/newfiles | while read i; do 
-! 	    echo ".${i}"
-  	done ) > /${TMP_DIR}/newfiles-tar
-  
-          # Here it gets tricky: we need to copy all new files to our build dir,
+--- a/checkinstall.in
++++ b/checkinstall.in
+@@ -1759,10 +1759,14 @@
+ 
+ 	# Find regular files first
+ 	[ $DEBUG -gt 0 ] && echo "debug: BASE_TMP_DIR: $BASE_TMP_DIR"
+-	cat /${TMP_DIR}/newfiles.tmp | egrep -v '^[-0-9][0-9]*[[:space:]]*(unlink|access|faccessat|euidaccess)' | cut -f 3 | egrep -v "^(/dev|$BASE_TMP_DIR|/tmp)" | sort -u > /${TMP_DIR}/newfiles
++	cat /${TMP_DIR}/newfiles.tmp | egrep -v '^[-0-9][0-9]*[[:space:]]*(unlink|access|faccessat|euidaccess|mkdir)' | cut -f 3 | egrep -v "^(/dev|$BASE_TMP_DIR|/tmp)" | sort -u > /${TMP_DIR}/newfiles
+ 
+ 	# symlinks are next
+-	cat /${TMP_DIR}/newfiles.tmp | egrep -v '^[-0-9][0-9]*[[:space:]]*(unlink|access|faccessat|euidaccess)' | cut -f 4 | egrep -v "^(/dev|$BASE_TMP_DIR|/tmp)" | grep -v "#success" | sort -u  >> /${TMP_DIR}/newfiles
++	cat /${TMP_DIR}/newfiles.tmp | egrep -v '^[-0-9][0-9]*[[:space:]]*(unlink|access|faccessat|euidaccess|mkdir)' | cut -f 4 | egrep -v "^(/dev|$BASE_TMP_DIR|/tmp)" | grep -v "#success" | sort -u  >> /${TMP_DIR}/newfiles
++
++	# And finally newly created directories.
++	cat /${TMP_DIR}/newfiles.tmp | egrep '^0[[:space:]]+mkdir[[:space:]]+' | cut -f 3 | egrep -v "^(/dev|$BASE_TMP_DIR|/tmp)" | sort -u >> /${TMP_DIR}/newfiles
++
+         # Create another list of modified files that exclude all files the
+         # install script wanted to create but did not, e.g because they already
+         # existed.
+@@ -1866,9 +1870,7 @@
+ 	cd /
+ 
+ 	( cat /${TMP_DIR}/newfiles | while IFS= read -r i; do 
+-	      if [ ! -d "${TRANSLROOT}${i}" -o -L "${TRANSLROOT}${i}" ]; then
+-	      echo ".${i}"
+-	   fi
++	    echo ".${i}"
+ 	done ) > /${TMP_DIR}/newfiles-tar
+ 
+         # Here it gets tricky: we need to copy all new files to our build dir,
diff --git a/pkgs/by-name/ch/checkinstall/etc-dirs.patch b/pkgs/by-name/ch/checkinstall/etc-dirs.patch
deleted file mode 100644
index a811e4afbb97..000000000000
--- a/pkgs/by-name/ch/checkinstall/etc-dirs.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-diff -rc checkinstall-orig/checkinstall checkinstall/checkinstall
-*** checkinstall-orig/checkinstall	2009-03-27 17:07:26.000000000 +0100
---- checkinstall/checkinstall	2009-04-14 16:34:08.000000000 +0200
-***************
-*** 2607,2615 ****
-     chmod 755 $BUILD_DIR/DEBIAN/postrm
-  fi
-  
-! # Tag files in /etc to be conffiles
-  find $BUILD_DIR/etc 2> /dev/null | sed -e "s,$BUILD_DIR,," | \
-! 	grep -v '^/etc$' > $BUILD_DIR/DEBIAN/conffiles
-  
-  # The package will be saved here (ignores <epoch>: prefix):
-  DEBPKG="${DIRECTORIO_FUENTE}/${NAME}_`echo ${VERSION} | sed -e 's/^[0123456789]*://'`-${RELEASE}_${ARCHITECTURE}.deb"
---- 2607,2616 ----
-     chmod 755 $BUILD_DIR/DEBIAN/postrm
-  fi
-  
-! # Tag non-directory files in /etc to be conffiles
-  find $BUILD_DIR/etc 2> /dev/null | sed -e "s,$BUILD_DIR,," | \
-!         (while read fn; do test ! -d "$BUILD_DIR/$fn" && echo "$fn"; done) \
-!         > $BUILD_DIR/DEBIAN/conffiles
-  
-  # The package will be saved here (ignores <epoch>: prefix):
-  DEBPKG="${DIRECTORIO_FUENTE}/${NAME}_`echo ${VERSION} | sed -e 's/^[0123456789]*://'`-${RELEASE}_${ARCHITECTURE}.deb"
diff --git a/pkgs/by-name/ch/checkinstall/filter-access-family.patch b/pkgs/by-name/ch/checkinstall/filter-access-family.patch
new file mode 100644
index 000000000000..7492229ae4d2
--- /dev/null
+++ b/pkgs/by-name/ch/checkinstall/filter-access-family.patch
@@ -0,0 +1,15 @@
+--- a/checkinstall.in
++++ b/checkinstall.in
+@@ -1759,10 +1759,10 @@
+ 
+ 	# Find regular files first
+ 	[ $DEBUG -gt 0 ] && echo "debug: BASE_TMP_DIR: $BASE_TMP_DIR"
+-	cat /${TMP_DIR}/newfiles.tmp | egrep -v '^[-0-9][0-9]*[[:space:]]*(unlink|access)' | cut -f 3 | egrep -v "^(/dev|$BASE_TMP_DIR|/tmp)" | sort -u > /${TMP_DIR}/newfiles
++	cat /${TMP_DIR}/newfiles.tmp | egrep -v '^[-0-9][0-9]*[[:space:]]*(unlink|access|faccessat|euidaccess)' | cut -f 3 | egrep -v "^(/dev|$BASE_TMP_DIR|/tmp)" | sort -u > /${TMP_DIR}/newfiles
+ 
+ 	# symlinks are next
+-	cat /${TMP_DIR}/newfiles.tmp | egrep -v '^[-0-9][0-9]*[[:space:]]*(unlink|access)' | cut -f 4 | egrep -v "^(/dev|$BASE_TMP_DIR|/tmp)" | grep -v "#success" | sort -u  >> /${TMP_DIR}/newfiles
++	cat /${TMP_DIR}/newfiles.tmp | egrep -v '^[-0-9][0-9]*[[:space:]]*(unlink|access|faccessat|euidaccess)' | cut -f 4 | egrep -v "^(/dev|$BASE_TMP_DIR|/tmp)" | grep -v "#success" | sort -u  >> /${TMP_DIR}/newfiles
+         # Create another list of modified files that exclude all files the
+         # install script wanted to create but did not, e.g because they already
+         # existed.
diff --git a/pkgs/by-name/ch/checkinstall/glibc-check.patch b/pkgs/by-name/ch/checkinstall/glibc-check.patch
deleted file mode 100644
index 7f8cbccae8e5..000000000000
--- a/pkgs/by-name/ch/checkinstall/glibc-check.patch
+++ /dev/null
@@ -1,71 +0,0 @@
-diff -x '*~' -rc checkinstall-1.6.2pre20081116-orig/installwatch/create-localdecls checkinstall-1.6.2pre20081116/installwatch/create-localdecls
-*** checkinstall-1.6.2pre20081116-orig/installwatch/create-localdecls	2008-11-16 17:18:58.000000000 +0100
---- checkinstall-1.6.2pre20081116/installwatch/create-localdecls	2009-09-18 17:01:13.000000000 +0200
-***************
-*** 46,52 ****
-  echo -n 'Checking libc version... '
-  gcc -Wall -o libctest libctest.c
-  VERSION=`ldd libctest | grep libc\\.so | awk '{print $1}'`
-- rm libctest
-  echo $VERSION
-  echo "#define LIBC_VERSION \"$VERSION\"" >> $OUTFILE
-  if test "$VERSION" = 'libc.so.5' ; then
---- 46,51 ----
-***************
-*** 56,62 ****
-  
-  if test "$VERSION" = 'libc.so.6' ; then
-  	echo -n 'Checking glibc subversion... '
-! 	tmp="`ldd /bin/sh | grep libc.so 2> /dev/null`"
-  	LibcPath=`expr "$tmp" : '[^/]*\(/[^ ]*\)'`
-  	tmp="`strings $LibcPath | grep -i 'c library'`"
-  	OsLibcMajor=`expr "$tmp" : '.* \([0-9][0-9]*\)'`
---- 55,61 ----
-  
-  if test "$VERSION" = 'libc.so.6' ; then
-  	echo -n 'Checking glibc subversion... '
-! 	tmp="`ldd libctest | grep libc.so 2> /dev/null`"
-  	LibcPath=`expr "$tmp" : '[^/]*\(/[^ ]*\)'`
-  	tmp="`strings $LibcPath | grep -i 'c library'`"
-  	OsLibcMajor=`expr "$tmp" : '.* \([0-9][0-9]*\)'`
-***************
-*** 86,103 ****
-  		6)
-  			echo '#define GLIBC_MINOR 6' >> $OUTFILE
-  			SUBVERSION='glibc-2.6' ;;
-! 		7)
-  			echo '#define GLIBC_MINOR 7' >> $OUTFILE
-  			SUBVERSION='glibc-2.7' ;;
-  		*)
-- 			echo 'Treated as glibc >= 2.1 (finger crossed)'
-  			echo '#define GLIBC_MINOR 1' >> $OUTFILE
-  			SUBVERSION='glibc-2.1' ;;
-  	        esac
-  		;;
-  	esac
-  fi
-  
-  echo >> $OUTFILE
-  echo '#endif' >> $OUTFILE
-  
---- 85,104 ----
-  		6)
-  			echo '#define GLIBC_MINOR 6' >> $OUTFILE
-  			SUBVERSION='glibc-2.6' ;;
-! 		7|8|9|10|11|12|13|14|15|16|17|18)
-  			echo '#define GLIBC_MINOR 7' >> $OUTFILE
-  			SUBVERSION='glibc-2.7' ;;
-  		*)
-  			echo '#define GLIBC_MINOR 1' >> $OUTFILE
-  			SUBVERSION='glibc-2.1' ;;
-  	        esac
-  		;;
-  	esac
-+         echo $SUBVERSION
-  fi
-  
-+ rm libctest
-+ 
-  echo >> $OUTFILE
-  echo '#endif' >> $OUTFILE
-  
diff --git a/pkgs/by-name/ch/checkinstall/missing-functions.patch b/pkgs/by-name/ch/checkinstall/missing-functions.patch
deleted file mode 100644
index 02066134b2ed..000000000000
--- a/pkgs/by-name/ch/checkinstall/missing-functions.patch
+++ /dev/null
@@ -1,162 +0,0 @@
-diff -rc checkinstall-orig/installwatch/installwatch.c checkinstall/installwatch/installwatch.c
-*** checkinstall-orig/installwatch/installwatch.c	2009-03-12 13:40:24.000000000 +0100
---- checkinstall/installwatch/installwatch.c	2009-03-27 22:42:19.000000000 +0100
-***************
-*** 110,115 ****
---- 110,117 ----
-  static int (*true_setxattr)(const char *,const char *,const void *,
-                              size_t, int);
-  static int (*true_removexattr)(const char *,const char *);
-+ static ssize_t (*true_getxattr)(const char *,const char *,const void *,size_t);
-+ static ssize_t (*true_lgetxattr)(const char *,const char *,const void *,size_t);
-  
-  #if(GLIBC_MINOR >= 1)
-  
-***************
-*** 369,374 ****
---- 371,378 ----
-  	true_unlink      = dlsym(libc_handle, "unlink");
-  	true_utime       = dlsym(libc_handle, "utime");
-  	true_setxattr    = dlsym(libc_handle, "setxattr");
-+ 	true_getxattr    = dlsym(libc_handle, "getxattr");
-+ 	true_lgetxattr   = dlsym(libc_handle, "lgetxattr");
-          true_utimes      = dlsym(libc_handle, "utimes");
-          true_access      = dlsym(libc_handle, "access");
-  
-***************
-*** 3494,3499 ****
---- 3498,3587 ----
-          return result;
-  }
-  
-+ int getxattr (const char *pathname, const char *name,
-+               const void *value, size_t size)
-+ {
-+         int result;
-+         instw_t instw;
-+ 	int status;
-+ 
-+         REFCOUNT;
-+ 
-+         if (!libc_handle)
-+                initialize();
-+ 
-+ #if DEBUG
-+         debug(2,"getxattr(%s,%s)\n",pathname,name);
-+ #endif
-+ 
-+          /* We were asked to work in "real" mode */
-+         if( !(__instw.gstatus & INSTW_INITIALIZED) ||
-+            !(__instw.gstatus & INSTW_OKWRAP) ) {
-+                result=true_getxattr(pathname,name,value,size);
-+                return result;
-+         }
-+ 
-+         instw_new(&instw);
-+         instw_setpath(&instw,pathname);
-+ 	instw_getstatus(&instw,&status);
-+ 
-+ #if DEBUG
-+         instw_print(&instw);
-+ #endif
-+ 
-+ 	if(status&INSTW_TRANSLATED) {
-+             result=true_getxattr(instw.translpath,name,value,size);
-+         } else {
-+             result=true_getxattr(instw.path,name,value,size);
-+         }
-+ 
-+         instw_delete(&instw);
-+ 
-+         return result;
-+ }
-+ 
-+ int lgetxattr (const char *pathname, const char *name,
-+               const void *value, size_t size)
-+ {
-+         int result;
-+         instw_t instw;
-+ 	int status;
-+ 
-+         REFCOUNT;
-+ 
-+         if (!libc_handle)
-+                initialize();
-+ 
-+ #if DEBUG
-+         debug(2,"lgetxattr(%s,%s)\n",pathname,name);
-+ #endif
-+ 
-+          /* We were asked to work in "real" mode */
-+         if( !(__instw.gstatus & INSTW_INITIALIZED) ||
-+            !(__instw.gstatus & INSTW_OKWRAP) ) {
-+                result=true_lgetxattr(pathname,name,value,size);
-+                return result;
-+         }
-+ 
-+         instw_new(&instw);
-+         instw_setpath(&instw,pathname);
-+ 	instw_getstatus(&instw,&status);
-+ 
-+ #if DEBUG
-+         instw_print(&instw);
-+ #endif
-+ 
-+ 	if(status&INSTW_TRANSLATED) {
-+             result=true_lgetxattr(instw.translpath,name,value,size);
-+         } else {
-+             result=true_lgetxattr(instw.path,name,value,size);
-+         }
-+ 
-+         instw_delete(&instw);
-+ 
-+         return result;
-+ }
-+ 
-  #if(GLIBC_MINOR >= 1)
-  
-  int creat64(const char *pathname, __mode_t mode) {
-***************
-*** 3663,3668 ****
---- 3751,3791 ----
-  	return result;
-  }
-  
-+ int __open_2(const char *pathname, int flags, ...) {
-+ 	va_list ap;
-+ 	mode_t mode;
-+         
-+ #if DEBUG
-+ 	debug(2,"__open_2(%s,%d,mode)\n",pathname,flags);
-+ #endif
-+ 
-+ 	va_start(ap, flags);
-+ 	mode = va_arg(ap, mode_t);
-+ 	va_end(ap);
-+         
-+         /* The open() function in Glibc 2.9 is an always-inline
-+            function that may call __open_2(), so it's important that
-+            we handle it.  I don't know what __open_2() is supposed to
-+            do, but redirecting it to open() seems to work fine.  */
-+         
-+         return open(pathname,flags,mode);
-+ }
-+ 
-+ int __open64_2(const char *pathname, int flags, ...) {
-+ 	va_list ap;
-+ 	mode_t mode;
-+         
-+ #if DEBUG
-+ 	debug(2,"__open64_2(%s,%d,mode)\n",pathname,flags);
-+ #endif
-+ 
-+ 	va_start(ap, flags);
-+ 	mode = va_arg(ap, mode_t);
-+ 	va_end(ap);
-+         
-+         return open64(pathname,flags,mode);
-+ }
-+ 
-  struct dirent64 *readdir64(DIR *dir) {
-  	struct dirent64 *result;
-  
diff --git a/pkgs/by-name/ch/checkinstall/package.nix b/pkgs/by-name/ch/checkinstall/package.nix
index f92fbee0b79d..974e8d4d0690 100644
--- a/pkgs/by-name/ch/checkinstall/package.nix
+++ b/pkgs/by-name/ch/checkinstall/package.nix
@@ -1,69 +1,68 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  fetchpatch,
   gettext,
+  dpkg,
+  file,
+  util-linux,
+  which,
+  nix-update-script,
+  runtimeShell,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "checkinstall";
-  version = "1.6.2";
+  version = "1.8.3";
 
-  src = fetchurl {
-    url = "https://www.asic-linux.com.mx/~izto/checkinstall/files/source/checkinstall-${version}.tar.gz";
-    sha256 = "1x4kslyvfd6lm6zd1ylbq2pjxrafb77ydfjaqi16sa5qywn1jqfw";
+  src = fetchFromGitHub {
+    owner = "ssgelm";
+    repo = "checkinstall";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JpfiESEdfPbPVkdzMgGBKnEmIIEHAp85GUts+Hu/psg=";
   };
 
   patches = [
+    # installwatch logs faccessat() and euidaccess() calls since 1.8.0, but
+    # the package file list only drops access() lines. Drop these too, or
+    # every program a shell checks before running it ends up in the package.
+    ./filter-access-family.patch
+
     # Include empty directories created by the installation script in
     # generated packages.  (E.g., if a `make install' does `mkdir
     # /var/lib/mystuff', then /var/lib/mystuff should be included in
     # the package.)
     ./empty-dirs.patch
 
-    # Implement the getxattr(), lgetxattr(), __open_2() and
-    # __open64_2() functions.  Needed for doing builds on Ubuntu 8.10.
-    ./missing-functions.patch
-
-    # Don't include directories in the Debian `conffiles' file.
-    ./etc-dirs.patch
-
-    # Support Glibc >= 2.8.
-    ./glibc-check.patch
-
-    # Fix a `conflicting types for 'scandir'' error on Glibc 2.11.
-    ./scandir.patch
-
-    # Fix a `conflicting types for 'readlink'' error since Glibc 2.19
-    ./readlink-types.patch
-
-    # Fix BuildRoot handling in RPM builds.
-    ./set-buildroot.patch
-
-    (fetchurl {
-      url = "https://salsa.debian.org/debian/checkinstall/-/raw/7175ae9de0e45f42fdd7f185ab9a12043d5efeeb/debian/patches/0016-Define-_STAT_VER-_MKNOD_VER-locally-dropped-in-glibc.patch";
-      hash = "sha256-InodEfvVMuN708yjXPrVXb+q8aUcyFhCLx35PHls0Eo=";
+    # Stop access() from copying the file it asks about into the package.
+    # Otherwise every tool `make install` runs ends up in the package.
+    # Remove when updating to 1.8.4 or later.
+    (fetchpatch {
+      name = "stop-access-materialising.patch";
+      url = "https://github.com/ssgelm/checkinstall/commit/f2538619907e73b7d7183b7775a456f28ced6579.patch";
+      hash = "sha256-g9TaRQDx4D75aBfrEXNkhUosqrkiZdBlPP2LMadIheo=";
     })
-  ]
-
-  ++
-    lib.optional (stdenv.hostPlatform.system == "x86_64-linux")
-      # Force use of old memcpy so that installwatch works on Glibc <
-      # 2.14.
-      ./use-old-memcpy.patch;
+  ];
 
-  buildInputs = [ gettext ];
+  nativeBuildInputs = [ gettext ];
 
   hardeningDisable = [ "fortify" ];
 
-  preBuild = ''
-    makeFlagsArray=(PREFIX=$out)
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
-    substituteInPlace checkinstall --replace /usr/local/lib/checkinstall $out/lib/checkinstall
-    substituteInPlace checkinstallrc-dist --replace /usr/local $out
+  postPatch = ''
+    patchShebangs tests
+    # The tests write their install scripts with heredocs, which patchShebangs
+    # doesn't handle. Their #!/bin/sh may be a static busybox, which installwatch
+    # cannot be LD_PRELOADed into.
+    substituteInPlace tests/tests/*.sh --replace-quiet '#!/bin/sh' '#!${runtimeShell}'
+
+    substituteInPlace checkinstallrc-dist \
+      --replace-fail /usr/local "$out"
 
     substituteInPlace installwatch/create-localdecls \
-      --replace /usr/include/unistd.h ${stdenv.cc.libc.dev}/include/unistd.h
+      --replace-fail /usr/include/unistd.h ${lib.getDev stdenv.cc.libc}/include/unistd.h
   '';
 
   postInstall =
@@ -74,14 +73,32 @@ stdenv.mkDerivation rec {
       patchelf --set-rpath "" $out/lib/installwatch.so
     '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    dpkg
+    file
+    util-linux
+    which
+  ];
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    sed "s|^BASE_TMP_DIR=/var/tmp|BASE_TMP_DIR=$TMPDIR|" \
+      $out/lib/checkinstall/checkinstallrc-dist > "$NIX_BUILD_TOP/checkinstallrc"
+
+    CHECKINSTALL_INSTALLED=$out CHECKINSTALL_RC="$NIX_BUILD_TOP/checkinstallrc" \
+      tests/run-tests.sh
+
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
-    homepage = "https://checkinstall.izto.org/";
+    homepage = "https://github.com/ssgelm/checkinstall";
     description = "Tool for automatically generating Slackware, RPM or Debian packages when doing `make install`";
     maintainers = [ ];
     platforms = lib.platforms.linux;
-    license = lib.licenses.gpl2Plus;
-    knownVulnerabilities = [
-      "CVE-2020-25031"
-    ];
+    license = lib.licenses.gpl2Only;
   };
-}
+})
diff --git a/pkgs/by-name/ch/checkinstall/readlink-types.patch b/pkgs/by-name/ch/checkinstall/readlink-types.patch
deleted file mode 100644
index a860607fcf66..000000000000
--- a/pkgs/by-name/ch/checkinstall/readlink-types.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-Extracted from Arch's patch
-https://projects.archlinux.org/svntogit/community.git/tree/trunk/build-fix.patch?h=packages/checkinstall
-diff -wbBur checkinstall-1.6.2/installwatch/installwatch.c checkinstall-1.6.2.my/installwatch/installwatch.c
---- checkinstall-1.6.2/installwatch/installwatch.c	2008-11-16 19:20:53.000000000 +0300
-+++ checkinstall-1.6.2.my/installwatch/installwatch.c	2010-01-15 18:55:50.112716628 +0300
-@@ -2938,13 +2938,8 @@
- 	return result;
- }
- 
--#if (GLIBC_MINOR <= 4)
--int readlink(const char *path,char *buf,size_t bufsiz) {
--	int result;
--#else
- ssize_t readlink(const char *path,char *buf,size_t bufsiz) {
- 	ssize_t result;
--#endif
- 	instw_t instw;
- 	int status;
- 
diff --git a/pkgs/by-name/ch/checkinstall/scandir.patch b/pkgs/by-name/ch/checkinstall/scandir.patch
deleted file mode 100644
index ae40100a9804..000000000000
--- a/pkgs/by-name/ch/checkinstall/scandir.patch
+++ /dev/null
@@ -1,75 +0,0 @@
-diff -rc -x '*~' checkinstall-1.6.2-orig/installwatch/installwatch.c checkinstall-1.6.2/installwatch/installwatch.c
-*** checkinstall-1.6.2-orig/installwatch/installwatch.c	2008-11-16 17:20:53.000000000 +0100
---- checkinstall-1.6.2/installwatch/installwatch.c	2010-02-08 16:35:17.000000000 +0100
-***************
-*** 100,106 ****
-  static int (*true_lxstat)(int,const char *,struct stat *);
-  static int (*true_scandir)(	const char *,struct dirent ***,
-  				int (*)(const struct dirent *),
-! 				int (*)(const void *,const void *));
-  static int (*true_symlink)(const char *, const char *);
-  static int (*true_truncate)(const char *, TRUNCATE_T);
-  static int (*true_unlink)(const char *);
---- 100,106 ----
-  static int (*true_lxstat)(int,const char *,struct stat *);
-  static int (*true_scandir)(	const char *,struct dirent ***,
-  				int (*)(const struct dirent *),
-! 				int (*)(const struct dirent **,const struct dirent **));
-  static int (*true_symlink)(const char *, const char *);
-  static int (*true_truncate)(const char *, TRUNCATE_T);
-  static int (*true_unlink)(const char *);
-***************
-*** 120,126 ****
-  static struct dirent64 *(*true_readdir64)(DIR *dir);
-  static int (*true_scandir64)(	const char *,struct dirent64 ***,
-  				int (*)(const struct dirent64 *),
-! 				int (*)(const void *,const void *));
-  static int (*true_xstat64)(int,const char *, struct stat64 *);
-  static int (*true_lxstat64)(int,const char *, struct stat64 *);
-  static int (*true_truncate64)(const char *, __off64_t);
---- 120,126 ----
-  static struct dirent64 *(*true_readdir64)(DIR *dir);
-  static int (*true_scandir64)(	const char *,struct dirent64 ***,
-  				int (*)(const struct dirent64 *),
-! 				int (*)(const struct dirent64 **,const struct dirent64 **));
-  static int (*true_xstat64)(int,const char *, struct stat64 *);
-  static int (*true_lxstat64)(int,const char *, struct stat64 *);
-  static int (*true_truncate64)(const char *, __off64_t);
-***************
-*** 3077,3085 ****
-  	return result;
-  }
-  
-! int scandir(	const char *dir,struct dirent ***namelist,
-  		int (*select)(const struct dirent *),
-! 		int (*compar)(const void *,const void *)	) {
-  	int result;
-  
-  	if (!libc_handle)
---- 3077,3085 ----
-  	return result;
-  }
-  
-! int scandir(	const char * dir,struct dirent ***namelist,
-  		int (*select)(const struct dirent *),
-! 		int (*compar)(const struct dirent **,const struct dirent **)	) {
-  	int result;
-  
-  	if (!libc_handle)
-***************
-*** 3691,3697 ****
-  
-  int scandir64(	const char *dir,struct dirent64 ***namelist,
-  		int (*select)(const struct dirent64 *),
-! 		int (*compar)(const void *,const void *)	) {
-  	int result;
-  
-  	if (!libc_handle)
---- 3691,3697 ----
-  
-  int scandir64(	const char *dir,struct dirent64 ***namelist,
-  		int (*select)(const struct dirent64 *),
-! 		int (*compar)(const struct dirent64 **,const struct dirent64 **)	) {
-  	int result;
-  
-  	if (!libc_handle)
diff --git a/pkgs/by-name/ch/checkinstall/set-buildroot.patch b/pkgs/by-name/ch/checkinstall/set-buildroot.patch
deleted file mode 100644
index 58840f491ecf..000000000000
--- a/pkgs/by-name/ch/checkinstall/set-buildroot.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-https://build.opensuse.org/package/view_file/openSUSE:13.1/checkinstall/checkinstall-set_buildroot.patch
-
-Index: checkinstall
-===================================================================
---- a/checkinstall	2009-12-26 20:17:24.000000000 +0100
-+++ b/checkinstall	2011-01-31 18:17:56.171593541 +0100
-@@ -2463,7 +2463,7 @@ cd "$DIRECTORIO_FUENTE"
- 
- echo
- echogn "Building RPM package..."
--$RPMBUILD -bb ${RPM_TARGET_FLAG}${ARCHITECTURE} "$SPEC_PATH" &> ${TMP_DIR}/rpmbuild.log
-+$RPMBUILD --buildroot ${BUILDROOT} -bb ${RPM_TARGET_FLAG}${ARCHITECTURE} "$SPEC_PATH" &> ${TMP_DIR}/rpmbuild.log
- okfail
- 
- if [ $? -gt 0 ]; then
diff --git a/pkgs/by-name/ch/checkinstall/use-old-memcpy.patch b/pkgs/by-name/ch/checkinstall/use-old-memcpy.patch
deleted file mode 100644
index c8be7f0b5e26..000000000000
--- a/pkgs/by-name/ch/checkinstall/use-old-memcpy.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff -ru -x '*~' checkinstall-1.6.2-orig/installwatch/installwatch.c checkinstall-1.6.2/installwatch/installwatch.c
---- checkinstall-1.6.2-orig/installwatch/installwatch.c	2008-11-16 17:20:53.000000000 +0100
-+++ checkinstall-1.6.2/installwatch/installwatch.c	2013-03-15 13:50:12.717646381 +0100
-@@ -28,6 +28,8 @@
-  *                                  <mail@fredemmott.co.uk>
-  */
- 
-+asm (".symver memcpy, memcpy@GLIBC_2.2.5");
-+
- #include <sys/param.h>
- #include <sys/types.h>
- #include <sys/stat.h>
