From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] libcpuid: HACK: Add patch for exec_cpuid for x32
Date: Sat, 20 Jun 2026 14:27:21 +0000
Message-ID: <533626.patch.cf8bd13b8763@nixpkgs.nixlore.dev>
In-Reply-To: <533626@nixpkgs.nixlore.dev>
References: <533626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533626/commits/cf8bd13b876322b392a3e48256c39980672f01eb
X-GitHub-Login: zwang20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcpuid/exec_cpuid-x32.patch | 66 +++++++++++++++++++
 pkgs/by-name/li/libcpuid/package.nix          |  5 ++
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/li/libcpuid/exec_cpuid-x32.patch

diff --git a/pkgs/by-name/li/libcpuid/exec_cpuid-x32.patch b/pkgs/by-name/li/libcpuid/exec_cpuid-x32.patch
new file mode 100644
index 000000000000..80c4781b9c6e
--- /dev/null
+++ b/pkgs/by-name/li/libcpuid/exec_cpuid-x32.patch
@@ -0,0 +1,66 @@
+diff --git a/libcpuid/asm-bits.c b/libcpuid/asm-bits.c
+index fb9be74..7c7cec7 100644
+--- a/libcpuid/asm-bits.c
++++ b/libcpuid/asm-bits.c
+@@ -84,57 +84,10 @@ int cpuid_exists_by_eflags(void)
+ void exec_cpuid(uint32_t *regs)
+ {
+ #  if defined(COMPILER_GCC) || defined(COMPILER_CLANG)
+-#	ifdef PLATFORM_X64
+-	__asm __volatile(
+-		"	mov	%0,	%%rdi\n"
+-
+-		"	push	%%rbx\n"
+-		"	push	%%rcx\n"
+-		"	push	%%rdx\n"
+-
+-		"	mov	(%%rdi),	%%eax\n"
+-		"	mov	4(%%rdi),	%%ebx\n"
+-		"	mov	8(%%rdi),	%%ecx\n"
+-		"	mov	12(%%rdi),	%%edx\n"
+-
+-		"	cpuid\n"
+-
+-		"	movl	%%eax,	(%%rdi)\n"
+-		"	movl	%%ebx,	4(%%rdi)\n"
+-		"	movl	%%ecx,	8(%%rdi)\n"
+-		"	movl	%%edx,	12(%%rdi)\n"
+-		"	pop	%%rdx\n"
+-		"	pop	%%rcx\n"
+-		"	pop	%%rbx\n"
+-		:
+-		:"m"(regs)
+-		:"memory", "eax", "rdi"
+-	);
+-#	elif defined(PLATFORM_X86)
+-	__asm __volatile(
+-		"	mov	%0,	%%edi\n"
+-
+-		"	push	%%ebx\n"
+-		"	push	%%ecx\n"
+-		"	push	%%edx\n"
+-
+-		"	mov	(%%edi),	%%eax\n"
+-		"	mov	4(%%edi),	%%ebx\n"
+-		"	mov	8(%%edi),	%%ecx\n"
+-		"	mov	12(%%edi),	%%edx\n"
+-
+-		"	cpuid\n"
+-
+-		"	mov	%%eax,	(%%edi)\n"
+-		"	mov	%%ebx,	4(%%edi)\n"
+-		"	mov	%%ecx,	8(%%edi)\n"
+-		"	mov	%%edx,	12(%%edi)\n"
+-		"	pop	%%edx\n"
+-		"	pop	%%ecx\n"
+-		"	pop	%%ebx\n"
+-		:
+-		:"m"(regs)
+-		:"memory", "eax", "edi"
++#	if defined(PLATFORM_X86) || defined(PLATFORM_X64)
++	__asm __volatile (
++		"cpuid"
++		: "+a"(regs[0]), "+b"(regs[1]), "+c"(regs[2]), "+d"(regs[3])::
+ 	);
+ #	else
+ 	UNUSED(regs);
diff --git a/pkgs/by-name/li/libcpuid/package.nix b/pkgs/by-name/li/libcpuid/package.nix
index 152ffeddfae7..3893519a06ac 100644
--- a/pkgs/by-name/li/libcpuid/package.nix
+++ b/pkgs/by-name/li/libcpuid/package.nix
@@ -16,6 +16,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-+/TTlGk1ePPTHrSTSZmPHT2h3gKs9ouCF4ElvLWHF/g=";
   };
 
+  # https://github.com/anrieff/libcpuid/pull/209
+  patches = lib.optionals stdenv.hostPlatform.isX32 [
+    ./exec_cpuid-x32.patch
+  ];
+
   nativeBuildInputs = [ autoreconfHook ];
 
   outputs = [
