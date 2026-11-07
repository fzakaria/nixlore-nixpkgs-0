From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] openssl: prefer the system CA bundle on Darwin
Date: Sat, 07 Nov 2026 14:47:28 +0000
Message-ID: <584522.patch.f2b4d5f31d77@nixpkgs.nixlore.dev>
In-Reply-To: <584522@nixpkgs.nixlore.dev>
References: <584522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584522/commits/f2b4d5f31d77030aeac538b54c8577c22b155a17
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport the Darwin portion of 7009389f570ce3da28ddecd224267e925517a81d.

Use the default profile bundle only when the system bundle is absent, so
Git can find the nix-darwin bundle when sudo clears NIX_SSL_CERT_FILE.

Keep Linux behavior unchanged.

Not-cherry-picked-because: limiting behavior change to darwin only.
---
 .../3.5/use-etc-ssl-certs-darwin.patch        | 25 ++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openssl/3.5/use-etc-ssl-certs-darwin.patch b/pkgs/development/libraries/openssl/3.5/use-etc-ssl-certs-darwin.patch
index bb2d048542cb..748fb0105ad4 100644
--- a/pkgs/development/libraries/openssl/3.5/use-etc-ssl-certs-darwin.patch
+++ b/pkgs/development/libraries/openssl/3.5/use-etc-ssl-certs-darwin.patch
@@ -7,7 +7,30 @@ index 15666f1..d91e25b 100644
  #define X509_CERT_AREA OPENSSLDIR
  #define X509_CERT_DIR OPENSSLDIR "/certs"
 -#define X509_CERT_FILE OPENSSLDIR "/cert.pem"
-+#define X509_CERT_FILE "/nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt"
++#define X509_CERT_FILE "/etc/ssl/certs/ca-certificates.crt"
  #define X509_PRIVATE_DIR OPENSSLDIR "/private"
  #define CTLOG_FILE OPENSSLDIR "/ct_log_list.cnf"
  #else
+diff --git a/crypto/x509/x509_def.c b/crypto/x509/x509_def.c
+--- a/crypto/x509/x509_def.c
++++ b/crypto/x509/x509_def.c
+@@ -9,4 +9,6 @@
+ #include <stdio.h>
++#include <errno.h>
++#include <sys/stat.h>
+ #include "internal/e_os.h"
+ #include "internal/cryptlib.h"
+ #include "internal/thread_once.h"
+@@ -95,6 +97,12 @@ const char *X509_get_default_cert_file(void)
+     RUN_ONCE(&openssldir_setup_init, do_openssldir_setup);
+     return x509_cert_fileptr;
+ #else
++    struct stat st;
++
++    /* Preserve the system trust policy whenever its bundle exists. */
++    if (stat(X509_CERT_FILE, &st) < 0 && errno == ENOENT)
++        return "/nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt";
++
+     return X509_CERT_FILE;
+ #endif
+ }
