From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] aws-c-cal: 0.8.0 -> 0.9.2
Date: Fri, 25 Jul 2025 18:04:39 +0000
Message-ID: <428410.patch.f37c2a71baa1@nixpkgs.nixlore.dev>
In-Reply-To: <428410@nixpkgs.nixlore.dev>
References: <428410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428410/commits/f37c2a71baa1d9f64b578897f78fdc75953dc5d4
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://www.github.com/awslabs/aws-c-cal/compare/v0.8.0...v0.9.2

Patch made unnecessary by https://www.github.com/awslabs/aws-c-cal/commit/027d9760908c649d1f53e397d74d907babbde059
---
 .../aw/aws-c-cal/aws-c-cal-musl-compat.patch  | 33 -------------------
 pkgs/by-name/aw/aws-c-cal/package.nix         |  9 ++---
 2 files changed, 2 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/aw/aws-c-cal/aws-c-cal-musl-compat.patch

diff --git a/pkgs/by-name/aw/aws-c-cal/aws-c-cal-musl-compat.patch b/pkgs/by-name/aw/aws-c-cal/aws-c-cal-musl-compat.patch
deleted file mode 100644
index 2cf1d4e81e0b..000000000000
--- a/pkgs/by-name/aw/aws-c-cal/aws-c-cal-musl-compat.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-From: Emil Lerch <emil@lerch.org>
-Date: Wed, 28 Apr 2021 17:46:24 -0700
-Subject: [PATCH] Allow dlopen to fail on musl systems
-
-Now that references are forced when linking statically, the assertion is
-no longer necessary. See https://github.com/awslabs/aws-c-cal/pull/54
----
- source/unix/openssl_platform_init.c | 5 +++--
- 1 file changed, 3 insertions(+), 2 deletions(-)
-
-diff --git a/source/unix/openssl_platform_init.c b/source/unix/openssl_platform_init.c
-index 5266ecc1..99f210bd 100644
---- a/source/unix/openssl_platform_init.c
-+++ b/source/unix/openssl_platform_init.c
-@@ -496,7 +502,6 @@ static enum aws_libcrypto_version s_resolve_libcrypto(void) {
-     /* Try to auto-resolve against what's linked in/process space */
-     FLOGF("searching process and loaded modules");
-     void *process = dlopen(NULL, RTLD_NOW);
--    AWS_FATAL_ASSERT(process && "Unable to load symbols from process space");
-     enum aws_libcrypto_version result = s_resolve_libcrypto_symbols(AWS_LIBCRYPTO_LC, process);
-     if (result == AWS_LIBCRYPTO_NONE) {
-         result = s_resolve_libcrypto_symbols(AWS_LIBCRYPTO_1_0_2, process);
-@@ -504,7 +509,9 @@ static enum aws_libcrypto_version s_resolve_libcrypto(void) {
-     if (result == AWS_LIBCRYPTO_NONE) {
-         result = s_resolve_libcrypto_symbols(AWS_LIBCRYPTO_1_1_1, process);
-     }
--    dlclose(process);
-+    if (process) {
-+        dlclose(process);
-+    }
- 
-     if (result == AWS_LIBCRYPTO_NONE) {
-         FLOGF("libcrypto symbols were not statically linked, searching for shared libraries");
diff --git a/pkgs/by-name/aw/aws-c-cal/package.nix b/pkgs/by-name/aw/aws-c-cal/package.nix
index eceed9985693..97689d28c004 100644
--- a/pkgs/by-name/aw/aws-c-cal/package.nix
+++ b/pkgs/by-name/aw/aws-c-cal/package.nix
@@ -11,20 +11,15 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-c-cal";
   # nixpkgs-update: no auto update
-  version = "0.8.0";
+  version = "0.9.2";
 
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = "aws-c-cal";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-dYFUYdMQMT8CZFMrCrhQ8JPEhA4CVf+f7VLFt3JNmn8=";
+    hash = "sha256-ufMoB71xebxO/Cu/xVQ3BMrcCgIlkG+MXH2Ru2i6uXo=";
   };
 
-  patches = [
-    # Fix openssl adaptor code for musl based static binaries.
-    ./aws-c-cal-musl-compat.patch
-  ];
-
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
