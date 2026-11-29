From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: 2.42-113 -> 2.42-118; fix CVE-2026-126765, CVE-2026-124024
Date: Sun, 29 Nov 2026 23:11:07 +0000
Message-ID: <595279.patch.e262521c9b90@nixpkgs.nixlore.dev>
In-Reply-To: <595279@nixpkgs.nixlore.dev>
References: <595279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595279/commits/e262521c9b901b535fc8623f21ed3cba75edad45
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/glibc/2.42-master.patch         | 1183 +++++++++++++++++
 pkgs/development/libraries/glibc/common.nix   |    4 +-
 2 files changed, 1185 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glibc/2.42-master.patch b/pkgs/development/libraries/glibc/2.42-master.patch
index 5dca9b096e04..e15792d8b372 100644
--- a/pkgs/development/libraries/glibc/2.42-master.patch
+++ b/pkgs/development/libraries/glibc/2.42-master.patch
@@ -15171,3 +15171,1186 @@ index 7491e47ee6..53ea1a8863 100644
    return 0;
  }
  
+
+commit b19bfea3d9320d797bc15f552ce7665c8fb3287d
+Author: Adhemerval Zanella <adhemerval.zanella@linaro.org>
+Date:   Mon Sep 28 10:00:00 2026 -0300
+
+    elf: Consume hex arguments in _dl_exception_create_format length pass
+    
+    The problem was latent, where the only existing caller that uses a hex
+    conversion (the static TLS exhaustion message in
+    _dl_allocate_static_tls) places %zx last.
+    
+    Consume the argument for each hex conversion, and add tests with a %s
+    after %x, %lx and %zx.
+    
+    Checked on x86_64-linux-gnu, powerpc-linux-gnu, powerpc64-linux-gnu,
+    and powerpc64le-linux-gnu.
+    
+    Reviewed-by: Florian Weimer <fweimer@redhat.com>
+    (cherry picked from commit 7159ab34a59b2698665245369d68d4db8855bc09)
+
+diff --git a/elf/dl-exception.c b/elf/dl-exception.c
+index 3bdb69662a..29f4b10147 100644
+--- a/elf/dl-exception.c
++++ b/elf/dl-exception.c
+@@ -130,12 +130,14 @@ _dl_exception_create_format (struct dl_exception *exception, const char *objname
+ 	    case 'z':
+ 	      if (p[1] == 'x')
+ 		{
++		  va_arg (ap, unsigned long int);
+ 		  length += LONG_WIDTH / 4;
+ 		  ++p;
+ 		  break;
+ 		}
+ 	      /* Fall through.  */
+ 	    case 'x':
++	      va_arg (ap, unsigned int);
+ 	      length += INT_WIDTH / 4;
+ 	      break;
+             default:
+diff --git a/elf/tst-create_format1.c b/elf/tst-create_format1.c
+index 9a36f7b479..0ea0fc4ec0 100644
+--- a/elf/tst-create_format1.c
++++ b/elf/tst-create_format1.c
+@@ -90,6 +90,11 @@ do_test (void)
+   TEST_LONG ("fffffffe",      "test", "%zx",      (size_t)~1ul);
+   TEST_LONG ("fffffffe-test", "test", "%zx-test", (size_t)~1ul);
+ 
++  TEST ("0000007b-test",       NULL, "%x-%s",       123, "test");
++  TEST ("0000007b-test-000001c8", NULL, "%x-%s-%x", 123, "test", 456);
++  TEST_LONG ("fffffffd-test",  NULL, "%lx-%s",      (long int)~2ul, "test");
++  TEST_LONG ("fffffffe-test",  NULL, "%zx-%s",      (size_t)~1ul, "test");
++
+   struct support_capture_subprocess result;
+   result = support_capture_subprocess (do_test_invalid_conversion, NULL);
+   support_capture_subprocess_check (&result, "dl-exception",
+
+commit 5e6f09d0a393ef01d3ecf35e07c3e9bd7fff528d
+Author: Adhemerval Zanella <adhemerval.zanella@linaro.org>
+Date:   Wed Aug 19 11:29:58 2026 +0200
+
+    powerpc: Fix stack buffer overflow in loader error messages (bug 34541)
+    
+    Use _dl_exception_create_format instead string operation on a fixed
+    buffer, which allocates a message of the exact size.
+    
+    The powerpc32 and powerpc64 _dl_reloc_overflow implementations
+    are consolidated and the powerpc32 message now says "reloc at" instead
+    of "relocation at" (as on powerpc64).
+    
+    The new tst-reloc-overflow and tst-localentry (powerpc64le) tests load a
+    module that must be rejected because of an out of range R_PPC*_ADDR16
+    relocation, or because of a PLT call optimized with --plt-localentry
+    that resolves to a function with a non-zero local entry point.  Both use
+    a symbol name of more than 8 KiB, and check that dlerror reports it.
+    tst-localentry-mod is built with -mno-pcrel, since ld does not apply the
+    localentry optimization to PC-relative calls.
+    
+    Checked on powerpc-linux-gnu, powerpc64-linux-gnu, and
+    powerpc64le-linux-gnu (also with --with-cpu=power10).
+    
+    Co-authored-by: Florian Weimer <fweimer@redhat.com>
+    Reviewed-by: Peter Bergner <bergner@tenstorrent.com>
+    (cherry picked from commit cae50527eec1498a9030245036658bee47fc0e04)
+
+diff --git a/NEWS b/NEWS
+index c7b23df206..5237456774 100644
+--- a/NEWS
++++ b/NEWS
+@@ -25,6 +25,7 @@ The following bugs were resolved with this release:
+     uninitialized memory
+   [34507] nptl: Pretty-printer tests FAIL instead of UNSUPPORTED when
+     cross-testing without python3 on target
++  [34541] libc: Stack buffer overflow in _dl_reloc_overflow on POWER
+   [34752] libc: <sys/pidfd.h> not protected for C++
+   [34774] locale: ISO-2022-CN-EXT iconv decoder: SO byte without a
+     designation advances the input pointer out of bounds
+diff --git a/sysdeps/powerpc/Makefile b/sysdeps/powerpc/Makefile
+index 5cdb64f29b..ba78637930 100644
+--- a/sysdeps/powerpc/Makefile
++++ b/sysdeps/powerpc/Makefile
+@@ -4,7 +4,7 @@ endif
+ 
+ ifeq ($(subdir),elf)
+ # extra shared linker files to link into dl-allobjs.so and libc
+-sysdep-dl-routines += dl-machine hwcapinfo
++sysdep-dl-routines += dl-machine dl-reloc_overflow hwcapinfo
+ sysdep_routines += dl-machine hwcapinfo
+ # extra shared linker files to link only into dl-allobjs.so
+ sysdep-rtld-routines += dl-machine hwcapinfo
+@@ -14,6 +14,11 @@ mod-tlsopt-powerpc.so-no-z-defs = yes
+ tests += tst-tlsopt-powerpc
+ $(objpfx)tst-tlsopt-powerpc: $(objpfx)mod-tlsopt-powerpc.so
+ 
++tests += tst-reloc-overflow
++modules-names += tst-reloc-overflow-mod tst-reloc-overflow-lib
++$(objpfx)tst-reloc-overflow.out: $(objpfx)tst-reloc-overflow-mod.so
++$(objpfx)tst-reloc-overflow-mod.so: $(objpfx)tst-reloc-overflow-lib.so
++
+ tests-static += tst-cache-ppc-static
+ tests-internal += tst-cache-ppc-static
+ 
+diff --git a/sysdeps/powerpc/dl-reloc_overflow.c b/sysdeps/powerpc/dl-reloc_overflow.c
+new file mode 100644
+index 0000000000..bf6355a43a
+--- /dev/null
++++ b/sysdeps/powerpc/dl-reloc_overflow.c
+@@ -0,0 +1,40 @@
++/* Relocation overflow reporting for POWER.
++   Copyright (C) 2026 Free Software Foundation, Inc.
++   This file is part of the GNU C Library.
++
++   The GNU C Library is free software; you can redistribute it and/or
++   modify it under the terms of the GNU Library General Public License as
++   published by the Free Software Foundation; either version 2 of the
++   License, or (at your option) any later version.
++
++   The GNU C Library is distributed in the hope that it will be useful,
++   but WITHOUT ANY WARRANTY; without even the implied warranty of
++   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
++   Library General Public License for more details.
++
++   You should have received a copy of the GNU Library General Public
++   License along with the GNU C Library; see the file COPYING.LIB.  If
++   not, see <https://www.gnu.org/licenses/>.  */
++
++#include <ldsodefs.h>
++
++void
++_dl_reloc_overflow (struct link_map *map, const char *name,
++		    ElfW(Addr) *const reloc_addr, const ElfW(Sym) *refsym)
++{
++  struct dl_exception exc;
++
++  if (refsym != NULL)
++    {
++      const char *strtab = (const void *) D_PTR (map, l_info[DT_STRTAB]);
++      _dl_exception_create_format
++	(&exc, map->l_name, "%s reloc at 0x%lx for symbol `%s' out of range",
++	 name, (unsigned long int) reloc_addr, strtab + refsym->st_name);
++    }
++  else
++    _dl_exception_create_format
++      (&exc, map->l_name, "%s reloc at 0x%lx out of range",
++       name, (unsigned long int) reloc_addr);
++
++  _dl_signal_exception (0, &exc, NULL);
++}
+diff --git a/sysdeps/powerpc/ldsodefs.h b/sysdeps/powerpc/ldsodefs.h
+index c58901b8fe..f89fc9e2fa 100644
+--- a/sysdeps/powerpc/ldsodefs.h
++++ b/sysdeps/powerpc/ldsodefs.h
+@@ -66,4 +66,12 @@ struct La_ppc64v2_retval;
+ 
+ #include_next <ldsodefs.h>
+ 
++/* Signal an error for the relocation NAME at RELOC_ADDR in MAP, whose
++   resolved value does not fit the relocated field.  REFSYM is the
++   referenced symbol, or NULL.  */
++extern void _dl_reloc_overflow (struct link_map *map, const char *name,
++				ElfW(Addr) *const reloc_addr,
++				const ElfW(Sym) *refsym)
++     attribute_hidden __attribute__ ((__noreturn__));
++
+ #endif
+diff --git a/sysdeps/powerpc/powerpc32/dl-machine.c b/sysdeps/powerpc/powerpc32/dl-machine.c
+index 7a25fb7100..92170fb12f 100644
+--- a/sysdeps/powerpc/powerpc32/dl-machine.c
++++ b/sysdeps/powerpc/powerpc32/dl-machine.c
+@@ -23,7 +23,6 @@
+ #include <ldsodefs.h>
+ #include <elf/dynamic-link.h>
+ #include <dl-machine.h>
+-#include <_itoa.h>
+ 
+ /* Stuff for the PLT.  */
+ #define PLT_INITIAL_ENTRY_WORDS 18
+@@ -377,30 +376,6 @@ __elf_machine_fixup_plt (struct link_map *map,
+   return finaladdr;
+ }
+ 
+-void
+-_dl_reloc_overflow (struct link_map *map,
+-		    const char *name,
+-		    Elf32_Addr *const reloc_addr,
+-		    const Elf32_Sym *refsym)
+-{
+-  char buffer[128];
+-  char *t;
+-  t = stpcpy (buffer, name);
+-  t = stpcpy (t, " relocation at 0x00000000");
+-  _itoa_word ((unsigned) reloc_addr, t, 16, 0);
+-  if (refsym)
+-    {
+-      const char *strtab;
+-
+-      strtab = (const void *) D_PTR (map, l_info[DT_STRTAB]);
+-      t = stpcpy (t, " for symbol `");
+-      t = stpcpy (t, strtab + refsym->st_name);
+-      t = stpcpy (t, "'");
+-    }
+-  t = stpcpy (t, " out of range");
+-  _dl_signal_error (0, map->l_name, NULL, buffer);
+-}
+-
+ void
+ __process_machine_rela (struct link_map *map,
+ 			const Elf32_Rela *reloc,
+diff --git a/sysdeps/powerpc/powerpc32/dl-machine.h b/sysdeps/powerpc/powerpc32/dl-machine.h
+index 9f95b23233..2c414c8140 100644
+--- a/sysdeps/powerpc/powerpc32/dl-machine.h
++++ b/sysdeps/powerpc/powerpc32/dl-machine.h
+@@ -276,12 +276,6 @@ extern void __process_machine_rela (struct link_map *map,
+ 				    int rinfo, bool skip_ifunc)
+   attribute_hidden;
+ 
+-/* Call _dl_signal_error when a resolved value overflows a relocated area.  */
+-extern void _dl_reloc_overflow (struct link_map *map,
+-				const char *name,
+-				Elf32_Addr *const reloc_addr,
+-				const Elf32_Sym *refsym) attribute_hidden;
+-
+ /* Perform the relocation specified by RELOC and SYM (which is fully resolved).
+    LOADADDR is the load address of the object; INFO is an array indexed
+    by DT_* of the .dynamic section info.  */
+diff --git a/sysdeps/powerpc/powerpc64/dl-machine.c b/sysdeps/powerpc/powerpc64/dl-machine.c
+index fc5167fd55..aa39a0790d 100644
+--- a/sysdeps/powerpc/powerpc64/dl-machine.c
++++ b/sysdeps/powerpc/powerpc64/dl-machine.c
+@@ -16,51 +16,18 @@
+    License along with the GNU C Library; see the file COPYING.LIB.  If
+    not, see <https://www.gnu.org/licenses/>.  */
+ 
+-#include <string.h>
+-#include <unistd.h>
+ #include <ldsodefs.h>
+-#include <_itoa.h>
+ #include <dl-machine.h>
+ 
+-void
+-_dl_reloc_overflow (struct link_map *map,
+-		    const char *name,
+-		    Elf64_Addr *const reloc_addr,
+-		    const Elf64_Sym *refsym)
+-{
+-  char buffer[1024];
+-  char *t;
+-  t = stpcpy (buffer, name);
+-  /* Notice that _itoa_word() writes characters from the higher address to the
+-     lower address, requiring the destination string to reserve all the
+-     required size before the call.  */
+-  t = stpcpy (t, " reloc at 0x0000000000000000");
+-  _itoa_word ((unsigned long) reloc_addr, t, 16, 0);
+-  if (refsym)
+-    {
+-      const char *strtab;
+-
+-      strtab = (const void *) D_PTR (map, l_info[DT_STRTAB]);
+-      t = stpcpy (t, " for symbol `");
+-      t = stpcpy (t, strtab + refsym->st_name);
+-      t = stpcpy (t, "'");
+-    }
+-  t = stpcpy (t, " out of range");
+-  _dl_signal_error (0, map->l_name, NULL, buffer);
+-}
+-
+ #if _CALL_ELF == 2
+ void
+ _dl_error_localentry (struct link_map *map, const Elf64_Sym *refsym)
+ {
+-  char buffer[1024];
+-  char *t;
+-  const char *strtab;
++  const char *strtab = (const void *) D_PTR (map, l_info[DT_STRTAB]);
+ 
+-  strtab = (const void *) D_PTR (map, l_info[DT_STRTAB]);
+-  t = stpcpy (buffer, "expected localentry:0 `");
+-  t = stpcpy (t, strtab + refsym->st_name);
+-  t = stpcpy (t, "'");
+-  _dl_signal_error (0, map->l_name, NULL, buffer);
++  struct dl_exception exc;
++  _dl_exception_create_format (&exc, map->l_name, "expected localentry:0 `%s'",
++			       strtab + refsym->st_name);
++  _dl_signal_exception (0, &exc, NULL);
+ }
+ #endif
+diff --git a/sysdeps/powerpc/powerpc64/dl-machine.h b/sysdeps/powerpc/powerpc64/dl-machine.h
+index 89e26bbd2e..0021a7512b 100644
+--- a/sysdeps/powerpc/powerpc64/dl-machine.h
++++ b/sysdeps/powerpc/powerpc64/dl-machine.h
+@@ -441,7 +441,8 @@ elf_machine_runtime_setup (struct link_map *map, struct r_scope_elem *scope[],
+ 
+ #if _CALL_ELF == 2
+ extern void attribute_hidden _dl_error_localentry (struct link_map *map,
+-						   const Elf64_Sym *refsym);
++						   const Elf64_Sym *refsym)
++     __attribute__ ((__noreturn__));
+ 
+ /* If the PLT entry resolves to a function in the same object, return
+    the target function's local entry point offset if usable.  */
+@@ -604,11 +605,6 @@ ppc_init_fake_thread_pointer (void)
+ 
+ #define dont_expect(X) __builtin_expect ((X), 0)
+ 
+-extern void attribute_hidden _dl_reloc_overflow (struct link_map *map,
+-						 const char *name,
+-						 Elf64_Addr *const reloc_addr,
+-						 const Elf64_Sym *refsym);
+-
+ static inline void __attribute__ ((always_inline))
+ elf_machine_rela_relative (Elf64_Addr l_addr, const Elf64_Rela *reloc,
+ 			   void *const reloc_addr_arg)
+diff --git a/sysdeps/powerpc/powerpc64/le/Makefile b/sysdeps/powerpc/powerpc64/le/Makefile
+index b77775cf95..5f6c8a0afd 100644
+--- a/sysdeps/powerpc/powerpc64/le/Makefile
++++ b/sysdeps/powerpc/powerpc64/le/Makefile
+@@ -237,4 +237,20 @@ ifeq (no,$(build-hardcoded-path-in-tests))
+ tests-container += tst-glibc-hwcaps-cache
+ endif
+ 
++tests += tst-localentry
++modules-names += tst-localentry-mod tst-localentry-callee \
++		 tst-localentry-callee-v0
++
++# Both callees share a soname, so the module records a DT_NEEDED on
++# tst-localentry-callee.so while being linked against the v0 definition.
++LDFLAGS-tst-localentry-callee-v0.so += -Wl,-soname,tst-localentry-callee.so
++LDFLAGS-tst-localentry-mod.so += -Wl,--plt-localentry
++# ld only applies the localentry:0 optimization to TOC-based calls, so
++# PC-relative code (the default for power10) would not exercise the check.
++CFLAGS-tst-localentry-mod.c += -mno-pcrel
++
++$(objpfx)tst-localentry.out: $(objpfx)tst-localentry-mod.so \
++			     $(objpfx)tst-localentry-callee.so
++$(objpfx)tst-localentry-mod.so: $(objpfx)tst-localentry-callee-v0.so
++
+ endif # $(subdir) == elf
+diff --git a/sysdeps/powerpc/powerpc64/le/tst-localentry-callee-v0.S b/sysdeps/powerpc/powerpc64/le/tst-localentry-callee-v0.S
+new file mode 100644
+index 0000000000..cafd828441
+--- /dev/null
++++ b/sysdeps/powerpc/powerpc64/le/tst-localentry-callee-v0.S
+@@ -0,0 +1,36 @@
++/* Callee with a local entry point of zero, used at link time.
++   Copyright (C) 2026 Free Software Foundation, Inc.
++   This file is part of the GNU C Library.
++
++   The GNU C Library is free software; you can redistribute it and/or
++   modify it under the terms of the GNU Lesser General Public
++   License as published by the Free Software Foundation; either
++   version 2.1 of the License, or (at your option) any later version.
++
++   The GNU C Library is distributed in the hope that it will be useful,
++   but WITHOUT ANY WARRANTY; without even the implied warranty of
++   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
++   Lesser General Public License for more details.
++
++   You should have received a copy of the GNU Lesser General Public
++   License along with the GNU C Library; if not, see
++   <https://www.gnu.org/licenses/>.  */
++
++#include "tst-localentry-name.h"
++
++/* The modules required st_other to have localentry:0, because that is what
++   makes ld optimize the module's call under --plt-localentry.
++
++   This is written in assembly to assure the code generation decision
++   regardless of compiler flags (like stack protection) which change how
++   the leaf function returns the value.  */
++
++	.abiversion 2
++	.section	".text"
++	.globl	LOCALENTRY_SYMBOL
++	.type	LOCALENTRY_SYMBOL, @function
++LOCALENTRY_SYMBOL:
++	.localentry	LOCALENTRY_SYMBOL, 0
++	li	3, 42
++	blr
++	.size	LOCALENTRY_SYMBOL, .-LOCALENTRY_SYMBOL
+diff --git a/sysdeps/powerpc/powerpc64/le/tst-localentry-callee.S b/sysdeps/powerpc/powerpc64/le/tst-localentry-callee.S
+new file mode 100644
+index 0000000000..a1b8f6ff4e
+--- /dev/null
++++ b/sysdeps/powerpc/powerpc64/le/tst-localentry-callee.S
+@@ -0,0 +1,35 @@
++/* Callee with a non-zero local entry point, substituted at run time.
++   Copyright (C) 2026 Free Software Foundation, Inc.
++   This file is part of the GNU C Library.
++
++   The GNU C Library is free software; you can redistribute it and/or
++   modify it under the terms of the GNU Lesser General Public
++   License as published by the Free Software Foundation; either
++   version 2.1 of the License, or (at your option) any later version.
++
++   The GNU C Library is distributed in the hope that it will be useful,
++   but WITHOUT ANY WARRANTY; without even the implied warranty of
++   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
++   Lesser General Public License for more details.
++
++   You should have received a copy of the GNU Lesser General Public
++   License along with the GNU C Library; if not, see
++   <https://www.gnu.org/licenses/>.  */
++
++#include "tst-localentry-name.h"
++
++/* The same symbol with a global entry sequence that sets up r2, so st_other
++   says localentry:8.  Resolving the module's optimized call to this
++   definition is the ABI violation ld.so has to reject.  */
++
++	.abiversion 2
++	.section	".text"
++	.globl	LOCALENTRY_SYMBOL
++	.type	LOCALENTRY_SYMBOL, @function
++LOCALENTRY_SYMBOL:
++0:	addis	2, 12, .TOC.-0b@ha
++	addi	2, 2, .TOC.-0b@l
++	.localentry	LOCALENTRY_SYMBOL, .-LOCALENTRY_SYMBOL
++	li	3, 43
++	blr
++	.size	LOCALENTRY_SYMBOL, .-LOCALENTRY_SYMBOL
+diff --git a/sysdeps/powerpc/powerpc64/le/tst-localentry-mod.c b/sysdeps/powerpc/powerpc64/le/tst-localentry-mod.c
+new file mode 100644
+index 0000000000..497070f9b0
+--- /dev/null
++++ b/sysdeps/powerpc/powerpc64/le/tst-localentry-mod.c
+@@ -0,0 +1,27 @@
++/* Module whose PLT call was optimized for a localentry:0 callee.
++   Copyright (C) 2026 Free Software Foundation, Inc.
++   This file is part of the GNU C Library.
++
++   The GNU C Library is free software; you can redistribute it and/or
++   modify it under the terms of the GNU Lesser General Public
++   License as published by the Free Software Foundation; either
++   version 2.1 of the License, or (at your option) any later version.
++
++   The GNU C Library is distributed in the hope that it will be useful,
++   but WITHOUT ANY WARRANTY; without even the implied warranty of
++   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
++   Lesser General Public License for more details.
++
++   You should have received a copy of the GNU Lesser General Public
++   License along with the GNU C Library; if not, see
++   <https://www.gnu.org/licenses/>.  */
++
++#include "tst-localentry-name.h"
++
++extern int LOCALENTRY_SYMBOL (void);
++
++int
++call_it (void)
++{
++  return LOCALENTRY_SYMBOL ();
++}
+diff --git a/sysdeps/powerpc/powerpc64/le/tst-localentry-name.h b/sysdeps/powerpc/powerpc64/le/tst-localentry-name.h
+new file mode 100644
+index 0000000000..0587f914cc
+--- /dev/null
++++ b/sysdeps/powerpc/powerpc64/le/tst-localentry-name.h
+@@ -0,0 +1,41 @@
++/* Overly long symbol name shared by the local entry point test.
++   Copyright (C) 2026 Free Software Foundation, Inc.
++   This file is part of the GNU C Library.
++
++   The GNU C Library is free software; you can redistribute it and/or
++   modify it under the terms of the GNU Lesser General Public
++   License as published by the Free Software Foundation; either
++   version 2.1 of the License, or (at your option) any later version.
++
++   The GNU C Library is distributed in the hope that it will be useful,
++   but WITHOUT ANY WARRANTY; without even the implied warranty of
++   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
++   Lesser General Public License for more details.
++
++   You should have received a copy of the GNU Lesser General Public
++   License along with the GNU C Library; if not, see
++   <https://www.gnu.org/licenses/>.  */
++
++#ifndef _TST_LOCALENTRY_NAME_H
++#define _TST_LOCALENTRY_NAME_H 1
++
++#define CAT_(a, b) a##b
++#define CAT(a, b) CAT_(a, b)
++
++#define N16   xxxxxxxxxxxxxxxx
++#define N32   CAT (N16, N16)
++#define N64   CAT (N32, N32)
++#define N128  CAT (N64, N64)
++#define N256  CAT (N128, N128)
++#define N512  CAT (N256, N256)
++#define N1024 CAT (N512, N512)
++#define N2048 CAT (N1024, N1024)
++#define N4096 CAT (N2048, N2048)
++#define N8192 CAT (N4096, N4096)
++
++#define LOCALENTRY_SYMBOL CAT (tst_localentry_symbol_, N8192)
++
++#define STR_(x) #x
++#define STR(x) STR_(x)
++
++#endif
+diff --git a/sysdeps/powerpc/powerpc64/le/tst-localentry.c b/sysdeps/powerpc/powerpc64/le/tst-localentry.c
+new file mode 100644
+index 0000000000..f3619ead26
+--- /dev/null
++++ b/sysdeps/powerpc/powerpc64/le/tst-localentry.c
+@@ -0,0 +1,40 @@
++/* Check the message for a local entry point mismatch (bug 34541).
++   Copyright (C) 2026 Free Software Foundation, Inc.
++   This file is part of the GNU C Library.
++
++   The GNU C Library is free software; you can redistribute it and/or
++   modify it under the terms of the GNU Lesser General Public
++   License as published by the Free Software Foundation; either
++   version 2.1 of the License, or (at your option) any later version.
++
++   The GNU C Library is distributed in the hope that it will be useful,
++   but WITHOUT ANY WARRANTY; without even the implied warranty of
++   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
++   Lesser General Public License for more details.
++
++   You should have received a copy of the GNU Lesser General Public
++   License along with the GNU C Library; if not, see
++   <https://www.gnu.org/licenses/>.  */
++
++#include <dlfcn.h>
++#include <string.h>
++#include <support/check.h>
++
++#include "tst-localentry-name.h"
++
++static int
++do_test (void)
++{
++  void *h = dlopen ("tst-localentry-mod.so", RTLD_NOW);
++  TEST_VERIFY (h == NULL);
++
++  const char *msg = dlerror ();
++  TEST_VERIFY_EXIT (msg != NULL);
++
++  TEST_VERIFY (strstr (msg, STR (LOCALENTRY_SYMBOL)) != NULL);
++  TEST_VERIFY (strstr (msg, "expected localentry:0") != NULL);
++
++  return 0;
++}
++
++#include <support/test-driver.c>
+diff --git a/sysdeps/powerpc/tst-reloc-overflow-lib.c b/sysdeps/powerpc/tst-reloc-overflow-lib.c
+new file mode 100644
+index 0000000000..217e5bb591
+--- /dev/null
++++ b/sysdeps/powerpc/tst-reloc-overflow-lib.c
+@@ -0,0 +1,21 @@
++/* Definition of the symbol the relocation overflow test refers to.
++   Copyright (C) 2026 Free Software Foundation, Inc.
++   This file is part of the GNU C Library.
++
++   The GNU C Library is free software; you can redistribute it and/or
++   modify it under the terms of the GNU Lesser General Public
++   License as published by the Free Software Foundation; either
++   version 2.1 of the License, or (at your option) any later version.
++
++   The GNU C Library is distributed in the hope that it will be useful,
++   but WITHOUT ANY WARRANTY; without even the implied warranty of
++   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
++   Lesser General Public License for more details.
++
++   You should have received a copy of the GNU Lesser General Public
++   License along with the GNU C Library; if not, see
++   <https://www.gnu.org/licenses/>.  */
++
++#include "tst-reloc-overflow-name.h"
++
++int OVERFLOW_SYMBOL = 42;
+diff --git a/sysdeps/powerpc/tst-reloc-overflow-mod.S b/sysdeps/powerpc/tst-reloc-overflow-mod.S
+new file mode 100644
+index 0000000000..5595ac20c4
+--- /dev/null
++++ b/sysdeps/powerpc/tst-reloc-overflow-mod.S
+@@ -0,0 +1,29 @@
++/* Module with an out of range R_PPC*_ADDR16 relocation.
++   Copyright (C) 2026 Free Software Foundation, Inc.
++   This file is part of the GNU C Library.
++
++   The GNU C Library is free software; you can redistribute it and/or
++   modify it under the terms of the GNU Lesser General Public
++   License as published by the Free Software Foundation; either
++   version 2.1 of the License, or (at your option) any later version.
++
++   The GNU C Library is distributed in the hope that it will be useful,
++   but WITHOUT ANY WARRANTY; without even the implied warranty of
++   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
++   Lesser General Public License for more details.
++
++   You should have received a copy of the GNU Lesser General Public
++   License along with the GNU C Library; if not, see
++   <https://www.gnu.org/licenses/>.  */
++
++#include "tst-reloc-overflow-name.h"
++
++/* _dl_reloc_overflow is only reached for relocation types that store an
++   address into a field narrower than a pointer.  */
++
++	.data
++	.globl	refword
++	.type	refword, @object
++refword:
++	.short	OVERFLOW_SYMBOL
++	.size	refword, 2
+diff --git a/sysdeps/powerpc/tst-reloc-overflow-name.h b/sysdeps/powerpc/tst-reloc-overflow-name.h
+new file mode 100644
+index 0000000000..7eb010f774
+--- /dev/null
++++ b/sysdeps/powerpc/tst-reloc-overflow-name.h
+@@ -0,0 +1,41 @@
++/* Overly long symbol name shared by the relocation overflow test.
++   Copyright (C) 2026 Free Software Foundation, Inc.
++   This file is part of the GNU C Library.
++
++   The GNU C Library is free software; you can redistribute it and/or
++   modify it under the terms of the GNU Lesser General Public
++   License as published by the Free Software Foundation; either
++   version 2.1 of the License, or (at your option) any later version.
++
++   The GNU C Library is distributed in the hope that it will be useful,
++   but WITHOUT ANY WARRANTY; without even the implied warranty of
++   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
++   Lesser General Public License for more details.
++
++   You should have received a copy of the GNU Lesser General Public
++   License along with the GNU C Library; if not, see
++   <https://www.gnu.org/licenses/>.  */
++
++#ifndef _TST_RELOC_OVERFLOW_NAME_H
++#define _TST_RELOC_OVERFLOW_NAME_H 1
++
++#define CAT_(a, b) a##b
++#define CAT(a, b) CAT_(a, b)
++
++#define N16   xxxxxxxxxxxxxxxx
++#define N32   CAT (N16, N16)
++#define N64   CAT (N32, N32)
++#define N128  CAT (N64, N64)
++#define N256  CAT (N128, N128)
++#define N512  CAT (N256, N256)
++#define N1024 CAT (N512, N512)
++#define N2048 CAT (N1024, N1024)
++#define N4096 CAT (N2048, N2048)
++#define N8192 CAT (N4096, N4096)
++
++#define OVERFLOW_SYMBOL CAT (tst_reloc_overflow_symbol_, N8192)
++
++#define STR_(x) #x
++#define STR(x) STR_(x)
++
++#endif
+diff --git a/sysdeps/powerpc/tst-reloc-overflow.c b/sysdeps/powerpc/tst-reloc-overflow.c
+new file mode 100644
+index 0000000000..99d3289330
+--- /dev/null
++++ b/sysdeps/powerpc/tst-reloc-overflow.c
+@@ -0,0 +1,40 @@
++/* Check the message for an out of range relocation (bug 34541).
++   Copyright (C) 2026 Free Software Foundation, Inc.
++   This file is part of the GNU C Library.
++
++   The GNU C Library is free software; you can redistribute it and/or
++   modify it under the terms of the GNU Lesser General Public
++   License as published by the Free Software Foundation; either
++   version 2.1 of the License, or (at your option) any later version.
++
++   The GNU C Library is distributed in the hope that it will be useful,
++   but WITHOUT ANY WARRANTY; without even the implied warranty of
++   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
++   Lesser General Public License for more details.
++
++   You should have received a copy of the GNU Lesser General Public
++   License along with the GNU C Library; if not, see
++   <https://www.gnu.org/licenses/>.  */
++
++#include <dlfcn.h>
++#include <string.h>
++#include <support/check.h>
++
++#include "tst-reloc-overflow-name.h"
++
++static int
++do_test (void)
++{
++  void *h = dlopen ("tst-reloc-overflow-mod.so", RTLD_NOW);
++  TEST_VERIFY (h == NULL);
++
++  const char *msg = dlerror ();
++  TEST_VERIFY_EXIT (msg != NULL);
++
++  TEST_VERIFY (strstr (msg, STR (OVERFLOW_SYMBOL)) != NULL);
++  TEST_VERIFY (strstr (msg, "out of range") != NULL);
++
++  return 0;
++}
++
++#include <support/test-driver.c>
+
+commit cf16a6933ca5cb55928fe39cd3d50530a7a7237f
+Author: Adhemerval Zanella <adhemerval.zanella@linaro.org>
+Date:   Wed Nov 11 15:26:05 2026 -0300
+
+    posix: Fix double free after allocation failure in glob (BZ 34993)
+    
+    prefix_array prepends the directory name to each match in place.  If an
+    allocation fails partway through, it frees the names it has already
+    replaced but leaves them in the vector.  All of its callers then
+    release the vector with globfree, which frees those names again.
+    
+    Checked on x86_64-linux-gnu.
+    
+    Reviewed-by: Yury Khrustalev <yury.khrustalev@arm.com>
+    Tested-by: Yury Khrustalev <yury.khrustalev@arm.com>
+    (cherry picked from commit b21dfcc4121b9a1b46e6f3cdafa6994824ed6fb0)
+
+diff --git a/NEWS b/NEWS
+index 5237456774..7fc9a36760 100644
+--- a/NEWS
++++ b/NEWS
+@@ -38,6 +38,8 @@ The following bugs were resolved with this release:
+     other vector lanes
+   [34989] stdio: Wide scanf %s and %[ write an extra null byte past the
+     destination (CVE-2026-115819)
++  [34993] glob: double free in prefix_array after a memory allocation
++    failure (CVE-2026-126765)
+ 
+ Version 2.42
+ 
+diff --git a/posix/Makefile b/posix/Makefile
+index 251e426f7f..486fd653d4 100644
+--- a/posix/Makefile
++++ b/posix/Makefile
+@@ -288,6 +288,7 @@ tests := \
+   tst-fork \
+   tst-gai_strerror \
+   tst-getopt_long1 \
++  tst-glob-nospace \
+   tst-glob-tilde \
+   tst-glob_symlinks \
+   tst-gnuglob \
+diff --git a/posix/glob.c b/posix/glob.c
+index a7c7dd1ebe..b19877a919 100644
+--- a/posix/glob.c
++++ b/posix/glob.c
+@@ -1222,7 +1222,10 @@ collated_compare (const void *a, const void *b)
+ /* Prepend DIRNAME to each of N members of ARRAY, replacing ARRAY's
+    elements in place.  Return nonzero if out of memory, zero if successful.
+    A slash is inserted between DIRNAME and each elt of ARRAY,
+-   unless DIRNAME is just "/".  Each old element of ARRAY is freed.  */
++   unless DIRNAME is just "/".  Each old element of ARRAY is freed.
++   If out of memory, ARRAY keeps the elements already replaced and the
++   original ones after them, so the caller can free all of them with
++   globfree.  */
+ static int
+ prefix_array (const char *dirname, char **array, size_t n)
+ {
+@@ -1254,20 +1257,16 @@ prefix_array (const char *dirname, char **array, size_t n)
+     {
+       size_t eltlen = strlen (array[i]) + 1;
+       char *new = malloc (dirlen + 1 + eltlen);
+-      if (new == NULL)
++      if (new != NULL)
+         {
+-          while (i > 0)
+-            free (array[--i]);
+-          return 1;
++          char *endp = mempcpy (new, dirname, dirlen);
++          *endp++ = dirsep_char;
++          mempcpy (endp, array[i], eltlen);
++          free (array[i]);
++          array[i] = new;
+         }
+-
+-      {
+-        char *endp = mempcpy (new, dirname, dirlen);
+-        *endp++ = dirsep_char;
+-        mempcpy (endp, array[i], eltlen);
+-      }
+-      free (array[i]);
+-      array[i] = new;
++      else
++        return 1;
+     }
+ 
+   return 0;
+diff --git a/posix/tst-glob-nospace.c b/posix/tst-glob-nospace.c
+new file mode 100644
+index 0000000000..1768f4f765
+--- /dev/null
++++ b/posix/tst-glob-nospace.c
+@@ -0,0 +1,125 @@
++/* Test glob with injected allocation failures (BZ 34993).
++   Copyright (C) 2026 Free Software Foundation, Inc.
++   This file is part of the GNU C Library.
++
++   The GNU C Library is free software; you can redistribute it and/or
++   modify it under the terms of the GNU Lesser General Public
++   License as published by the Free Software Foundation; either
++   version 2.1 of the License, or (at your option) any later version.
++
++   The GNU C Library is distributed in the hope that it will be useful,
++   but WITHOUT ANY WARRANTY; without even the implied warranty of
++   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
++   Lesser General Public License for more details.
++
++   You should have received a copy of the GNU Lesser General Public
++   License along with the GNU C Library; if not, see
++   <https://www.gnu.org/licenses/>.  */
++
++#include <errno.h>
++#include <fcntl.h>
++#include <glob.h>
++#include <stdio.h>
++#include <stdlib.h>
++#include <support/check.h>
++#include <support/namespace.h>
++#include <support/support.h>
++#include <support/temp_file.h>
++#include <support/xunistd.h>
++
++struct shared_data
++{
++  /* Number of malloc calls performed so far.  */
++  volatile unsigned int allocation_count;
++
++  /* If this number is reached, one allocation fails.  */
++  volatile unsigned int failing_allocation;
++};
++
++static struct shared_data *shared;
++
++void *
++malloc (size_t size)
++{
++  if (shared != NULL)
++    {
++      unsigned int count = shared->allocation_count;
++      shared->allocation_count = count + 1;
++      if (count == shared->failing_allocation)
++	{
++	  errno = ENOMEM;
++	  return NULL;
++	}
++    }
++  extern __typeof (malloc) __libc_malloc;
++  return __libc_malloc (size);
++}
++
++/* The pattern, which do_prepare creates.  */
++static char *pattern;
++
++static void
++run_glob (void *ignored)
++{
++  glob_t g;
++  int ret = glob (pattern, 0, NULL, &g);
++  if (shared->failing_allocation == ~0U)
++    {
++      TEST_COMPARE (ret, 0);
++      TEST_COMPARE (g.gl_pathc, 4);
++    }
++  else
++    /* glob skips a directory that opendir fails to allocate memory for,
++       as for any other error opening it.  */
++    TEST_VERIFY (ret == 0 || ret == GLOB_NOSPACE || ret == GLOB_NOMATCH);
++  globfree (&g);
++}
++
++static void
++do_prepare (int argc, char *argv[])
++{
++  /* Two directories with two files each.  */
++  char *dir = support_create_temp_directory ("tst-glob-nospace-");
++  for (char d = 'a'; d <= 'b'; d++)
++    {
++      char *sub = xasprintf ("%s/%c", dir, d);
++      xmkdir (sub, 0700);
++      add_temp_file (sub);
++      for (char f = 'a'; f <= 'b'; f++)
++	{
++	  char *file = xasprintf ("%s/%c", sub, f);
++	  xclose (xopen (file, O_WRONLY | O_CREAT, 0600));
++	  add_temp_file (file);
++	  free (file);
++	}
++      free (sub);
++    }
++  pattern = xasprintf ("%s/*/*", dir);
++  free (dir);
++}
++
++static int
++do_test (void)
++{
++  shared = support_shared_allocate (sizeof (*shared));
++  shared->failing_allocation = ~0U;
++
++  shared->allocation_count = 0;
++  support_isolate_in_subprocess (run_glob, NULL);
++  unsigned int count = shared->allocation_count;
++  printf ("info: successful call performs %u allocations\n", count);
++
++  for (unsigned int i = 0; i < count; i++)
++    {
++      shared->allocation_count = 0;
++      shared->failing_allocation = i;
++      support_isolate_in_subprocess (run_glob, NULL);
++    }
++  shared->failing_allocation = ~0U;
++
++  support_shared_free (shared);
++  return 0;
++}
++
++#define PREPARE do_prepare
++#include <support/test-driver.c>
+
+commit 47559c920d1fb3b870589afb98a4b28c90b00765
+Author: Andreas Schwab <schwab@suse.de>
+Date:   Thu Nov 12 15:31:07 2026 +0100
+
+    iconvdata: IBM1390/IBM1399 encoders read past input bounds (bug 34914)
+    
+    Fix a bounds check when the IBM1390 and IBM1399 encoders look up the next
+    character after a combining base.
+    
+    (cherry picked from commit 77fe280828e85ac329e5644e8546440e9c1b0453)
+
+diff --git a/NEWS b/NEWS
+index 7fc9a36760..d0b7e59dab 100644
+--- a/NEWS
++++ b/NEWS
+@@ -30,6 +30,9 @@ The following bugs were resolved with this release:
+   [34774] locale: ISO-2022-CN-EXT iconv decoder: SO byte without a
+     designation advances the input pointer out of bounds
+     (CVE-2026-121758)
++  [34914] locale: iconv: IBM1390/IBM1399 encoders read up to 3 bytes
++    past the input buffer when the last complete character is a
++    combining base (CVE-2026-124024)
+   [34920] math: Bug in SVE pow and powf with mixed positive and negative
+     base lanes with integer exponent
+   [34922] math: AArch64: SVE tanf returns incorrect results when another
+diff --git a/iconvdata/Makefile b/iconvdata/Makefile
+index 36f48749d2..526f418c74 100644
+--- a/iconvdata/Makefile
++++ b/iconvdata/Makefile
+@@ -76,7 +76,7 @@ tests = bug-iconv1 bug-iconv2 tst-loading tst-e2big tst-iconv4 bug-iconv4 \
+ 	tst-iconv6 bug-iconv5 bug-iconv6 tst-iconv7 bug-iconv8 bug-iconv9 \
+ 	bug-iconv10 bug-iconv11 bug-iconv12 tst-iconv-big5-hkscs-to-2ucs4 \
+ 	bug-iconv13 bug-iconv14 bug-iconv15 \
+-	tst-iconv-iso-2022-cn-ext tst-bug33980 \
++	tst-iconv-ibm1390 tst-iconv-iso-2022-cn-ext tst-bug33980 \
+ 	tst-jisx0213-progress
+ ifeq ($(have-thread-library),yes)
+ tests += bug-iconv3
+@@ -338,6 +338,8 @@ $(objpfx)tst-bug33980.out: $(addprefix $(objpfx), $(gconv-modules)) \
+ 			   $(addprefix $(objpfx),$(modules.so))
+ $(objpfx)tst-jisx0213-progress.out: \
+   $(addprefix $(objpfx), $(gconv-modules)) $(addprefix $(objpfx),$(modules.so))
++$(objpfx)tst-iconv-ibm1390.out: $(addprefix $(objpfx), $(gconv-modules)) \
++				$(addprefix $(objpfx),$(modules.so))
+ 
+ $(objpfx)iconv-test.out: run-iconv-test.sh \
+ 			 $(addprefix $(objpfx), $(gconv-modules)) \
+diff --git a/iconvdata/ibm1364.c b/iconvdata/ibm1364.c
+index 244c61ad7a..3173b9f589 100644
+--- a/iconvdata/ibm1364.c
++++ b/iconvdata/ibm1364.c
+@@ -286,7 +286,7 @@ enum
+     while (cmbp->res1 < ch)						      \
+       ++cmbp;								      \
+     /* XXX if last char is beginning of combining store in state */	      \
+-    if (cmbp->res1 == ch && inptr + 4 < inend)				      \
++    if (cmbp->res1 == ch && inend - inptr >= 8)				      \
+       {									      \
+ 	/* See if input is part of a combined character.  */		      \
+ 	uint32_t ch_next = get32 (inptr + 4);				      \
+diff --git a/iconvdata/tst-iconv-ibm1390.c b/iconvdata/tst-iconv-ibm1390.c
+new file mode 100644
+index 0000000000..939588df0a
+--- /dev/null
++++ b/iconvdata/tst-iconv-ibm1390.c
+@@ -0,0 +1,65 @@
++/* Verify IBM1390/IBM1399 do not read past the input bounds.
++   Copyright (C) 2026 Free Software Foundation, Inc.
++   This file is part of the GNU C Library.
++
++   The GNU C Library is free software; you can redistribute it and/or
++   modify it under the terms of the GNU Lesser General Public
++   License as published by the Free Software Foundation; either
++   version 2.1 of the License, or (at your option) any later version.
++
++   The GNU C Library is distributed in the hope that it will be useful,
++   but WITHOUT ANY WARRANTY; without even the implied warranty of
++   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
++   Lesser General Public License for more details.
++
++   You should have received a copy of the GNU Lesser General Public
++   License along with the GNU C Library; if not, see
++   <https://www.gnu.org/licenses/>.  */
++
++#include <string.h>
++#include <errno.h>
++#include <iconv.h>
++
++#include <support/check.h>
++#include <support/next_to_fault.h>
++#include <support/support.h>
++
++static void
++test_ibm139x (const char *coding)
++{
++  /* Use WCHAR_T as input encoding so that the encoder reads directly from
++     the input buffer.  */
++  iconv_t cd = iconv_open (coding, "WCHAR_T");
++  TEST_VERIFY_EXIT (cd != (iconv_t) -1);
++
++  /* Place a combining base one byte before the end of the buffer, to
++     check that the encoder does not read past the end of it.  */
++  struct support_next_to_fault ntf = support_next_to_fault_allocate (9);
++  memcpy (ntf.buffer, L"a\x00E6", 8);
++  ntf.buffer[8] = 0;
++
++  char *inp = ntf.buffer;
++  size_t inleft = 9;
++
++  char outbuf[32];
++  char *outp = outbuf;
++  size_t outleft = sizeof (outbuf);
++
++  TEST_COMPARE (iconv (cd, &inp, &inleft, &outp, &outleft), (size_t) -1);
++  TEST_COMPARE (errno, EINVAL);
++  TEST_COMPARE (inleft, 1);
++  TEST_VERIFY (inp == ntf.buffer + 8);
++  TEST_COMPARE (iconv_close (cd), 0);
++  support_next_to_fault_free (&ntf);
++}
++
++static int
++do_test (void)
++{
++  test_ibm139x ("IBM1390");
++  test_ibm139x ("IBM1399");
++
++  return 0;
++}
++
++#include <support/test-driver.c>
+
+commit 19de3237e703aa86fad7a3ef7d9383e71ad0f778
+Author: Aurelien Jarno <aurelien@aurel32.net>
+Date:   Sat Nov 28 12:48:16 2026 +0100
+
+    Add missing BZ entries to NEWS
+
+diff --git a/NEWS b/NEWS
+index d0b7e59dab..ffffe1da4d 100644
+--- a/NEWS
++++ b/NEWS
+@@ -14,19 +14,91 @@ Deprecated and removed features, and other changes affecting compatibility:
+ 
+ The following bugs were resolved with this release:
+ 
++  [12701] stdio: scanf accepts non-matching input
++  [15792] dynamic-link: [arm] ARM dynamic linker should save/restore
++    coprocessor registers
++  [17142] locale: LANGUAGE environment variable processing and directory
++    traversal
++  [28940] nss: __nss_database_get doesn't check for allocation failure
++  [31026] network: Reachable assertion in resolv_conf.c:570:
++    update_from_conf: Assertion `resolv_conf_matches (resp, conf)'
++    failed.
++  [31935] regex: memory leak in regcomp.c
+   [31943] _dl_find_object can fail if ld.so contains gaps between load segments
++  [32046] locale: iconv -c fails to report input encoding errors if
++    output buffer is full
+   [32994] stdlib: resolve a double lock init issue after fork
++  [33091] string: Power 10 rawmemchr clobbers v20
++  [33129] dynamic-link: Need a version tag to indicate that glibc has
++    working GNU2 TLS support
++  [33182] build: Some tests leave random directories under /tmp
++  [33212] dynamic-link: Add GLIBC_ABI_DT_X86_64_PLT version to indicate
++    x86_64 psABI compliance for DT_X86_64_PLT* support
++  [33221] dynamic-link: Add GLIBC_ABI_GNU_TLS version to indicate the
++    working GNU TLS run-time
++  [33227] network: namespace violation in inet-fortified.h
+   [33234] Use TLS initial-exec model for __libc_tsd_CTYPE_* thread variables
+   [33245] nptl: nptl: error in internal cancellation syscall handling
++  [33254] libc: tst-freopen4-mem and tst-freopen64-4-mem FAIL
++  [33299] math: Bug in SVE powf predicate logic
+   [33356] nptl: creating thread stack with guardsize 0 can erroneously
+     conclude MADV_GUARD_INSTALL is available
+   [33361] nss: Group merge does not react to ERANGE during merge
++  [33542] libc: x86: wmemset ifunc: stray '!' causing SSE2
++  [33642] math: Bug in SVE tanpi(f) predication
++  [33704] nptl: RFE: Relax failing pthread_mutex_trylock to load with
++    relaxed MO.
++  [33796] malloc: Integer overflow in _int_memalign leads to heap
++    corruption (CVE-2026-0861)
+   [33814] glob: wordexp with WRDE_REUSE and WRDE_APPEND may return
+     uninitialized memory
++  [33921] build: Building with Linux-7.0-rc1 errors on OPEN_TREE_CLONE
++  [33980] locale: iconv: ibm139x trigger assertion error when converting
++    to internal while lack enough room (CVE-2026-4046)
++  [33998] stdio: libio: ungetwc could be used to leak data on special
++    conditions (CVE-2026-5928)
++  [34008] stdio: stdio-common: scanf %mc pattern will cause heap
++    overflow when width > 1024
++  [34033] network: resolv/ns_print.c: ns_sprintrrf TSIG path bypasses
++    buflen and can overflow caller buffer
++  [34069] network: Buffer overread in ns_sprintrrf with corrupted RDATA
++    field (CVE-2026-6238)
++  [34090] libc: wordexp WRDE_APPEND rollback restores stale we_wordv,
++    leading to invalid free in wordfree
++  [34091] libc: wordepx: unbounded alloca (strndupa) in parse_tilde
++  [34144] libc: ld.so clobbers VFP registers during runtime linking
++  [34210] libc: elf/tst-glibc-hwcaps-prepend-cache fails on
++    armv7a-unknown-linux-gnueabihf
++  [34236] locale: Non-representable transliteration still causes iconv
++    to exit with 1 if //TRANSLIT is specified
++  [34289] network: ns_sprintrrf uses p_class, p_type internally
++  [34306] math: FAIL: math/test-narrowing-trap
++  [34360] dynamic-link: TOCTOU race condition in processing RPATH with
++    $ORIGIN DST for setuid/setgid binaries (CVE-2026-86805)
++  [34506] libc: Out-of-bounds stack array access in tdelete
++    (CVE-2026-19542)
+   [34507] nptl: Pretty-printer tests FAIL instead of UNSUPPORTED when
+     cross-testing without python3 on target
++  [34510] locale: Buffer overflow in strfmon right-justification padding
++    (CVE-2026-19499)
+   [34541] libc: Stack buffer overflow in _dl_reloc_overflow on POWER
++  [34556] locale: SHIFT_JISX0213 converter hang in shift_jisx0213.c
++    (CVE-2026-77117)
++  [34568] locale: EUC_JISX0213 converter hang in euc-jisx0213.c
++    (CVE-2026-80489)
++  [34574] stdio: Buffer overflow in fopen ,ccs= argument processing
++    (CVE-2026-18374)
++  [34618] time: zic mishandles fall 2026 Canada timestamps in glibc
++    2.40-2.43
++  [34624] nscd: nscd: unbound alloca use in aicache and hostcache
++    (CVE-2026-89092)
++  [34683] string: power8: one byte overread in strncasecmp
++    (CVE-2026-97399)
++  [34748] libc: Missing compiler barriers in include/atomic.h for
++    !USE_ATOMIC_COMPILER_BUILTINS
+   [34752] libc: <sys/pidfd.h> not protected for C++
++  [34766] malloc: Setting tcache_max >= 2^32 makes malloc read out of
++    bounds
+   [34774] locale: ISO-2022-CN-EXT iconv decoder: SO byte without a
+     designation advances the input pointer out of bounds
+     (CVE-2026-121758)
+@@ -41,6 +113,8 @@ The following bugs were resolved with this release:
+     other vector lanes
+   [34989] stdio: Wide scanf %s and %[ write an extra null byte past the
+     destination (CVE-2026-115819)
++  [34991] regex: regex: double free after partial realloc failure
++    (CVE-2026-100290)
+   [34993] glob: double free in prefix_array after a memory allocation
+     failure (CVE-2026-126765)
+ 
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index b48070f34fd1..3205db8c766a 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -51,7 +51,7 @@
 
 let
   version = "2.42";
-  patchSuffix = "-113";
+  patchSuffix = "-118";
   sha256 = "sha256-0XdeMuRijmTvkw9DW2e7Y691may2viszW58Z8WUJ8X8=";
 in
 
@@ -69,7 +69,7 @@ stdenv.mkDerivation (
       /*
         No tarballs for stable upstream branch, only https://sourceware.org/git/glibc.git and using git would complicate bootstrapping.
          $ git fetch --all -p && git checkout origin/release/2.42/master && git describe
-          glibc-2.42-113-g85a0a0562a
+          glibc-2.42-118-g19de3237e7
          $ git show --minimal --reverse glibc-2.42.. ':!ADVISORIES' > 2.42-master.patch
 
         To compare the archive contents zdiff can be used.
