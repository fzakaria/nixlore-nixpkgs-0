From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl: add withUpki option
Date: Sat, 24 Oct 2026 17:24:13 +0000
Message-ID: <578400.patch.4edb2033f53e@nixpkgs.nixlore.dev>
In-Reply-To: <578400@nixpkgs.nixlore.dev>
References: <578400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578400/commits/4edb2033f53e0243e19b95b78063afbe885b325e
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When withUpki is enabled, a default verify callback will be installed
which checks the validity of the certificate chain using upki.
---
 .../openssl/3.5/verify-upki-by-default.patch  | 60 +++++++++++++++++++
 .../development/libraries/openssl/default.nix |  9 +++
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/libraries/openssl/3.5/verify-upki-by-default.patch

diff --git a/pkgs/development/libraries/openssl/3.5/verify-upki-by-default.patch b/pkgs/development/libraries/openssl/3.5/verify-upki-by-default.patch
new file mode 100644
index 000000000000..a250c66d0499
--- /dev/null
+++ b/pkgs/development/libraries/openssl/3.5/verify-upki-by-default.patch
@@ -0,0 +1,60 @@
+From c236ca2caf2e9d9c4e5b54c5fb36bee28e662942 Mon Sep 17 00:00:00 2001
+From: Skye Soss <skye@soss.website>
+Date: Sun, 18 Oct 2026 19:05:40 -0500
+Subject: [PATCH] Verify upki by default
+
+When creating an SSL certificate, add the upki certificate verification
+callback unless a different verify callback was set.
+
+This patch was modified from the Ubuntu Foundation Team's upki-preview.
+
+Co-authored-by: Julian Andres Klode <juliank@ubuntu.com>
+---
+ ssl/ssl_cert.c | 17 +++++++++++++++++
+ 1 file changed, 17 insertions(+)
+
+diff --git a/ssl/ssl_cert.c b/ssl/ssl_cert.c
+index 49831e8..b602162 100644
+--- a/ssl/ssl_cert.c
++++ b/ssl/ssl_cert.c
+@@ -27,6 +27,7 @@
+ #include "ssl_cert_table.h"
+ #include "internal/thread_once.h"
+ #include "internal/ssl_unwrap.h"
++#include <dlfcn.h>
+ #ifndef OPENSSL_NO_POSIX_IO
+ #include <sys/stat.h>
+ #ifdef _WIN32
+@@ -60,6 +61,20 @@ int SSL_get_ex_data_X509_STORE_CTX_idx(void)
+     return ssl_x509_store_ctx_idx;
+ }
+ 
++static void *upki_openssl = NULL;
++static SSL_verify_cb upki_openssl_verify_callback = NULL;
++static CRYPTO_ONCE upki_openssl_once = CRYPTO_ONCE_STATIC_INIT;
++
++DEFINE_RUN_ONCE_STATIC(upki_openssl_init)
++{
++    upki_openssl = dlopen("/run/current-system/sw/lib/libupki_openssl.so", RTLD_LAZY);
++    if (upki_openssl != NULL)
++        upki_openssl_verify_callback =
++            (SSL_verify_cb) dlsym(upki_openssl,
++                    "upki_openssl_verify_callback");
++    return upki_openssl != NULL && upki_openssl_verify_callback != NULL;
++}
++
+ CERT *ssl_cert_new(size_t ssl_pkey_num)
+ {
+     CERT *ret = NULL;
+@@ -521,6 +536,8 @@ static int ssl_verify_internal(SSL_CONNECTION *s, STACK_OF(X509) *sk, EVP_PKEY *
+ 
+     if (s->verify_callback)
+         X509_STORE_CTX_set_verify_cb(ctx, s->verify_callback);
++    else if (RUN_ONCE(&upki_openssl_once, upki_openssl_init))
++        X509_STORE_CTX_set_verify_cb(ctx, upki_openssl_verify_callback);
+ 
+     if (sctx->app_verify_callback != NULL) {
+         i = sctx->app_verify_callback(ctx, sctx->app_verify_arg);
+-- 
+2.55.0
+
diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 402ecd4e31c6..bd2b5ef5d642 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -10,6 +10,7 @@
   withCryptodev ? false,
   cryptodev,
   withZlib ? false,
+  withUpki ? false,
   zlib,
   enableSSL2 ? false,
   enableSSL3 ? false,
@@ -37,6 +38,8 @@
 
 # check from time to time, if this range is still correct
 assert (securityLevel == null) || (securityLevel >= 0 && securityLevel <= 5);
+# upki integration uses dlopen
+assert (withUpki -> !static);
 
 let
   useBinaryWrapper = !(stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isCygwin);
@@ -433,6 +436,9 @@ in
 
       # Prefer the system CA bundle, then fall back to the default Nix profile.
       ./3.5/use-etc-ssl-certs.patch
+    ]
+    ++ lib.optionals withUpki [
+      ./3.5/verify-upki-by-default.patch
     ];
   };
 
@@ -451,6 +457,9 @@ in
 
       # Prefer the system CA bundle, then fall back to the default Nix profile.
       ./3.5/use-etc-ssl-certs.patch
+    ]
+    ++ lib.optionals withUpki [
+      ./3.5/verify-upki-by-default.patch
     ];
   };
 }
