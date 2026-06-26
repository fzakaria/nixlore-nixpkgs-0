From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] ldacbt: fix the build on Darwin
Date: Fri, 26 Jun 2026 23:17:36 +0000
Message-ID: <535855.patch.7bcbc4e9f536@nixpkgs.nixlore.dev>
In-Reply-To: <535855@nixpkgs.nixlore.dev>
References: <535855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535855/commits/7bcbc4e9f5368a0c12084e65b95cc58186e9b581
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../make-byte-order-checks-portable.patch     | 55 +++++++++++++++++++
 pkgs/by-name/ld/ldacbt/package.nix            |  4 ++
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/ld/ldacbt/make-byte-order-checks-portable.patch

diff --git a/pkgs/by-name/ld/ldacbt/make-byte-order-checks-portable.patch b/pkgs/by-name/ld/ldacbt/make-byte-order-checks-portable.patch
new file mode 100644
index 000000000000..c357bed9881c
--- /dev/null
+++ b/pkgs/by-name/ld/ldacbt/make-byte-order-checks-portable.patch
@@ -0,0 +1,55 @@
+diff --git a/src/ldacBT_internal.c b/src/ldacBT_internal.c
+index 94458854fe..ca9df42c72 100644
+--- a/src/ldacBT_internal.c
++++ b/src/ldacBT_internal.c
+@@ -241,7 +241,7 @@
+             char *p_pcm_8 = (char *)pbuff;
+             char *p_lch_8 = (char *)ap_pcm[0];
+             char *p_rch_8 = (char *)ap_pcm[1];
+-#if __BYTE_ORDER == __LITTLE_ENDIAN
++#if __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
+             for (i = 0; i < nsmpl; i++) {
+                 *p_lch_8++ = p_pcm_8[0];
+                 *p_lch_8++ = p_pcm_8[1];
+@@ -252,24 +252,24 @@
+                 *p_rch_8++ = p_pcm_8[2];
+                 p_pcm_8+=3;
+             }
+-#else   /* __BYTE_ORDER */
++#else   /* __BYTE_ORDER__ */
+ #error unsupported byte order
+-#endif  /* #if __BYTE_ORDER == __LITTLE_ENDIAN */
++#endif  /* #if __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__ */
+         }
+         else if ( fmt == LDACBT_SMPL_FMT_S32 ){
+             char *p_pcm_8 = (char *)pbuff;
+             char *p_lch_8 = (char *)ap_pcm[0];
+             char *p_rch_8 = (char *)ap_pcm[1];
+-#if __BYTE_ORDER == __LITTLE_ENDIAN
++#if __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
+             for (i = 0; i < nsmpl; i++) {
+                 *p_lch_8++ = p_pcm_8[0]; *p_lch_8++ = p_pcm_8[1]; *p_lch_8++ = p_pcm_8[2]; *p_lch_8++ = p_pcm_8[3];
+                 p_pcm_8+=4;
+                 *p_rch_8++ = p_pcm_8[0]; *p_rch_8++ = p_pcm_8[1]; *p_rch_8++ = p_pcm_8[2]; *p_rch_8++ = p_pcm_8[3];
+                 p_pcm_8+=4;
+             }
+-#else   /* __BYTE_ORDER */
++#else   /* __BYTE_ORDER__ */
+ #error unsupported byte order
+-#endif  /* #if __BYTE_ORDER == __LITTLE_ENDIAN */
++#endif  /* #if __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__ */
+         }
+         else if ( fmt == LDACBT_SMPL_FMT_F32 ){
+             float *p_pcm = (float *)pbuff;
+diff --git a/src/ldacBT_internal.h b/src/ldacBT_internal.h
+index 70dac607e7..170d14be7d 100644
+--- a/src/ldacBT_internal.h
++++ b/src/ldacBT_internal.h
+@@ -9,7 +9,6 @@
+ 
+ #include <stdlib.h>
+ #include <string.h>
+-#include <endian.h>
+ #ifdef ANDROID
+ #include <stdint.h>
+ #include <unistd.h>
diff --git a/pkgs/by-name/ld/ldacbt/package.nix b/pkgs/by-name/ld/ldacbt/package.nix
index 532babd3cbf5..62ade6e1b577 100644
--- a/pkgs/by-name/ld/ldacbt/package.nix
+++ b/pkgs/by-name/ld/ldacbt/package.nix
@@ -24,6 +24,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./0001-abr-drop-support-for-dynamic-loading-libldac.patch
+
+    # Darwin doesn’t have `<endian.h>`; use the predefined GCC/Clang
+    # macros instead.
+    ./make-byte-order-checks-portable.patch
   ];
 
   nativeBuildInputs = [
