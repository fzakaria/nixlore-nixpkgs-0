From: "connerohnesorge" <proohnesorgeco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyperscan: 5.4.2 -> 5.4.2.1
Date: Fri, 13 Nov 2026 09:40:37 +0000
Message-ID: <587580.patch.c9586da6046c@nixpkgs.nixlore.dev>
In-Reply-To: <587580@nixpkgs.nixlore.dev>
References: <587580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587580/commits/c9586da6046c315f2a342dd9028a62bd8d693aee
X-GitHub-Login: connerohnesorge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-28730, CVE-2026-33094, CVE-2026-34017, CVE-2026-40216,
CVE-2026-40424 and CVE-2026-63540.

5.4.2.1 requires OpenSSL for database HMAC verification. Work around
three upstream build issues:

- build_wrapper.sh finds libcrypto via `cc --print-file-name`, which
  fails in the sandbox, so FAT_RUNTIME prefixes OpenSSL symbols.
- unit-hyperscan calls internal hs_db_free/hs_db_unprotect, which are
  hidden in shared builds. Export them.
- hscollider includes util/hash_util.h, which upstream never committed.
  It is an uninstalled test tool, so skip building it.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit a048a253ba723c903e863d807976833afd2c498c)
---
 pkgs/by-name/hy/hyperscan/package.nix | 37 ++++++++++++++++++++++++---
 1 file changed, 33 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hy/hyperscan/package.nix b/pkgs/by-name/hy/hyperscan/package.nix
index 9ff29a06b000..a592a43d6db7 100644
--- a/pkgs/by-name/hy/hyperscan/package.nix
+++ b/pkgs/by-name/hy/hyperscan/package.nix
@@ -8,19 +8,20 @@
   util-linux,
   pkg-config,
   boost,
+  openssl,
   pcre,
   withStatic ? false, # build only shared libs by default, build static+shared if true
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hyperscan";
-  version = "5.4.2";
+  version = "5.4.2.1";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "hyperscan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tzmVc6kJPzkFQLUM1MttQRLpgs0uckbV6rCxEZwk1yk=";
+    hash = "sha256-6wfekQ4ySN+ejh8cGdFwZb2tOTYZxoZye3ROMsV4oYg=";
   };
 
   outputs = [
@@ -47,10 +48,38 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace CMakeLists.txt \
       --replace-fail \
         "cmake_minimum_required (VERSION 2.8.11)" \
-        "cmake_minimum_required (VERSION 3.10)" \
+        "cmake_minimum_required (VERSION 3.10)"
+  ''
+  # FAT_RUNTIME prefixes every global symbol not listed in keep.syms. Upstream
+  # adds libcrypto's symbols via `cc --print-file-name`, which cannot find the
+  # library in the Nix sandbox, so OpenSSL references get prefixed and fail to link.
+  + ''
+    substituteInPlace cmake/build_wrapper.sh \
+      --replace-fail \
+        'LIBCRYPTO_SO=$("$@" --print-file-name=libcrypto.so)' \
+        'LIBCRYPTO_SO=${lib.getLib openssl}/lib/libcrypto${stdenv.hostPlatform.extensions.sharedLibrary}'
+  ''
+  # unit-hyperscan calls these internal helpers, but shared builds use
+  # -fvisibility=hidden, so the test fails to link against libhs.so.
+  + ''
+    substituteInPlace src/database.h \
+      --replace-fail \
+        "void hs_db_free(void *ptr, size_t size);" \
+        "HS_PUBLIC_API void hs_db_free(void *ptr, size_t size);" \
+      --replace-fail \
+        "void hs_db_unprotect(void *ptr, size_t size);" \
+        "HS_PUBLIC_API void hs_db_unprotect(void *ptr, size_t size);"
+  ''
+  # hscollider (an uninstalled test tool, built only when pcre sources are
+  # present) includes util/hash_util.h, which upstream never committed.
+  + ''
+    rm tools/hscollider/CMakeLists.txt
   '';
 
-  buildInputs = [ boost ];
+  buildInputs = [
+    boost
+    openssl
+  ];
   nativeBuildInputs = [
     cmake
     ragel
