From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] intel-llvm: fix for emhash 1.3.0
Date: Wed, 04 Nov 2026 22:17:08 +0000
Message-ID: <583342.patch.8d46e5c42252@nixpkgs.nixlore.dev>
In-Reply-To: <583342@nixpkgs.nixlore.dev>
References: <583342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583342/commits/8d46e5c4225299b41898a3dd703d39fac30ea39c
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../in/intel-llvm/emhash-include-prefix.patch | 52 +++++++++++++++++++
 pkgs/by-name/in/intel-llvm/unwrapped.nix      |  3 ++
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/in/intel-llvm/emhash-include-prefix.patch

diff --git a/pkgs/by-name/in/intel-llvm/emhash-include-prefix.patch b/pkgs/by-name/in/intel-llvm/emhash-include-prefix.patch
new file mode 100644
index 000000000000..a3e328358108
--- /dev/null
+++ b/pkgs/by-name/in/intel-llvm/emhash-include-prefix.patch
@@ -0,0 +1,52 @@
+diff --git a/sycl/source/detail/device_kernel_info.hpp b/sycl/source/detail/device_kernel_info.hpp
+index 9408d906946e..01e08d75e53d 100644
+--- a/sycl/source/detail/device_kernel_info.hpp
++++ b/sycl/source/detail/device_kernel_info.hpp
+@@ -9,7 +9,7 @@
+ 
+ #include <detail/hashers.hpp>
+ #include <detail/kernel_arg_mask.hpp>
+-#include <hash_table8.hpp>
++#include <emhash/hash_table8.hpp>
+ #include <sycl/detail/compile_time_kernel_info.hpp>
+ #include <sycl/detail/spinlock.hpp>
+ #include <sycl/detail/ur.hpp>
+diff --git a/sycl/source/detail/unordered_multimap.hpp b/sycl/source/detail/unordered_multimap.hpp
+index e96d718708d1..4d495ed06540 100644
+--- a/sycl/source/detail/unordered_multimap.hpp
++++ b/sycl/source/detail/unordered_multimap.hpp
+@@ -7,7 +7,7 @@
+ //===--------------------------------------------------------------===//
+ #pragma once
+ #include <detail/hashers.hpp>
+-#include <hash_table8.hpp>
++#include <emhash/hash_table8.hpp>
+ 
+ #include <utility>
+ #include <vector>
+diff --git a/xptifw/include/xpti_string_table.hpp b/xptifw/include/xpti_string_table.hpp
+index 5dac772c1642..86797082b2f5 100644
+--- a/xptifw/include/xpti_string_table.hpp
++++ b/xptifw/include/xpti_string_table.hpp
+@@ -8,7 +8,7 @@
+ #include "parallel_hashmap/phmap.h"
+ #include "spin_lock.hpp"
+ #include "xpti/xpti_data_types.h"
+-#include <hash_table7.hpp>
++#include <emhash/hash_table7.hpp>
+ 
+ #include <atomic>
+ #include <unordered_map>
+diff --git a/xptifw/src/xpti_trace_framework.cpp b/xptifw/src/xpti_trace_framework.cpp
+index 297acc90ae99..7e6197f743e7 100644
+--- a/xptifw/src/xpti_trace_framework.cpp
++++ b/xptifw/src/xpti_trace_framework.cpp
+@@ -20,7 +20,7 @@
+ #include "xpti_int64_hash_table.hpp"
+ #include "xpti_object_table.hpp"
+ #include "xpti_string_table.hpp"
+-#include <hash_table7.hpp>
++#include <emhash/hash_table7.hpp>
+ 
+ #include <algorithm>
+ #include <array>
diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
index aa9a359b6c81..6c7164ca1184 100644
--- a/pkgs/by-name/in/intel-llvm/unwrapped.nix
+++ b/pkgs/by-name/in/intel-llvm/unwrapped.nix
@@ -171,6 +171,9 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/intel/llvm/commit/1e92a880fb2d85dfcd0046443cb938ccf4280049.patch";
       hash = "sha256-JH5HUYvJFv2cdyNdDMi+46iR9gWuSij+mvPbdwPWr2E=";
     })
+    # emhash >= 1.2.0 installs its headers under include/emhash/.
+    # Upstream PR: https://github.com/intel/llvm/pull/23801
+    ./emhash-include-prefix.patch
   ];
 
   postPatch = ''
