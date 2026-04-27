From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flint: 3.4.0 -> 3.5.0
Date: Mon, 27 Apr 2026 10:33:02 +0000
Message-ID: <513976.patch.c55915de21d5@nixpkgs.nixlore.dev>
In-Reply-To: <513976@nixpkgs.nixlore.dev>
References: <513976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513976/commits/c55915de21d50e7958d1152fcb8c4421fd23560f
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://flintlib.org/doc/history.html
---
 pkgs/by-name/fl/flint/checkPhase.patch | 26 --------------------------
 pkgs/by-name/fl/flint/package.nix      | 11 ++---------
 2 files changed, 2 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/fl/flint/checkPhase.patch

diff --git a/pkgs/by-name/fl/flint/checkPhase.patch b/pkgs/by-name/fl/flint/checkPhase.patch
deleted file mode 100644
index 19de1b1f1e20..000000000000
--- a/pkgs/by-name/fl/flint/checkPhase.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-https://github.com/flintlib/flint/pull/2411
-
-From 9957b17e6b08bd57790f7da1344b4d92eefc0b38 Mon Sep 17 00:00:00 2001
-From: Ross Smyth <18294397+RossSmyth@users.noreply.github.com>
-Date: Sun, 21 Sep 2025 15:58:57 -0400
-Subject: [PATCH] Fix duplicate symbols linker error
-
-When I run `make check` I get linker errors without
-this patch
----
- src/double_interval.h | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/src/double_interval.h b/src/double_interval.h
-index a423257db2..5f685c283f 100644
---- a/src/double_interval.h
-+++ b/src/double_interval.h
-@@ -13,7 +13,7 @@
- #define DOUBLE_INTERVAL_H
- 
- #ifdef DOUBLE_INTERVAL_INLINES_C
--#define DOUBLE_INTERVAL_INLINE
-+#define DOUBLE_INTERVAL_INLINE static
- #else
- #define DOUBLE_INTERVAL_INLINE static inline
- #endif
diff --git a/pkgs/by-name/fl/flint/package.nix b/pkgs/by-name/fl/flint/package.nix
index d66da719317a..2f26e91bd5a4 100644
--- a/pkgs/by-name/fl/flint/package.nix
+++ b/pkgs/by-name/fl/flint/package.nix
@@ -25,20 +25,13 @@ assert
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flint";
-  version = "3.4.0";
+  version = "3.5.0";
 
   src = fetchurl {
     url = "https://flintlib.org/download/flint-${finalAttrs.version}.tar.gz";
-    hash = "sha256-lJdnmATerZJuOv/rjUxYc50cdoTWDCwSgnVQ0o5FSjM=";
+    hash = "sha256-OYLzhfAGEKlE4BUusKKYk7I2b6ZA6PXzB2xHVkz34qY=";
   };
 
-  patches = [
-    # Remove once/if https://github.com/flintlib/flint/pull/2411 is merged
-    # Required or else during the check phase the build fails while
-    # linking a test due to duplicate symbol errors
-    ./checkPhase.patch
-  ];
-
   strictDeps = true;
   nativeBuildInputs = [
     autoconf
