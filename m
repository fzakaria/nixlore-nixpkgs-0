From: "xtrm" <oss@xtrm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newlib: fix i386 libgloss support
Date: Sat, 13 Sep 2025 07:35:11 +0000
Message-ID: <442561.patch.062476fffb8c@nixpkgs.nixlore.dev>
In-Reply-To: <442561@nixpkgs.nixlore.dev>
References: <442561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442561/commits/062476fffb8caed5f61721cdb7ba9472d6def359
X-GitHub-Login: qtdyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: xtrm <oss@xtrm.me>
---
 ...002-newlib-Fix-i386-libgloss-support.patch | 74 +++++++++++++++++++
 pkgs/by-name/ne/newlib/package.nix            |  2 +
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/ne/newlib/0002-newlib-Fix-i386-libgloss-support.patch

diff --git a/pkgs/by-name/ne/newlib/0002-newlib-Fix-i386-libgloss-support.patch b/pkgs/by-name/ne/newlib/0002-newlib-Fix-i386-libgloss-support.patch
new file mode 100644
index 000000000000..51ffa86430e8
--- /dev/null
+++ b/pkgs/by-name/ne/newlib/0002-newlib-Fix-i386-libgloss-support.patch
@@ -0,0 +1,74 @@
+# From: ROUSSARIE Killian <oss@xtrm.me>
+# Date: Sat, 13 Sep 2025 00:34:07 +0200
+# Subject: [PATCH] Fix i386 support in libgloss
+
+diff --git a/libgloss/i386/cygmon-gmon.c b/libgloss/i386/cygmon-gmon.c
+index 3c15b70..6f5f1b7 100644
+--- a/libgloss/i386/cygmon-gmon.c
++++ b/libgloss/i386/cygmon-gmon.c
+@@ -85,7 +85,7 @@ static int	s_scale;
+ 
+ extern int errno;
+ 
+-int
++void
+ monstartup(lowpc, highpc)
+      char	*lowpc;
+      char	*highpc;
+@@ -187,7 +187,7 @@ _mcleanup()
+ 	  rawarc.raw_frompc = (unsigned long) frompc;
+ 	  rawarc.raw_selfpc = (unsigned long) tos[toindex].selfpc;
+ 	  rawarc.raw_count = tos[toindex].count;
+-	  profil_write (2, &rawarc, sizeof (rawarc));
++	  profil_write (2, (char*) &rawarc, sizeof (rawarc));
+ 	}
+     }
+   profil_write (3, 0, 0);
+@@ -195,7 +195,7 @@ _mcleanup()
+ 
+ static char already_setup = 0;
+ 
+-_mcount()
++void _mcount()
+ {
+   register char			*selfpc;
+   register unsigned short	*frompcindex;
+@@ -217,8 +217,8 @@ _mcount()
+ 
+   if (! already_setup) 
+     {
+-      extern _etext();
+-      extern _ftext();
++      extern void *_etext;
++      extern void *_ftext;
+       already_setup = 1;
+       monstartup(_ftext, _etext);
+       atexit(_mcleanup);
+@@ -337,7 +337,7 @@ overflow:
+  *	profiling is what mcount checks to see if
+  *	all the data structures are ready.
+  */
+-moncontrol(mode)
++void moncontrol(mode)
+     int mode;
+ {
+   if (mode)
+diff --git a/libgloss/i386/cygmon-gmon.h b/libgloss/i386/cygmon-gmon.h
+index f35ae33..b2380cb 100644
+--- a/libgloss/i386/cygmon-gmon.h
++++ b/libgloss/i386/cygmon-gmon.h
+@@ -1,6 +1,14 @@
+ #ifndef GMON_CYGMON_H
+ #define GMON_CYGMON_H
+ 
++#include <stdlib.h>
++#include <unistd.h>
++
++int profil(unsigned short *buf, size_t bufsiz, size_t offset, unsigned int scale);
++void profil_write (int type, char *buffer, int len);
++void moncontrol(int mode);
++void bzero(void *s, size_t n);
++
+ struct phdr 
+ {
+   char    *lpc;
diff --git a/pkgs/by-name/ne/newlib/package.nix b/pkgs/by-name/ne/newlib/package.nix
index 6f37ed837531..a5eb00e2179e 100644
--- a/pkgs/by-name/ne/newlib/package.nix
+++ b/pkgs/by-name/ne/newlib/package.nix
@@ -26,6 +26,8 @@ stdenvNoLibc.mkDerivation (finalAttrs: {
       url = "https://sourceware.org/git/?p=newlib-cygwin.git;a=patch;h=8a8fb570d7c5310a03a34b3dd6f9f8bb35ee9f40";
       hash = "sha256-hWS/X0jf/ZFXIR39NvNDVhkR8F81k9UWpsqDhZFxO5o=";
     })
+    ./0002-newlib-Fix-i386-libgloss-support.patch
+
   ]
   ++ lib.optionals nanoizeNewlib [
     # https://bugs.gentoo.org/723756
