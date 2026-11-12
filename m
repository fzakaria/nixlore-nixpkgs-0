From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: Fix building for powerpc64[le]-linux
Date: Thu, 12 Nov 2026 21:56:52 +0000
Message-ID: <587397.patch.0b98d2d75cf8@nixpkgs.nixlore.dev>
In-Reply-To: <587397@nixpkgs.nixlore.dev>
References: <587397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587397/commits/0b98d2d75cf8d62f0873088e5cc454509f119ac9
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We build inside of dev, so architectures with uncompressed vmlinux as their build target (e.g. powerpc64[le]-linux)
need to be *perfectly free* of debug information, otherwise we get a cyclic dependency between outputs.

This ports some things from x86/riscv archs to powerpc, to get debuginfo-free purgatory & vDSOs.
---
 .../6.1-powerpc-strip-embedded-ELFs.patch     |  93 ++++++++++++++++
 .../6.18-powerpc-strip-embedded-ELFs.patch    | 100 ++++++++++++++++++
 pkgs/os-specific/linux/kernel/build.nix       |  16 ++-
 3 files changed, 206 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/os-specific/linux/kernel/6.1-powerpc-strip-embedded-ELFs.patch
 create mode 100644 pkgs/os-specific/linux/kernel/6.18-powerpc-strip-embedded-ELFs.patch

diff --git a/pkgs/os-specific/linux/kernel/6.1-powerpc-strip-embedded-ELFs.patch b/pkgs/os-specific/linux/kernel/6.1-powerpc-strip-embedded-ELFs.patch
new file mode 100644
index 000000000000..72cddaab6289
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/6.1-powerpc-strip-embedded-ELFs.patch
@@ -0,0 +1,93 @@
+diff '--color=auto' -ruN a/arch/powerpc/kernel/Makefile b/arch/powerpc/kernel/Makefile
+--- a/arch/powerpc/kernel/Makefile	2026-11-06 19:15:59.000000000 +0100
++++ b/arch/powerpc/kernel/Makefile	2026-11-20 22:44:55.199869783 +0100
+@@ -222,8 +222,12 @@
+ clean-files := vmlinux.lds
+ 
+ # Force dependency (incbin is bad)
+-$(obj)/vdso32_wrapper.o : $(obj)/vdso/vdso32.so.dbg
+-$(obj)/vdso64_wrapper.o : $(obj)/vdso/vdso64.so.dbg
++$(obj)/vdso32_wrapper.o : $(obj)/vdso/vdso32.so
++$(obj)/vdso64_wrapper.o : $(obj)/vdso/vdso64.so
++
++$(obj)/vdso/vdso%.so :
++	$(Q)$(MAKE) \
++		$(build)=arch/powerpc/kernel/vdso $@
+ 
+ # for cleaning
+ subdir- += vdso
+diff '--color=auto' -ruN a/arch/powerpc/kernel/vdso/.gitignore b/arch/powerpc/kernel/vdso/.gitignore
+--- a/arch/powerpc/kernel/vdso/.gitignore	2026-11-06 19:15:59.000000000 +0100
++++ b/arch/powerpc/kernel/vdso/.gitignore	2026-11-20 22:45:23.328416974 +0100
+@@ -1,5 +1,7 @@
+ # SPDX-License-Identifier: GPL-2.0-only
+ vdso32.lds
++vdso32.so
+ vdso32.so.dbg
+ vdso64.lds
++vdso64.so
+ vdso64.so.dbg
+diff '--color=auto' -ruN a/arch/powerpc/kernel/vdso/Makefile b/arch/powerpc/kernel/vdso/Makefile
+--- a/arch/powerpc/kernel/vdso/Makefile	2026-11-06 19:15:59.000000000 +0100
++++ b/arch/powerpc/kernel/vdso/Makefile	2026-11-20 22:46:34.573796183 +0100
+@@ -25,9 +25,9 @@
+     VDSOCC := $(CC)
+ endif
+ 
+-targets := $(obj-vdso32) vdso32.so.dbg vgettimeofday-32.o
++targets := $(obj-vdso32) vdso32.so vdso32.so.dbg vgettimeofday-32.o
+ obj-vdso32 := $(addprefix $(obj)/, $(obj-vdso32))
+-targets += $(obj-vdso64) vdso64.so.dbg vgettimeofday-64.o
++targets += $(obj-vdso64) vdso64.so vdso64.so.dbg vgettimeofday-64.o
+ obj-vdso64 := $(addprefix $(obj)/, $(obj-vdso64))
+ 
+ GCOV_PROFILE := n
+@@ -77,6 +77,10 @@
+ $(obj)/vdso64.so.dbg: $(src)/vdso64.lds $(obj-vdso64) $(obj)/vgettimeofday-64.o FORCE
+ 	$(call if_changed,vdso64ld_and_check)
+ 
++$(obj)/%.so: OBJCOPYFLAGS := -S --remove-section __ex_table
++$(obj)/%.so: $(obj)/%.so.dbg FORCE
++	$(call if_changed,objcopy)
++
+ # assembly rules for the .S files
+ $(obj-vdso32): %-32.o: %.S FORCE
+ 	$(call if_changed_dep,vdso32as)
+diff '--color=auto' -ruN a/arch/powerpc/kernel/vdso32_wrapper.S b/arch/powerpc/kernel/vdso32_wrapper.S
+--- a/arch/powerpc/kernel/vdso32_wrapper.S	2026-11-06 19:15:59.000000000 +0100
++++ b/arch/powerpc/kernel/vdso32_wrapper.S	2026-11-20 22:46:47.253912525 +0100
+@@ -7,7 +7,7 @@
+ 	.globl vdso32_start, vdso32_end
+ 	.balign PAGE_SIZE
+ vdso32_start:
+-	.incbin "arch/powerpc/kernel/vdso/vdso32.so.dbg"
++	.incbin "arch/powerpc/kernel/vdso/vdso32.so"
+ 	.balign PAGE_SIZE
+ vdso32_end:
+ 
+diff '--color=auto' -ruN a/arch/powerpc/kernel/vdso64_wrapper.S b/arch/powerpc/kernel/vdso64_wrapper.S
+--- a/arch/powerpc/kernel/vdso64_wrapper.S	2026-11-06 19:15:59.000000000 +0100
++++ b/arch/powerpc/kernel/vdso64_wrapper.S	2026-11-20 22:47:03.834328726 +0100
+@@ -7,7 +7,7 @@
+ 	.globl vdso64_start, vdso64_end
+ 	.balign PAGE_SIZE
+ vdso64_start:
+-	.incbin "arch/powerpc/kernel/vdso/vdso64.so.dbg"
++	.incbin "arch/powerpc/kernel/vdso/vdso64.so"
+ 	.balign PAGE_SIZE
+ vdso64_end:
+ 
+diff '--color=auto' -ruN a/arch/powerpc/purgatory/Makefile b/arch/powerpc/purgatory/Makefile
+--- a/arch/powerpc/purgatory/Makefile	2026-11-06 19:15:59.000000000 +0100
++++ b/arch/powerpc/purgatory/Makefile	2026-11-20 22:47:34.306929448 +0100
+@@ -8,7 +8,9 @@
+ # When profile-guided optimization is enabled, llvm emits two different
+ # overlapping text sections, which is not supported by kexec. Remove profile
+ # optimization flags.
+-KBUILD_CFLAGS := $(filter-out -fprofile-sample-use=% -fprofile-use=%,$(KBUILD_CFLAGS))
++KBUILD_CFLAGS := $(filter-out -fprofile-sample-use=% -fprofile-use=%,$(KBUILD_CFLAGS)) -g0
++
++asflags-remove-y += $(foreach x, -g -gdwarf-4 -gdwarf-5, $(x) -Wa,$(x))
+ 
+ LDFLAGS_purgatory.ro := -e purgatory_start -r --no-undefined
+ 
diff --git a/pkgs/os-specific/linux/kernel/6.18-powerpc-strip-embedded-ELFs.patch b/pkgs/os-specific/linux/kernel/6.18-powerpc-strip-embedded-ELFs.patch
new file mode 100644
index 000000000000..4ac3580fefed
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/6.18-powerpc-strip-embedded-ELFs.patch
@@ -0,0 +1,100 @@
+diff --git a/arch/powerpc/kernel/Makefile b/arch/powerpc/kernel/Makefile
+index 7bf6b16b2d93..1dae989e826e 100644
+--- a/arch/powerpc/kernel/Makefile
++++ b/arch/powerpc/kernel/Makefile
+@@ -213,8 +213,12 @@ targets += prom_init_check
+ clean-files := vmlinux.lds
+ 
+ # Force dependency (incbin is bad)
+-$(obj)/vdso32_wrapper.o : $(obj)/vdso/vdso32.so.dbg
+-$(obj)/vdso64_wrapper.o : $(obj)/vdso/vdso64.so.dbg
++$(obj)/vdso32_wrapper.o : $(obj)/vdso/vdso32.so
++$(obj)/vdso64_wrapper.o : $(obj)/vdso/vdso64.so
++
++$(obj)/vdso/vdso%.so :
++	$(Q)$(MAKE) \
++		$(build)=arch/powerpc/kernel/vdso $@
+ 
+ # for cleaning
+ subdir- += vdso
+diff --git a/arch/powerpc/kernel/vdso/.gitignore b/arch/powerpc/kernel/vdso/.gitignore
+index dd9bdd67758b..0fce53337d80 100644
+--- a/arch/powerpc/kernel/vdso/.gitignore
++++ b/arch/powerpc/kernel/vdso/.gitignore
+@@ -1,5 +1,7 @@
+ # SPDX-License-Identifier: GPL-2.0-only
+ vdso32.lds
++vdso32.so
+ vdso32.so.dbg
+ vdso64.lds
++vdso64.so
+ vdso64.so.dbg
+diff --git a/arch/powerpc/kernel/vdso/Makefile b/arch/powerpc/kernel/vdso/Makefile
+index 0d1a49529885..fd230bed94db 100644
+--- a/arch/powerpc/kernel/vdso/Makefile
++++ b/arch/powerpc/kernel/vdso/Makefile
+@@ -33,10 +33,10 @@ else
+     VDSOCC := $(CC)
+ endif
+ 
+-targets := $(obj-vdso32) vdso32.so.dbg vgettimeofday-32.o vgetrandom-32.o
++targets := $(obj-vdso32) vdso32.so vdso32.so.dbg vgettimeofday-32.o vgetrandom-32.o
+ targets += crtsavres-32.o
+ obj-vdso32 := $(addprefix $(obj)/, $(obj-vdso32))
+-targets += $(obj-vdso64) vdso64.so.dbg vgettimeofday-64.o vgetrandom-64.o
++targets += $(obj-vdso64) vdso64.so vdso64.so.dbg vgettimeofday-64.o vgetrandom-64.o
+ obj-vdso64 := $(addprefix $(obj)/, $(obj-vdso64))
+ 
+ ccflags-y := -fno-common -fno-builtin -DBUILD_VDSO
+@@ -87,6 +87,10 @@ $(obj)/vdso32.so.dbg: $(obj)/vdso32.lds $(obj-vdso32) $(obj)/vgettimeofday-32.o
+ $(obj)/vdso64.so.dbg: $(obj)/vdso64.lds $(obj-vdso64) $(obj)/vgettimeofday-64.o $(obj)/vgetrandom-64.o FORCE
+ 	$(call if_changed,vdso64ld_and_check)
+ 
++$(obj)/%.so: OBJCOPYFLAGS := -S --remove-section __ex_table
++$(obj)/%.so: $(obj)/%.so.dbg FORCE
++	$(call if_changed,objcopy)
++
+ # assembly rules for the .S files
+ $(obj-vdso32): %-32.o: %.S FORCE
+ 	$(call if_changed_dep,vdso32as)
+diff --git a/arch/powerpc/kernel/vdso32_wrapper.S b/arch/powerpc/kernel/vdso32_wrapper.S
+index 20bca3548b44..63f7f1163270 100644
+--- a/arch/powerpc/kernel/vdso32_wrapper.S
++++ b/arch/powerpc/kernel/vdso32_wrapper.S
+@@ -7,7 +7,7 @@
+ 	.globl vdso32_start, vdso32_end
+ 	.balign PAGE_SIZE
+ vdso32_start:
+-	.incbin "arch/powerpc/kernel/vdso/vdso32.so.dbg"
++	.incbin "arch/powerpc/kernel/vdso/vdso32.so"
+ 	.balign PAGE_SIZE
+ vdso32_end:
+ 
+diff --git a/arch/powerpc/kernel/vdso64_wrapper.S b/arch/powerpc/kernel/vdso64_wrapper.S
+index 1912936fa227..4a5b55bf39a6 100644
+--- a/arch/powerpc/kernel/vdso64_wrapper.S
++++ b/arch/powerpc/kernel/vdso64_wrapper.S
+@@ -7,7 +7,7 @@
+ 	.globl vdso64_start, vdso64_end
+ 	.balign PAGE_SIZE
+ vdso64_start:
+-	.incbin "arch/powerpc/kernel/vdso/vdso64.so.dbg"
++	.incbin "arch/powerpc/kernel/vdso/vdso64.so"
+ 	.balign PAGE_SIZE
+ vdso64_end:
+ 
+diff --git a/arch/powerpc/purgatory/Makefile b/arch/powerpc/purgatory/Makefile
+index e9890085953e..a3dd04a7e9f3 100644
+--- a/arch/powerpc/purgatory/Makefile
++++ b/arch/powerpc/purgatory/Makefile
+@@ -5,7 +5,9 @@ targets += trampoline_$(BITS).o purgatory.ro
+ # When profile-guided optimization is enabled, llvm emits two different
+ # overlapping text sections, which is not supported by kexec. Remove profile
+ # optimization flags.
+-KBUILD_CFLAGS := $(filter-out -fprofile-sample-use=% -fprofile-use=%,$(KBUILD_CFLAGS))
++KBUILD_CFLAGS := $(filter-out -fprofile-sample-use=% -fprofile-use=%,$(KBUILD_CFLAGS)) -g0
++
++asflags-remove-y += $(foreach x, -g -gdwarf-4 -gdwarf-5, $(x) -Wa,$(x))
+ 
+ LDFLAGS_purgatory.ro := -e purgatory_start -r --no-undefined
+ 
diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 03b32b17ba74..8c9237d5f923 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -219,10 +219,20 @@ lib.makeOverridable (
 
     patches =
       # kernelPatches can contain config changes and no actual patch
-      lib.filter (p: p != null) (map (p: p.patch) kernelPatches)
-      # Required for deterministic builds along with some postPatch magic.
-      ++ [
+      lib.filter (p: p != null) (map (p: p.patch) kernelPatches) ++ [
+        # Required for deterministic builds along with some postPatch magic.
         ./randstruct-provide-seed-5.19.patch
+
+        # We build inside of $dev, so architectures with uncompressed vmlinux as their build target (e.g. powerpc64[le]-linux)
+        # need to be *perfectly free* of debug information, otherwise we get a cyclic dependency between outputs.
+        # This ports some things from x86/riscv archs to powerpc, to get debuginfo-free purgatory & vDSOs.
+        # TODO: Should be submitted to LKML. *I* am not touching that place...
+        (
+          if (lib.versionOlder version "6.18") then
+            ./6.1-powerpc-strip-embedded-ELFs.patch
+          else
+            ./6.18-powerpc-strip-embedded-ELFs.patch
+        )
       ];
 
     buildFlags = [
