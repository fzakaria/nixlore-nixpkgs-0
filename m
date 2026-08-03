From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boringssl: 0.20260526.0 -> 0.20260803.0
Date: Mon, 03 Aug 2026 16:05:47 +0000
Message-ID: <548860.patch.4849a73a1327@nixpkgs.nixlore.dev>
In-Reply-To: <548860@nixpkgs.nixlore.dev>
References: <548860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548860/commits/4849a73a13279fc482e2b2dee3896033d718525c
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/google/boringssl/compare/0.20260526.0...0.20260803.0
(cherry picked from commit 847b648097a5cf5b4dc71a6e4d47a22a26b189e7)
---
 pkgs/by-name/bo/boringssl/package.nix         |  9 ++-------
 .../bo/boringssl/secp224r1-compat.patch       | 20 -------------------
 2 files changed, 2 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/by-name/bo/boringssl/secp224r1-compat.patch

diff --git a/pkgs/by-name/bo/boringssl/package.nix b/pkgs/by-name/bo/boringssl/package.nix
index 3ac6ddb79621..f02541e32ca0 100644
--- a/pkgs/by-name/bo/boringssl/package.nix
+++ b/pkgs/by-name/bo/boringssl/package.nix
@@ -13,19 +13,14 @@
 # reference: https://boringssl.googlesource.com/boringssl/+/refs/tags/0.20250818.0/BUILDING.md
 stdenv.mkDerivation (finalAttrs: {
   pname = "boringssl";
-  version = "0.20260526.0";
+  version = "0.20260803.0";
 
   src = fetchgit {
     url = "https://boringssl.googlesource.com/boringssl";
     tag = finalAttrs.version;
-    hash = "sha256-SmyImyzGn7v2b5qGJbMmQZX5bODA9i6+8jy3uGwOawA=";
+    hash = "sha256-GmaXG6I2euA+Q7naO2Oxu+P4mK37RbgwW5iM7ync6Gg=";
   };
 
-  patches = [
-    # Add SECP224R1 for backward compatibility
-    ./secp224r1-compat.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     ninja
diff --git a/pkgs/by-name/bo/boringssl/secp224r1-compat.patch b/pkgs/by-name/bo/boringssl/secp224r1-compat.patch
deleted file mode 100644
index b710a8dbec19..000000000000
--- a/pkgs/by-name/bo/boringssl/secp224r1-compat.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --git a/include/openssl/ssl.h b/include/openssl/ssl.h
-index 51417d412..a961a1093 100644
---- a/include/openssl/ssl.h
-+++ b/include/openssl/ssl.h
-@@ -2522,6 +2522,7 @@ OPENSSL_EXPORT size_t SSL_CTX_get_num_tickets(const SSL_CTX *ctx);
- // |SSL_SIGN_*|.
- 
- // SSL_GROUP_* define TLS group IDs.
-+#define SSL_GROUP_SECP224R1 22
- #define SSL_GROUP_SECP256R1 23
- #define SSL_GROUP_SECP384R1 24
- #define SSL_GROUP_SECP521R1 25
-@@ -5836,6 +5837,7 @@ OPENSSL_EXPORT int SSL_CTX_set_tlsext_status_arg(SSL_CTX *ctx, void *arg);
- #define SSL_R_TLSV1_CERTIFICATE_REQUIRED SSL_R_TLSV1_ALERT_CERTIFICATE_REQUIRED
- 
- // The following symbols are compatibility aliases for |SSL_GROUP_*|.
-+#define SSL_CURVE_SECP224R1 SSL_GROUP_SECP224R1
- #define SSL_CURVE_SECP256R1 SSL_GROUP_SECP256R1
- #define SSL_CURVE_SECP384R1 SSL_GROUP_SECP384R1
- #define SSL_CURVE_SECP521R1 SSL_GROUP_SECP521R1
