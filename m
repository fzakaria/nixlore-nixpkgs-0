From: "Jade Lovelace" <jadel@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/32] folly: 2025.09.15.00 -> 2025.10.13.00
Date: Tue, 14 Oct 2025 20:04:24 +0000
Message-ID: <452043.patch.a5fd9633b44a@nixpkgs.nixlore.dev>
In-Reply-To: <452043@nixpkgs.nixlore.dev>
References: <452043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452043/commits/a5fd9633b44a02b27e8e4749a604de31db90d77d
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebook/folly/compare/v2025.09.15.00...v2025.10.13.00
---
 .../fo/folly/fix-stdexcept-include.patch      | 22 -------------------
 pkgs/by-name/fo/folly/package.nix             | 15 +++----------
 2 files changed, 3 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/fo/folly/fix-stdexcept-include.patch

diff --git a/pkgs/by-name/fo/folly/fix-stdexcept-include.patch b/pkgs/by-name/fo/folly/fix-stdexcept-include.patch
deleted file mode 100644
index c13632abf599..000000000000
--- a/pkgs/by-name/fo/folly/fix-stdexcept-include.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-From dc06cc3162afb148c19cd0931d8fe489d639217a Mon Sep 17 00:00:00 2001
-From: Uilian Ries <uilianries@gmail.com>
-Date: Tue, 9 Sep 2025 16:48:26 +0200
-Subject: [PATCH] Add missing header for std::runtime_error
-
-Signed-off-by: Uilian Ries <uilianries@gmail.com>
----
- folly/hash/Checksum.cpp | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/folly/hash/Checksum.cpp b/folly/hash/Checksum.cpp
-index 1d42d6a6e5f..aeafdb20b1b 100644
---- a/folly/hash/Checksum.cpp
-+++ b/folly/hash/Checksum.cpp
-@@ -17,6 +17,7 @@
- #include <folly/hash/Checksum.h>
- 
- #include <algorithm>
-+#include <stdexcept>
- 
- #include <boost/crc.hpp>
- 
diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index cce2c4aee1c9..2e6584d32482 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -41,7 +41,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "folly";
-  version = "2025.09.15.00";
+  version = "2025.10.13.00";
 
   # split outputs to reduce downstream closure sizes
   outputs = [
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebook";
     repo = "folly";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-//gx081nMFXAcUgkHQToiFHhECfLW22Fl0eXEsObxUs=";
+    hash = "sha256-k7PGxYF3HlNc5nPBV+MkELya/4yllkaMA37vcfES4NE=";
   };
 
   nativeBuildInputs = [
@@ -145,16 +145,6 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-QGNpS5UNEm+0PW9+agwUVILzpK9t020KXDGyP03OAwE=";
     })
 
-    # Fix an upstream regression with libstdc++.
-    #
-    # See:
-    #
-    # * <https://github.com/facebook/folly/issues/2487>
-    # * <https://github.com/facebook/folly/commit/bdbb73e0069b4084c83b7dd9b02c3118d37e2a8d>
-    # * <https://github.com/facebook/folly/pull/2490>
-    # * <https://github.com/facebook/folly/pull/2497>
-    ./fix-stdexcept-include.patch
-
     # Fix a GCC‐incompatible use of a private trait.
     #
     # Per Folly’s own documentation:
@@ -237,6 +227,7 @@ stdenv.mkDerivation (finalAttrs: {
       pierreis
       emily
       techknowlogick
+      lf-
     ];
   };
 })
