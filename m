From: "Axel Karjalainen" <axel@axka.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] llvmPackages.compiler-rt-no-libc: fix build for Android
Date: Wed, 06 Aug 2025 15:09:57 +0000
Message-ID: <431477.patch.61964649295a@nixpkgs.nixlore.dev>
In-Reply-To: <431477@nixpkgs.nixlore.dev>
References: <431477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431477/commits/61964649295a200dd681268946e7f4ed450437b9
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llvm/common/compiler-rt/default.nix       |  7 +++-
 .../common/compiler-rt/no-libc-android.patch  | 42 +++++++++++++++++++
 2 files changed, 48 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/llvm/common/compiler-rt/no-libc-android.patch

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index 9ca5815b5c80..b258e0b543a3 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -85,7 +85,12 @@ stdenv.mkDerivation (finalAttrs: {
     url = "https://github.com/llvm/llvm-project/pull/99837/commits/14ae0a660a38e1feb151928a14f35ff0f4487351.patch";
     hash = "sha256-JykABCaNNhYhZQxCvKiBn54DZ5ZguksgCHnpdwWF2no=";
     relative = "compiler-rt";
-  });
+  })
+  ++ lib.optional (!haveLibc && isAndroid) [
+    # Patch to get compiler-rt-no-libc building for Android, being
+    # upstreamed: https://github.com/llvm/llvm-project/pull/152394
+    ./no-libc-android.patch
+  ];
 
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/no-libc-android.patch b/pkgs/development/compilers/llvm/common/compiler-rt/no-libc-android.patch
new file mode 100644
index 000000000000..c085fae29f33
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/no-libc-android.patch
@@ -0,0 +1,42 @@
+diff --git a/lib/builtins/CMakeLists.txt b/lib/builtins/CMakeLists.txt
+index 3ab9240..d6f2f48 100644
+--- a/lib/builtins/CMakeLists.txt
++++ b/lib/builtins/CMakeLists.txt
+@@ -160,7 +160,6 @@ set(GENERIC_SOURCES
+   negvdi2.c
+   negvsi2.c
+   negvti2.c
+-  os_version_check.c
+   paritydi2.c
+   paritysi2.c
+   parityti2.c
+@@ -242,6 +241,7 @@ if(NOT FUCHSIA AND NOT COMPILER_RT_BAREMETAL_BUILD AND NOT COMPILER_RT_GPU_BUILD
+     emutls.c
+     enable_execute_stack.c
+     eprintf.c
++    os_version_check.c
+   )
+ endif()
+ 
+diff --git a/lib/builtins/cpu_model/aarch64.c b/lib/builtins/cpu_model/aarch64.c
+index be002dd..5af475e 100644
+--- a/lib/builtins/cpu_model/aarch64.c
++++ b/lib/builtins/cpu_model/aarch64.c
+@@ -43,7 +43,7 @@ _Bool __aarch64_have_lse_atomics
+ #elif defined(__Fuchsia__)
+ #include "aarch64/hwcap.inc"
+ #include "aarch64/lse_atomics/fuchsia.inc"
+-#elif defined(__ANDROID__)
++#elif defined(__ANDROID__) && __has_include(<sys/system_properties.h>)
+ #include "aarch64/hwcap.inc"
+ #include "aarch64/lse_atomics/android.inc"
+ #elif defined(__linux__) && __has_include(<sys/auxv.h>)
+@@ -73,7 +73,7 @@ struct {
+ #include "aarch64/fmv/freebsd.inc"
+ #elif defined(__Fuchsia__)
+ #include "aarch64/fmv/fuchsia.inc"
+-#elif defined(__ANDROID__)
++#elif defined(__ANDROID__) && __has_include(<sys/system_properties.h>)
+ #include "aarch64/fmv/mrs.inc"
+ #include "aarch64/fmv/android.inc"
+ #elif defined(__linux__) && __has_include(<sys/auxv.h>)
