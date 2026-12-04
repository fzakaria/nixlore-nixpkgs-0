From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] unzip: use fetchDebianPatch
Date: Fri, 04 Dec 2026 11:44:49 +0000
Message-ID: <597473.patch.e78b668218b8@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/e78b668218b82bfbc1bd1f80f0222c038b2cf2e2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114449.ZkcMO2plztyDNKvC6siOWNR0fDXdRC4aU4StS0tMXRQ@z>

Instead of vendoring patches, we can just download them from Debian
directly. This also makes it obvious where they come from.

(cherry picked from commit a8e6877e2ed77319edbecadd40b8cdd0d5959f1b)
---
 .../06-initialize-the-symlink-flag.patch      |  20 --
 .../28-cve-2022-0529-and-cve-2022-0530.patch  | 173 ------------------
 pkgs/by-name/un/unzip/CVE-2014-9913.patch     |  29 ---
 pkgs/by-name/un/unzip/CVE-2016-9844.patch     |  28 ---
 pkgs/by-name/un/unzip/package.nix             |  38 +++-
 5 files changed, 30 insertions(+), 258 deletions(-)
 delete mode 100644 pkgs/by-name/un/unzip/06-initialize-the-symlink-flag.patch
 delete mode 100644 pkgs/by-name/un/unzip/28-cve-2022-0529-and-cve-2022-0530.patch
 delete mode 100644 pkgs/by-name/un/unzip/CVE-2014-9913.patch
 delete mode 100644 pkgs/by-name/un/unzip/CVE-2016-9844.patch

diff --git a/pkgs/by-name/un/unzip/06-initialize-the-symlink-flag.patch b/pkgs/by-name/un/unzip/06-initialize-the-symlink-flag.patch
deleted file mode 100644
index 11fa0d9f9bfa..000000000000
--- a/pkgs/by-name/un/unzip/06-initialize-the-symlink-flag.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-From: Andreas Schwab <schwab@linux-m68k.org>
-Subject: Initialize the symlink flag
-Bug-Debian: https://bugs.debian.org/717029
-X-Debian-version: 6.0-10
-
---- a/process.c
-+++ b/process.c
-@@ -1758,6 +1758,12 @@
-         = (G.crec.general_purpose_bit_flag & (1 << 11)) == (1 << 11);
- #endif
- 
-+#ifdef SYMLINKS
-+    /* Initialize the symlink flag, may be set by the platform-specific
-+       mapattr function.  */
-+    G.pInfo->symlink = 0;
-+#endif
-+
-     return PK_COOL;
- 
- } /* end function process_cdir_file_hdr() */
diff --git a/pkgs/by-name/un/unzip/28-cve-2022-0529-and-cve-2022-0530.patch b/pkgs/by-name/un/unzip/28-cve-2022-0529-and-cve-2022-0530.patch
deleted file mode 100644
index 8f5351e8cd82..000000000000
--- a/pkgs/by-name/un/unzip/28-cve-2022-0529-and-cve-2022-0530.patch
+++ /dev/null
@@ -1,173 +0,0 @@
-From: Steven M. Schweda <sms@antinode.info>
-Subject: Fix for CVE-2022-0529 and CVE-2022-0530
-Bug-Debian: https://bugs.debian.org/1010355
-X-Debian-version: 6.0-27
-
---- a/fileio.c
-+++ b/fileio.c
-@@ -171,8 +171,10 @@
- static ZCONST char Far FilenameTooLongTrunc[] =
-   "warning:  filename too long--truncating.\n";
- #ifdef UNICODE_SUPPORT
-+   static ZCONST char Far UFilenameCorrupt[] =
-+     "error: Unicode filename corrupt.\n";
-    static ZCONST char Far UFilenameTooLongTrunc[] =
--     "warning:  Converted unicode filename too long--truncating.\n";
-+     "warning:  Converted Unicode filename too long--truncating.\n";
- #endif
- static ZCONST char Far ExtraFieldTooLong[] =
-   "warning:  extra field too long (%d).  Ignoring...\n";
-@@ -2361,16 +2363,30 @@
-                   /* convert UTF-8 to local character set */
-                   fn = utf8_to_local_string(G.unipath_filename,
-                                             G.unicode_escape_all);
--                  /* make sure filename is short enough */
--                  if (strlen(fn) >= FILNAMSIZ) {
--                    fn[FILNAMSIZ - 1] = '\0';
-+
-+                  /* 2022-07-22 SMS, et al.  CVE-2022-0530
-+                   * Detect conversion failure, emit message.
-+                   * Continue with unconverted name.
-+                   */
-+                  if (fn == NULL)
-+                  {
-                     Info(slide, 0x401, ((char *)slide,
--                      LoadFarString(UFilenameTooLongTrunc)));
--                    error = PK_WARN;
-+                     LoadFarString(UFilenameCorrupt)));
-+                    error = PK_ERR;
-+                  }
-+                  else
-+                  {
-+                    /* make sure filename is short enough */
-+                    if (strlen(fn) >= FILNAMSIZ) {
-+                      fn[FILNAMSIZ - 1] = '\0';
-+                      Info(slide, 0x401, ((char *)slide,
-+                        LoadFarString(UFilenameTooLongTrunc)));
-+                      error = PK_WARN;
-+                    }
-+                    /* replace filename with converted UTF-8 */
-+                    strcpy(G.filename, fn);
-+                    free(fn);
-                   }
--                  /* replace filename with converted UTF-8 */
--                  strcpy(G.filename, fn);
--                  free(fn);
-                 }
- # endif /* UNICODE_WCHAR */
-                 if (G.unipath_filename != G.filename_full)
---- a/process.c
-+++ b/process.c
-@@ -222,6 +222,8 @@
-      "\nwarning:  Unicode Path version > 1\n";
-    static ZCONST char Far UnicodeMismatchError[] =
-      "\nwarning:  Unicode Path checksum invalid\n";
-+   static ZCONST char Far UFilenameTooLongTrunc[] =
-+     "warning:  filename too long (P1) -- truncating.\n";
- #endif
- 
- 
-@@ -1915,7 +1917,7 @@
-     Sets both local header and central header fields.  Not terribly clever,
-     but it means that this procedure is only called in one place.
- 
--    2014-12-05 SMS.
-+    2014-12-05 SMS.  (oCERT.org report.)  CVE-2014-8141.
-     Added checks to ensure that enough data are available before calling
-     makeint64() or makelong().  Replaced various sizeof() values with
-     simple ("4" or "8") constants.  (The Zip64 structures do not depend
-@@ -1947,9 +1949,10 @@
-               ef_len - EB_HEADSIZE));
-             break;
-         }
-+
-         if (eb_id == EF_PKSZ64)
-         {
--          int offset = EB_HEADSIZE;
-+          unsigned offset = EB_HEADSIZE;
- 
-           if ((G.crec.ucsize == Z64FLGL) || (G.lrec.ucsize == Z64FLGL))
-           {
-@@ -2046,7 +2049,7 @@
-         }
-         if (eb_id == EF_UNIPATH) {
- 
--          int offset = EB_HEADSIZE;
-+          unsigned offset = EB_HEADSIZE;
-           ush ULen = eb_len - 5;
-           ulg chksum = CRCVAL_INITIAL;
- 
-@@ -2504,16 +2507,17 @@
-   int state_dependent;
-   int wsize = 0;
-   int max_bytes = MB_CUR_MAX;
--  char buf[9];
-+  char buf[ MB_CUR_MAX+ 1];             /* ("+1" not really needed?) */
-   char *buffer = NULL;
-   char *local_string = NULL;
-+  size_t buffer_size;                   /* CVE-2022-0529 */
- 
-   for (wsize = 0; wide_string[wsize]; wsize++) ;
- 
-   if (max_bytes < MAX_ESCAPE_BYTES)
-     max_bytes = MAX_ESCAPE_BYTES;
--
--  if ((buffer = (char *)malloc(wsize * max_bytes + 1)) == NULL) {
-+  buffer_size = wsize * max_bytes + 1;          /* Reused below. */
-+  if ((buffer = (char *)malloc( buffer_size)) == NULL) {
-     return NULL;
-   }
- 
-@@ -2551,8 +2555,28 @@
-     } else {
-       /* no MB for this wide */
-         /* use escape for wide character */
--        char *escape_string = wide_to_escape_string(wide_string[i]);
--        strcat(buffer, escape_string);
-+        size_t buffer_len;
-+        size_t escape_string_len;
-+        char *escape_string;
-+        int err_msg = 0;
-+
-+        escape_string = wide_to_escape_string(wide_string[i]);
-+        buffer_len = strlen( buffer);
-+        escape_string_len = strlen( escape_string);
-+
-+        /* Append escape string, as space allows. */
-+        /* 2022-07-18 SMS, et al.  CVE-2022-0529 */
-+        if (escape_string_len > buffer_size- buffer_len- 1)
-+        {
-+            escape_string_len = buffer_size- buffer_len- 1;
-+            if (err_msg == 0)
-+            {
-+                err_msg = 1;
-+                Info(slide, 0x401, ((char *)slide,
-+                 LoadFarString( UFilenameTooLongTrunc)));
-+            }
-+        }
-+        strncat( buffer, escape_string, escape_string_len);
-         free(escape_string);
-     }
-   }
-@@ -2604,9 +2628,18 @@
-   ZCONST char *utf8_string;
-   int escape_all;
- {
--  zwchar *wide = utf8_to_wide_string(utf8_string);
--  char *loc = wide_to_local_string(wide, escape_all);
--  free(wide);
-+  zwchar *wide;
-+  char *loc = NULL;
-+
-+  wide = utf8_to_wide_string( utf8_string);
-+
-+  /* 2022-07-25 SMS, et al.  CVE-2022-0530 */
-+  if (wide != NULL)
-+  {
-+    loc = wide_to_local_string( wide, escape_all);
-+    free( wide);
-+  }
-+
-   return loc;
- }
- 
diff --git a/pkgs/by-name/un/unzip/CVE-2014-9913.patch b/pkgs/by-name/un/unzip/CVE-2014-9913.patch
deleted file mode 100644
index a5675f4fb7c0..000000000000
--- a/pkgs/by-name/un/unzip/CVE-2014-9913.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-From: "Steven M. Schweda" <sms@antinode.info>
-Subject: Fix CVE-2014-9913, buffer overflow in unzip
-Bug: https://sourceforge.net/p/infozip/bugs/27/
-Bug-Debian: https://bugs.debian.org/847485
-Bug-Ubuntu: https://launchpad.net/bugs/387350
-X-Debian-version: 6.0-21
-
---- a/list.c
-+++ b/list.c
-@@ -339,7 +339,18 @@
-                 G.crec.compression_method == ENHDEFLATED) {
-                 methbuf[5] = dtype[(G.crec.general_purpose_bit_flag>>1) & 3];
-             } else if (methnum >= NUM_METHODS) {
--                sprintf(&methbuf[4], "%03u", G.crec.compression_method);
-+                /* 2013-02-26 SMS.
-+                 * http://sourceforge.net/p/infozip/bugs/27/  CVE-2014-9913.
-+                 * Unexpectedly large compression methods overflow
-+                 * &methbuf[].  Use the old, three-digit decimal format
-+                 * for values which fit.  Otherwise, sacrifice the
-+                 * colon, and use four-digit hexadecimal.
-+                 */
-+                if (G.crec.compression_method <= 999) {
-+                    sprintf( &methbuf[ 4], "%03u", G.crec.compression_method);
-+                } else {
-+                    sprintf( &methbuf[ 3], "%04X", G.crec.compression_method);
-+                }
-             }
- 
- #if 0       /* GRR/Euro:  add this? */
diff --git a/pkgs/by-name/un/unzip/CVE-2016-9844.patch b/pkgs/by-name/un/unzip/CVE-2016-9844.patch
deleted file mode 100644
index 52d07987b333..000000000000
--- a/pkgs/by-name/un/unzip/CVE-2016-9844.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-From: "Steven M. Schweda" <sms@antinode.info>
-Subject: Fix CVE-2016-9844, buffer overflow in zipinfo
-Bug-Debian: https://bugs.debian.org/847486
-Bug-Ubuntu: https://launchpad.net/bugs/1643750
-X-Debian-version: 6.0-21
-
---- a/zipinfo.c
-+++ b/zipinfo.c
-@@ -1921,7 +1921,18 @@
-         ush  dnum=(ush)((G.crec.general_purpose_bit_flag>>1) & 3);
-         methbuf[3] = dtype[dnum];
-     } else if (methnum >= NUM_METHODS) {   /* unknown */
--        sprintf(&methbuf[1], "%03u", G.crec.compression_method);
-+        /* 2016-12-05 SMS.
-+         * https://launchpad.net/bugs/1643750
-+         * Unexpectedly large compression methods overflow
-+         * &methbuf[].  Use the old, three-digit decimal format
-+         * for values which fit.  Otherwise, sacrifice the "u",
-+         * and use four-digit hexadecimal.
-+         */
-+        if (G.crec.compression_method <= 999) {
-+            sprintf( &methbuf[ 1], "%03u", G.crec.compression_method);
-+        } else {
-+            sprintf( &methbuf[ 0], "%04X", G.crec.compression_method);
-+        }
-     }
- 
-     for (k = 0;  k < 15;  ++k)
diff --git a/pkgs/by-name/un/unzip/package.nix b/pkgs/by-name/un/unzip/package.nix
index a00dc092e7cf..b7fadb0c48a7 100644
--- a/pkgs/by-name/un/unzip/package.nix
+++ b/pkgs/by-name/un/unzip/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchDebianPatch,
   bzip2,
   bashNonInteractive,
   enableNLS ? false,
@@ -34,14 +35,25 @@ stdenv.mkDerivation (finalAttrs: {
     ./CVE-2014-9636.diff
     ./CVE-2015-7696.diff
     ./CVE-2015-7697.diff
-    ./CVE-2014-9913.patch
-    ./CVE-2016-9844.patch
+    (fetchDebianPatch {
+      inherit (finalAttrs) pname version;
+      debianRevision = "31";
+      patch = "cve-2014-9913-unzip-buffer-overflow.patch";
+      hash = "sha256-UV0n33iLzTd7irfOZIm1GsHpIHj8OFQOyMRgpla0vy4=";
+    })
+    (fetchDebianPatch {
+      inherit (finalAttrs) pname version;
+      debianRevision = "31";
+      patch = "cve-2016-9844-zipinfo-buffer-overflow.patch";
+      hash = "sha256-9POOO+jJpa4yF2ovBN42UeGdRSoKLAXqQJeb6CR1wQQ=";
+    })
     ./CVE-2018-18384.patch
     ./dont-hardcode-cc.patch
-    (fetchurl {
-      url = "https://sources.debian.org/data/main/u/unzip/6.0-31/debian/patches/cve-2018-1000035-unzip-buffer-overflow.patch";
-      name = "CVE-2018-1000035-unzip-buffer-overflow.patch";
-      hash = "sha256-TqvD+u3dVuvD1QU0hrYfh1jYQJAnJf1VXTRyz/sJRDc=";
+    (fetchDebianPatch {
+      inherit (finalAttrs) pname version;
+      debianRevision = "31";
+      patch = "cve-2018-1000035-unzip-buffer-overflow.patch";
+      hash = "sha256-d6kewEGQZXzKftFqN5MoqVhM6g1uTM5knzukcZCGY28=";
     })
     (fetchurl {
       url = "https://github.com/madler/unzip/commit/41beb477c5744bc396fa1162ee0c14218ec12213.patch";
@@ -58,8 +70,18 @@ stdenv.mkDerivation (finalAttrs: {
       name = "CVE-2019-13232-3.patch";
       sha256 = "1jvs7dkdqs97qnsqc6hk088alhv8j4c638k65dbib9chh40jd7pf";
     })
-    ./06-initialize-the-symlink-flag.patch
-    ./28-cve-2022-0529-and-cve-2022-0530.patch
+    (fetchDebianPatch {
+      inherit (finalAttrs) pname version;
+      debianRevision = "31";
+      patch = "initialize-the-symlink-flag.patch";
+      hash = "sha256-C+QiqxKRK9xehfDMCrMrZRJsI3ycF1jdv+vYTITUzNI=";
+    })
+    (fetchDebianPatch {
+      inherit (finalAttrs) pname version;
+      debianRevision = "31";
+      patch = "cve-2022-0529-and-cve-2022-0530.patch";
+      hash = "sha256-s9q/GDbaq6gkKFUwBoBShgQHp/N3I0LV0ePNtodKJd8=";
+    })
     # Clang 16 makes implicit declarations an error by default for C99 and newer, causing the
     # configure script to fail to detect errno and the directory libraries on Darwin.
     ./implicit-declarations-fix.patch
