From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.composable_kernel: fix gfx906 only failure when all ISAs are excluded for target
Date: Sun, 01 Mar 2026 23:46:15 +0000
Message-ID: <495648.patch.0922118ca96d@nixpkgs.nixlore.dev>
In-Reply-To: <495648@nixpkgs.nixlore.dev>
References: <495648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495648/commits/0922118ca96d0d2749fd383f9d1168f7001d487b
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rocm-modules/composable_kernel/base.nix   |  8 +++++--
 .../fix-empty-offload-targets.diff            | 23 +++++++++++++++++++
 2 files changed, 29 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/composable_kernel/fix-empty-offload-targets.diff

diff --git a/pkgs/development/rocm-modules/composable_kernel/base.nix b/pkgs/development/rocm-modules/composable_kernel/base.nix
index 8875a7d4b1b0..739a65528ecf 100644
--- a/pkgs/development/rocm-modules/composable_kernel/base.nix
+++ b/pkgs/development/rocm-modules/composable_kernel/base.nix
@@ -5,7 +5,6 @@
   rocmUpdateScript,
   cmake,
   rocm-cmake,
-  llvm,
   clr,
   rocminfo,
   python3,
@@ -124,7 +123,12 @@ stdenv.mkDerivation (finalAttrs: {
     "-DGOOGLETEST_DIR=${gtest.src}" # Custom linker names
   ];
 
-  # No flags to build selectively it seems...
+  patches = [
+    # Hacky fix for failure for some targets when all targets are selected out
+    # for a non-optional at link time kernel
+    ./fix-empty-offload-targets.diff
+  ];
+
   postPatch =
     # Reduce configure time by preventing thousands of clang-tidy targets being added
     # We will never call them
diff --git a/pkgs/development/rocm-modules/composable_kernel/fix-empty-offload-targets.diff b/pkgs/development/rocm-modules/composable_kernel/fix-empty-offload-targets.diff
new file mode 100644
index 000000000000..d314873ff61b
--- /dev/null
+++ b/pkgs/development/rocm-modules/composable_kernel/fix-empty-offload-targets.diff
@@ -0,0 +1,23 @@
+diff --git a/library/src/tensor_operation_instance/gpu/CMakeLists.txt b/library/src/tensor_operation_instance/gpu/CMakeLists.txt
+index 172f6681b8..d3ddbb2f15 100644
+--- a/library/src/tensor_operation_instance/gpu/CMakeLists.txt
++++ b/library/src/tensor_operation_instance/gpu/CMakeLists.txt
+@@ -154,9 +154,15 @@ function(add_instance_library INSTANCE_NAME)
+                 list(FILTER INST_TARGETS INCLUDE REGEX "gfx12")
+             endif()
+             set(offload_targets)
+-            foreach(target IN LISTS INST_TARGETS)
+-                string(APPEND offload_targets "--offload-arch=${target} ")
+-            endforeach()
++            if(NOT INST_TARGETS)
++                # No valid GPU targets for this source, compile for 90a as fallback
++                # so the add_device…instances and hip_fatbin… symbols still exist
++                set(offload_targets "--offload-arch=gfx90a")
++            else()
++                foreach(target IN LISTS INST_TARGETS)
++                    string(APPEND offload_targets "--offload-arch=${target} ")
++                endforeach()
++            endif()
+             set_source_files_properties(${source} PROPERTIES COMPILE_FLAGS ${offload_targets})
+             list(APPEND INST_OBJ ${source})
+         endforeach()
