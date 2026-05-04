From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] darwin.dyld: 1335 -> 1340
Date: Mon, 04 May 2026 09:23:06 +0000
Message-ID: <516396.patch.79d1a1dbd587@nixpkgs.nixlore.dev>
In-Reply-To: <516396@nixpkgs.nixlore.dev>
References: <516396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516396/commits/79d1a1dbd58731701ed8518ebf176939cd75e278
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/apple-oss-distributions/dyld/compare/dyld-1335...dyld-1340
---
 .../darwin/by-name/dy/dyld/meson.build.in     |   8 +-
 .../darwin/by-name/dy/dyld/package.nix        |  17 +-
 .../patches/0001-Disable-kdebug-trace.patch   |  18 +-
 .../dyld/patches/0002-Add-weaklinking_h.patch |  47 +++
 .../dyld/patches/0003-Add-weaklinking_h.patch |  34 --
 .../0003-Fix-llvm-op-info-callback-args.patch |  25 ++
 ...SL-based-CoreCrypto-digest-functions.patch | 332 ++++++++++++++++
 .../0004-Fix-llvm-op-info-callback-args.patch |  13 -
 ...SL-based-CoreCrypto-digest-functions.patch | 370 ------------------
 .../0005-Add-dsc_extractor_bin_cpp.patch      |  52 +++
 .../0006-Add-dsc_extractor_bin_cpp.patch      |  39 --
 .../0006-Fix-missing-writeChainEntry.patch    |  25 ++
 .../0007-Fix-missing-writeChainEntry.patch    |  13 -
 .../darwin/sourceRelease/versions.json        |   4 +-
 14 files changed, 512 insertions(+), 485 deletions(-)
 create mode 100644 pkgs/os-specific/darwin/by-name/dy/dyld/patches/0002-Add-weaklinking_h.patch
 delete mode 100644 pkgs/os-specific/darwin/by-name/dy/dyld/patches/0003-Add-weaklinking_h.patch
 create mode 100644 pkgs/os-specific/darwin/by-name/dy/dyld/patches/0003-Fix-llvm-op-info-callback-args.patch
 create mode 100644 pkgs/os-specific/darwin/by-name/dy/dyld/patches/0004-Add-OpenSSL-based-CoreCrypto-digest-functions.patch
 delete mode 100644 pkgs/os-specific/darwin/by-name/dy/dyld/patches/0004-Fix-llvm-op-info-callback-args.patch
 delete mode 100644 pkgs/os-specific/darwin/by-name/dy/dyld/patches/0005-Add-OpenSSL-based-CoreCrypto-digest-functions.patch
 create mode 100644 pkgs/os-specific/darwin/by-name/dy/dyld/patches/0005-Add-dsc_extractor_bin_cpp.patch
 delete mode 100644 pkgs/os-specific/darwin/by-name/dy/dyld/patches/0006-Add-dsc_extractor_bin_cpp.patch
 create mode 100644 pkgs/os-specific/darwin/by-name/dy/dyld/patches/0006-Fix-missing-writeChainEntry.patch
 delete mode 100644 pkgs/os-specific/darwin/by-name/dy/dyld/patches/0007-Fix-missing-writeChainEntry.patch

diff --git a/pkgs/os-specific/darwin/by-name/dy/dyld/meson.build.in b/pkgs/os-specific/darwin/by-name/dy/dyld/meson.build.in
index b3c095cc5499..5bbef54de647 100644
--- a/pkgs/os-specific/darwin/by-name/dy/dyld/meson.build.in
+++ b/pkgs/os-specific/darwin/by-name/dy/dyld/meson.build.in
@@ -71,7 +71,6 @@ lsl = static_library(
     ],
     include_directories : [
         common_inc,
-        'cache-builder',
         'cache_builder',
         'libdyld',
         'lsl',
@@ -174,7 +173,6 @@ libminidyld = static_library(
     dependencies : [ corecrypto_dep, lsl_dep ],
     include_directories : [
         common_inc,
-        'cache-builder',
         'cache_builder',
         'libdyld',
         'libdyld_introspection',
@@ -197,8 +195,8 @@ libdsc_extractor = shared_library(
     ],
     include_directories : [
         common_inc,
-        'cache-builder',
         'cache_builder',
+        'other-tools',
     ],
     install : true,
     link_args : [ '-Wl,-exported_symbol,_dyld_shared_cache_extract_dylibs_progress' ],
@@ -239,14 +237,13 @@ executable(
     ],
     include_directories : [
         common_inc,
-        'cache-builder',
         'cache_builder',
+        'other-tools',
     ],
     install : true,
     link_args : [ '-Wl,-weak-lLTO' ],
     link_with : [ libminidyld ],
     sources : [
-        'cache-builder/FileUtils.cpp',
         'common/Diagnostics.cpp',
         'common/DyldSharedCache.cpp',
         'common/MachOAnalyzer.cpp',
@@ -255,6 +252,7 @@ executable(
         'common/SwiftVisitor.cpp',
         'common/TargetPolicy.cpp',
         'other-tools/dyld_info.cpp',
+        'other-tools/FileUtils.cpp',
         'other-tools/MiscFileUtils.cpp',
         'other-tools/SymbolicatedImage.cpp',
     ],
diff --git a/pkgs/os-specific/darwin/by-name/dy/dyld/package.nix b/pkgs/os-specific/darwin/by-name/dy/dyld/package.nix
index dc20987a78fc..a92bdb13e3ad 100644
--- a/pkgs/os-specific/darwin/by-name/dy/dyld/package.nix
+++ b/pkgs/os-specific/darwin/by-name/dy/dyld/package.nix
@@ -52,6 +52,7 @@ let
         '${xnu}/bsd/sys/fsgetpath.h'
 
       install -D -m644 -t "$out/include" \
+        '${Libc}/include/_bounds.h' \
         '${libplatform}/private/_simple.h' \
         '${Libc}/darwin/libc_private.h' \
         '${Libc}/darwin/subsystem.h' \
@@ -78,6 +79,10 @@ let
       substituteInPlace "$out/include/os/lock_private.h" \
         --replace-fail ', bridgeos(4.0)' ""
 
+      install -D -m644 -t "$out/include/sys" \
+        '${xnu}/bsd/sys/kern_memorystatus.h' \
+        '${xnu}/bsd/sys/reason.h'
+
       # This file is part of ld-prime, which is unhelpfully not included in the dyld source release.
       # Fortunately, nothing in it is actually needed to build `dyld_info` and `dsc_extractor`.
       touch "$out/include/File.h"
@@ -95,24 +100,24 @@ mkAppleDerivation {
 
   propagatedBuildOutputs = [ ];
 
-  xcodeHash = "sha256-4yOJouk9AjEt7W3+0cQRMUDDqBhU+J9c16ZQSzUF5go=";
+  xcodeHash = "sha256-F/V1XzBP1qEDpUDTz+jyp5dbcfqdQp8s9NW2OBoU5x0=";
 
   patches = [
     # Disable use of private kdebug API
     ./patches/0001-Disable-kdebug-trace.patch
     # dyld_info tries to weakly link against libLTO using this macro.
-    ./patches/0003-Add-weaklinking_h.patch
+    ./patches/0002-Add-weaklinking_h.patch
     # The LLVMOpInfoCallback args comment out one of the args. Fix that for compatibility with nixpkgs LLVM.
-    ./patches/0004-Fix-llvm-op-info-callback-args.patch
+    ./patches/0003-Fix-llvm-op-info-callback-args.patch
     # Some private headers depend on corecrypto, which we can’t use.
     # Use the headers from the ld64 port, which delegates to OpenSSL.
-    ./patches/0005-Add-OpenSSL-based-CoreCrypto-digest-functions.patch
+    ./patches/0004-Add-OpenSSL-based-CoreCrypto-digest-functions.patch
     # `dsc_extractor` builds a dylib, but it includes a program that can perform cache extraction.
     # This extracts just the driver into a file to make building the actual program easier.
-    ./patches/0006-Add-dsc_extractor_bin_cpp.patch
+    ./patches/0005-Add-dsc_extractor_bin_cpp.patch
     # Fix missing symbol for `mach_o::ChainedFixups::PointerFormat::writeChainEntry`,
     # which isn’t actually needed by `dyld_info` or `dsc_extractor`.
-    ./patches/0007-Fix-missing-writeChainEntry.patch
+    ./patches/0006-Fix-missing-writeChainEntry.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0001-Disable-kdebug-trace.patch b/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0001-Disable-kdebug-trace.patch
index ea142ef7f619..8894d221c328 100644
--- a/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0001-Disable-kdebug-trace.patch
+++ b/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0001-Disable-kdebug-trace.patch
@@ -1,5 +1,14 @@
+From b37141e26eb2f3c5c383d7c29e8a7a7362f822ae Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Fri, 10 Apr 2026 19:45:22 -0400
+Subject: [PATCH] Disable-kdebug-trace
+
+---
+ dyld/Tracing.h | 79 ++++++++++++--------------------------------------
+ 1 file changed, 19 insertions(+), 60 deletions(-)
+
 diff --git a/dyld/Tracing.h b/dyld/Tracing.h
-index 1e6e3027d9..bac62cf72d 100644
+index 9536f0b..aa8d373 100644
 --- a/dyld/Tracing.h
 +++ b/dyld/Tracing.h
 @@ -31,29 +31,25 @@
@@ -51,7 +60,7 @@ index 1e6e3027d9..bac62cf72d 100644
  
  #include "Defines.h"
  
-@@ -111,24 +107,10 @@
+@@ -118,24 +114,10 @@ struct VIS_HIDDEN kt_arg {
      uint64_t value() const { return _value; }
  private:
      void prepare(uint32_t code) {
@@ -76,7 +85,7 @@ index 1e6e3027d9..bac62cf72d 100644
      uint64_t _value;
      const char* _str;
  };
-@@ -168,29 +150,6 @@
+@@ -175,29 +157,6 @@ private:
      uint64_t current_trace_id = 0;
  };
  
@@ -106,3 +115,6 @@ index 1e6e3027d9..bac62cf72d 100644
  VIS_HIDDEN
  void syntheticBacktrace(const char *reason, bool enableExternally=false);
  
+-- 
+2.51.2
+
diff --git a/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0002-Add-weaklinking_h.patch b/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0002-Add-weaklinking_h.patch
new file mode 100644
index 000000000000..6eac5953e62b
--- /dev/null
+++ b/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0002-Add-weaklinking_h.patch
@@ -0,0 +1,47 @@
+From aa4ca805f1f13619056c4caf14eb863e0a37a51f Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Fri, 10 Apr 2026 19:45:22 -0400
+Subject: [PATCH] Add-weaklinking_h
+
+---
+ include/SoftLinking/WeakLinking.h | 28 ++++++++++++++++++++++++++++
+ 1 file changed, 28 insertions(+)
+ create mode 100644 include/SoftLinking/WeakLinking.h
+
+diff --git a/include/SoftLinking/WeakLinking.h b/include/SoftLinking/WeakLinking.h
+new file mode 100644
+index 0000000..99ef8c8
+--- /dev/null
++++ b/include/SoftLinking/WeakLinking.h
+@@ -0,0 +1,28 @@
++/*
++ * Copyright (C) 2017 Apple Inc. All rights reserved.
++ *
++ * Redistribution and use in source and binary forms, with or without
++ * modification, are permitted provided that the following conditions
++ * are met:
++ * 1. Redistributions of source code must retain the above copyright
++ *    notice, this list of conditions and the following disclaimer.
++ * 2. Redistributions in binary form must reproduce the above copyright
++ *    notice, this list of conditions and the following disclaimer in the
++ *    documentation and/or other materials provided with the distribution.
++ *
++ * THIS SOFTWARE IS PROVIDED BY APPLE INC. AND ITS CONTRIBUTORS ``AS IS''
++ * AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO,
++ * THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR
++ * PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL APPLE INC. OR ITS CONTRIBUTORS
++ * BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
++ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
++ * SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
++ * INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
++ * CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
++ * ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF
++ * THE POSSIBILITY OF SUCH DAMAGE.
++ */
++
++#pragma once
++
++#define WEAK_LINK_FORCE_IMPORT(sym) extern __attribute__((weak_import)) __typeof__(sym) sym
+-- 
+2.51.2
+
diff --git a/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0003-Add-weaklinking_h.patch b/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0003-Add-weaklinking_h.patch
deleted file mode 100644
index c2f2f1431180..000000000000
--- a/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0003-Add-weaklinking_h.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-diff --git a/include/SoftLinking/WeakLinking.h b/include/SoftLinking/WeakLinking.h
-new file mode 100644
-index 0000000000..82755e2a43
---- /dev/null
-+++ b/include/SoftLinking/WeakLinking.h
-@@ -1,0 +1,28 @@
-+/*
-+ * Copyright (C) 2017 Apple Inc. All rights reserved.
-+ *
-+ * Redistribution and use in source and binary forms, with or without
-+ * modification, are permitted provided that the following conditions
-+ * are met:
-+ * 1. Redistributions of source code must retain the above copyright
-+ *    notice, this list of conditions and the following disclaimer.
-+ * 2. Redistributions in binary form must reproduce the above copyright
-+ *    notice, this list of conditions and the following disclaimer in the
-+ *    documentation and/or other materials provided with the distribution.
-+ *
-+ * THIS SOFTWARE IS PROVIDED BY APPLE INC. AND ITS CONTRIBUTORS ``AS IS''
-+ * AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO,
-+ * THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR
-+ * PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL APPLE INC. OR ITS CONTRIBUTORS
-+ * BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
-+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
-+ * SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
-+ * INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
-+ * CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
-+ * ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF
-+ * THE POSSIBILITY OF SUCH DAMAGE.
-+ */
-+
-+#pragma once
-+
-+#define WEAK_LINK_FORCE_IMPORT(sym) extern __attribute__((weak_import)) __typeof__(sym) sym
diff --git a/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0003-Fix-llvm-op-info-callback-args.patch b/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0003-Fix-llvm-op-info-callback-args.patch
new file mode 100644
index 000000000000..fa61eabf8df2
--- /dev/null
+++ b/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0003-Fix-llvm-op-info-callback-args.patch
@@ -0,0 +1,25 @@
+From 9a7a6f039550539033e0f32929f4fb76f11f5afe Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Fri, 10 Apr 2026 19:45:22 -0400
+Subject: [PATCH] Fix-llvm-op-info-callback-args
+
+---
+ other-tools/SymbolicatedImage.cpp | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/other-tools/SymbolicatedImage.cpp b/other-tools/SymbolicatedImage.cpp
+index 47f1bdb..efacc94 100644
+--- a/other-tools/SymbolicatedImage.cpp
++++ b/other-tools/SymbolicatedImage.cpp
+@@ -968,7 +968,7 @@ static const char* printDumpSymbolCallback(void* di, uint64_t referenceValue, ui
+     return ((SymbolicatedImage*)di)->lookupSymbol(referencePC, referenceValue, *referenceType, *referenceName);
+ }
+ 
+-static int printDumpOpInfoCallback(void* di, uint64_t pc, uint64_t offset, uint64_t opSize, /* uint64_t instSize, */
++static int printDumpOpInfoCallback(void* di, uint64_t pc, uint64_t offset, uint64_t opSize, uint64_t instSize,
+                                    int tagType, void* tagBuf)
+ {
+     return ((SymbolicatedImage*)di)->opInfo(pc, offset, opSize, tagType, tagBuf);
+-- 
+2.51.2
+
diff --git a/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0004-Add-OpenSSL-based-CoreCrypto-digest-functions.patch b/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0004-Add-OpenSSL-based-CoreCrypto-digest-functions.patch
new file mode 100644
index 000000000000..54a706a34257
--- /dev/null
+++ b/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0004-Add-OpenSSL-based-CoreCrypto-digest-functions.patch
@@ -0,0 +1,332 @@
+From ee93858987e98c984e293cc2455adc698aeb600f Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Fri, 10 Apr 2026 19:45:22 -0400
+Subject: [PATCH] Add-OpenSSL-based-CoreCrypto-digest-functions
+
+---
+ compat/CommonCrypto/CommonDigest.h    |  5 +++
+ compat/CommonCrypto/CommonDigestSPI.c | 21 ++++++++++
+ compat/CommonCrypto/CommonDigestSPI.h | 16 ++++++++
+ compat/corecrypto/api_defines.h       | 10 +++++
+ compat/corecrypto/ccdigest.c          | 59 +++++++++++++++++++++++++++
+ compat/corecrypto/ccdigest.h          | 28 +++++++++++++
+ compat/corecrypto/ccdigest_private.h  | 19 +++++++++
+ compat/corecrypto/ccsha1.c            | 22 ++++++++++
+ compat/corecrypto/ccsha1.h            |  9 ++++
+ compat/corecrypto/ccsha2.c            | 31 ++++++++++++++
+ compat/corecrypto/ccsha2.h            | 13 ++++++
+ 11 files changed, 233 insertions(+)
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
+index 0000000..d6cca93
+--- /dev/null
++++ b/compat/CommonCrypto/CommonDigestSPI.h
+@@ -0,0 +1,16 @@
++// SPDX-License-Identifier: APSL-2.0
++// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
++
++#pragma once
++
++#include <stdint.h>
++
++#include <corecrypto/ccdigest.h>
++#include <CodeSigningTypes.h>
++
++
++#define kCCDigestNone    0
++#define kCCDigestSHA1    8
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
+index 0000000..81fb8a5
+--- /dev/null
++++ b/compat/corecrypto/ccdigest.c
+@@ -0,0 +1,59 @@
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
++void ccdigest_di_clear(const struct ccdigest_info* di, struct ccdigest_context* ctx)
++{
++    EVP_MD_CTX_free(ctx->context);
++    ctx->context = EVP_MD_CTX_new();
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
+index 0000000..b204cd0
+--- /dev/null
++++ b/compat/corecrypto/ccdigest.h
+@@ -0,0 +1,28 @@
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
++EXTERN_C void ccdigest_di_clear(const struct ccdigest_info* _di, struct ccdigest_context* ctx);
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
+index 0000000..ed4de54
+--- /dev/null
++++ b/compat/corecrypto/ccsha2.c
+@@ -0,0 +1,31 @@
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
++
++const struct ccdigest_info* ccsha384_di(void)
++{
++    if (!di) {
++	di = _ccdigest_newprovider("SHA-384");
++	assert(EVP_MD_get_size(di->provider) == CS_SHA384_LEN);
++    }
++    return di;
++}
+diff --git a/compat/corecrypto/ccsha2.h b/compat/corecrypto/ccsha2.h
+new file mode 100644
+index 0000000..7c0c8de
+--- /dev/null
++++ b/compat/corecrypto/ccsha2.h
+@@ -0,0 +1,13 @@
++// SPDX-License-Identifier: APSL-2.0
++// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
++
++#pragma once
++
++#include <corecrypto/ccdigest.h>
++
++#define CCSHA256_OUTPUT_SIZE 32
++#define CCSHA384_OUTPUT_SIZE 48
++#define CS_SHA384_LEN CCSHA384_OUTPUT_SIZE
++
++EXTERN_C const struct ccdigest_info* ccsha256_di(void);
++EXTERN_C const struct ccdigest_info* ccsha384_di(void);
+-- 
+2.51.2
+
diff --git a/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0004-Fix-llvm-op-info-callback-args.patch b/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0004-Fix-llvm-op-info-callback-args.patch
deleted file mode 100644
index ea18669b09f1..000000000000
--- a/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0004-Fix-llvm-op-info-callback-args.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/other-tools/dyld_info.cpp b/other-tools/dyld_info.cpp
-index 2de4978ba5..2ce27257d9 100644
---- a/other-tools/SymbolicatedImage.cpp
-+++ b/other-tools/SymbolicatedImage.cpp
-@@ -991,7 +991,7 @@
-     return ((SymbolicatedImage*)di)->lookupSymbol(referencePC, referenceValue, *referenceType, *referenceName);
- }
- 
--static int printDumpOpInfoCallback(void* di, uint64_t pc, uint64_t offset, uint64_t opSize, /* uint64_t instSize, */
-+static int printDumpOpInfoCallback(void* di, uint64_t pc, uint64_t offset, uint64_t opSize, uint64_t instSize,
-                                    int tagType, void* tagBuf)
- {
-     return ((SymbolicatedImage*)di)->opInfo(pc, offset, opSize, tagType, tagBuf);
diff --git a/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0005-Add-OpenSSL-based-CoreCrypto-digest-functions.patch b/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0005-Add-OpenSSL-based-CoreCrypto-digest-functions.patch
deleted file mode 100644
index ad22de58b425..000000000000
--- a/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0005-Add-OpenSSL-based-CoreCrypto-digest-functions.patch
+++ /dev/null
@@ -1,370 +0,0 @@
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
-@@ -0,0 +1,16 @@
-+// SPDX-License-Identifier: APSL-2.0
-+// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
-+
-+#pragma once
-+
-+#include <stdint.h>
-+
-+#include <corecrypto/ccdigest.h>
-+#include <CodeSigningTypes.h>
-+
-+
-+#define kCCDigestNone    0
-+#define kCCDigestSHA1    8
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
--diff --git a/compat/corecrypto/ccdigest.c b/compat/corecrypto/ccdigest.c
-index e29dcb8..3949861 100644
---- a/compat/corecrypto/ccdigest.c
-+++ b/compat/corecrypto/ccdigest.c
-@@ -23,6 +23,12 @@ struct ccdigest_info* _ccdigest_newprovider(const char* name)
-     return di;
- }
- 
-+void ccdigest_di_clear(const struct ccdigest_info* di, struct ccdigest_context* ctx)
-+{
-+    EVP_MD_CTX_free(ctx->context);
-+    ctx->context = EVP_MD_CTX_new();
-+}
-+
- void ccdigest_init(const struct ccdigest_info* di, struct ccdigest_context* ctx)
- {
-     if (!EVP_DigestInit_ex2(ctx->context, di->provider, NULL)) {
-diff --git a/compat/corecrypto/ccdigest.h b/compat/corecrypto/ccdigest.h
-index 9af2394..d693fb7 100644
---- a/compat/corecrypto/ccdigest.h
-+++ b/compat/corecrypto/ccdigest.h
-@@ -17,6 +17,7 @@ EXTERN_C struct ccdigest_context* _ccdigest_context_new(void);
- #define ccdigest_di_decl(_di, ctxvar) \
-     struct ccdigest_context* (ctxvar) = _ccdigest_context_new()
- 
-+EXTERN_C void ccdigest_di_clear(const struct ccdigest_info* _di, struct ccdigest_context* ctx);
- EXTERN_C void ccdigest_init(const struct ccdigest_info* di, struct ccdigest_context* ctx);
- EXTERN_C void ccdigest_update(
-     const struct ccdigest_info* _di,
-diff --git a/compat/corecrypto/ccsha2.c b/compat/corecrypto/ccsha2.c
-index 6504503..ed4de54 100644
---- a/compat/corecrypto/ccsha2.c
-+++ b/compat/corecrypto/ccsha2.c
-@@ -20,3 +20,12 @@ const struct ccdigest_info* ccsha256_di(void)
-     }
-     return di;
- }
-+
-+const struct ccdigest_info* ccsha384_di(void)
-+{
-+    if (!di) {
-+	di = _ccdigest_newprovider("SHA-384");
-+	assert(EVP_MD_get_size(di->provider) == CS_SHA384_LEN);
-+    }
-+    return di;
-+}
-diff --git a/compat/corecrypto/ccsha2.h b/compat/corecrypto/ccsha2.h
-index 9f30e03..bee18e8 100644
---- a/compat/corecrypto/ccsha2.h
-+++ b/compat/corecrypto/ccsha2.h
-@@ -5,6 +5,9 @@
- 
- #include <corecrypto/ccdigest.h>
- 
- #define CCSHA256_OUTPUT_SIZE 32
-+#define CCSHA384_OUTPUT_SIZE 48
-+#define CS_SHA384_LEN CCSHA384_OUTPUT_SIZE
- 
- EXTERN_C const struct ccdigest_info* ccsha256_di(void);
-+EXTERN_C const struct ccdigest_info* ccsha384_di(void);
diff --git a/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0005-Add-dsc_extractor_bin_cpp.patch b/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0005-Add-dsc_extractor_bin_cpp.patch
new file mode 100644
index 000000000000..7787b126b727
--- /dev/null
+++ b/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0005-Add-dsc_extractor_bin_cpp.patch
@@ -0,0 +1,52 @@
+From 720926afdec1b026d22b7525ea5a40b35a2c6475 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Fri, 10 Apr 2026 19:45:23 -0400
+Subject: [PATCH] Add-dsc_extractor_bin_cpp
+
+---
+ other-tools/dsc_extractor_bin.cpp | 33 +++++++++++++++++++++++++++++++
+ 1 file changed, 33 insertions(+)
+ create mode 100644 other-tools/dsc_extractor_bin.cpp
+
+diff --git a/other-tools/dsc_extractor_bin.cpp b/other-tools/dsc_extractor_bin.cpp
+new file mode 100644
+index 0000000..5a8f3f8
+--- /dev/null
++++ b/other-tools/dsc_extractor_bin.cpp
+@@ -0,0 +1,33 @@
++// SPDX-License-Identifier: APSL-2.0
++
++#include <stdio.h>
++#include <stddef.h>
++#include <dlfcn.h>
++
++
++typedef int (*extractor_proc)(const char* shared_cache_file_path, const char* extraction_root_path,
++                              void (^progress)(unsigned current, unsigned total));
++
++int main(int argc, const char* argv[])
++{
++    if ( argc != 3 ) {
++        fprintf(stderr, "usage: dsc_extractor <path-to-cache-file> <path-to-device-dir>\n");
++        return 1;
++    }
++
++    void* handle = dlopen("@lib@/lib/dsc_extractor.bundle", RTLD_LAZY);
++    if ( handle == NULL ) {
++        fprintf(stderr, "dsc_extractor.bundle could not be loaded\n");
++        return 1;
++    }
++
++    extractor_proc proc = (extractor_proc)dlsym(handle, "dyld_shared_cache_extract_dylibs_progress");
++    if ( proc == NULL ) {
++        fprintf(stderr, "dsc_extractor.bundle did not have dyld_shared_cache_extract_dylibs_progress symbol\n");
++        return 1;
++    }
++
++    int result = (*proc)(argv[1], argv[2], ^(unsigned c, unsigned total) { printf("%d/%d\n", c, total); } );
++    fprintf(stderr, "dyld_shared_cache_extract_dylibs_progress() => %d\n", result);
++    return 0;
++}
+-- 
+2.51.2
+
diff --git a/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0006-Add-dsc_extractor_bin_cpp.patch b/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0006-Add-dsc_extractor_bin_cpp.patch
deleted file mode 100644
index 2d234e65a37a..000000000000
--- a/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0006-Add-dsc_extractor_bin_cpp.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-diff --git a/other-tools/dsc_extractor_bin.cpp b/other-tools/dsc_extractor_bin.cpp
-new file mode 100644
-index 0000000000..2f26fbe4db
---- /dev/null
-+++ b/other-tools/dsc_extractor_bin.cpp
-@@ -0,0 +1,33 @@
-+// SPDX-License-Identifier: APSL-2.0
-+
-+#include <stdio.h>
-+#include <stddef.h>
-+#include <dlfcn.h>
-+
-+
-+typedef int (*extractor_proc)(const char* shared_cache_file_path, const char* extraction_root_path,
-+                              void (^progress)(unsigned current, unsigned total));
-+
-+int main(int argc, const char* argv[])
-+{
-+    if ( argc != 3 ) {
-+        fprintf(stderr, "usage: dsc_extractor <path-to-cache-file> <path-to-device-dir>\n");
-+        return 1;
-+    }
-+
-+    void* handle = dlopen("@lib@/lib/dsc_extractor.bundle", RTLD_LAZY);
-+    if ( handle == NULL ) {
-+        fprintf(stderr, "dsc_extractor.bundle could not be loaded\n");
-+        return 1;
-+    }
-+
-+    extractor_proc proc = (extractor_proc)dlsym(handle, "dyld_shared_cache_extract_dylibs_progress");
-+    if ( proc == NULL ) {
-+        fprintf(stderr, "dsc_extractor.bundle did not have dyld_shared_cache_extract_dylibs_progress symbol\n");
-+        return 1;
-+    }
-+
-+    int result = (*proc)(argv[1], argv[2], ^(unsigned c, unsigned total) { printf("%d/%d\n", c, total); } );
-+    fprintf(stderr, "dyld_shared_cache_extract_dylibs_progress() => %d\n", result);
-+    return 0;
-+}
diff --git a/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0006-Fix-missing-writeChainEntry.patch b/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0006-Fix-missing-writeChainEntry.patch
new file mode 100644
index 000000000000..8b8caaad7c5e
--- /dev/null
+++ b/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0006-Fix-missing-writeChainEntry.patch
@@ -0,0 +1,25 @@
+From e56398bce025241fc8512ea594665a94dc81d539 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Fri, 10 Apr 2026 19:55:35 -0400
+Subject: [PATCH] Fix-missing-writeChainEntry
+
+---
+ mach_o/ChainedFixups.h | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/mach_o/ChainedFixups.h b/mach_o/ChainedFixups.h
+index 2400420..1316d90 100644
+--- a/mach_o/ChainedFixups.h
++++ b/mach_o/ChainedFixups.h
+@@ -78,7 +78,7 @@ public:
+                                                              std::span<const uint64_t> segOffsetTable, uint32_t pageIndex, uint32_t pageSize,
+                                                              void (^callback)(const Fixup& f, bool& stop)) const;
+         virtual Fixup            parseChainEntry(const void* loc, const MappedSegment* seg, uint64_t preferedLoadAddress=0, std::span<const uint64_t> segOffsetTable={}) const = 0;
+-        virtual Error            writeChainEntry(const Fixup& fixup, const void* nextLoc, uint64_t preferedLoadAddress, std::span<const MappedSegment*>) const;
++        virtual Error            writeChainEntry(const Fixup& fixup, const void* nextLoc, uint64_t preferedLoadAddress, std::span<const MappedSegment*>) const = 0;
+ 
+     protected:
+         constexpr                PointerFormat() { }
+-- 
+2.51.2
+
diff --git a/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0007-Fix-missing-writeChainEntry.patch b/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0007-Fix-missing-writeChainEntry.patch
deleted file mode 100644
index 5590f8f5861a..000000000000
--- a/pkgs/os-specific/darwin/by-name/dy/dyld/patches/0007-Fix-missing-writeChainEntry.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/mach_o/ChainedFixups.h b/mach_o/ChainedFixups.h
-index 10ff8847e0..336f80dd81 100644
---- a/mach_o/ChainedFixups.h
-+++ b/mach_o/ChainedFixups.h
-@@ -78,7 +78,7 @@
-                                                              std::span<const uint64_t> segOffsetTable, uint32_t pageIndex, uint32_t pageSize,
-                                                              void (^callback)(const Fixup& f, bool& stop)) const;
-         virtual Fixup            parseChainEntry(const void* loc, const MappedSegment* seg, uint64_t preferedLoadAddress=0, std::span<const uint64_t> segOffsetTable={}) const = 0;
--        virtual void             writeChainEntry(const Fixup& fixup, const void* nextLoc, uint64_t preferedLoadAddress, std::span<const MappedSegment*>) const;
-+        virtual void             writeChainEntry(const Fixup& fixup, const void* nextLoc, uint64_t preferedLoadAddress, std::span<const MappedSegment*>) const = 0;
- 
-     protected:
-         constexpr                PointerFormat() { }
diff --git a/pkgs/os-specific/darwin/sourceRelease/versions.json b/pkgs/os-specific/darwin/sourceRelease/versions.json
index 29275842811b..0621444404ba 100644
--- a/pkgs/os-specific/darwin/sourceRelease/versions.json
+++ b/pkgs/os-specific/darwin/sourceRelease/versions.json
@@ -164,8 +164,8 @@
     "version": "413"
   },
   "dyld": {
-    "hash": "sha256-pbpSD5OeSMOcMJFAd7kyLINPROjqsafsCSphVGyIPyg=",
-    "version": "1286.10"
+    "hash": "sha256-rvWFiQVLJKqL0hOL2nRqwRkyPc/OvGnL0GEBymq7Fio=",
+    "version": "1340"
   },
   "eap8021x": {
     "hash": "sha256-To9CIsN0oXRmtUjPojXYfUmaoOOdrNbq3AYwghxzoQs=",
