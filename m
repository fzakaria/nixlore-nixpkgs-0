From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lasso: 2.8.2 -> 2.9.0
Date: Tue, 06 Jan 2026 15:48:13 +0000
Message-ID: <477477.patch.d5def93e1531@nixpkgs.nixlore.dev>
In-Reply-To: <477477@nixpkgs.nixlore.dev>
References: <477477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477477/commits/d5def93e1531fbfa9a1b0fe549af5f97778d8ca0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-46705 and CVE-2025-47151.

https://git.entrouvert.org/entrouvert/lasso/src/tag/v2.9.0/NEWS

Package is now built from the Git repository. No release tarball was
published for 2.9.0.

(cherry picked from commit 5d0faf7d3a784dce819d9bb436b52ec567e08b22)
---
 ...x-gcc14-implicit-function-declaration.diff | 12 -----
 .../lasso/fix-gcc14-incompatible-pointer.diff | 53 -------------------
 pkgs/by-name/la/lasso/package.nix             | 44 +++++++--------
 3 files changed, 19 insertions(+), 90 deletions(-)
 delete mode 100644 pkgs/by-name/la/lasso/fix-gcc14-implicit-function-declaration.diff
 delete mode 100644 pkgs/by-name/la/lasso/fix-gcc14-incompatible-pointer.diff

diff --git a/pkgs/by-name/la/lasso/fix-gcc14-implicit-function-declaration.diff b/pkgs/by-name/la/lasso/fix-gcc14-implicit-function-declaration.diff
deleted file mode 100644
index 00cca2d5f446..000000000000
--- a/pkgs/by-name/la/lasso/fix-gcc14-implicit-function-declaration.diff
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/lasso/xml/tools.c b/lasso/xml/tools.c
-index 385858d174..bbc87d9f1e 100644
---- a/lasso/xml/tools.c
-+++ b/lasso/xml/tools.c
-@@ -47,6 +47,7 @@
- #include <libxml/xmlIO.h>
- 
- #include <openssl/evp.h>
-+#include <openssl/pem.h>
- 
- #include <xmlsec/base64.h>
- #include <xmlsec/crypto.h>
diff --git a/pkgs/by-name/la/lasso/fix-gcc14-incompatible-pointer.diff b/pkgs/by-name/la/lasso/fix-gcc14-incompatible-pointer.diff
deleted file mode 100644
index 5fb959513f46..000000000000
--- a/pkgs/by-name/la/lasso/fix-gcc14-incompatible-pointer.diff
+++ /dev/null
@@ -1,53 +0,0 @@
-From 1bf9184e1208e805f70ccb8ba06b4c3d63a1a04a Mon Sep 17 00:00:00 2001
-From: Benjamin Dauvergne <bdauvergne@entrouvert.com>
-Date: Wed, 24 Jan 2024 15:15:39 +0100
-Subject: [PATCH] misc: adjust to structured error callback argument change in
- libxml2 2.12 (#86080)
-
----
- lasso/lasso.c     | 8 +++++++-
- lasso/xml/tools.c | 9 ++++++++-
- 2 files changed, 15 insertions(+), 2 deletions(-)
-
-diff --git a/lasso/lasso.c b/lasso/lasso.c
-index 9902512f..7ea5df44 100644
---- a/lasso/lasso.c
-+++ b/lasso/lasso.c
-@@ -138,7 +138,13 @@ DllMain(HINSTANCE hinstDLL, DWORD fdwReason, LPVOID lpvReserved)
- #include "types.c"
- 
- static void
--lasso_xml_structured_error_func(G_GNUC_UNUSED void *user_data, xmlErrorPtr error)
-+lasso_xml_structured_error_func(G_GNUC_UNUSED void *user_data,
-+#if LIBXML_VERSION >= 21200
-+                                        const xmlError *error
-+#else
-+                                        xmlErrorPtr error
-+#endif
-+				)
- {
- 	g_log("libxml2", G_LOG_LEVEL_DEBUG, "libxml2: %s", error->message);
- }
-diff --git a/lasso/xml/tools.c b/lasso/xml/tools.c
-index 385858d1..014f4040 100644
---- a/lasso/xml/tools.c
-+++ b/lasso/xml/tools.c
-@@ -1449,7 +1449,14 @@ lasso_concat_url_query(const char *url, const char *query)
- 	}
- }
- 
--static void structuredErrorFunc (void *userData, xmlErrorPtr error) {
-+static void structuredErrorFunc (void *userData,
-+#if LIBXML_VERSION >= 21200
-+                                        const xmlError *error
-+#else
-+                                        xmlErrorPtr error
-+#endif
-+				 )
-+{
- 		*(int*)userData = error->code;
- }
- 
--- 
-2.49.0
-
diff --git a/pkgs/by-name/la/lasso/package.nix b/pkgs/by-name/la/lasso/package.nix
index d50f4bcf2f27..b4aceabd88f0 100644
--- a/pkgs/by-name/la/lasso/package.nix
+++ b/pkgs/by-name/la/lasso/package.nix
@@ -2,8 +2,8 @@
   lib,
   stdenv,
   autoreconfHook,
-  fetchurl,
-  fetchpatch,
+  fetchFromGitea,
+  writeShellScript,
   glib,
   gobject-introspection,
   gtk-doc,
@@ -19,31 +19,25 @@
 
 stdenv.mkDerivation rec {
   pname = "lasso";
-  version = "2.8.2";
+  version = "2.9.0";
 
-  src = fetchurl {
-    url = "https://dev.entrouvert.org/lasso/lasso-${version}.tar.gz";
-    hash = "sha256-ahgxv9v49CTHUIq6R7BF1RNB7A/ekSLziwuGsJbvUz4=";
+  src = fetchFromGitea {
+    domain = "git.entrouvert.org";
+    owner = "entrouvert";
+    repo = "lasso";
+    rev = "v${version}";
+    hash = "sha256-fDMM9DJBzxz6DX4cNK3DEE28FBT8gCF9C9DQfUNNFaY=";
   };
 
-  patches = [
-    # Fix build with xmlsec 1.3.0
-    (fetchpatch {
-      url = "https://git.entrouvert.org/entrouvert/lasso/commit/ffaddeb015a61db3e52c391de00430107a23e2f1.patch";
-      hash = "sha256-D2npxpIuR/KrNYiKO3KXCvHEb/XVXUKIP0HQUd+w56k=";
-    })
-    # Fix GCC 14 implicit declaration of function
-    # backported patch of https://git.entrouvert.org/entrouvert/lasso/commit/9767cdf7645a146bcc596a705ce32b855855a590
-    ./fix-gcc14-implicit-function-declaration.diff
-    # Fix GCC 14 incompatible pointer
-    # backported patch of https://git.entrouvert.org/entrouvert/lasso/commit/cbe2c45455d93ed793dc4be59e3d2d26f1bd1111
-    ./fix-gcc14-incompatible-pointer.diff
-    # Fix GCC 14 int-conversion (xmlsec)
-    (fetchpatch {
-      url = "https://git.entrouvert.org/entrouvert/lasso/commit/66c9f50f1f6b00d621a9a0ca2f924875f94d14ae.patch";
-      hash = "sha256-UkWxznKx2xAbjY29+NQ+cjIDhWLuyoWsmBTSiLUxWgU=";
-    })
-  ];
+  postPatch =
+    let
+      printVersion = writeShellScript "print-version" ''
+        echo -n ${lib.escapeShellArg version}
+      '';
+    in
+    ''
+      cp ${printVersion} tools/git-version-gen
+    '';
 
   nativeBuildInputs = [
     autoreconfHook
@@ -73,7 +67,7 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "https://lasso.entrouvert.org/";
     description = "Liberty Alliance Single Sign-On library";
-    changelog = "https://git.entrouvert.org/entrouvert/lasso/raw/tag/v${version}/ChangeLog";
+    changelog = "https://git.entrouvert.org/entrouvert/lasso/raw/tag/v${version}/NEWS";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ womfoo ];
