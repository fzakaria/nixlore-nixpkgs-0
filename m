From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.amneziawg: 1.0.20251019 -> 1.0.20260322
Date: Mon, 20 Apr 2026 08:08:12 +0000
Message-ID: <511677.patch.a934bac4701b@nixpkgs.nixlore.dev>
In-Reply-To: <511677@nixpkgs.nixlore.dev>
References: <511677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511677/commits/a934bac4701b22cca031b34851c0440128cbdc18
X-GitHub-Login: dankmolot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Include not-yet-merged patch to fix aarch64-linux builds.

(cherry picked from commit 96f8c1e837f6f8ffd14304720c2e4ce89841b1fd)
---
 pkgs/os-specific/linux/amneziawg/default.nix  | 19 +++--
 .../linux/amneziawg/neon-619.patch            | 74 +++++++++++++++++++
 2 files changed, 85 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/os-specific/linux/amneziawg/neon-619.patch

diff --git a/pkgs/os-specific/linux/amneziawg/default.nix b/pkgs/os-specific/linux/amneziawg/default.nix
index cb64a8bc7772..b3fb2bb4a566 100644
--- a/pkgs/os-specific/linux/amneziawg/default.nix
+++ b/pkgs/os-specific/linux/amneziawg/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  srcOnly,
   kernel,
   kernelModuleMakeFlags,
   nix-update-script,
@@ -10,28 +9,32 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "amneziawg";
-  version = "1.0.20251009";
+  version = "1.0.20260322";
 
   src = fetchFromGitHub {
     owner = "amnezia-vpn";
     repo = "amneziawg-linux-kernel-module";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OcMlwXOwjxLqHkAQHSwDigK6wuOFCSzoE5spVwybN1M=";
+    hash = "sha256-Y6TETOo5oAr3ZtqsJX909zm38rXq+1fAXiRFSt+g2Gw=";
   };
 
+  patches = [
+    # fix aarch64-linux builds with NEON
+    # upstream PR: https://github.com/amnezia-vpn/amneziawg-linux-kernel-module/pull/159
+    ./neon-619.patch
+  ];
+
   sourceRoot = "${finalAttrs.src.name}/src";
   hardeningDisable = [ "pic" ];
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
   buildFlags = [
-    "apply-patches"
     "module"
   ];
 
-  makeFlags =
-    kernelModuleMakeFlags
-    ++ [ "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" ]
-    ++ lib.optional (lib.versionAtLeast kernel.version "5.6") "KERNEL_SOURCE_DIR=${srcOnly kernel}";
+  makeFlags = kernelModuleMakeFlags ++ [
+    "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+  ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/os-specific/linux/amneziawg/neon-619.patch b/pkgs/os-specific/linux/amneziawg/neon-619.patch
new file mode 100644
index 000000000000..7daac1ecd873
--- /dev/null
+++ b/pkgs/os-specific/linux/amneziawg/neon-619.patch
@@ -0,0 +1,74 @@
+--- a/compat/simd/include/linux/simd.h
++++ b/compat/simd/include/linux/simd.h
+@@ -18,31 +18,42 @@ typedef enum {
+ 	HAVE_NO_SIMD = 1 << 0,
+ 	HAVE_FULL_SIMD = 1 << 1,
+ 	HAVE_SIMD_IN_USE = 1 << 31
++} simd_state_t;
++
++typedef struct {
++	simd_state_t state;
++#if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 19, 0) && defined(CONFIG_KERNEL_MODE_NEON)
++	struct user_fpsimd_state kstate;
++#endif
+ } simd_context_t;
+ 
+ #define DONT_USE_SIMD ((simd_context_t []){ HAVE_NO_SIMD })
+ 
+ static inline void simd_get(simd_context_t *ctx)
+ {
+-	*ctx = !IS_ENABLED(CONFIG_PREEMPT_RT) && !IS_ENABLED(CONFIG_PREEMPT_RT_BASE) && may_use_simd() ? HAVE_FULL_SIMD : HAVE_NO_SIMD;
++	ctx->state = !IS_ENABLED(CONFIG_PREEMPT_RT) && !IS_ENABLED(CONFIG_PREEMPT_RT_BASE) && may_use_simd() ? HAVE_FULL_SIMD : HAVE_NO_SIMD;
+ }
+ 
+ static inline void simd_put(simd_context_t *ctx)
+ {
+ #if defined(CONFIG_X86_64)
+-	if (*ctx & HAVE_SIMD_IN_USE)
++	if (ctx->state & HAVE_SIMD_IN_USE)
+ 		kernel_fpu_end();
+ #elif defined(CONFIG_KERNEL_MODE_NEON)
+-	if (*ctx & HAVE_SIMD_IN_USE)
++	if (ctx->state & HAVE_SIMD_IN_USE)
++#if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 19, 0)
++		kernel_neon_end(&ctx->kstate);
++#else
+ 		kernel_neon_end();
+ #endif
+-	*ctx = HAVE_NO_SIMD;
++#endif
++	ctx->state = HAVE_NO_SIMD;
+ }
+ 
+ static inline bool simd_relax(simd_context_t *ctx)
+ {
+ #ifdef CONFIG_PREEMPT
+-	if ((*ctx & HAVE_SIMD_IN_USE) && need_resched()) {
++	if ((ctx->state & HAVE_SIMD_IN_USE) && need_resched()) {
+ 		simd_put(ctx);
+ 		simd_get(ctx);
+ 		return true;
+@@ -53,16 +64,20 @@ static inline bool simd_relax(simd_context_t *ctx)
+ 
+ static __must_check inline bool simd_use(simd_context_t *ctx)
+ {
+-	if (!(*ctx & HAVE_FULL_SIMD))
++	if (!(ctx->state & HAVE_FULL_SIMD))
+ 		return false;
+-	if (*ctx & HAVE_SIMD_IN_USE)
++	if (ctx->state & HAVE_SIMD_IN_USE)
+ 		return true;
+ #if defined(CONFIG_X86_64)
+ 	kernel_fpu_begin();
+ #elif defined(CONFIG_KERNEL_MODE_NEON)
++#if LINUX_VERSION_CODE > KERNEL_VERSION(6, 19, 0)
++	kernel_neon_begin(&ctx->kstate);
++#else
+ 	kernel_neon_begin();
+ #endif
+-	*ctx |= HAVE_SIMD_IN_USE;
++#endif
++	ctx->state |= HAVE_SIMD_IN_USE;
+ 	return true;
+ }
+ 
