From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] darwin.network_cmds: 705.100.5 -> 730.80.3
Date: Mon, 04 May 2026 09:23:15 +0000
Message-ID: <516396.patch.380938484b4b@nixpkgs.nixlore.dev>
In-Reply-To: <516396@nixpkgs.nixlore.dev>
References: <516396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516396/commits/380938484b4bb6781e10982641965bb34f7ac400
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/apple-oss-distributions/network_cmds/compare/network_cmds-705.100.5...network_cmds-730.80.3
---
 .../by-name/ne/network_cmds/meson.build.in    | 113 +------
 .../by-name/ne/network_cmds/package.nix       |  21 +-
 ...SL-based-CoreCrypto-digest-functions.patch | 311 ++++++++++++++++++
 .../0002-Add-missing-sys-types_h.patch        |  25 ++
 ...SL-based-CoreCrypto-digest-functions.patch | 311 ------------------
 .../darwin/sourceRelease/versions.json        |   4 +-
 6 files changed, 353 insertions(+), 432 deletions(-)
 create mode 100644 pkgs/os-specific/darwin/by-name/ne/network_cmds/patches/0001-Add-OpenSSL-based-CoreCrypto-digest-functions.patch
 create mode 100644 pkgs/os-specific/darwin/by-name/ne/network_cmds/patches/0002-Add-missing-sys-types_h.patch
 delete mode 100644 pkgs/os-specific/darwin/by-name/ne/network_cmds/patches/0007-Add-OpenSSL-based-CoreCrypto-digest-functions.patch

diff --git a/pkgs/os-specific/darwin/by-name/ne/network_cmds/meson.build.in b/pkgs/os-specific/darwin/by-name/ne/network_cmds/meson.build.in
index 926175715775..07420798eb3f 100644
--- a/pkgs/os-specific/darwin/by-name/ne/network_cmds/meson.build.in
+++ b/pkgs/os-specific/darwin/by-name/ne/network_cmds/meson.build.in
@@ -74,17 +74,6 @@ install_man(
     'arp.tproj/arp4.4',
 )
 
-executable(
-    'cfilutil',
-    dependencies : [ corecrypto ],
-    install : true,
-    sources : [
-        'cfilutil/cfilstat.c',
-        'cfilutil/cfilutil.c',
-    ],
-)
-install_man('cfilutil/cfilutil.1')
-
 executable(
     'dnctl',
     install : true,
@@ -92,30 +81,6 @@ executable(
 )
 install_man('dnctl/dnctl.8')
 
-executable(
-    'ecnprobe',
-    dependencies : [ libnetwork_cmds, libpcap ],
-    install : true,
-    sources : [
-        'ecnprobe/capture.c',
-        'ecnprobe/ecn.c',
-        'ecnprobe/ecn_probe.c',
-        'ecnprobe/gmt2local.c',
-        'ecnprobe/history.c',
-        'ecnprobe/inet.c',
-        'ecnprobe/session.c',
-        'ecnprobe/support.c',
-    ],
-)
-install_man('ecnprobe/ecnprobe.1')
-
-executable(
-    'frame_delay',
-    install : true,
-    sources : [ 'frame_delay/frame_delay.c' ],
-)
-install_man('frame_delay/frame_delay.8')
-
 executable(
     'ifconfig',
     c_args : [
@@ -139,13 +104,6 @@ executable(
 )
 install_man('ifconfig.tproj/ifconfig.8')
 
-executable(
-    'ip6addrctl',
-    install : true,
-    sources : [ 'ip6addrctl.tproj/ip6addrctl.c' ],
-)
-install_man('ip6addrctl.tproj/ip6addrctl.8')
-
 executable(
     'kdumpd',
     dependencies : [ libnetwork_cmds ],
@@ -157,34 +115,6 @@ executable(
 )
 install_man('kdumpd.tproj/kdumpd.8')
 
-executable(
-    'mnc',
-    install : true,
-    sources : [
-        'mnc.tproj/mnc_main.c',
-        'mnc.tproj/mnc_multicast.c',
-        'mnc.tproj/mnc_opts.c',
-    ],
-)
-install_man('mnc.tproj/mnc.1')
-
-executable(
-    'mptcp_client',
-    install : true,
-    sources : [
-        'mptcp_client/conn_lib.c',
-        'mptcp_client/mptcp_client.c',
-    ],
-)
-install_man('mptcp_client/mptcp_client.1')
-
-executable(
-    'mtest',
-    install : true,
-    sources : [ 'mtest.tproj/mtest.c' ],
-)
-install_man('mtest.tproj/mtest.8')
-
 executable(
     'ndp',
     c_args : [
@@ -231,7 +161,7 @@ executable(
     dependencies : [ libnetwork_cmds ],
     install : true,
     sources : [
-        'ecnprobe/gmt2local.c',
+        'network_cmds_lib/gmt2local.c',
         'ping.tproj/ping.c'
     ],
 )
@@ -242,26 +172,13 @@ executable(
     dependencies : [ libnetwork_cmds, libresolv ],
     install : true,
     sources : [
-        'ecnprobe/gmt2local.c',
+        'network_cmds_lib/gmt2local.c',
         'ping6.tproj/md5.c',
         'ping6.tproj/ping6.c',
     ],
 )
 install_man('ping6.tproj/ping6.8')
 
-executable(
-    'pktapctl',
-    install : true,
-    sources : [ 'pktapctl/pktapctl.c' ],
-)
-install_man('pktapctl/pktapctl.8')
-
-executable(
-    'pktmnglr',
-    install : true,
-    sources : [ 'pktmnglr/packet_mangler.c' ],
-)
-
 executable(
     'rarpd',
     c_args : [ '-DTFTP_DIR="tftpboot"' ],
@@ -282,32 +199,6 @@ executable(
 )
 install_man('route.tproj/route.8')
 
-executable(
-    'rtadvd',
-    c_args : [
-       '-DINET6',
-       '-DHAVE_GETIFADDRS',
-        # Required for `_COMM_PAGE_CPU_CAPABILITIES` in <machine/cpu_capabilities.h>
-       '-DPRIVATE',
-    ],
-    dependencies : libutil,
-    install : true,
-    sources : [
-        'rtadvd.tproj/advcap.c',
-        'rtadvd.tproj/config.c',
-        'rtadvd.tproj/dump.c',
-        'rtadvd.tproj/if.c',
-        'rtadvd.tproj/rrenum.c',
-        'rtadvd.tproj/rtadvd.c',
-        'rtadvd.tproj/rtadvd_logging.c',
-        'rtadvd.tproj/timer.c',
-    ],
-)
-install_man(
-  'rtadvd.tproj/rtadvd.8',
-  'rtadvd.tproj/rtadvd.conf.5',
-)
-
 executable(
     'rtsol',
     c_args : [
diff --git a/pkgs/os-specific/darwin/by-name/ne/network_cmds/package.nix b/pkgs/os-specific/darwin/by-name/ne/network_cmds/package.nix
index 3421a7a3e901..1504ebf59590 100644
--- a/pkgs/os-specific/darwin/by-name/ne/network_cmds/package.nix
+++ b/pkgs/os-specific/darwin/by-name/ne/network_cmds/package.nix
@@ -5,6 +5,7 @@
   mkAppleDerivation,
   openssl,
   pkg-config,
+  file_cmds,
   sourceRelease,
   stdenvNoCC,
   unifdef,
@@ -21,11 +22,8 @@ let
 
     buildCommand = ''
       # Different strategies are needed to make private headers available to network_cmds:
-      # - If the headers can be used as-is, copy them;
-      # - If the required symbols are hidden behind a 'PRIVATE' define, `unifdef` is used to expose only those symbols
-      #   for that header. Processing the header avoids exposing unwanted private symbols and requiring more headers;
-      # - If the symbol is hidden behind a kernel-related define, grep them out of the header. Otherwise,
-      #   the required headers can conflict with system-related headers and require many, many more headers be copied.
+      # - If the headers are available in xnuHeaders, copy them; or
+      # - If the headers are not included in the private headers build, copy them from the source.
 
       install -D -t "$out/include" \
         '${xnuHeaders}/include/kern/cs_blobs.h'
@@ -160,17 +158,24 @@ mkAppleDerivation {
     "man"
   ];
 
-  xcodeHash = "sha256-1RJ/s9vnfCGY2Vc2XH8dg8rB+0lwK2IBC7zIx4PuXWQ=";
+  xcodeHash = "sha256-OIYpa71CvCOL8Ln7s8wUqWj9yD9lEeRifkj5gPvD78Y=";
 
   patches = [
     # Some private headers depend on corecrypto, which we can’t use.
     # Use the headers from the ld64 port, which delegates to OpenSSL.
-    ./patches/0007-Add-OpenSSL-based-CoreCrypto-digest-functions.patch
+    ./patches/0001-Add-OpenSSL-based-CoreCrypto-digest-functions.patch
+    # Fix unknown type name 'pid_t' error
+    ./patches/0002-Add-missing-sys-types_h.patch
   ];
 
   postPatch = ''
     # Fix invalid pointer conversion error from trying to pass `NULL` to a `size_t`.
-    substituteInPlace ndp.tproj/ndp.c --replace-fail 'NULL, NULL);' 'NULL, 0);'
+    substituteInPlace ndp.tproj/ndp.c \
+      --replace-fail 'NULL, NULL);' 'NULL, 0);'
+
+    # Fix invalid pointer conversion error. These parameters seem to be in the wrong order …
+    substituteInPlace netstat.tproj/main.c \
+      --replace-fail 'tp->pr_name, tp->pr_protocol' 'tp->pr_protocol, tp->pr_name'
   '';
 
   env.NIX_CFLAGS_COMPILE = "-I${privateHeaders}/include";
diff --git a/pkgs/os-specific/darwin/by-name/ne/network_cmds/patches/0001-Add-OpenSSL-based-CoreCrypto-digest-functions.patch b/pkgs/os-specific/darwin/by-name/ne/network_cmds/patches/0001-Add-OpenSSL-based-CoreCrypto-digest-functions.patch
new file mode 100644
index 000000000000..baae5d4e72aa
--- /dev/null
+++ b/pkgs/os-specific/darwin/by-name/ne/network_cmds/patches/0001-Add-OpenSSL-based-CoreCrypto-digest-functions.patch
@@ -0,0 +1,311 @@
+From dc917b5729184398268cdfdc4ac180fb0306c1cc Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Fri, 10 Apr 2026 23:08:32 -0400
+Subject: [PATCH] Add-OpenSSL-based-CoreCrypto-digest-functions
+
+---
+ compat/CommonCrypto/CommonDigest.h    |  5 +++
+ compat/CommonCrypto/CommonDigestSPI.c | 21 +++++++++++
+ compat/CommonCrypto/CommonDigestSPI.h | 14 +++++++
+ compat/corecrypto/api_defines.h       | 10 +++++
+ compat/corecrypto/ccdigest.c          | 53 +++++++++++++++++++++++++++
+ compat/corecrypto/ccdigest.h          | 27 ++++++++++++++
+ compat/corecrypto/ccdigest_private.h  | 19 ++++++++++
+ compat/corecrypto/ccsha1.c            | 22 +++++++++++
+ compat/corecrypto/ccsha1.h            |  9 +++++
+ compat/corecrypto/ccsha2.c            | 22 +++++++++++
+ compat/corecrypto/ccsha2.h            | 10 +++++
+ 11 files changed, 212 insertions(+)
+ create mode 100644 compat/CommonCrypto/CommonDigest.h
+ create mode 100644 compat/CommonCrypto/CommonDigestSPI.c
+ create mode 100644 compat/CommonCrypto/CommonDigestSPI.h
+ create mode 100644 compat/corecrypto/api_defines.h
+ create mode 100644 compat/corecrypto/ccdigest.c
+ create mode 100644 compat/corecrypto/ccdigest.h
+ create mode 100644 compat/corecrypto/ccdigest_private.h
+ create mode 100644 compat/corecrypto/ccsha1.c
+ create mode 100644 compat/corecrypto/ccsha1.h
+ create mode 100644 compat/corecrypto/ccsha2.c
+ create mode 100644 compat/corecrypto/ccsha2.h
+
+diff --git a/compat/CommonCrypto/CommonDigest.h b/compat/CommonCrypto/CommonDigest.h
+new file mode 100644
+index 0000000..531bb05
+--- /dev/null
++++ b/compat/CommonCrypto/CommonDigest.h
+@@ -0,0 +1,5 @@
++// SPDX-License-Identifier: APSL-2.0
++// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
++
++#pragma once
++
+diff --git a/compat/CommonCrypto/CommonDigestSPI.c b/compat/CommonCrypto/CommonDigestSPI.c
+new file mode 100644
+index 0000000..41269fc
+--- /dev/null
++++ b/compat/CommonCrypto/CommonDigestSPI.c
+@@ -0,0 +1,21 @@
++// SPDX-License-Identifier: APSL-2.0
++// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
++
++#include "CommonDigestSPI.h"
++
++#include <stdlib.h>
++#include <string.h>
++
++#include <corecrypto/ccsha2.h>
++
++void CCDigest(int type, const uint8_t* bytes, size_t count, uint8_t* digest) {
++    if (type != kCCDigestSHA256) {
++        abort();
++    }
++    const struct ccdigest_info* di = ccsha256_di();
++
++    ccdigest_di_decl(_di, ctx);
++    ccdigest_init(di, ctx);
++    ccdigest_update(di, ctx, count, bytes);
++    ccdigest_final(di, ctx, digest);
++}
+diff --git a/compat/CommonCrypto/CommonDigestSPI.h b/compat/CommonCrypto/CommonDigestSPI.h
+new file mode 100644
+index 0000000..172742a
+--- /dev/null
++++ b/compat/CommonCrypto/CommonDigestSPI.h
+@@ -0,0 +1,14 @@
++// SPDX-License-Identifier: APSL-2.0
++// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
++
++#pragma once
++
++#include <stdint.h>
++
++#include <corecrypto/ccdigest.h>
++#include <cs_blobs.h>
++
++
++#define kCCDigestSHA256 10
++
++EXTERN_C void CCDigest(int type, const uint8_t* bytes, size_t count, uint8_t* digest);
+diff --git a/compat/corecrypto/api_defines.h b/compat/corecrypto/api_defines.h
+new file mode 100644
+index 0000000..13d1e7a
+--- /dev/null
++++ b/compat/corecrypto/api_defines.h
+@@ -0,0 +1,10 @@
++// SPDX-License-Identifier: APSL-2.0
++// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
++
++#pragma once
++
++#ifdef __cplusplus
++#define EXTERN_C extern "C"
++#else
++#define EXTERN_C
++#endif
+diff --git a/compat/corecrypto/ccdigest.c b/compat/corecrypto/ccdigest.c
+new file mode 100644
+index 0000000..e29dcb8
+--- /dev/null
++++ b/compat/corecrypto/ccdigest.c
+@@ -0,0 +1,53 @@
++// SPDX-License-Identifier: APSL-2.0
++// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
++
++#include "ccdigest.h"
++#include "ccdigest_private.h"
++
++#include <stdlib.h>
++
++#include <openssl/err.h>
++
++
++struct ccdigest_context* _ccdigest_context_new(void)
++{
++    struct ccdigest_context* ctx = malloc(sizeof(struct ccdigest_context));
++    ctx->context = EVP_MD_CTX_new();
++    return ctx;
++}
++
++struct ccdigest_info* _ccdigest_newprovider(const char* name)
++{
++    struct ccdigest_info* di = malloc(sizeof(struct ccdigest_info));
++    di->provider = EVP_MD_fetch(NULL, name, NULL);
++    return di;
++}
++
++void ccdigest_init(const struct ccdigest_info* di, struct ccdigest_context* ctx)
++{
++    if (!EVP_DigestInit_ex2(ctx->context, di->provider, NULL)) {
++        ERR_print_errors_fp(stderr);
++        abort();
++    }
++}
++
++void ccdigest_update(
++    const struct ccdigest_info* _di,
++    struct ccdigest_context* ctx,
++    size_t count,
++    const void* bytes
++)
++{
++    if (!EVP_DigestUpdate(ctx->context, bytes, count)) {
++        ERR_print_errors_fp(stderr);
++        abort();
++    }
++}
++
++void ccdigest_final(const struct ccdigest_info* _di, struct ccdigest_context* ctx, uint8_t* digest)
++{
++    if (!EVP_DigestFinal_ex(ctx->context, digest, NULL)) {
++        ERR_print_errors_fp(stderr);
++        abort();
++    }
++}
+diff --git a/compat/corecrypto/ccdigest.h b/compat/corecrypto/ccdigest.h
+new file mode 100644
+index 0000000..9af2394
+--- /dev/null
++++ b/compat/corecrypto/ccdigest.h
+@@ -0,0 +1,27 @@
++// SPDX-License-Identifier: APSL-2.0
++// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
++
++#pragma once
++
++#include <stddef.h>
++#include <stdint.h>
++
++#include "api_defines.h"
++
++
++struct ccdigest_info;
++struct ccdigest_context;
++
++EXTERN_C struct ccdigest_context* _ccdigest_context_new(void);
++
++#define ccdigest_di_decl(_di, ctxvar) \
++    struct ccdigest_context* (ctxvar) = _ccdigest_context_new()
++
++EXTERN_C void ccdigest_init(const struct ccdigest_info* di, struct ccdigest_context* ctx);
++EXTERN_C void ccdigest_update(
++    const struct ccdigest_info* _di,
++    struct ccdigest_context* ctx,
++    size_t count,
++    const void* bytes
++);
++EXTERN_C void ccdigest_final(const struct ccdigest_info* _di, struct ccdigest_context* ctx, uint8_t* digest);
+diff --git a/compat/corecrypto/ccdigest_private.h b/compat/corecrypto/ccdigest_private.h
+new file mode 100644
+index 0000000..0ea9759
+--- /dev/null
++++ b/compat/corecrypto/ccdigest_private.h
+@@ -0,0 +1,19 @@
++// SPDX-License-Identifier: APSL-2.0
++// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
++
++#pragma once
++
++#include "api_defines.h"
++
++#include <openssl/evp.h>
++
++
++struct ccdigest_info {
++    EVP_MD* provider;
++};
++
++struct ccdigest_context {
++    EVP_MD_CTX* context;
++};
++
++EXTERN_C struct ccdigest_info* _ccdigest_newprovider(const char* name);
+diff --git a/compat/corecrypto/ccsha1.c b/compat/corecrypto/ccsha1.c
+new file mode 100644
+index 0000000..e02b2b6
+--- /dev/null
++++ b/compat/corecrypto/ccsha1.c
+@@ -0,0 +1,22 @@
++// SPDX-License-Identifier: APSL-2.0
++// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
++
++#include "ccsha1.h"
++
++#include <assert.h>
++
++#include <cs_blobs.h>
++
++#include "ccdigest_private.h"
++
++
++static struct ccdigest_info* di = NULL;
++
++const struct ccdigest_info* ccsha1_di(void)
++{
++    if (!di) {
++        di = _ccdigest_newprovider("SHA-1");
++        assert(EVP_MD_get_size(di->provider) == CS_SHA1_LEN);
++    }
++    return di;
++}
+diff --git a/compat/corecrypto/ccsha1.h b/compat/corecrypto/ccsha1.h
+new file mode 100644
+index 0000000..8e3f85f
+--- /dev/null
++++ b/compat/corecrypto/ccsha1.h
+@@ -0,0 +1,9 @@
++// SPDX-License-Identifier: APSL-2.0
++// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
++
++#pragma once
++
++#include <corecrypto/ccdigest.h>
++
++
++EXTERN_C const struct ccdigest_info* ccsha1_di(void);
+diff --git a/compat/corecrypto/ccsha2.c b/compat/corecrypto/ccsha2.c
+new file mode 100644
+index 0000000..6504503
+--- /dev/null
++++ b/compat/corecrypto/ccsha2.c
+@@ -0,0 +1,22 @@
++// SPDX-License-Identifier: APSL-2.0
++// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
++
++#include "ccsha2.h"
++
++#include <assert.h>
++
++#include <cs_blobs.h>
++
++#include "ccdigest_private.h"
++
++
++static struct ccdigest_info* di = NULL;
++
++const struct ccdigest_info* ccsha256_di(void)
++{
++    if (!di) {
++        di = _ccdigest_newprovider("SHA-256");
++        assert(EVP_MD_get_size(di->provider) == CS_SHA256_LEN);
++    }
++    return di;
++}
+diff --git a/compat/corecrypto/ccsha2.h b/compat/corecrypto/ccsha2.h
+new file mode 100644
+index 0000000..7e889b7
+--- /dev/null
++++ b/compat/corecrypto/ccsha2.h
+@@ -0,0 +1,10 @@
++// SPDX-License-Identifier: APSL-2.0
++// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
++
++#pragma once
++
++#include <corecrypto/ccdigest.h>
++
++#define CCSHA256_OUTPUT_SIZE 32
++
++EXTERN_C const struct ccdigest_info* ccsha256_di(void);
+-- 
+2.51.2
+
diff --git a/pkgs/os-specific/darwin/by-name/ne/network_cmds/patches/0002-Add-missing-sys-types_h.patch b/pkgs/os-specific/darwin/by-name/ne/network_cmds/patches/0002-Add-missing-sys-types_h.patch
new file mode 100644
index 000000000000..dd72df4ddbea
--- /dev/null
+++ b/pkgs/os-specific/darwin/by-name/ne/network_cmds/patches/0002-Add-missing-sys-types_h.patch
@@ -0,0 +1,25 @@
+From 0135015e24a2f52e225be84f47c2c910b51774b7 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Fri, 10 Apr 2026 23:07:35 -0400
+Subject: [PATCH] Add-missing-sys-types_h
+
+---
+ network_cmds_lib/network_cmds_lib.h | 2 ++
+ 1 file changed, 2 insertions(+)
+
+diff --git a/network_cmds_lib/network_cmds_lib.h b/network_cmds_lib/network_cmds_lib.h
+index d04e8fd..aee4c64 100644
+--- a/network_cmds_lib/network_cmds_lib.h
++++ b/network_cmds_lib/network_cmds_lib.h
+@@ -29,6 +29,8 @@
+ #ifndef network_cmds_lib_h
+ #define network_cmds_lib_h
+ 
++#include <sys/types.h>
++
+ /*
+  * @function   clean_non_printable
+  * @discussion Modifies a string to replace the non-printable ASCII characters
+-- 
+2.51.2
+
diff --git a/pkgs/os-specific/darwin/by-name/ne/network_cmds/patches/0007-Add-OpenSSL-based-CoreCrypto-digest-functions.patch b/pkgs/os-specific/darwin/by-name/ne/network_cmds/patches/0007-Add-OpenSSL-based-CoreCrypto-digest-functions.patch
deleted file mode 100644
index 011d0f816ff0..000000000000
--- a/pkgs/os-specific/darwin/by-name/ne/network_cmds/patches/0007-Add-OpenSSL-based-CoreCrypto-digest-functions.patch
+++ /dev/null
@@ -1,311 +0,0 @@
-From 36767c7345161baf0ab125f95c8557f8e24f25db Mon Sep 17 00:00:00 2001
-From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Tue, 9 Apr 2024 19:28:17 -0400
-Subject: [PATCH 7/8] Add OpenSSL-based CoreCrypto digest functions
-
----
- compat/CommonCrypto/CommonDigest.h    |  6 +++
- compat/CommonCrypto/CommonDigestSPI.c | 21 +++++++++++
- compat/CommonCrypto/CommonDigestSPI.h | 14 +++++++
- compat/corecrypto/api_defines.h       | 10 +++++
- compat/corecrypto/ccdigest.c          | 53 +++++++++++++++++++++++++++
- compat/corecrypto/ccdigest.h          | 27 ++++++++++++++
- compat/corecrypto/ccdigest_private.h  | 19 ++++++++++
- compat/corecrypto/ccsha1.c            | 22 +++++++++++
- compat/corecrypto/ccsha1.h            |  9 +++++
- compat/corecrypto/ccsha2.c            | 22 +++++++++++
- compat/corecrypto/ccsha2.h            |  9 +++++
- 11 files changed, 212 insertions(+)
- create mode 100644 compat/CommonCrypto/CommonDigest.h
- create mode 100644 compat/CommonCrypto/CommonDigestSPI.c
- create mode 100644 compat/CommonCrypto/CommonDigestSPI.h
- create mode 100644 compat/corecrypto/api_defines.h
- create mode 100644 compat/corecrypto/ccdigest.c
- create mode 100644 compat/corecrypto/ccdigest.h
- create mode 100644 compat/corecrypto/ccdigest_private.h
- create mode 100644 compat/corecrypto/ccsha1.c
- create mode 100644 compat/corecrypto/ccsha1.h
- create mode 100644 compat/corecrypto/ccsha2.c
- create mode 100644 compat/corecrypto/ccsha2.h
-
-diff --git a/compat/CommonCrypto/CommonDigest.h b/compat/CommonCrypto/CommonDigest.h
-new file mode 100644
-index 0000000..a60eba7
---- /dev/null
-+++ b/compat/CommonCrypto/CommonDigest.h
-@@ -0,0 +1,5 @@
-+// SPDX-License-Identifier: APSL-2.0
-+// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
-+
-+#pragma once
-+
-diff --git a/compat/CommonCrypto/CommonDigestSPI.c b/compat/CommonCrypto/CommonDigestSPI.c
-new file mode 100644
-index 0000000..41269fc
---- /dev/null
-+++ b/compat/CommonCrypto/CommonDigestSPI.c
-@@ -0,0 +1,21 @@
-+// SPDX-License-Identifier: APSL-2.0
-+// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
-+
-+#include "CommonDigestSPI.h"
-+
-+#include <stdlib.h>
-+#include <string.h>
-+
-+#include <corecrypto/ccsha2.h>
-+
-+void CCDigest(int type, const uint8_t* bytes, size_t count, uint8_t* digest) {
-+    if (type != kCCDigestSHA256) {
-+        abort();
-+    }
-+    const struct ccdigest_info* di = ccsha256_di();
-+
-+    ccdigest_di_decl(_di, ctx);
-+    ccdigest_init(di, ctx);
-+    ccdigest_update(di, ctx, count, bytes);
-+    ccdigest_final(di, ctx, digest);
-+}
-diff --git a/compat/CommonCrypto/CommonDigestSPI.h b/compat/CommonCrypto/CommonDigestSPI.h
-new file mode 100644
-index 0000000..172742a
---- /dev/null
-+++ b/compat/CommonCrypto/CommonDigestSPI.h
-@@ -0,0 +1,14 @@
-+// SPDX-License-Identifier: APSL-2.0
-+// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
-+
-+#pragma once
-+
-+#include <stdint.h>
-+
-+#include <corecrypto/ccdigest.h>
-+#include <cs_blobs.h>
-+
-+
-+#define kCCDigestSHA256 10
-+
-+EXTERN_C void CCDigest(int type, const uint8_t* bytes, size_t count, uint8_t* digest);
-diff --git a/compat/corecrypto/api_defines.h b/compat/corecrypto/api_defines.h
-new file mode 100644
-index 0000000..13d1e7a
---- /dev/null
-+++ b/compat/corecrypto/api_defines.h
-@@ -0,0 +1,10 @@
-+// SPDX-License-Identifier: APSL-2.0
-+// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
-+
-+#pragma once
-+
-+#ifdef __cplusplus
-+#define EXTERN_C extern "C"
-+#else
-+#define EXTERN_C
-+#endif
-diff --git a/compat/corecrypto/ccdigest.c b/compat/corecrypto/ccdigest.c
-new file mode 100644
-index 0000000..e29dcb8
---- /dev/null
-+++ b/compat/corecrypto/ccdigest.c
-@@ -0,0 +1,53 @@
-+// SPDX-License-Identifier: APSL-2.0
-+// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
-+
-+#include "ccdigest.h"
-+#include "ccdigest_private.h"
-+
-+#include <stdlib.h>
-+
-+#include <openssl/err.h>
-+
-+
-+struct ccdigest_context* _ccdigest_context_new(void)
-+{
-+    struct ccdigest_context* ctx = malloc(sizeof(struct ccdigest_context));
-+    ctx->context = EVP_MD_CTX_new();
-+    return ctx;
-+}
-+
-+struct ccdigest_info* _ccdigest_newprovider(const char* name)
-+{
-+    struct ccdigest_info* di = malloc(sizeof(struct ccdigest_info));
-+    di->provider = EVP_MD_fetch(NULL, name, NULL);
-+    return di;
-+}
-+
-+void ccdigest_init(const struct ccdigest_info* di, struct ccdigest_context* ctx)
-+{
-+    if (!EVP_DigestInit_ex2(ctx->context, di->provider, NULL)) {
-+        ERR_print_errors_fp(stderr);
-+        abort();
-+    }
-+}
-+
-+void ccdigest_update(
-+    const struct ccdigest_info* _di,
-+    struct ccdigest_context* ctx,
-+    size_t count,
-+    const void* bytes
-+)
-+{
-+    if (!EVP_DigestUpdate(ctx->context, bytes, count)) {
-+        ERR_print_errors_fp(stderr);
-+        abort();
-+    }
-+}
-+
-+void ccdigest_final(const struct ccdigest_info* _di, struct ccdigest_context* ctx, uint8_t* digest)
-+{
-+    if (!EVP_DigestFinal_ex(ctx->context, digest, NULL)) {
-+        ERR_print_errors_fp(stderr);
-+        abort();
-+    }
-+}
-diff --git a/compat/corecrypto/ccdigest.h b/compat/corecrypto/ccdigest.h
-new file mode 100644
-index 0000000..9af2394
---- /dev/null
-+++ b/compat/corecrypto/ccdigest.h
-@@ -0,0 +1,27 @@
-+// SPDX-License-Identifier: APSL-2.0
-+// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
-+
-+#pragma once
-+
-+#include <stddef.h>
-+#include <stdint.h>
-+
-+#include "api_defines.h"
-+
-+
-+struct ccdigest_info;
-+struct ccdigest_context;
-+
-+EXTERN_C struct ccdigest_context* _ccdigest_context_new(void);
-+
-+#define ccdigest_di_decl(_di, ctxvar) \
-+    struct ccdigest_context* (ctxvar) = _ccdigest_context_new()
-+
-+EXTERN_C void ccdigest_init(const struct ccdigest_info* di, struct ccdigest_context* ctx);
-+EXTERN_C void ccdigest_update(
-+    const struct ccdigest_info* _di,
-+    struct ccdigest_context* ctx,
-+    size_t count,
-+    const void* bytes
-+);
-+EXTERN_C void ccdigest_final(const struct ccdigest_info* _di, struct ccdigest_context* ctx, uint8_t* digest);
-diff --git a/compat/corecrypto/ccdigest_private.h b/compat/corecrypto/ccdigest_private.h
-new file mode 100644
-index 0000000..0ea9759
---- /dev/null
-+++ b/compat/corecrypto/ccdigest_private.h
-@@ -0,0 +1,19 @@
-+// SPDX-License-Identifier: APSL-2.0
-+// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
-+
-+#pragma once
-+
-+#include "api_defines.h"
-+
-+#include <openssl/evp.h>
-+
-+
-+struct ccdigest_info {
-+    EVP_MD* provider;
-+};
-+
-+struct ccdigest_context {
-+    EVP_MD_CTX* context;
-+};
-+
-+EXTERN_C struct ccdigest_info* _ccdigest_newprovider(const char* name);
-diff --git a/compat/corecrypto/ccsha1.c b/compat/corecrypto/ccsha1.c
-new file mode 100644
-index 0000000..e02b2b6
---- /dev/null
-+++ b/compat/corecrypto/ccsha1.c
-@@ -0,0 +1,22 @@
-+// SPDX-License-Identifier: APSL-2.0
-+// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
-+
-+#include "ccsha1.h"
-+
-+#include <assert.h>
-+
-+#include <cs_blobs.h>
-+
-+#include "ccdigest_private.h"
-+
-+
-+static struct ccdigest_info* di = NULL;
-+
-+const struct ccdigest_info* ccsha1_di(void)
-+{
-+    if (!di) {
-+        di = _ccdigest_newprovider("SHA-1");
-+        assert(EVP_MD_get_size(di->provider) == CS_SHA1_LEN);
-+    }
-+    return di;
-+}
-diff --git a/compat/corecrypto/ccsha1.h b/compat/corecrypto/ccsha1.h
-new file mode 100644
-index 0000000..8e3f85f
---- /dev/null
-+++ b/compat/corecrypto/ccsha1.h
-@@ -0,0 +1,9 @@
-+// SPDX-License-Identifier: APSL-2.0
-+// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
-+
-+#pragma once
-+
-+#include <corecrypto/ccdigest.h>
-+
-+
-+EXTERN_C const struct ccdigest_info* ccsha1_di(void);
-diff --git a/compat/corecrypto/ccsha2.c b/compat/corecrypto/ccsha2.c
-new file mode 100644
-index 0000000..6504503
---- /dev/null
-+++ b/compat/corecrypto/ccsha2.c
-@@ -0,0 +1,22 @@
-+// SPDX-License-Identifier: APSL-2.0
-+// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
-+
-+#include "ccsha2.h"
-+
-+#include <assert.h>
-+
-+#include <cs_blobs.h>
-+
-+#include "ccdigest_private.h"
-+
-+
-+static struct ccdigest_info* di = NULL;
-+
-+const struct ccdigest_info* ccsha256_di(void)
-+{
-+    if (!di) {
-+        di = _ccdigest_newprovider("SHA-256");
-+        assert(EVP_MD_get_size(di->provider) == CS_SHA256_LEN);
-+    }
-+    return di;
-+}
-diff --git a/compat/corecrypto/ccsha2.h b/compat/corecrypto/ccsha2.h
-new file mode 100644
-index 0000000..9f30e03
---- /dev/null
-+++ b/compat/corecrypto/ccsha2.h
-@@ -0,0 +1,10 @@
-+// SPDX-License-Identifier: APSL-2.0
-+// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
-+
-+#pragma once
-+
-+#include <corecrypto/ccdigest.h>
-+
-+#define CCSHA256_OUTPUT_SIZE 32
-+
-+EXTERN_C const struct ccdigest_info* ccsha256_di(void);
--- 
-2.44.1
-
diff --git a/pkgs/os-specific/darwin/sourceRelease/versions.json b/pkgs/os-specific/darwin/sourceRelease/versions.json
index 49cca7794899..aabc1867e6fc 100644
--- a/pkgs/os-specific/darwin/sourceRelease/versions.json
+++ b/pkgs/os-specific/darwin/sourceRelease/versions.json
@@ -236,8 +236,8 @@
     "version": "45"
   },
   "network_cmds": {
-    "hash": "sha256-sfZX6aA8mspfRKARIYFXX+bmlLHDoi485HQOvbRNP1Y=",
-    "version": "705.100.5"
+    "hash": "sha256-WlO668xfWOJk9QkTDJBqBVfXK52yg2Ofdjcdk6pQvIo=",
+    "version": "730.80.3"
   },
   "objc4": {
     "hash": "sha256-imgOe9mr5HnvTAupIEj1UwS7tbmk3coqNf5BQgI32lE=",
