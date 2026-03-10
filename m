From: "Amaan Qureshi" <git@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jemalloc: add overridable `pageSizeKiB` argument
Date: Tue, 10 Mar 2026 03:48:42 +0000
Message-ID: <498442.patch.e29eca25fc5c@nixpkgs.nixlore.dev>
In-Reply-To: <498442@nixpkgs.nixlore.dev>
References: <498442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498442/commits/e29eca25fc5c51f34a9af75c83a8f37a677522a7
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit exposes the page size as an overridable `pageSizeKiB` argument
instead of hardcoding the lg-page logic inline. This lets users tune
jemalloc for their specific kernel page size via an overlay, e.g.
`jemalloc.override { pageSizeKiB = 4; }` for 4KB-page kernels on a platform
that ordinarily would have 64KB pages.
---
 pkgs/by-name/je/jemalloc/package.nix | 34 ++++++++++++++++++++--------
 1 file changed, 24 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/je/jemalloc/package.nix b/pkgs/by-name/je/jemalloc/package.nix
index 389cec8ca60c..0871ff1d4d61 100644
--- a/pkgs/by-name/je/jemalloc/package.nix
+++ b/pkgs/by-name/je/jemalloc/package.nix
@@ -13,8 +13,31 @@
   # compatibility.
   stripPrefix ? stdenv.hostPlatform.isDarwin,
   disableInitExecTls ? false,
+  # Page size in KiB to configure jemalloc for.
+  # Defaults to 64 on architectures where 64KB pages are common, 4 otherwise.
+  # Note that a higher value is compatible with lower page sizes but may waste memory.
+  pageSizeKiB ?
+    if
+      (
+        stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isLoongArch64 || stdenv.hostPlatform.isPower64
+      )
+    then
+      64
+    else
+      4,
 }:
 
+let
+  pageSizeMap = {
+    "4" = 12;
+    "16" = 14;
+    "64" = 16;
+  };
+in
+assert lib.asserts.assertOneOf "pageSizeKiB" (toString pageSizeKiB) (
+  builtins.attrNames pageSizeMap
+);
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "jemalloc";
   version = "5.3.0-unstable-2025-09-12";
@@ -54,16 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
   # https://github.com/jemalloc/jemalloc/issues/467
   # https://sources.debian.org/src/jemalloc/5.3.0-3/debian/rules/
   ++ [
-    (
-      if
-        (
-          stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isLoongArch64 || stdenv.hostPlatform.isPower64
-        )
-      then
-        "--with-lg-page=16"
-      else
-        "--with-lg-page=12"
-    )
+    "--with-lg-page=${toString pageSizeMap."${toString pageSizeKiB}"}"
   ]
   # See https://github.com/jemalloc/jemalloc/issues/1997
   # Using a value of 48 should work on both emulated and native x86_64-darwin.
