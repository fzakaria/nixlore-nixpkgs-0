From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openbsd.sys, openbsd.stand: fix 7.9 builds
Date: Fri, 14 Aug 2026 03:42:43 +0000
Message-ID: <552510.patch.433d8a1eee30@nixpkgs.nixlore.dev>
In-Reply-To: <552510@nixpkgs.nixlore.dev>
References: <552510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552510/commits/433d8a1eee30471a5ee444c53929b49214b20625
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refresh the initpath patch and fix the kernel and bootloader builds with
current Clang, lld, and objcopy.

Assisted-by: Codex (GPT-5.6-Sol)
---
 .../bsd/openbsd/pkgs/stand/package.nix        | 34 ++++++++++++++++++-
 .../bsd/openbsd/pkgs/sys/initpath.patch       | 31 ++++-------------
 .../bsd/openbsd/pkgs/sys/package.nix          |  2 +-
 3 files changed, 41 insertions(+), 26 deletions(-)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/stand/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/stand/package.nix
index 981539be2d04..4b94d7921ceb 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/stand/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/stand/package.nix
@@ -1,6 +1,7 @@
 {
   mkDerivation,
   stdenv,
+  buildPackages,
   pkgsBuildTarget,
 }:
 
@@ -10,12 +11,41 @@ mkDerivation {
 
   patches = [
     ../sys/initpath.patch
-    ./cmd-buff-size.patch
+    ../cmd-buff-size.patch
   ];
 
   # gcc compat
   postPatch = ''
     find $BSDSRCDIR -name Makefile -print0 | xargs -0 sed -E -i -e 's/-nopie/-no-pie/g'
+
+    # These host utilities require OpenBSD base libraries and are not installed.
+    substituteInPlace $BSDSRCDIR/sys/arch/amd64/stand/Makefile \
+      --replace-fail 'SUBDIR+=rdboot vmboot' ""
+
+    # lld requires an explicit zero image base for boot code linked below its
+    # default image base.
+    substituteInPlace \
+      $BSDSRCDIR/sys/arch/amd64/stand/{mbr,biosboot}/Makefile \
+      --replace-fail '-Ttext 0' '-Ttext 0 --image-base=0'
+    substituteInPlace \
+      $BSDSRCDIR/sys/arch/amd64/stand/{boot,cdboot,pxeboot}/Makefile \
+      --replace-fail '-Ttext $(LINKADDR)' '-Ttext $(LINKADDR) --image-base=0'
+    substituteInPlace $BSDSRCDIR/sys/arch/amd64/stand/cdbr/Makefile \
+      --replace-fail '-Ttext ''${ORG}' '-Ttext ''${ORG} --image-base=0'
+
+    # LLVM objcopy reads the lld-produced ELF image, then GNU objcopy converts
+    # it to the PE format used by EFI.
+    substituteInPlace $BSDSRCDIR/sys/arch/amd64/stand/efiboot/Makefile.common \
+      --replace-fail '    --target=''${OBJFMT} ''${PROG.so} ''${.TARGET}' \
+        '    --input-target=''${INPUTFMT} --output-target=''${OBJFMT} --subsystem=efi-app ''${PROG.so}.elf ''${.TARGET}'
+    sed -i '/^''${PROG}: ''${PROG.so}$/a\	''${LLVM_OBJCOPY} --output-target=''${INPUTFMT} ''${PROG.so} ''${PROG.so}.elf' \
+      $BSDSRCDIR/sys/arch/amd64/stand/efiboot/Makefile.common
+    substituteInPlace $BSDSRCDIR/sys/arch/amd64/stand/efiboot/bootx64/Makefile \
+      --replace-fail 'OBJFMT=		efi-app-x86_64' \
+        $'OBJFMT=\t\tpei-x86-64\nINPUTFMT=\telf64-x86-64'
+    substituteInPlace $BSDSRCDIR/sys/arch/amd64/stand/efiboot/bootia32/Makefile \
+      --replace-fail 'OBJFMT=		efi-app-ia32' \
+        $'OBJFMT=\t\tpei-i386\nINPUTFMT=\telf32-i386'
     substituteInPlace $BSDSRCDIR/sys/arch/*/stand/boot/check-boot.pl --replace-fail /usr/bin/objdump objdump
     substituteInPlace $BSDSRCDIR/sys/arch/*/stand/Makefile --replace-quiet " boot " " " --replace-quiet " fdboot " " "
   '';
@@ -32,6 +62,8 @@ mkDerivation {
     ln -s ${pkgsBuildTarget.binutils}/bin/${pkgsBuildTarget.binutils.targetPrefix}objcopy $TMP/bin/objcopy
     ln -s ${pkgsBuildTarget.binutils}/bin/${pkgsBuildTarget.binutils.targetPrefix}objcopy $TMP/bin/
 
+    export OBJCOPY="${buildPackages.binutils-unwrapped-all-targets}/bin/${stdenv.cc.targetPrefix}objcopy"
+    export LLVM_OBJCOPY="${buildPackages.llvmPackages.llvm}/bin/llvm-objcopy"
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -Wno-pointer-sign"
   '';
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/sys/initpath.patch b/pkgs/os-specific/bsd/openbsd/pkgs/sys/initpath.patch
index d09c1a821cb0..fc0064bc8cfc 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/sys/initpath.patch
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/sys/initpath.patch
@@ -9,23 +9,15 @@ diff --git a/sys/arch/amd64/amd64/machdep.c b/sys/arch/amd64/amd64/machdep.c
 index f58e6c585c1..874f5a74d6d 100644
 --- a/sys/arch/amd64/amd64/machdep.c
 +++ b/sys/arch/amd64/amd64/machdep.c
-@@ -181,6 +181,7 @@ int	physmem;
- u_int64_t	dumpmem_low;
- u_int64_t	dumpmem_high;
+@@ -186,6 +186,7 @@ int	physmem;
  extern int	boothowto;
 +extern char	initpath[MAXPATHLEN];
- int	cpu_class;
  
  paddr_t	dumpmem_paddr;
-@@ -255,6 +256,7 @@ bios_memmap_t	*bios_memmap;
- u_int32_t	bios_cksumlen;
- bios_efiinfo_t	*bios_efiinfo;
- bios_ucode_t	*bios_ucode;
-+char		*passed_init;
+ vaddr_t	dumpmem_vaddr;
+ psize_t	dumpmem_sz;
  
- #if NEFI > 0
- EFI_MEMORY_DESCRIPTOR *mmap;
-@@ -1992,6 +1994,7 @@ getbootinfo(char *bootinfo, int bootinfo_size)
+@@ -1992,6 +1993,7 @@ getbootinfo(char *bootinfo, int bootinfo_size)
  	bios_ddb_t *bios_ddb;
  	bios_bootduid_t *bios_bootduid;
  	bios_bootsr_t *bios_bootsr;
@@ -33,7 +25,7 @@ index f58e6c585c1..874f5a74d6d 100644
  #undef BOOTINFO_DEBUG
  #ifdef BOOTINFO_DEBUG
  	printf("bootargv:");
-@@ -2089,6 +2092,11 @@ getbootinfo(char *bootinfo, int bootinfo_size)
+@@ -2089,6 +2091,11 @@ getbootinfo(char *bootinfo, int bootinfo_size)
  			bios_ucode = (bios_ucode_t *)q->ba_arg;
  			break;
  
@@ -76,16 +68,7 @@ diff --git a/sys/kern/init_main.c b/sys/kern/init_main.c
 index b4816b2e9a0..db412097035 100644
 --- a/sys/kern/init_main.c
 +++ b/sys/kern/init_main.c
-@@ -103,6 +103,8 @@ extern void stoeplitz_init(void);
- #include "vscsi.h"
- #include "softraid.h"
- 
-+#define DEBUG 1
-+
- const char	copyright[] =
- "Copyright (c) 1982, 1986, 1989, 1991, 1993\n"
- "\tThe Regents of the University of California.  All rights reserved.\n"
-@@ -127,6 +129,7 @@ int	db_active = 0;
+@@ -127,6 +127,7 @@ int	db_active = 0;
  int	ncpus =  1;
  int	ncpusfound = 1;			/* number of cpus we find */
  volatile int start_init_exec;		/* semaphore for start_init() */
@@ -93,7 +76,7 @@ index b4816b2e9a0..db412097035 100644
  
  #if !defined(NO_PROPOLICE)
  long	__guard_local __attribute__((section(".openbsd.randomdata")));
-@@ -557,6 +560,7 @@ static char *initpaths[] = {
+@@ -557,6 +558,7 @@ static char *initpaths[] = {
  	"/sbin/init",
  	"/sbin/oinit",
  	"/sbin/init.bak",
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/sys/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/sys/package.nix
index f26545493c02..2d7242180bc4 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/sys/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/sys/package.nix
@@ -31,7 +31,7 @@
       +
         # Clang flags compatibility
         ''
-          find $BSDSRCDIR -name 'Makefile*' -exec sed -E -i -e 's/-fno-ret-protector/-fno-stack-protector/g' -e 's/-nopie/-no-pie/g' {} +
+          find $BSDSRCDIR -name 'Makefile*' -exec sed -E -i -e 's/-fno-ret-protector/-fno-stack-protector/g' -e 's/-fret-clean//g' -e 's/-nopie/-no-pie/g' {} +
           sed -E -i -e 's_^\tinstall.*$_\tinstall bsd ''${out}/bsd_' -e s/update-link// $BSDSRCDIR/sys/arch/*/conf/Makefile.*
         ''
       +
