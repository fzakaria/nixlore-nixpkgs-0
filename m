From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] gloox: patch for openssl
Date: Sat, 16 May 2026 02:32:36 +0000
Message-ID: <520703.patch.7466e48509fa@nixpkgs.nixlore.dev>
In-Reply-To: <520703@nixpkgs.nixlore.dev>
References: <520703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520703/commits/7466e48509fa614648bfdd1a3f863daa2baec06c
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

removed broken field after local machine test
---
 pkgs/by-name/gl/gloox/package.nix             | 11 +++++++++--
 pkgs/by-name/gl/gloox/tls-openssl-clang.patch | 12 ++++++++++++
 2 files changed, 21 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/gl/gloox/tls-openssl-clang.patch

diff --git a/pkgs/by-name/gl/gloox/package.nix b/pkgs/by-name/gl/gloox/package.nix
index 46a4f1b755bb..5c630b209795 100644
--- a/pkgs/by-name/gl/gloox/package.nix
+++ b/pkgs/by-name/gl/gloox/package.nix
@@ -19,6 +19,15 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-WRvRLCSe3gtQoe9rmawN6O+cG6T9Lhhvl6dAIVzFlmw=";
   };
 
+  patches = [
+    # Clang rejects `{ 0 }` as SSL_export_keying_material's context pointer
+    # argument. Use a plain `0` rather than `nullptr`: gloox's ./configure
+    # unconditionally adds `-ansi` (C++98) on all non-Windows platforms, and
+    # while Clang tolerates `nullptr` there as an extension, GCC hard-errors
+    # on it as an undeclared identifier.
+    ./tls-openssl-clang.patch
+  ];
+
   # needed since gcc12
   postPatch = ''
     sed '1i#include <ctime>' -i \
@@ -39,7 +48,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3;
     maintainers = [ ];
     platforms = lib.platforms.unix;
-    # The last successful Darwin Hydra build was in 2023
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
diff --git a/pkgs/by-name/gl/gloox/tls-openssl-clang.patch b/pkgs/by-name/gl/gloox/tls-openssl-clang.patch
new file mode 100644
index 000000000000..dca93aae6eb1
--- /dev/null
+++ b/pkgs/by-name/gl/gloox/tls-openssl-clang.patch
@@ -0,0 +1,12 @@
+diff --git a/src/tlsopensslclient.cpp b/src/tlsopensslclient.cpp
+--- a/src/tlsopensslclient.cpp
++++ b/src/tlsopensslclient.cpp
+@@ -51,7 +51,7 @@
+     {
+       unsigned char buf[32];
+       const char* const label = "EXPORTER-Channel-Binding";
+-      SSL_export_keying_material( m_ssl, buf, 32, label, strlen( label ), { 0 }, 1, 0 );
++      SSL_export_keying_material( m_ssl, buf, 32, label, strlen( label ), 0, 0, 0 );
+       return std::string( reinterpret_cast<char* const>( buf ), 32 );
+     }
+     else
