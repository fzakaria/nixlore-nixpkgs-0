From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdrhistogram_c: 0.11.10 -> 0.12.1
Date: Tue, 24 Nov 2026 17:56:41 +0000
Message-ID: <592658.patch.fbc0f41b20f4@nixpkgs.nixlore.dev>
In-Reply-To: <592658@nixpkgs.nixlore.dev>
References: <592658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592658/commits/fbc0f41b20f42f7dd567e29242460cf6f1563a6c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 146a7435d7c73ad6cd4a67a79d2a5613da8d8aa5)
---
 pkgs/by-name/hd/hdrhistogram_c/no-avx2-i386.patch | 13 -------------
 pkgs/by-name/hd/hdrhistogram_c/package.nix        | 10 ++--------
 2 files changed, 2 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/by-name/hd/hdrhistogram_c/no-avx2-i386.patch

diff --git a/pkgs/by-name/hd/hdrhistogram_c/no-avx2-i386.patch b/pkgs/by-name/hd/hdrhistogram_c/no-avx2-i386.patch
deleted file mode 100644
index 84f2575526e9..000000000000
--- a/pkgs/by-name/hd/hdrhistogram_c/no-avx2-i386.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/hdr_histogram.c b/src/hdr_histogram.c
-index b2041f8..a5dd8d7 100644
---- a/src/hdr_histogram.c
-+++ b/src/hdr_histogram.c
-@@ -36,7 +36,7 @@
- 
- /* Runtime-dispatched AVX2 path: keep the rest of this TU at the project's
-    baseline ISA so the shipped binary does not silently require AVX2. */
--#if (defined(__x86_64__) || defined(_M_X64) || defined(__i386__) || defined(_M_IX86)) \
-+#if (defined(__x86_64__) || defined(_M_X64)) \
-     && (defined(__GNUC__) || defined(__clang__)) && !defined(__INTEL_COMPILER)
- #  define HDR_HAS_AVX2_DISPATCH 1
- #  include <immintrin.h>
diff --git a/pkgs/by-name/hd/hdrhistogram_c/package.nix b/pkgs/by-name/hd/hdrhistogram_c/package.nix
index 41a7646ef050..28495059a83e 100644
--- a/pkgs/by-name/hd/hdrhistogram_c/package.nix
+++ b/pkgs/by-name/hd/hdrhistogram_c/package.nix
@@ -11,21 +11,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hdrhistogram_c";
-  version = "0.11.10";
+  version = "0.12.1";
 
   src = fetchFromGitHub {
     owner = "HdrHistogram";
     repo = "HdrHistogram_c";
     tag = finalAttrs.version;
-    hash = "sha256-LMZj7vuxOA1bgU/J10IKnyNe3R0dk2AA1ydLTHun4vg=";
+    hash = "sha256-g21W1XHP/GxTI5Ifsj49SjLQdaXh0SFKzQiAnMZmv10=";
   };
 
-  # Fix build on i686 by not trying to build AVX2 code
-  # Submitted upstream: https://github.com/HdrHistogram/HdrHistogram_c/pull/143
-  patches = [
-    ./no-avx2-i386.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     validatePkgConfig
