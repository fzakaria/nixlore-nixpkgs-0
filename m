From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: fix ASAN detection (unbreaks aarch64-darwin)
Date: Thu, 28 May 2026 01:38:57 +0000
Message-ID: <523139.rc3314828287@nixpkgs.nixlore.dev>
In-Reply-To: <523139@nixpkgs.nixlore.dev>
References: <523139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523139#discussion_r3314828287
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/folly/memset-memcpy-aarch64.patch b/pkgs/by-name/fo/folly/memset-memcpy-aarch64.patch
> @@ -1,57 +0,0 @@
> -From 9acd1ec8e6890c7f5d86a0dd6941ae3b8692ac9c Mon Sep 17 00:00:00 2001

This patch is still necessary, here's a rebased version:
```diff
diff --git a/folly/CMakeLists.txt b/folly/CMakeLists.txt
index 2afcdd5ec..503c5fddb 100644
--- a/folly/CMakeLists.txt
+++ b/folly/CMakeLists.txt
@@ -794,23 +794,31 @@ folly_add_library(
   HEADERS
     FollyMemcpy.h
 )

 folly_add_library(
   NAME memcpy-impl
   SRCS
     FollyMemcpy.cpp
+    $<$<BOOL:${IS_AARCH64_ARCH}>:memcpy_select_aarch64.cpp>
+  DEPS
+    $<$<BOOL:${IS_AARCH64_ARCH}>:folly_external_aor_memcpy_aarch64>
 )

 folly_add_library(
   NAME memcpy-use
   EXCLUDE_FROM_MONOLITH
   SRCS
     FollyMemcpy.cpp
+    $<$<BOOL:${IS_AARCH64_ARCH}>:memcpy_select_aarch64.cpp>
+  DEPS
+    $<$<BOOL:${IS_AARCH64_ARCH}>:folly_external_aor_memcpy_aarch64-use>
+  COMPILE_OPTIONS
+    $<$<BOOL:${IS_AARCH64_ARCH}>:-DFOLLY_MEMCPY_IS_MEMCPY>
 )

 # x86 assembly memcpy implementation (not supported on MSVC)
 if (IS_X86_64_ARCH AND NOT MSVC)
   folly_add_library(
     NAME memcpy_x86
     SRCS
       memcpy.S
@@ -847,23 +855,31 @@ folly_add_library(
   EXPORTED_DEPS
     folly_memset-impl
 )

 folly_add_library(
   NAME memset-impl
   SRCS
     FollyMemset.cpp
+    $<$<BOOL:${IS_AARCH64_ARCH}>:memset_select_aarch64.cpp>
+  DEPS
+    $<$<BOOL:${IS_AARCH64_ARCH}>:folly_external_aor_memset_aarch64>
 )

 folly_add_library(
   NAME memset-use
   EXCLUDE_FROM_MONOLITH
   SRCS
     FollyMemset.cpp
+    $<$<BOOL:${IS_AARCH64_ARCH}>:memset_select_aarch64.cpp>
+  DEPS
+    $<$<BOOL:${IS_AARCH64_ARCH}>:folly_external_aor_memset_aarch64-use>
+  COMPILE_OPTIONS
+    $<$<BOOL:${IS_AARCH64_ARCH}>:-DFOLLY_MEMSET_IS_MEMSET>
 )

 folly_add_library(
   NAME micro_lock
   SRCS
     MicroLock.cpp
   HEADERS
     MicroLock.h
```
