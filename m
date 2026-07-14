From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgpg-error: Fix t-printf test on some platforms, patch around failures on others
Date: Tue, 14 Jul 2026 13:21:29 +0000
Message-ID: <541793.patch.5dbb5ece48b0@nixpkgs.nixlore.dev>
In-Reply-To: <541793@nixpkgs.nixlore.dev>
References: <541793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541793/commits/5dbb5ece48b017ffd495930c7a8e8289c0a4f527
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

powerpc64-linux:
Our current GCC is 15.x, project sets no C standard so C23 gets used.
long double stuff has always been weirder on this platform, and GCC's C23 further messed with the LDBL_* values.
---
 ...test-when-not-HAVE_LONG_DOUBLE_WIDER.patch | 59 +++++++++++++++++++
 pkgs/by-name/li/libgpg-error/package.nix      | 23 +++++++-
 2 files changed, 81 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/li/libgpg-error/libgpg-error-tests-skip-a-test-when-not-HAVE_LONG_DOUBLE_WIDER.patch

diff --git a/pkgs/by-name/li/libgpg-error/libgpg-error-tests-skip-a-test-when-not-HAVE_LONG_DOUBLE_WIDER.patch b/pkgs/by-name/li/libgpg-error/libgpg-error-tests-skip-a-test-when-not-HAVE_LONG_DOUBLE_WIDER.patch
new file mode 100644
index 000000000000..083fb8672f56
--- /dev/null
+++ b/pkgs/by-name/li/libgpg-error/libgpg-error-tests-skip-a-test-when-not-HAVE_LONG_DOUBLE_WIDER.patch
@@ -0,0 +1,59 @@
+commit bfdf7b0b7b62f4463451a7d5f8408cec75520dca
+Author: NIIBE Yutaka <gniibe@fsij.org>
+Date:   Thu Jun 25 10:53:29 2026 +0900
+
+    tests: Skip a test when !HAVE_LONG_DOUBLE_WIDER.
+    
+    * configure.ac (AC_TYPE_LONG_DOUBLE_WIDER): New.
+    * tests/t-printf.c (check_large_float): Fix a typo.
+    [!HAVE_LONG_DOUBLE_WIDER]: Skip the LDBL_MAX test.
+    
+    --
+    
+    GnuPG-bug-id: 8309
+    Signed-off-by: NIIBE Yutaka <gniibe@fsij.org>
+
+diff --git a/configure.ac b/configure.ac
+index e9abe0d..7871769 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -276,6 +276,7 @@ AC_C_CONST
+ AC_CHECK_SIZEOF(int)
+ AC_CHECK_SIZEOF(long)
+ AC_CHECK_SIZEOF(long long)
++AC_TYPE_LONG_DOUBLE_WIDER
+ 
+ GNUPG_FUNC_MKDIR_TAKES_ONE_ARG
+ 
+diff --git a/tests/t-printf.c b/tests/t-printf.c
+index 6cbd03f..b0a3f3f 100644
+--- a/tests/t-printf.c
++++ b/tests/t-printf.c
+@@ -449,7 +449,7 @@ check_large_float (void)
+             errno, strerror (errno));
+     }
+   else if (verbose)
+-    show ("format \"%%.100f\" with DBL_MAX: ->%s<-\n", buf2);
++    show ("format \"%%.101f\" with DBL_MAX: ->%s<-\n", buf2);
+ 
+   if (strcmp (buf, buf2))
+     fail ("format \"%%.100f\" does not match \"%%.101f\"\n" );
+@@ -469,6 +469,7 @@ check_large_float (void)
+     show ("format \"%%.100Lf\" with DBL_MAX: ->%s<-\n", buf);
+   gpgrt_free (buf);
+ 
++# ifdef HAVE_LONG_DOUBLE_WIDER
+   ld = LDBL_MAX;
+   buf = gpgrt_bsprintf ("%.100Lf\n", ld);
+   if (buf)
+@@ -478,6 +479,10 @@ check_large_float (void)
+   else if (verbose)
+     show ("format \"%%.100Lf\" with LDBL_MAX failed as expected\n");
+   gpgrt_free (buf);
++# else
++  if (verbose)
++    show ("LDBL_MAX == DBL_MAX - skipping LDBL_MAX test\n");
++# endif
+ 
+ #endif /*HAVE_LONG_DOUBLE*/
+ }
diff --git a/pkgs/by-name/li/libgpg-error/package.nix b/pkgs/by-name/li/libgpg-error/package.nix
index c086abb3c806..1c6d8590da60 100644
--- a/pkgs/by-name/li/libgpg-error/package.nix
+++ b/pkgs/by-name/li/libgpg-error/package.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   lib,
+  autoreconfHook,
   buildPackages,
   fetchurl,
   gettext,
@@ -32,6 +33,12 @@ stdenv.mkDerivation (
       hash = "sha256-eoVBPyvDVPT4qoMrcYrxIuSJZeng65AS7mWcE8Y4XJM=";
     };
 
+    patches = [
+      # Fixes t-printf test on platforms where LDBL_MAX == DBL_MAX (armhf, ppc64)
+      # Upstream's git forge doesn't seem to have a nice way to download it :/
+      ./libgpg-error-tests-skip-a-test-when-not-HAVE_LONG_DOUBLE_WIDER.patch
+    ];
+
     postPatch = ''
       sed '/BUILD_TIMESTAMP=/s/=.*/=1970-01-01T00:01+0000/' -i ./configure
     ''
@@ -39,6 +46,17 @@ stdenv.mkDerivation (
     # so add one for FreeBSD.
     + lib.optionalString (stdenv.hostPlatform.system == "x86_64-freebsd") ''
       cp ${./lock-obj-pub.x86_64-unknown-freebsd.h} src/syscfg/lock-obj-pub.freebsd.h
+    ''
+    # Fails on powerpc64-linux
+    # https://lists.gnupg.org/pipermail/gnupg-users/2026-July/068440.html
+    + lib.optionalString (stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isBigEndian) ''
+      substituteInPlace tests/t-printf.c \
+        --replace-fail \
+          '# ifdef HAVE_LONG_DOUBLE_WIDER' \
+          '# if 0' \
+        --replace-fail \
+          'show ("LDBL_MAX == DBL_MAX - skipping LDBL_MAX test\n")' \
+          'show ("LDBL_MAX is weird on this platform - skipping LDBL_MAX test\n")'
     '';
 
     hardeningDisable = [ "strictflexarrays3" ];
@@ -58,7 +76,10 @@ stdenv.mkDerivation (
     # If architecture-dependent MO files aren't available, they're generated
     # during build, so we need gettext for cross-builds.
     depsBuildBuild = [ buildPackages.stdenv.cc ];
-    nativeBuildInputs = [ gettext ];
+    nativeBuildInputs = [
+      autoreconfHook # HAVE_LONG_DOUBLE_WIDER patch changes configure.ac
+      gettext
+    ];
 
     postConfigure =
       # For some reason, /bin/sh on OpenIndiana leads to this at the end of the
