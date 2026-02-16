From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] folly: fix aarch64-linux build
Date: Mon, 16 Feb 2026 00:15:09 +0000
Message-ID: <490873.patch.e56fb7fd612f@nixpkgs.nixlore.dev>
In-Reply-To: <490873@nixpkgs.nixlore.dev>
References: <490873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490873/commits/e56fb7fd612fba13c9062e320e961cdb2ebdc035
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports a patch that fixes memset/memcpy linking on aarch64-linux.
---
 .../fo/folly/memset-memcpy-aarch64.patch      | 57 +++++++++++++++++++
 pkgs/by-name/fo/folly/package.nix             |  3 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/fo/folly/memset-memcpy-aarch64.patch

diff --git a/pkgs/by-name/fo/folly/memset-memcpy-aarch64.patch b/pkgs/by-name/fo/folly/memset-memcpy-aarch64.patch
new file mode 100644
index 000000000000..fc254b2291d0
--- /dev/null
+++ b/pkgs/by-name/fo/folly/memset-memcpy-aarch64.patch
@@ -0,0 +1,57 @@
+From 9acd1ec8e6890c7f5d86a0dd6941ae3b8692ac9c Mon Sep 17 00:00:00 2001
+From: Lukas Krenz <lkrenz@nvidia.com>
+Date: Tue, 20 Jan 2026 05:59:00 -0800
+Subject: [PATCH] Fix memset/memcpy linkage on aarch64
+
+Otherwise memcpy and memset benchmarks won't compile
+---
+ folly/CMakeLists.txt | 16 ++++++++++++++++
+ 1 file changed, 16 insertions(+)
+
+diff --git a/folly/CMakeLists.txt b/folly/CMakeLists.txt
+index a1bcbdd6e92..51280821a24 100644
+--- a/folly/CMakeLists.txt
++++ b/folly/CMakeLists.txt
+@@ -879,6 +879,9 @@ folly_add_library(
+   NAME memset-impl
+   SRCS
+     FollyMemset.cpp
++    $<$<BOOL:${IS_AARCH64_ARCH}>:memset_select_aarch64.cpp>
++  DEPS
++    $<$<BOOL:${IS_AARCH64_ARCH}>:folly_external_aor_memset_aarch64>
+ )
+ 
+ folly_add_library(
+@@ -894,12 +897,20 @@ folly_add_library(
+   EXCLUDE_FROM_MONOLITH
+   SRCS
+     FollyMemset.cpp
++    $<$<BOOL:${IS_AARCH64_ARCH}>:memset_select_aarch64.cpp>
++  DEPS
++    $<$<BOOL:${IS_AARCH64_ARCH}>:folly_external_aor_memset_aarch64-use>
++  COMPILE_OPTIONS
++    $<$<BOOL:${IS_AARCH64_ARCH}>:-DFOLLY_MEMSET_IS_MEMSET>
+ )
+ 
+ folly_add_library(
+   NAME memcpy-impl
+   SRCS
+     FollyMemcpy.cpp
++    $<$<BOOL:${IS_AARCH64_ARCH}>:memcpy_select_aarch64.cpp>
++  DEPS
++    $<$<BOOL:${IS_AARCH64_ARCH}>:folly_external_aor_memcpy_aarch64>
+ )
+ 
+ folly_add_library(
+@@ -915,6 +926,11 @@ folly_add_library(
+   EXCLUDE_FROM_MONOLITH
+   SRCS
+     FollyMemcpy.cpp
++    $<$<BOOL:${IS_AARCH64_ARCH}>:memcpy_select_aarch64.cpp>
++  DEPS
++    $<$<BOOL:${IS_AARCH64_ARCH}>:folly_external_aor_memcpy_aarch64-use>
++  COMPILE_OPTIONS
++    $<$<BOOL:${IS_AARCH64_ARCH}>:-DFOLLY_MEMCPY_IS_MEMCPY>
+ )
+ 
+ # x86 assembly memcpy implementation (not supported on MSVC)
diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index 605559e58ce6..9a956c41eeb0 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -139,6 +139,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     # <https://github.com/facebook/folly/issues/2171>
     ./folly-fix-glog-0.7.patch
+
+    # https://github.com/facebook/folly/pull/2561
+    ./memset-memcpy-aarch64.patch
   ];
 
   # https://github.com/NixOS/nixpkgs/issues/144170
