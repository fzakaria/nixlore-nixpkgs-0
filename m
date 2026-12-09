From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turingdb: cleanup, fix build
Date: Wed, 09 Dec 2026 22:37:41 +0000
Message-ID: <600062.patch.ce72431fcaa0@nixpkgs.nixlore.dev>
In-Reply-To: <600062@nixpkgs.nixlore.dev>
References: <600062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600062/commits/ce72431fcaa0bb150ef7424046ecd6c765c97b38
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turingdb/gcc15-cstdint.patch | 45 ++++++++++++++++++++
 pkgs/by-name/tu/turingdb/package.nix         | 35 ++++++++++++---
 2 files changed, 74 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/tu/turingdb/gcc15-cstdint.patch

diff --git a/pkgs/by-name/tu/turingdb/gcc15-cstdint.patch b/pkgs/by-name/tu/turingdb/gcc15-cstdint.patch
new file mode 100644
index 000000000000..3fad27b55c09
--- /dev/null
+++ b/pkgs/by-name/tu/turingdb/gcc15-cstdint.patch
@@ -0,0 +1,45 @@
+diff --git a/common/BumpPtrAllocator.cpp b/common/BumpPtrAllocator.cpp
+index 4359cab27..fd946885d 100644
+--- a/common/BumpPtrAllocator.cpp
++++ b/common/BumpPtrAllocator.cpp
+@@ -1,5 +1,6 @@
+ #include "BumpPtrAllocator.h"
+ 
++#include <cstdint>
+ #include <new>
+ #include <stdlib.h>
+ #include <memory>
+diff --git a/common/EnumToString.h b/common/EnumToString.h
+index e85a29fde..98eb25eda 100644
+--- a/common/EnumToString.h
++++ b/common/EnumToString.h
+@@ -2,6 +2,7 @@
+ 
+ #include <algorithm>
+ #include <array>
++#include <cstdint>
+ #include <string_view>
+ 
+ /**
+diff --git a/query/plan/PlanGraphNodeManager.h b/query/plan/PlanGraphNodeManager.h
+index 7e26ea91d..8be7244a1 100644
+--- a/query/plan/PlanGraphNodeManager.h
++++ b/query/plan/PlanGraphNodeManager.h
+@@ -1,5 +1,6 @@
+ #pragma once
+ 
++#include <cstdint>
+ #include <memory>
+ #include <span>
+ #include <vector>
+diff --git a/vector/RandomGenerator.h b/vector/RandomGenerator.h
+index b2725f3da..e1272eb41 100644
+--- a/vector/RandomGenerator.h
++++ b/vector/RandomGenerator.h
+@@ -1,5 +1,6 @@
+ #pragma once
+ 
++#include <cstdint>
+ #include <functional>
+ #include <memory>
+ #include <optional>
diff --git a/pkgs/by-name/tu/turingdb/package.nix b/pkgs/by-name/tu/turingdb/package.nix
index 1cfd1264093f..2480632c1544 100644
--- a/pkgs/by-name/tu/turingdb/package.nix
+++ b/pkgs/by-name/tu/turingdb/package.nix
@@ -58,23 +58,46 @@ turingstdenv.mkDerivation (finalAttrs: {
     '';
   };
 
+  patches = [
+    # Fix build with GCC 15: 'uint8_t' does not name a type
+    ./gcc15-cstdint.patch
+  ];
+
   postPatch = ''
     substituteInPlace storage/dump/DumpConfig.h \
-      --replace-fail HEAD_COMMIT_TIMESTAMP "$(cat $src/HEAD_COMMIT_TIMESTAMP)"
+      --replace-fail \
+        HEAD_COMMIT_TIMESTAMP \
+        "$(cat $src/HEAD_COMMIT_TIMESTAMP)"
 
     substituteInPlace io/parquet/CMakeLists.txt \
-      --replace-fail "Parquet::parquet_static" "Parquet::parquet_shared"
+      --replace-fail \
+        "Parquet::parquet_static" \
+        "Parquet::parquet_shared"
 
     substituteInPlace CMakeLists.txt \
-      --replace-fail 'COMMAND git rev-parse HEAD' 'COMMAND cat HEAD_COMMIT_HASH' \
-      --replace-fail 'COMMAND git show --no-patch --format=%at' 'COMMAND cat HEAD_COMMIT_TIMESTAMP'
+      --replace-fail \
+        'COMMAND git rev-parse HEAD' \
+        'COMMAND cat HEAD_COMMIT_HASH' \
+      --replace-fail \
+        'COMMAND git show --no-patch --format=%at' \
+        'COMMAND cat HEAD_COMMIT_TIMESTAMP'
 
     substituteInPlace tools/turingdb/TuringDBTool.cpp \
-      --replace-fail '"turingdb", "1.0"' '"turingdb", "${finalAttrs.version}"'
+      --replace-fail \
+        '"turingdb", "1.0"' \
+        '"turingdb", "${finalAttrs.version}"'
 
     for dir in test samples regress fuzz examples; do
-      substituteInPlace CMakeLists.txt --replace-fail "add_subdirectory($dir)" ""
+      substituteInPlace CMakeLists.txt \
+        --replace-fail "add_subdirectory($dir)" ""
     done
+  ''
+  # Python 3.14's pyconfig.h redefines _POSIX_C_SOURCE/_XOPEN_SOURCE, which fails with -Werror
+  + ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        '-Wall -Werror' \
+        '-Wall'
   '';
 
   strictDeps = true;
