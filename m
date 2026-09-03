From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openslp: drop
Date: Thu, 03 Sep 2026 08:57:16 +0000
Message-ID: <559442.patch.808056bc4afd@nixpkgs.nixlore.dev>
In-Reply-To: <559442@nixpkgs.nixlore.dev>
References: <559442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559442/commits/808056bc4afd7d0da8a678b4f50a190e5bd0b8b0
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Affected by CVE-2023-29552: https://ubuntu.com/security/CVE-2023-29552
---
 pkgs/by-name/op/openslp/CVE-2016-4912.patch |  11 --
 pkgs/by-name/op/openslp/CVE-2019-5544.patch | 165 --------------------
 pkgs/by-name/op/openslp/package.nix         |  45 ------
 pkgs/top-level/aliases.nix                  |   1 +
 4 files changed, 1 insertion(+), 221 deletions(-)
 delete mode 100644 pkgs/by-name/op/openslp/CVE-2016-4912.patch
 delete mode 100644 pkgs/by-name/op/openslp/CVE-2019-5544.patch
 delete mode 100644 pkgs/by-name/op/openslp/package.nix

diff --git a/pkgs/by-name/op/openslp/CVE-2016-4912.patch b/pkgs/by-name/op/openslp/CVE-2016-4912.patch
deleted file mode 100644
index 06223deda89b..000000000000
--- a/pkgs/by-name/op/openslp/CVE-2016-4912.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/common/slp_xmalloc.c
-+++ b/common/slp_xmalloc.c
-@@ -206,7 +206,7 @@ void * _xrealloc(const char * file, int line, void * ptr, size_t size)
-          if (newptr == 0)
-             return 0;
-          memcpy(newptr, ptr, x->size);
--         _xfree(file, line, x);
-+         _xfree(file, line, ptr);
-       }
-       return newptr;
-    }
diff --git a/pkgs/by-name/op/openslp/CVE-2019-5544.patch b/pkgs/by-name/op/openslp/CVE-2019-5544.patch
deleted file mode 100644
index 2afc0aed3302..000000000000
--- a/pkgs/by-name/op/openslp/CVE-2019-5544.patch
+++ /dev/null
@@ -1,165 +0,0 @@
-diff -ur openslp-2.0.0.orig/common/slp_buffer.c openslp-2.0.0/common/slp_buffer.c
---- openslp-2.0.0.orig/common/slp_buffer.c	2012-12-10 15:31:53.000000000 -0800
-+++ openslp-2.0.0/common/slp_buffer.c	2019-11-26 21:54:20.000000000 -0800
-@@ -30,6 +30,13 @@
-  * OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
-  *-------------------------------------------------------------------------*/
- 
-+/* Copyright (c) 2019 VMware, Inc.
-+ * SPDX-License-Identifier: BSD-3-Clause
-+ * This file is provided under the BSD-3-Clause license.
-+ * See COPYING file for more details and other copyrights
-+ * that may apply.
-+ */
-+
- /** Functions for managing SLP message buffers.
-  *
-  * This file provides a higher level abstraction over malloc and free that
-@@ -153,4 +160,20 @@
-    xfree(buf);
- }
- 
-+/** Report remaining free buffer size in bytes.
-+ *
-+ * Check if buffer is allocated and if so return bytes left in a
-+ * @c SLPBuffer object.
-+ *
-+ * @param[in] buf The SLPBuffer to be freed.
-+ */
-+size_t
-+RemainingBufferSpace(SLPBuffer buf)
-+{
-+   if (buf->allocated == 0) {
-+      return 0;
-+   }
-+   return buf->end - buf->curpos;
-+}
-+
- /*=========================================================================*/
-diff -ur openslp-2.0.0.orig/common/slp_buffer.h openslp-2.0.0/common/slp_buffer.h
---- openslp-2.0.0.orig/common/slp_buffer.h	2012-11-28 09:07:04.000000000 -0800
-+++ openslp-2.0.0/common/slp_buffer.h	2019-11-26 21:54:32.000000000 -0800
-@@ -30,6 +30,13 @@
-  * OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
-  *-------------------------------------------------------------------------*/
- 
-+/* Copyright (c) 2019 VMware, Inc.
-+ * SPDX-License-Identifier: BSD-3-Clause
-+ * This file is provided under the BSD-3-Clause license.
-+ * See COPYING file for more details and other copyrights
-+ * that may apply.
-+ */
-+
- /** Header file that defines SLP message buffer management routines.
-  *
-  * Includes structures, constants and functions that used to handle memory 
-@@ -78,6 +85,8 @@
- 
- SLPBuffer SLPBufferListAdd(SLPBuffer * list, SLPBuffer buf);
- 
-+size_t RemainingBufferSpace(SLPBuffer buf);
-+
- /*! @} */
- 
- #endif /* SLP_BUFFER_H_INCLUDED */
-diff -ur openslp-2.0.0.orig/slpd/slpd_process.c openslp-2.0.0/slpd/slpd_process.c
---- openslp-2.0.0.orig/slpd/slpd_process.c	2012-12-12 09:38:54.000000000 -0800
-+++ openslp-2.0.0/slpd/slpd_process.c	2019-11-26 21:55:10.000000000 -0800
-@@ -30,6 +30,13 @@
-  * OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
-  *-------------------------------------------------------------------------*/
- 
-+/* Copyright (c) 2019 VMware, Inc.
-+ * SPDX-License-Identifier: BSD-3-Clause
-+ * This file is provided under the BSD-3-Clause license.
-+ * See COPYING file for more details and other copyrights
-+ * that may apply.
-+ */
-+
- /** Processes incoming SLP messages.
-  *
-  * @file       slpd_process.c
-@@ -514,13 +521,27 @@
-    {
-       for (i = 0; i < db->urlcount; i++)
-       {
--         /* urlentry is the url from the db result */
-          urlentry = db->urlarray[i];
-+         if (urlentry->opaque != NULL) {
-+            const int64_t newsize = size + urlentry->opaquelen;
-+            if (urlentry->opaquelen <= 0 || newsize > INT_MAX)
-+            {
-+               SLPDLog("Invalid opaquelen %d or sizeo of opaque url is too big, size=%d\n",
-+                       urlentry->opaquelen, size);
-+               errorcode = SLP_ERROR_PARSE_ERROR;
-+               goto FINISHED;
-+            }
-+            size +=  urlentry->opaquelen;
-+         }
-+         else
-+         {
-+            /* urlentry is the url from the db result */
-+            size += urlentry->urllen + 6; /*  1 byte for reserved  */
-+                                          /*  2 bytes for lifetime */
-+                                          /*  2 bytes for urllen   */
-+                                          /*  1 byte for authcount */
-+          }
- 
--         size += urlentry->urllen + 6; /*  1 byte for reserved  */
--                                       /*  2 bytes for lifetime */
--                                       /*  2 bytes for urllen   */
--                                       /*  1 byte for authcount */
- #ifdef ENABLE_SLPv2_SECURITY
-          /* make room to include the authblock that was asked for */
-          if (G_SlpdProperty.securityEnabled
-@@ -594,7 +615,7 @@
-          urlentry = db->urlarray[i];
- 
- #ifdef ENABLE_SLPv1
--         if (urlentry->opaque == 0)
-+         if (urlentry->opaque == NULL)
-          {
-             /* url-entry reserved */
-             *result->curpos++ = 0;
-@@ -606,8 +627,18 @@
-             PutUINT16(&result->curpos, urlentry->urllen);
- 
-             /* url-entry url */
--            memcpy(result->curpos, urlentry->url, urlentry->urllen);
--            result->curpos += urlentry->urllen;
-+            if (RemainingBufferSpace(result) >= urlentry->urllen)
-+            {
-+               memcpy(result->curpos, urlentry->url, urlentry->urllen);
-+               result->curpos = result->curpos + urlentry->urllen;
-+            }
-+            else
-+            {
-+                SLPDLog("Url too big (ask: %d have %" PRId64 "), failing request\n",
-+                        urlentry->opaquelen, (int64_t) RemainingBufferSpace(result));
-+                errorcode = SLP_ERROR_PARSE_ERROR;
-+                goto FINISHED;
-+            }
- 
-             /* url-entry auths */
-             *result->curpos++ = 0;
-@@ -621,8 +652,18 @@
- 
-             /* TRICKY: Fix up the lifetime. */
-             TO_UINT16(urlentry->opaque + 1, urlentry->lifetime);
--            memcpy(result->curpos, urlentry->opaque, urlentry->opaquelen);
--            result->curpos += urlentry->opaquelen;
-+            if (RemainingBufferSpace(result) >= urlentry->opaquelen)
-+            {
-+               memcpy(result->curpos, urlentry->opaque, urlentry->opaquelen);
-+               result->curpos = result->curpos + urlentry->opaquelen;
-+             }
-+             else
-+             {
-+               SLPDLog("Opaque Url too big (ask: %d have %" PRId64 "), failing request\n",
-+                       urlentry->opaquelen, (int64_t) RemainingBufferSpace(result));
-+               errorcode = SLP_ERROR_PARSE_ERROR;
-+               goto FINISHED;
-+             }
-          }
-       }
-    }
diff --git a/pkgs/by-name/op/openslp/package.nix b/pkgs/by-name/op/openslp/package.nix
deleted file mode 100644
index 7186fb216958..000000000000
--- a/pkgs/by-name/op/openslp/package.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "openslp";
-  version = "2.0.0";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/openslp/${version}/${version}/openslp-${version}.tar.gz";
-    sha256 = "16splwmqp0400w56297fkipaq9vlbhv7hapap8z09gp5m2i3fhwj";
-  };
-
-  patches = [
-    (fetchpatch {
-      name = "openslp-2.0.0-null-pointer-deref.patch";
-      url = "https://src.fedoraproject.org/rpms/openslp/raw/696fd55ae4fcea7beda0a25131dca8bfb14bbdf9/f/openslp-2.0.0-null-pointer-deref.patch";
-      sha256 = "186f3rj3z2lf5h1lpbhqk0szj2a9far1p3mjqg6422f29yjfnz6a";
-    })
-    (fetchpatch {
-      name = "openslp-2.0.0-CVE-2016-7567.patch";
-      url = "https://src.fedoraproject.org/rpms/openslp/raw/696fd55ae4fcea7beda0a25131dca8bfb14bbdf9/f/openslp-2.0.0-cve-2016-7567.patch";
-      sha256 = "0zp61axx93b7nrbsyhn2x4dnw7n9y6g4rys21hyqxk4khrnc2yr9";
-    })
-    ./CVE-2016-4912.patch
-    ./CVE-2019-5544.patch
-  ];
-
-  meta = {
-    homepage = "http://www.openslp.org/";
-    description = "Open-source implementation of the IETF Service Location Protocol";
-    maintainers = [ ];
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.all;
-    # never built on aarch64-darwin since first introduction in nixpkgs
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
-    knownVulnerabilities = [
-      "CVE-2023-29552: UDP Reflection Attack with ampliciation factor of up to 2200"
-    ];
-  };
-
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 35cbb274e051..2404fd34d8b8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1902,6 +1902,7 @@ mapAliases {
   openmodelica = throw "'openmodelica' has been removed as it was unmaintained in nixpkgs and depends on insecure&unmtaintained qtwebkit"; # Added 2026-04-26
   openmpCheckPhaseHook = warnAlias "'openmpCheckPhaseHook' has been renamed to 'checkPhaseThreadLimitHook' to reflect its handling of all known thread-limiting mechanisms during check phase" checkPhaseThreadLimitHook; # Added 2026-07-09
   openmw-tes3mp = throw "'openmw-tes3mp' has been removed due to lack of maintenance upstream"; # Added 2025-08-30
+  openslp = throw "'openslp' has been removed because upstream has not released since 2013 and the package has an unfixable UDP reflection vulnerability (CVE-2023-29552)."; # Added 2026-09-02
   openssl_1_1 = throw "'openssl_1_1' has been removed, because it was end of life'"; # Added 2026-07-24
   openssl_3_0 = throw "'openssl_3_0' has been renamed to/replaced by 'openssl_3'"; # Converted to throw 2025-10-27
   opensycl = throw "'opensycl' has been renamed to/replaced by 'adaptivecpp'"; # Converted to throw 2025-10-27
