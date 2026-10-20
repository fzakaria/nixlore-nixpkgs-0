From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libressl: read NIX_SSL_CERT_FILE and SSL_CERT_FILE
Date: Tue, 20 Oct 2026 19:18:30 +0000
Message-ID: <576513.patch.9dfc9b9542c6@nixpkgs.nixlore.dev>
In-Reply-To: <576513@nixpkgs.nixlore.dev>
References: <576513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576513/commits/9dfc9b9542c6160fa43bbd7717ebd7fc21ab797c
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LibreSSL reads neither variable: libcrypto uses X509_get_default_cert_file()
and libtls the compiled-in TLS_DEFAULT_CA_FILE. Check NIX_SSL_CERT_FILE,
then SSL_CERT_FILE, before the default in both, like openssl's
nix-ssl-cert-file.patch. Setuid programs ignore the variables.

In the build sandbox /etc/ssl does not exist and the cacert setup hook
sets NIX_SSL_CERT_FILE, so this keeps libressl usable there.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/li/libressl/default.nix          |  2 +-
 .../li/libressl/nix-ssl-cert-file.patch       | 87 +++++++++++++++++++
 2 files changed, 88 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/li/libressl/nix-ssl-cert-file.patch

diff --git a/pkgs/by-name/li/libressl/default.nix b/pkgs/by-name/li/libressl/default.nix
index 921b2b39f524..b928acf17773 100644
--- a/pkgs/by-name/li/libressl/default.nix
+++ b/pkgs/by-name/li/libressl/default.nix
@@ -60,7 +60,7 @@ let
         rm configure
       '';
 
-      inherit patches;
+      patches = [ ./nix-ssl-cert-file.patch ] ++ patches;
 
       postPatch = ''
         patchShebangs tests/
diff --git a/pkgs/by-name/li/libressl/nix-ssl-cert-file.patch b/pkgs/by-name/li/libressl/nix-ssl-cert-file.patch
new file mode 100644
index 000000000000..3b1876698a87
--- /dev/null
+++ b/pkgs/by-name/li/libressl/nix-ssl-cert-file.patch
@@ -0,0 +1,87 @@
+--- a/crypto/x509/by_file.c
++++ b/crypto/x509/by_file.c
+@@ -58,6 +58,7 @@
+ 
+ #include <errno.h>
+ #include <stdio.h>
++#include <stdlib.h>
+ #include <time.h>
+ #include <unistd.h>
+ 
+@@ -86,6 +87,28 @@
+ }
+ LCRYPTO_ALIAS(X509_LOOKUP_file);
+ 
++/* Same order as nixpkgs' openssl; setuid programs ignore the variables. */
++static const char *
++nix_cert_file_env(void)
++{
++	static const char *names[] = { "NIX_SSL_CERT_FILE", "SSL_CERT_FILE" };
++	const char *file;
++	size_t i;
++
++	for (i = 0; i < sizeof(names) / sizeof(names[0]); i++) {
++#if defined(__linux__)
++		file = secure_getenv(names[i]);
++#elif defined(_WIN32)
++		file = getenv(names[i]);
++#else
++		file = issetugid() ? NULL : getenv(names[i]);
++#endif
++		if (file != NULL)
++			return file;
++	}
++	return NULL;
++}
++
+ static int
+ by_file_ctrl(X509_LOOKUP *ctx, int cmd, const char *argp, long argl,
+     char **ret)
+@@ -97,7 +120,8 @@
+ 		return 0;
+ 
+ 	if (argl == X509_FILETYPE_DEFAULT) {
+-		file = X509_get_default_cert_file();
++		if ((file = nix_cert_file_env()) == NULL)
++			file = X509_get_default_cert_file();
+ 		type = X509_FILETYPE_PEM;
+ 	}
+ 	if (X509_load_cert_crl_file(ctx, file, type) != 0)
+--- a/tls/tls_config.c
++++ b/tls/tls_config.c
+@@ -31,9 +31,35 @@
+ 
+ static const char default_ca_file[] = TLS_DEFAULT_CA_FILE;
+ 
++/* Same order as nixpkgs' openssl; setuid programs ignore the variables. */
++static const char *
++nix_cert_file_env(void)
++{
++	static const char *names[] = { "NIX_SSL_CERT_FILE", "SSL_CERT_FILE" };
++	const char *file;
++	size_t i;
++
++	for (i = 0; i < sizeof(names) / sizeof(names[0]); i++) {
++#if defined(__linux__)
++		file = secure_getenv(names[i]);
++#elif defined(_WIN32)
++		file = getenv(names[i]);
++#else
++		file = issetugid() ? NULL : getenv(names[i]);
++#endif
++		if (file != NULL)
++			return file;
++	}
++	return NULL;
++}
++
+ const char *
+ tls_default_ca_cert_file(void)
+ {
++	const char *file;
++
++	if ((file = nix_cert_file_env()) != NULL)
++		return file;
+ 	return default_ca_file;
+ }
+ 
