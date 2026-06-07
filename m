From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/61] libressl: properly override TLS_DEFAULT_CA_FILE
Date: Sun, 07 Jun 2026 16:47:54 +0000
Message-ID: <529192.patch.adad904acab3@nixpkgs.nixlore.dev>
In-Reply-To: <529192@nixpkgs.nixlore.dev>
References: <529192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529192/commits/adad904acab33931ad29dc0d81c5c9c84359c318
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The override of the `TLS_DEFAULT_CA_FILE` preprocessor constant does not
work due to a bug in LibreSSL's CMakeLists.txt, which attempts to always
override the definition.

This commit adds a patch that simply removes the definition.  It is okay
because we explicitly set it ourselves anyways.

See Also: https://github.com/libressl/portable/issues/1295
---
 pkgs/by-name/li/libressl/default.nix               |  4 ++++
 pkgs/by-name/li/libressl/tls_default_ca_file.patch | 13 +++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/by-name/li/libressl/tls_default_ca_file.patch

diff --git a/pkgs/by-name/li/libressl/default.nix b/pkgs/by-name/li/libressl/default.nix
index 7a266936f6c4..bcfb35bf5d86 100644
--- a/pkgs/by-name/li/libressl/default.nix
+++ b/pkgs/by-name/li/libressl/default.nix
@@ -133,6 +133,8 @@ in
       } include/arch/loongarch64/opensslconf.h
     '';
     patches = [
+      # https://github.com/libressl/portable/issues/1295
+      ./tls_default_ca_file.patch
       common-cmake-install-full-dirs-patch
     ];
   };
@@ -141,6 +143,8 @@ in
     version = "4.2.1";
     hash = "sha256-bVwvWFg1iOp5H0yGRQBAcdAN+lVKW/eIoAbKHrWr1ws=";
     patches = [
+      # https://github.com/libressl/portable/issues/1295
+      ./tls_default_ca_file.patch
       common-cmake-install-full-dirs-patch
     ];
   };
diff --git a/pkgs/by-name/li/libressl/tls_default_ca_file.patch b/pkgs/by-name/li/libressl/tls_default_ca_file.patch
new file mode 100644
index 000000000000..bd3cf91bb4b3
--- /dev/null
+++ b/pkgs/by-name/li/libressl/tls_default_ca_file.patch
@@ -0,0 +1,13 @@
+diff --git a/tls/CMakeLists.txt.bak b/tls/CMakeLists.txt
+index a1b244a..8c28465 100644
+--- a/tls/CMakeLists.txt.bak
++++ b/tls/CMakeLists.txt
+@@ -41,8 +41,6 @@ if(WIN32)
+        set(TLS_COMPAT_SRC ${TLS_COMPAT_SRC} compat/pwrite.c)
+ endif()
+ 
+-add_definitions(-DTLS_DEFAULT_CA_FILE=\"${OPENSSLDIR}/cert.pem\")
+-
+ file(COPY ${CMAKE_CURRENT_SOURCE_DIR}/tls.sym DESTINATION
+        ${CMAKE_CURRENT_BINARY_DIR})
+ 
