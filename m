From: "Noi0103" <noi0103@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] glibc: 2.44-57 -> 2.44-79
Date: Fri, 04 Dec 2026 11:44:44 +0000
Message-ID: <597473.patch.95ee22a8ac09@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/95ee22a8ac09ae779d3952424f80bf88b60a06c4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114444.DMd33ytLNXvWBh8e8NXkSe2rdmKo2mcQO-hJ5vTNDP4@z>

fixes CVE-2026-84243 CVE-2026-100290 CVE-2026-115819

(cherry picked from commit bd6603bf87fe2793a4d7be358a586c68d94a8ab3)
---
 .../libraries/glibc/2.44-master.patch         | 3349 +++++++++++++++++
 pkgs/development/libraries/glibc/common.nix   |    4 +-
 2 files changed, 3351 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glibc/2.44-master.patch b/pkgs/development/libraries/glibc/2.44-master.patch
index 96a6e16d478a..6626d7c26712 100644
--- a/pkgs/development/libraries/glibc/2.44-master.patch
+++ b/pkgs/development/libraries/glibc/2.44-master.patch
@@ -7441,3 +7441,3352 @@ index 3c45e9ea50..8de75fb7e5 100644
  #endif
  L(done):
  	subf	r0, rLWR2, rLWR1
+
+commit 045c51476c7abf6144815a4db44f51a118b4cb3e
+Author: Stian Halseth <stian@itx.no>
+Date:   Sun Oct 11 18:32:49 2026 +0200
+
+    linux: Do not return stack garbage in sparc tcgetattr c_cc [BZ #34734]
+    
+    The sparc kernel's struct termios2 declares 19 c_cc entries, but
+    TCGETS2 only writes the first 17 and TCSETS2 only reads them.  Since
+    the termios rework in glibc 2.42, tcgetattr copies all 19 from an
+    uninitialized struct termios2 on its stack, so c_cc[17] and c_cc[18]
+    return whatever was there before.  Two tcgetattr calls on the same
+    terminal can then disagree, which fails Python's test_termios and
+    test_tty.
+    
+    Set _TERMIOS2_NCCS to 17 for sparc, as __KERNEL_NCCS was before 2.42.
+    The struct size and layout do not change, since c_ispeed is aligned to
+    4 bytes either way, and c_cc[17] onwards is filled with _POSIX_VDISABLE
+    again.
+    
+    Add a test that calls tcgetattr twice with different stack contents
+    and compares the results.
+    
+    Link: https://github.com/sparclinux/issues/issues/112
+    Signed-off-by: Stian Halseth <stian@itx.no>
+    Reviewed-by: Avinal Kumar <avinal.xlvii@gmail.com>
+    
+    (cherry picked from commit e4080b50a38a9e07b6fb5d75f3786e36031d8bd2)
+
+diff --git a/NEWS b/NEWS
+index a9a89bf6bc..1c561e43bf 100644
+--- a/NEWS
++++ b/NEWS
+@@ -22,6 +22,8 @@ The following bugs are resolved with this release:
+     cross-testing without python3 on target
+   [34509] libc: [m68k] Regression: Perl locks up after upgrading glibc
+     to 2.43
++  [34734] libc: sparc: tcgetattr returns uninitialized bytes in c_cc[17]
++    and c_cc[18]
+ 
+ Version 2.44
+ 
+diff --git a/sysdeps/unix/sysv/linux/Makefile b/sysdeps/unix/sysv/linux/Makefile
+index 14a56d5cc3..005847db7a 100644
+--- a/sysdeps/unix/sysv/linux/Makefile
++++ b/sysdeps/unix/sysv/linux/Makefile
+@@ -432,6 +432,7 @@ sysdep_headers += \
+   # sysdep_headers
+ 
+ tests += \
++  tst-tcgetattr-stack \
+   tst-termios-linux \
+   # tests
+ endif
+diff --git a/sysdeps/unix/sysv/linux/sparc/termios_arch.h b/sysdeps/unix/sysv/linux/sparc/termios_arch.h
+index ce8369847d..b230424943 100644
+--- a/sysdeps/unix/sysv/linux/sparc/termios_arch.h
++++ b/sysdeps/unix/sysv/linux/sparc/termios_arch.h
+@@ -17,7 +17,10 @@
+    License along with the GNU C Library; if not, see
+    <https://www.gnu.org/licenses/>.  */
+ 
+-#define _TERMIOS2_NCCS 19
++/* The kernel's struct termios2 has 19 c_cc entries, but TCGETS2 and
++   TCSETS2 only transfer the first 17.  The size and layout are the same
++   either way, since c_ispeed is aligned to 4 bytes.  */
++#define _TERMIOS2_NCCS 17
+ #define _HAVE_TERMIOS2_C_CC_BEFORE_C_LINE 0
+ 
+ #define _HAVE_STRUCT_OLD_TERMIOS 1
+diff --git a/sysdeps/unix/sysv/linux/tst-tcgetattr-stack.c b/sysdeps/unix/sysv/linux/tst-tcgetattr-stack.c
+new file mode 100644
+index 0000000000..b3cace6e85
+--- /dev/null
++++ b/sysdeps/unix/sysv/linux/tst-tcgetattr-stack.c
+@@ -0,0 +1,68 @@
++/* Check that tcgetattr does not return uninitialized stack contents.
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
++#include <termios.h>
++#include <unistd.h>
++
++#include <support/check.h>
++#include <support/tty.h>
++
++/* Fill the stack below the caller with PATTERN, so that whatever
++   tcgetattr leaves uninitialized in its own frame differs between
++   two calls.  */
++static void __attribute__ ((noinline, noclone))
++dirty_stack (int pattern)
++{
++  char buf[4096];
++  memset (buf, pattern, sizeof buf);
++  __asm__ volatile ("" : : "r" (buf) : "memory");
++}
++
++static void
++get (int fd, int pattern, struct termios *tio)
++{
++  memset (tio, pattern, sizeof *tio);
++  dirty_stack (pattern);
++  TEST_COMPARE (tcgetattr (fd, tio), 0);
++}
++
++static int
++do_test (void)
++{
++  struct termios a, b;
++  int outer, inner;
++
++  support_openpty (&outer, &inner, NULL, NULL, NULL);
++
++  get (inner, 0x5a, &a);
++  get (inner, 0xa5, &b);
++  TEST_COMPARE_BLOB (&a, sizeof a, &b, sizeof b);
++
++  cfmakeraw (&a);
++  TEST_COMPARE (tcsetattr (inner, TCSANOW, &a), 0);
++  get (inner, 0x5a, &a);
++  get (inner, 0xa5, &b);
++  TEST_COMPARE_BLOB (&a, sizeof a, &b, sizeof b);
++
++  close (inner);
++  close (outer);
++  return 0;
++}
++
++#include <support/test-driver.c>
+
+commit fb9f40898302ac9dd97c4ab48cd2d8fce3469465
+Author: Wang Lei <wangleiwave@gmail.com>
+Date:   Sun Oct 25 14:46:37 2026 +0800
+
+    x86: Bound Hygon non-temporal threshold [BZ #34875]
+    
+    When a hypervisor exposes a Hygon CPUID vendor but omits cache topology,
+    shared_per_thread is zero.  The generic cache initialization detects the
+    invalid threshold and uses a 64 MiB fallback, but the Hygon-specific
+    adjustment then overwrites it with shared_per_thread * 3 / 8, restoring
+    zero.  memcpy and memmove consequently enter the non-temporal path for
+    small copies and can crash during process startup.
+    
+    Only apply the Hygon heuristic when it produces a valid threshold.  This
+    preserves the generic fallback when cache information is unavailable while
+    retaining the Hygon tuning with valid cache data.
+    
+    Fixes: 213ffdfbbae6 ("x86: Lower non-temporal copy threshold for Hygon")
+    Bug: https://sourceware.org/bugzilla/show_bug.cgi?id=34875
+    Signed-off-by: Wang Lei <wangleiwave@gmail.com>
+    Reviewed-by: Adhemerval Zanella  <adhemerval.zanella@linaro.org>
+    
+    (cherry picked from commit 16b35b8904e3f29ef504c34458716881e6abf280)
+
+diff --git a/NEWS b/NEWS
+index 1c561e43bf..63744fbeeb 100644
+--- a/NEWS
++++ b/NEWS
+@@ -24,6 +24,8 @@ The following bugs are resolved with this release:
+     to 2.43
+   [34734] libc: sparc: tcgetattr returns uninitialized bytes in c_cc[17]
+     and c_cc[18]
++  [34875] string: 2.44 regression: Hygon non-temporal threshold can be
++    zero
+ 
+ Version 2.44
+ 
+diff --git a/sysdeps/x86/dl-cacheinfo.h b/sysdeps/x86/dl-cacheinfo.h
+index 674545c796..2d6b979215 100644
+--- a/sysdeps/x86/dl-cacheinfo.h
++++ b/sysdeps/x86/dl-cacheinfo.h
+@@ -1,5 +1,6 @@
+ /* Initialize x86 cache info.
+    Copyright (C) 2020-2026 Free Software Foundation, Inc.
++   Copyright The GNU Toolchain Authors.
+    This file is part of the GNU C Library.
+ 
+    The GNU C Library is free software; you can redistribute it and/or
+@@ -1281,7 +1282,14 @@ dl_init_cacheinfo (struct cpu_features *cpu_features)
+          Use 3/8 of the shared cache size per thread for memcpy and
+          memmove.  The memset threshold has already been initialized
+          above and is intentionally left unchanged.  */
+-      non_temporal_threshold = shared_per_thread * 3 / 8;
++      unsigned long int hygon_non_temporal_threshold
++	  = shared_per_thread * 3 / 8;
++
++      /* Missing cache information makes shared_per_thread zero.  Do not
++	 replace the 64 MiB fallback with an invalid threshold.  */
++      if (hygon_non_temporal_threshold >= minimum_non_temporal_threshold
++	  && hygon_non_temporal_threshold <= maximum_non_temporal_threshold)
++	non_temporal_threshold = hygon_non_temporal_threshold;
+     }
+ 
+   tunable_size = TUNABLE_GET (x86_memset_non_temporal_threshold, long int, NULL);
+
+commit 6b0445bd0b60186b9d5bef78bc87d7cc6cfc9df8
+Author: Adhemerval Zanella <adhemerval.zanella@linaro.org>
+Date:   Wed Oct 7 14:28:33 2026 -0300
+
+    Makefile.in: Run the build directory goals serially (BZ 34699)
+    
+    The builddir Makefile runs a separate make in the source directory
+    for each goal, so 'make -jN check xcheck' runs both at the same time.
+    
+    Since a subdirectory's xtests also builds and runs its tests, the two
+    instances build the same targets concurrently and fail when renaming
+    the shared temporary files.
+    
+    Add .NOTPARALLEL so the goals run one after another; each still builds
+    in parallel.
+    
+    Checked on x86_64-linux-gnu.
+    
+    Reviewed-by: Arjun Shankar <arjun@redhat.com>
+    
+    (cherry picked from commit 83daf36f1251d17200ffe7cce56e21f632a0c98e)
+
+diff --git a/Makefile.in b/Makefile.in
+index e40dcbbc78..9fd5468ba8 100644
+--- a/Makefile.in
++++ b/Makefile.in
+@@ -16,6 +16,8 @@ test-supported-fortify = @libc_cv_test_supported_fortify_source@
+ 
+ .PHONY: all install bench
+ 
++.NOTPARALLEL:
++
+ all .DEFAULT:
+ 	$(MAKE) -r PARALLELMFLAGS="$(PARALLELMFLAGS)" -C $(srcdir) objdir=`pwd` $@
+ 
+diff --git a/NEWS b/NEWS
+index 63744fbeeb..af203e9122 100644
+--- a/NEWS
++++ b/NEWS
+@@ -22,6 +22,7 @@ The following bugs are resolved with this release:
+     cross-testing without python3 on target
+   [34509] libc: [m68k] Regression: Perl locks up after upgrading glibc
+     to 2.43
++  [34699] build: Parallel build failures with make check xcheck
+   [34734] libc: sparc: tcgetattr returns uninitialized bytes in c_cc[17]
+     and c_cc[18]
+   [34875] string: 2.44 regression: Hygon non-temporal threshold can be
+
+commit 00f6968bbd4857f9eba2d19d3f825df0da181cd6
+Author: Adhemerval Zanella <adhemerval.zanella@linaro.org>
+Date:   Mon Sep 28 15:55:08 2026 -0300
+
+    aarch64: Return with ret from the la_pltexit path of _dl_runtime_profile
+    
+    The la_pltexit path returned to the caller with 'br lr', and an indirect
+    branch must land on a BTI instruction (which the caller's return site
+    does not have).
+    
+    Checked on aarch64-linux-gnu.
+    
+    Reviewed-by: Yury Khrustalev <yury.khrustalev@arm.com>
+    (cherry picked from commit 9976a737bef1ff4d52514dfb9808483a58331032)
+
+diff --git a/sysdeps/aarch64/dl-trampoline.S b/sysdeps/aarch64/dl-trampoline.S
+index b40d8bb31b..412fb85906 100644
+--- a/sysdeps/aarch64/dl-trampoline.S
++++ b/sysdeps/aarch64/dl-trampoline.S
+@@ -321,7 +321,9 @@ _dl_runtime_profile:
+ 	add	sp, sp, SF_SIZE + 16
+ 	cfi_adjust_cfa_offset (- SF_SIZE - 16)
+ 
+-	br	lr
++	/* Use ret instead of br: the caller's return site is not a BTI
++	   landing pad.  */
++	ret
+ 
+ 	cfi_endproc
+ 	.size _dl_runtime_profile, .-_dl_runtime_profile
+
+commit 5a068df1b69ffd81c8858dfeeade6ffc016000ba
+Author: Adhemerval Zanella <adhemerval.zanella@linaro.org>
+Date:   Mon Oct 26 09:38:30 2026 -0300
+
+    configure: Fix have-no-error-execstack substitution
+    
+    Commit a8455a0b7f9 renamed the configure variable to
+    libc_cv_test_no_error_execstack, but config.make.in still substitutes
+    libc_cv_no_error_execstack.
+    
+    Checked on x86_64-linux-gnu.
+    
+    (cherry picked from commit ac51044ef6ff50eb697bfc20b180209aaafae389)
+
+diff --git a/config.make.in b/config.make.in
+index 0ddc24a589..8b467a2efd 100644
+--- a/config.make.in
++++ b/config.make.in
+@@ -53,7 +53,7 @@ c++-bits-std_abs-h = @CXX_BITS_STD_ABS_H@
+ enable-werror = @enable_werror@
+ 
+ have-z-execstack = @libc_cv_z_execstack@
+-have-no-error-execstack = @libc_cv_no_error_execstack@
++have-no-error-execstack = @libc_cv_test_no_error_execstack@
+ have-protected-data = @libc_cv_protected_data@
+ have-insert = @libc_cv_insert@
+ have-glob-dat-reloc = @libc_cv_has_glob_dat@
+
+commit eb288d8ceff42d7b87ea33a2fa55fc8bc1a11496
+Author: Adhemerval Zanella <adhemerval.zanella@linaro.org>
+Date:   Thu Oct 22 15:19:07 2026 -0300
+
+    io: Fix fts FTS_CWDFD return from a followed directory (BZ 34781)
+    
+    When fts_read leaves a directory that the application asked it to
+    follow with fts_set (FTS_FOLLOW), it goes back through fts_symfd, a
+    descriptor for the parent directory saved when fts_read reached the
+    entry.
+    
+    It does this for plain directories marked from the fts_children
+    list as well, not only for symbolic links.  With FTS_CWDFD, FCHDIR
+    makes that descriptor the virtual working directory as if it were
+    changing one level down, so it also pushes the followed directory on
+    the descriptor ring, and fts_read then closes fts_symfd.  fts_cwd_fd is
+    then a closed descriptor, the following entries fail with EBADF and are
+    returned as FTS_DNR or FTS_NS without their contents, while fts_read
+    and fts_close report success.  fts also closes the descriptor again
+    later, and if the application opened a file in the meantime, it got
+    the same descriptor number, so fts uses that file as its working
+    directory and then closes it.
+    
+    Make fts_symfd the virtual working directory without pushing the
+    current one, and drop the ring entry pushed when fts entered the
+    followed directory, since it refers to the same directory as
+    fts_symfd.
+    
+    Following a symbolic link in a physical walk fails earlier because of
+    BZ 34775, but plain directories trigger the issue.  The gnulib has the
+    same issue since FTS_CWDFD was added in 2006.
+    
+    Checked on x86_64-linux-gnu and i686-linux-gnu.
+    
+    Reviewed-by: Collin Funk <collin.funk1@gmail.com>
+    
+    (cherry picked from commit 44f548ed82ad51744bcd0b14d121ad237b71a9b3)
+
+diff --git a/NEWS b/NEWS
+index af203e9122..64be502155 100644
+--- a/NEWS
++++ b/NEWS
+@@ -25,6 +25,8 @@ The following bugs are resolved with this release:
+   [34699] build: Parallel build failures with make check xcheck
+   [34734] libc: sparc: tcgetattr returns uninitialized bytes in c_cc[17]
+     and c_cc[18]
++  [34781] libc: fts: FTS_CWDFD walk breaks after leaving a directory
++    followed with FTS_FOLLOW
+   [34875] string: 2.44 regression: Hygon non-temporal threshold can be
+     zero
+ 
+diff --git a/io/Makefile b/io/Makefile
+index 2a5b4dcb65..970d4353d7 100644
+--- a/io/Makefile
++++ b/io/Makefile
+@@ -198,6 +198,7 @@ tests := \
+   tst-fstatat \
+   tst-fts \
+   tst-fts-bz22944 \
++  tst-fts-cwdfd-follow \
+   tst-fts-lfs \
+   tst-fts-newflags \
+   tst-ftw-bz26353 \
+diff --git a/io/fts-common.c b/io/fts-common.c
+index 3825f0aeb4..14b1d4a5d2 100644
+--- a/io/fts-common.c
++++ b/io/fts-common.c
+@@ -1140,11 +1140,28 @@ cd_dot_dot:
+                         SET(FTS_STOP);
+                 }
+         } else if (p->fts_flags & FTS_SYMFOLLOW) {
+-                if (FCHDIR(sp, p->fts_symfd)) {
+-                        p->fts_errno = errno;
+-                        SET(FTS_STOP);
++                if (ISSET(FTS_CWDFD)) {
++                        /* The descriptor pushed on the ring when changing
++                           into P refers to the same directory as
++                           fts_symfd, so discard it.  It is not there if
++                           the change failed, and the ring is empty if
++                           deeper levels displaced it.  */
++                        if (!(p->fts_flags & FTS_DONTCHDIR)
++                            && ! i_ring_empty (&sp->fts_fd_ring)) {
++                                int fd = i_ring_pop (&sp->fts_fd_ring);
++                                if (0 <= fd)
++                                        close (fd);
++                        }
++                        /* fts_symfd becomes the virtual working directory,
++                           so it must not be closed here.  */
++                        cwd_advance_fd (sp, p->fts_symfd, false);
++                } else {
++                        if (FCHDIR(sp, p->fts_symfd)) {
++                                p->fts_errno = errno;
++                                SET(FTS_STOP);
++                        }
++                        (void)close(p->fts_symfd);
+                 }
+-                (void)close(p->fts_symfd);
+         } else if (!(p->fts_flags & FTS_DONTCHDIR) &&
+                    fts_safe_changedir(sp, p->fts_parent, -1, "..")) {
+                 p->fts_errno = errno;
+diff --git a/io/tst-fts-cwdfd-follow.c b/io/tst-fts-cwdfd-follow.c
+new file mode 100644
+index 0000000000..d52321a7a8
+--- /dev/null
++++ b/io/tst-fts-cwdfd-follow.c
+@@ -0,0 +1,217 @@
++/* Check fts_set FTS_FOLLOW on directories in an FTS_CWDFD walk (BZ 34781).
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
++#include <array_length.h>
++#include <errno.h>
++#include <fcntl.h>
++#include <fts.h>
++#include <stdbool.h>
++#include <stdio.h>
++#include <stdlib.h>
++#include <string.h>
++#include <sys/stat.h>
++#include <support/check.h>
++#include <support/descriptors.h>
++#include <support/support.h>
++#include <support/temp_file.h>
++#include <support/xunistd.h>
++
++static char *root;
++
++/* Create the tree:
++
++     root/a/file
++     root/b/file
++     root/c/d/e/f/g/h/file
++     root/z/file
++
++   There are no symbolic links and the walk follows plain directories.  The
++   nested directories under root/c are deep enough to exhaust the descriptor
++   ring used by FTS_CWDFD, so the return from root/c can not rely on it.  */
++static void
++do_prepare (int argc, char **argv)
++{
++  char *tempdir = support_create_temp_directory ("tst-fts-cwdfd-follow-");
++  root = xasprintf ("%s/root", tempdir);
++  free (tempdir);
++  xmkdir (root, 0700);
++  add_temp_file (root);
++
++  static const char *const dirs[] =
++    {
++      "a",
++      "b",
++      "c",
++      "c/d",
++      "c/d/e",
++      "c/d/e/f",
++      "c/d/e/f/g",
++      "c/d/e/f/g/h",
++      "z"
++    };
++  for (size_t i = 0; i < array_length (dirs); i++)
++    {
++      char *path = xasprintf ("%s/%s", root, dirs[i]);
++      xmkdir (path, 0700);
++      add_temp_file (path);
++      free (path);
++    }
++
++  static const char *const files[] =
++    {
++      "a/file",
++      "b/file",
++      "c/d/e/f/g/h/file",
++      "z/file"
++    };
++  for (size_t i = 0; i < array_length (files); i++)
++    {
++      char *path = xasprintf ("%s/%s", root, files[i]);
++      xclose (xopen (path, O_WRONLY | O_CREAT | O_EXCL, 0600));
++      add_temp_file (path);
++      free (path);
++    }
++}
++#define PREPARE do_prepare
++
++static int
++compare_name (const FTSENT **a, const FTSENT **b)
++{
++  return strcmp ((*a)->fts_name, (*b)->fts_name);
++}
++
++static const char *const expected[] =
++  {
++    "a",
++    "a/file",
++    "b",
++    "b/file",
++    "c",
++    "c/d",
++    "c/d/e",
++    "c/d/e/f",
++    "c/d/e/f/g",
++    "c/d/e/f/g/h",
++    "c/d/e/f/g/h/file",
++    "z",
++    "z/file"
++  };
++
++static void
++check_walk (int options, bool sort)
++{
++  printf ("info: options=%#x sort=%d\n", options, sort);
++
++  struct support_descriptors *descriptors = support_descriptors_list ();
++
++  char *paths[] = { root, NULL };
++  FTS *fts = fts_open (paths, options, sort ? compare_name : NULL);
++  TEST_VERIFY_EXIT (fts != NULL);
++
++  bool seen[array_length (expected)] = { false };
++  /* Descriptors that the application opens during the walk.  */
++  int fds[4];
++  size_t nfds = 0;
++  size_t rootlen = strlen (root);
++  FTSENT *ent;
++  while ((ent = fts_read (fts)) != NULL)
++    {
++      const char *rel = ent->fts_path + rootlen;
++      if (*rel == '/')
++        rel++;
++
++      if (ent->fts_info != FTS_D
++	  && ent->fts_info != FTS_DP
++          && ent->fts_info != FTS_F)
++        {
++          FAIL ("%s: unexpected fts_info %d (fts_errno %d)", ent->fts_path,
++                ent->fts_info, ent->fts_errno);
++          continue;
++        }
++
++      /* The returned entry must be reachable through fts_accpath from the
++	 current, possibly virtual, working directory.  */
++      int dirfd = (options & FTS_CWDFD) ? fts->fts_cwd_fd : AT_FDCWD;
++      struct stat st;
++      if (fstatat (dirfd, ent->fts_accpath, &st, AT_SYMLINK_NOFOLLOW) != 0)
++        FAIL ("%s: fstatat (%s): %m", ent->fts_path, ent->fts_accpath);
++      else
++        TEST_VERIFY (st.st_ino == ent->fts_statp->st_ino);
++
++      /* Follow every child of root before fts_read reaches it.  fts_read does
++	 not apply the instruction to the first child.  */
++      if (ent->fts_level == FTS_ROOTLEVEL && ent->fts_info == FTS_D)
++        for (FTSENT *child = fts_children (fts, 0);
++	     child != NULL;
++             child = child->fts_link)
++          TEST_COMPARE (fts_set (fts, child, FTS_FOLLOW), 0);
++
++      /* If fts closed the descriptor of its working directory when it left
++	 the followed directory, this open reuses it.  */
++      if (ent->fts_level == 1 && ent->fts_info == FTS_DP)
++        {
++          TEST_VERIFY_EXIT (nfds < array_length (fds));
++          fds[nfds++] = xopen ("/dev/null", O_RDONLY, 0);
++        }
++
++      if (ent->fts_info != FTS_DP)
++        for (size_t i = 0; i < array_length (expected); i++)
++          if (strcmp (rel, expected[i]) == 0)
++            {
++              TEST_VERIFY (!seen[i]);
++              seen[i] = true;
++            }
++    }
++  TEST_COMPARE (errno, 0);
++  TEST_COMPARE (fts_close (fts), 0);
++
++  for (size_t i = 0; i < array_length (expected); i++)
++    if (!seen[i])
++      FAIL ("%s/%s was not visited", root, expected[i]);
++
++  /* fts must not close descriptors that it does not own.  */
++  for (size_t i = 0; i < nfds; i++)
++    if (fcntl (fds[i], F_GETFD) < 0)
++      FAIL ("descriptor %d was closed by fts: %m", fds[i]);
++    else
++      xclose (fds[i]);
++
++  support_descriptors_check (descriptors);
++  support_descriptors_free (descriptors);
++}
++
++static int
++do_test (void)
++{
++  static const int options[] =
++    {
++      FTS_PHYSICAL,
++      FTS_PHYSICAL | FTS_CWDFD,
++      FTS_PHYSICAL | FTS_CWDFD | FTS_DEFER_STAT,
++    };
++
++  for (size_t i = 0; i < array_length (options); i++)
++    {
++      check_walk (options[i], true);
++      check_walk (options[i], false);
++    }
++
++  return 0;
++}
++
++#include <support/test-driver.c>
+
+commit 42c8bd03fbd4cd4051157a9728fcd6505596e767
+Author: Adhemerval Zanella <adhemerval.zanella@linaro.org>
+Date:   Thu Oct 22 15:19:08 2026 -0300
+
+    io: Fix fts_set FTS_FOLLOW in a physical walk (BZ 34775)
+    
+    The fts implementation imported from gnulib in glibc 2.44 opens
+    directories with O_NOFOLLOW in an FTS_PHYSICAL walk, except for command
+    line arguments with FTS_COMFOLLOW.  It does not take into account
+    entries that the application asked to follow with fts_set (FTS_FOLLOW),
+    fts_read stats the target of the symbolic link and returns it as FTS_D,
+    but opening it then fails with ENOTDIR, so it is returned again as
+    FTS_DNR and its contents are never visited.  Without FTS_NOCHDIR, the
+    descriptor that fts keeps to return from the followed directory is also
+    leaked.
+    
+    Mark the entries followed with FTS_FOLLOW with a new private fts_flags
+    bit (FTS_FOLLOWED).  FTS_SYMFOLLOW can not be used because it is only set
+    when fts changes the working directory, and it implies a valid
+    fts_symfd.  The directory of such an entry is opened without O_NOFOLLOW,
+    both in fts_build and in fts_safe_changedir.  Since O_NOFOLLOW no longer
+    protects against the directory being replaced between the stat and the
+    open, fts_safe_changedir checks its device and inode as it already does
+    for FTS_LOGICAL.  The fts implementation in glibc 2.43 always did this
+    check.
+    
+    The test covers the default mode, FTS_NOCHDIR (as used by OpenSCAP,
+    where the issue was found), and FTS_CWDFD, following the link either
+    from the FTS_SL entry or from the fts_children list before fts_read
+    reaches it.
+    
+    gnulib has the same issue since 2010.
+    
+    Checked on x86_64-linux-gnu and i686-linux-gnu.
+    
+    Reported-by: Matthew Burket <mburket@redhat.com>
+    Reviewed-by: Collin Funk <collin.funk1@gmail.com>
+    
+    (cherry picked from commit eb897a3dd582e2a6d092e2efa617bb05d0b6e6f9)
+
+diff --git a/NEWS b/NEWS
+index 64be502155..d22b2d7904 100644
+--- a/NEWS
++++ b/NEWS
+@@ -25,6 +25,7 @@ The following bugs are resolved with this release:
+   [34699] build: Parallel build failures with make check xcheck
+   [34734] libc: sparc: tcgetattr returns uninitialized bytes in c_cc[17]
+     and c_cc[18]
++  [34775] libc: Regression in fts with FTS_FOLLOW
+   [34781] libc: fts: FTS_CWDFD walk breaks after leaving a directory
+     followed with FTS_FOLLOW
+   [34875] string: 2.44 regression: Hygon non-temporal threshold can be
+diff --git a/io/Makefile b/io/Makefile
+index 970d4353d7..6399489302 100644
+--- a/io/Makefile
++++ b/io/Makefile
+@@ -199,6 +199,7 @@ tests := \
+   tst-fts \
+   tst-fts-bz22944 \
+   tst-fts-cwdfd-follow \
++  tst-fts-follow \
+   tst-fts-lfs \
+   tst-fts-newflags \
+   tst-ftw-bz26353 \
+diff --git a/io/fts-common.c b/io/fts-common.c
+index 14b1d4a5d2..c71939df06 100644
+--- a/io/fts-common.c
++++ b/io/fts-common.c
+@@ -302,6 +302,13 @@ static int      fts_safe_changedir (FTSOBJ *, FTSENTRY *, int, const char *);
+                            ? (cwd_advance_fd ((sp), (fd), true), 0) \
+                            : fchdir (fd)))
+ 
++/* fts_read sets FTS_FOLLOWED, a private fts_flags bit defined with the
++   others in fts.h, on an entry that the application asked it to follow
++   with FTS_FOLLOW, even if it is not a symbolic link (an entry from the
++   fts_children list).  Unlike FTS_SYMFOLLOW, it is also set with
++   FTS_NOCHDIR.  Such a directory must be opened without O_NOFOLLOW, even
++   in a physical walk.  */
++
+ 
+ /* fts_build flags */
+ /* FIXME: make this an enum */
+@@ -398,14 +405,15 @@ restore_initial_cwd (FTSOBJ *sp)
+ 
+ /* Open the directory DIR if possible, and return a file
+    descriptor.  Return -1 and set errno on failure.  It doesn't matter
+-   whether the file descriptor has read or write access.  */
++   whether the file descriptor has read or write access.  In a physical
++   walk, DIR is not followed if it is a symbolic link (unless FOLLOW).  */
+ 
+ static int
+ internal_function
+-diropen (FTSOBJ const *sp, char const *dir)
++diropen (FTSOBJ const *sp, char const *dir, bool follow)
+ {
+   int open_flags = (O_SEARCH | O_CLOEXEC | O_DIRECTORY | O_NOCTTY | O_NONBLOCK
+-                    | (ISSET (FTS_PHYSICAL) ? O_NOFOLLOW : 0));
++                    | (ISSET (FTS_PHYSICAL) && !follow ? O_NOFOLLOW : 0));
+ 
+   int fd = (ISSET (FTS_CWDFD)
+             ? openat (sp->fts_cwd_fd, dir, open_flags)
+@@ -600,7 +608,7 @@ FTS_OPEN (char * const *argv,
+          * descriptor we run anyway, just more slowly.
+          */
+         if (!ISSET(FTS_NOCHDIR) && !ISSET(FTS_CWDFD)
+-            && (sp->fts_rfd = diropen (sp, ".")) < 0)
++            && (sp->fts_rfd = diropen (sp, ".", false)) < 0)
+                 SET(FTS_NOCHDIR);
+ 
+         i_ring_init (&sp->fts_fd_ring, -1);
+@@ -935,8 +943,9 @@ FTS_READ (FTSOBJ *sp)
+         if (instr == FTS_FOLLOW &&
+             (p->fts_info == FTS_SL || p->fts_info == FTS_SLNONE)) {
+                 p->fts_info = fts_stat(sp, p, true);
++                p->fts_flags |= FTS_FOLLOWED;
+                 if (p->fts_info == FTS_D && !ISSET(FTS_NOCHDIR)) {
+-                        if ((p->fts_symfd = diropen (sp, ".")) < 0) {
++                        if ((p->fts_symfd = diropen (sp, ".", false)) < 0) {
+                                 p->fts_errno = errno;
+                                 p->fts_info = FTS_ERR;
+                         } else
+@@ -1061,8 +1070,10 @@ next: ;
+                         goto next;
+                 if (p->fts_instr == FTS_FOLLOW) {
+                         p->fts_info = fts_stat(sp, p, true);
++                        p->fts_flags |= FTS_FOLLOWED;
+                         if (p->fts_info == FTS_D && !ISSET(FTS_NOCHDIR)) {
+-                                if ((p->fts_symfd = diropen (sp, ".")) < 0) {
++                                if ((p->fts_symfd
++                                     = diropen (sp, ".", false)) < 0) {
+                                         p->fts_errno = errno;
+                                         p->fts_info = FTS_ERR;
+                                 } else
+@@ -1252,7 +1263,7 @@ FTS_CHILDREN (FTSOBJ *sp, int instr)
+             ISSET(FTS_NOCHDIR))
+                 return (sp->fts_child = fts_build(sp, instr));
+ 
+-        int fd = diropen (sp, ".");
++        int fd = diropen (sp, ".", false);
+         if (fd < 0)
+                 return (sp->fts_child = NULL);
+         sp->fts_child = fts_build(sp, instr);
+@@ -1333,6 +1344,7 @@ set_stat_type (struct STRUCT_STAT *st, unsigned int dtype)
+                    ? sp->fts_cwd_fd : AT_FDCWD),                \
+                   file,                                         \
+                   (((ISSET(FTS_PHYSICAL)                        \
++                     && ! (cur->fts_flags & FTS_FOLLOWED)       \
+                      && ! (ISSET(FTS_COMFOLLOW)                 \
+                            && cur->fts_level == FTS_ROOTLEVEL)) \
+                     ? O_NOFOLLOW : 0)),                         \
+@@ -2177,19 +2189,24 @@ fts_safe_changedir (FTSOBJ *sp, FTSENTRY *p, int fd, char const *dir)
+               }
+           }
+ 
++        /* P was reached through a symbolic link at the application's
++           request (FTS_FOLLOW), so it must be followed again here.  */
++        bool follow = ! is_dotdot && (p->fts_flags & FTS_FOLLOWED);
++
+         int newfd = fd;
+-        if (fd < 0 && (newfd = diropen (sp, dir)) < 0)
++        if (fd < 0 && (newfd = diropen (sp, dir, follow)) < 0)
+           return -1;
+ 
+         /* The following dev/inode check is necessary if we're doing a
+            "logical" traversal (through symlinks, a la chown -L), if the
+-           system lacks O_NOFOLLOW support, or if we're changing to ".."
++           system lacks O_NOFOLLOW support, if we're following a symlink
++           at the application's request, or if we're changing to ".."
+            (but not via a popped file descriptor).  When changing to the
+            name "..", O_NOFOLLOW can't help.  In general, when the target is
+            not "..", diropen's use of O_NOFOLLOW ensures we don't mistakenly
+            follow a symlink, so we can avoid the expense of this fstat.  */
+         int ret;
+-        if (ISSET(FTS_LOGICAL) || ! HAVE_WORKING_O_NOFOLLOW
++        if (ISSET(FTS_LOGICAL) || ! HAVE_WORKING_O_NOFOLLOW || follow
+             || (dir && streq (dir, "..")))
+           {
+             struct STRUCT_STAT sb;
+diff --git a/io/fts.h b/io/fts.h
+index 50636e6c87..818eb6b3b2 100644
+--- a/io/fts.h
++++ b/io/fts.h
+@@ -258,6 +258,7 @@ typedef struct _ftsent {
+ 
+ #define	FTS_DONTCHDIR	 0x01		/* don't chdir .. to the parent */
+ #define	FTS_SYMFOLLOW	 0x02		/* followed a symlink to get here */
++#define	FTS_FOLLOWED	 0x04		/* followed with fts_set FTS_FOLLOW */
+ 	unsigned short fts_flags;	/* private flags for FTSENT structure */
+ 
+ #define	FTS_AGAIN	 1		/* read node again */
+diff --git a/io/tst-fts-follow.c b/io/tst-fts-follow.c
+new file mode 100644
+index 0000000000..39b8e350a2
+--- /dev/null
++++ b/io/tst-fts-follow.c
+@@ -0,0 +1,249 @@
++/* Test fts_set with FTS_FOLLOW on a symbolic link to a directory (BZ 34775).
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
++#include <array_length.h>
++#include <errno.h>
++#include <fcntl.h>
++#include <fts.h>
++#include <stdbool.h>
++#include <stdio.h>
++#include <stdlib.h>
++#include <string.h>
++#include <sys/stat.h>
++#include <support/check.h>
++#include <support/descriptors.h>
++#include <support/support.h>
++#include <support/temp_file.h>
++#include <support/xunistd.h>
++
++static char *root;
++
++/* Create the tree:
++
++     root/aa
++     root/link -> target
++     root/target/file
++     root/target/a/b/c/d/e/file
++     root/zz
++
++   The nested directories are deep enough to exhaust the descriptor ring used
++   by FTS_CWDFD, so the return from the followed directory can not rely on it.
++   The files after "link" in name order check that the walk resumes in the
++   right directory.  */
++static void
++do_prepare (int argc, char **argv)
++{
++  char *tempdir = support_create_temp_directory ("tst-fts-follow-");
++  root = xasprintf ("%s/root", tempdir);
++  free (tempdir);
++  xmkdir (root, 0700);
++  add_temp_file (root);
++
++  static const char *const dirs[] =
++    {
++      "target",
++      "target/a",
++      "target/a/b",
++      "target/a/b/c",
++      "target/a/b/c/d",
++      "target/a/b/c/d/e"
++    };
++  for (size_t i = 0; i < array_length (dirs); i++)
++    {
++      char *path = xasprintf ("%s/%s", root, dirs[i]);
++      xmkdir (path, 0700);
++      add_temp_file (path);
++      free (path);
++    }
++
++  static const char *const files[] =
++    {
++      "aa",
++      "zz",
++      "target/file",
++      "target/a/b/c/d/e/file"
++    };
++  for (size_t i = 0; i < array_length (files); i++)
++    {
++      char *path = xasprintf ("%s/%s", root, files[i]);
++      xclose (xopen (path, O_WRONLY | O_CREAT | O_EXCL, 0600));
++      add_temp_file (path);
++      free (path);
++    }
++
++  char *path = xasprintf ("%s/link", root);
++  xsymlink ("target", path);
++  add_temp_file (path);
++  free (path);
++}
++#define PREPARE do_prepare
++
++static int
++compare_name (const FTSENT **a, const FTSENT **b)
++{
++  return strcmp ((*a)->fts_name, (*b)->fts_name);
++}
++
++enum follow_mode
++  {
++    /* fts_set on the FTS_SL entry returned by fts_read.  */
++    follow_returned,
++    /* fts_set on the entry from fts_children of root, before fts_read
++       reaches it.  */
++    follow_children,
++  };
++
++static const char *const expected[] =
++  {
++    "link",
++    "link/file",
++    "link/a/b/c/d/e/file",
++    "target/file",
++    "aa",
++    "zz"
++  };
++
++static void
++check_walk (int options, enum follow_mode mode, bool sort)
++{
++  printf ("info: options=%#x mode=%s sort=%d\n", options,
++          mode == follow_returned ? "returned" : "children", sort);
++
++  struct support_descriptors *descriptors = support_descriptors_list ();
++  char *cwd = getcwd (NULL, 0);
++  TEST_VERIFY_EXIT (cwd != NULL);
++
++  char *paths[] = { root, NULL };
++  FTS *fts = fts_open (paths, options, sort ? compare_name : NULL);
++  TEST_VERIFY_EXIT (fts != NULL);
++
++  bool seen[array_length (expected)] = { false };
++  size_t rootlen = strlen (root);
++  bool followed = false;
++  FTSENT *ent;
++  while ((ent = fts_read (fts)) != NULL)
++    {
++      const char *rel = ent->fts_path + rootlen;
++      if (*rel == '/')
++        rel++;
++
++      if (ent->fts_info == FTS_DNR
++	  || ent->fts_info == FTS_ERR
++          || ent->fts_info == FTS_NS
++	  || ent->fts_info == FTS_DC)
++        FAIL ("%s: unexpected fts_info %d (fts_errno %d)", ent->fts_path,
++              ent->fts_info, ent->fts_errno);
++
++      if (ent->fts_info == FTS_SL)
++        {
++          /* With follow_children, fts_read still returns the entry once
++	     without following it if it is the first child.  */
++          TEST_COMPARE_STRING (rel, "link");
++          if (mode == follow_returned)
++            {
++              TEST_VERIFY (!followed);
++              TEST_COMPARE (fts_set (fts, ent, FTS_FOLLOW), 0);
++              followed = true;
++            }
++          continue;
++        }
++
++      /* The returned entry must be reachable through fts_accpath from the
++	 current, possibly virtual, working directory.  */
++      int dirfd = (options & FTS_CWDFD) ? fts->fts_cwd_fd : AT_FDCWD;
++      {
++	struct stat st;
++	int flags = strcmp (rel, "link") == 0 ? 0 : AT_SYMLINK_NOFOLLOW;
++	if (fstatat (dirfd, ent->fts_accpath, &st, flags) != 0)
++	  FAIL ("%s: fstatat (%s): %m", ent->fts_path, ent->fts_accpath);
++	else
++	  TEST_VERIFY (st.st_ino == ent->fts_statp->st_ino);
++      }
++
++      if (mode == follow_children
++	  && ent->fts_level == FTS_ROOTLEVEL
++          && ent->fts_info == FTS_D)
++        {
++          FTSENT *child;
++          for (child = fts_children (fts, 0); child != NULL;
++               child = child->fts_link)
++            if (strcmp (child->fts_name, "link") == 0)
++              break;
++          TEST_VERIFY_EXIT (child != NULL);
++          TEST_COMPARE (fts_set (fts, child, FTS_FOLLOW), 0);
++          followed = true;
++        }
++
++      if (ent->fts_info == FTS_D && strcmp (rel, "link") == 0)
++        TEST_VERIFY (followed);
++
++      if (ent->fts_info == FTS_D || ent->fts_info == FTS_F)
++        for (size_t i = 0; i < array_length (expected); i++)
++          if (strcmp (rel, expected[i]) == 0)
++            {
++              TEST_VERIFY (!seen[i]);
++              seen[i] = true;
++            }
++    }
++  TEST_COMPARE (errno, 0);
++  TEST_COMPARE (fts_close (fts), 0);
++
++  for (size_t i = 0; i < array_length (expected); i++)
++    if (!seen[i])
++      FAIL ("%s/%s was not visited", root, expected[i]);
++
++  char *cwd_after = getcwd (NULL, 0);
++  TEST_VERIFY_EXIT (cwd_after != NULL);
++  TEST_COMPARE_STRING (cwd, cwd_after);
++  free (cwd_after);
++  free (cwd);
++
++  support_descriptors_check (descriptors);
++  support_descriptors_free (descriptors);
++}
++
++static int
++do_test (void)
++{
++  static const int options[] =
++    {
++      FTS_PHYSICAL,
++      FTS_PHYSICAL | FTS_NOCHDIR,
++      FTS_PHYSICAL | FTS_COMFOLLOW | FTS_NOCHDIR,
++      FTS_PHYSICAL | FTS_CWDFD,
++      FTS_PHYSICAL | FTS_CWDFD | FTS_DEFER_STAT,
++    };
++
++  for (size_t i = 0; i < array_length (options); i++)
++    {
++      check_walk (options[i], follow_returned, true);
++      check_walk (options[i], follow_returned, false);
++      /* With FTS_NOCHDIR, fts_read stats a sibling entry marked with
++	 FTS_FOLLOW before it builds the entry's path, so it checks the wrong
++	 file.  This is a long-standing issue unrelated to BZ 34775.  */
++      if (!(options[i] & FTS_NOCHDIR))
++	{
++	  check_walk (options[i], follow_children, true);
++	  check_walk (options[i], follow_children, false);
++	}
++    }
++
++  return 0;
++}
++
++#include <support/test-driver.c>
+
+commit d1e132966ebfc359a86f8b613995c104b4b130bc
+Author: Ahelenia Ziemiańska <nabijaczleweli@nabijaczleweli.xyz>
+Date:   Thu Oct 22 15:19:09 2026 -0300
+
+    io: Fix fts_pathlen overflow for paths longer than USHRT_MAX (BZ 34782)
+    
+    The fts implementation imported from gnulib in glibc 2.44 uses size_t
+    for path lengths, but glibc keeps the historical FTSENT layout, where
+    fts_pathlen is an unsigned short.
+    
+    The overflow checks in fts_build and fts_palloc compare size_t values, so
+    they never trigger, and once a path gets longer than USHRT_MAX the
+    FTSENT::fts_pathlen wraps around.
+    
+    Check for overflow against the type of the field that receives the
+    length, so fts_build fails with ENAMETOOLONG before a path gets longer
+    than USHRT_MAX.
+    
+    Checked on x86_64-linux-gnu and i686-linux-gnu.
+    
+    Co-authored-by: Adhemerval Zanella <adhemerval.zanella@linaro.org>
+    Signed-off-by: Ahelenia Ziemiańska <nabijaczleweli@nabijaczleweli.xyz>
+    Reviewed-by: Collin Funk <collin.funk1@gmail.com>
+    
+    (cherry picked from commit a8c5a1366f039a4de0e685c7c152e32a5827ceba)
+
+diff --git a/NEWS b/NEWS
+index d22b2d7904..9f362f4560 100644
+--- a/NEWS
++++ b/NEWS
+@@ -28,6 +28,8 @@ The following bugs are resolved with this release:
+   [34775] libc: Regression in fts with FTS_FOLLOW
+   [34781] libc: fts: FTS_CWDFD walk breaks after leaving a directory
+     followed with FTS_FOLLOW
++  [34782] libc: fts: wrong fts_path and fts_pathlen for paths longer
++    than USHRT_MAX
+   [34875] string: 2.44 regression: Hygon non-temporal threshold can be
+     zero
+ 
+diff --git a/io/Makefile b/io/Makefile
+index 6399489302..427a14bec7 100644
+--- a/io/Makefile
++++ b/io/Makefile
+@@ -198,6 +198,7 @@ tests := \
+   tst-fstatat \
+   tst-fts \
+   tst-fts-bz22944 \
++  tst-fts-bz34782 \
+   tst-fts-cwdfd-follow \
+   tst-fts-follow \
+   tst-fts-lfs \
+diff --git a/io/fts-common.c b/io/fts-common.c
+index c71939df06..d3219071d9 100644
+--- a/io/fts-common.c
++++ b/io/fts-common.c
+@@ -66,6 +66,7 @@ static char sccsid[] = "@(#)fts.c       8.6 (Berkeley) 8/14/94";
+ #include <stdlib.h>
+ #include <string.h>
+ #include <unistd.h>
++#include <intprops.h>
+ 
+ /* Support for the LFS API version.  */
+ #ifndef FTS_OPEN
+@@ -1588,14 +1589,15 @@ mem1: ;
+                         maxlen = sp->fts_pathlen - len;
+                 }
+ 
+-                size_t new_len = len + d_namelen;
+-                if (new_len < len) {
++                if (INT_ADD_WRAPV (len, d_namelen, &p->fts_pathlen)) {
+                         /*
+-                         * In the unlikely event that we would end up
+-                         * with a file name longer than SIZE_MAX, free up
++                         * For !_LIBC In the unlikely event that we would end
++                         * up with a file name longer than SIZE_MAX, free up
+                          * the current structure and the structures already
+                          * allocated, then error out with ENAMETOOLONG.
+-                         */
++                         *
++                         * However, for _LIBC the FTSENT::fts_pathlen is an
++                         * unsigned short, so it can wrap around here.  */
+                         free(FTSENT_WRAPPER(p));
+                         fts_lfree(head);
+                         closedir_and_clear(FTSENT_DIRP(cur));
+@@ -1606,7 +1608,6 @@ mem1: ;
+                 }
+                 p->fts_level = level;
+                 p->fts_parent = sp->fts_cur;
+-                p->fts_pathlen = new_len;
+ 
+                 /* Store dirent.d_ino, in case we need to sort
+                    entries before processing them.  */
+@@ -2073,18 +2074,15 @@ static bool
+ internal_function
+ fts_palloc (FTSOBJ *sp, size_t more)
+ {
+-        size_t new_len = sp->fts_pathlen + more + 256;
+-
+         /*
+-         * See if fts_pathlen would overflow.
++         * See if fts_pathlen, an int in an FTS, would overflow.
+          */
+-        if (new_len < sp->fts_pathlen) {
++        if (INT_ADD_WRAPV (sp->fts_pathlen, more + 256, &sp->fts_pathlen)) {
+                 free(sp->fts_path);
+                 sp->fts_path = NULL;
+                 __set_errno (ENAMETOOLONG);
+                 return false;
+         }
+-        sp->fts_pathlen = new_len;
+         char *p = realloc(sp->fts_path, sp->fts_pathlen);
+         if (p == NULL) {
+                 free(sp->fts_path);
+diff --git a/io/tst-fts-bz22944.c b/io/tst-fts-bz22944.c
+index 7f86045234..2add7c0e29 100644
+--- a/io/tst-fts-bz22944.c
++++ b/io/tst-fts-bz22944.c
+@@ -18,14 +18,22 @@
+ 
+ #include <fts.h>
+ #include <errno.h>
++#include <limits.h>
++#include <stdbool.h>
+ #include <stdio.h>
++#include <stdlib.h>
++#include <string.h>
+ #include <support/check.h>
++#include <support/support.h>
+ #include <support/temp_file.h>
+ #include <support/xunistd.h>
+ 
+-#define BASENAME "tst-fts-bz22944."
++#ifndef BASENAME
++# define BASENAME "tst-fts-bz22944."
++# define NESTED_DEPTH 150
++#endif
+ 
+-enum { nested_depth = 150 };
++enum { nested_depth = NESTED_DEPTH };
+ static const char dir_name[] = { [0 ... 254] = 'A', '\0' };
+ 
+ static void
+@@ -61,11 +69,32 @@ int
+ do_test (void)
+ {
+   char *tempdir = support_create_temp_directory (BASENAME);
++  size_t tempdir_len = strlen (tempdir);
++  size_t level_len = 1 + strlen (dir_name);
++
++  /* The fts_path of the deepest directory.  The fts_path of a directory at
++     level N is its first TEMPDIR_LEN + N * LEVEL_LEN bytes.  */
++  size_t full_path_len = tempdir_len + level_len * nested_depth;
++  char *full_path = xmalloc (full_path_len + 1);
++  char *p = stpcpy (full_path, tempdir);
++
+   xchdir (tempdir);
+   for (int i = 0; i < nested_depth; i++)
+     {
+       check_mkdir (dir_name);
+       xchdir (dir_name);
++      *p++ = '/';
++      p = stpcpy (p, dir_name);
++    }
++
++  /* FTSENT::fts_pathlen is an unsigned short, so fts must stop with
++     ENAMETOOLONG instead of returning a path longer than USHRT_MAX.  */
++  int expected_dirs = nested_depth + 1;
++  int expected_errno = 0;
++  if (full_path_len > USHRT_MAX)
++    {
++      expected_dirs = 1 + (USHRT_MAX - tempdir_len) / level_len;
++      expected_errno = ENAMETOOLONG;
+     }
+ 
+   char *paths[] = { tempdir , 0 };
+@@ -73,27 +102,42 @@ do_test (void)
+   TEST_VERIFY_EXIT (ftsp != NULL);
+ 
+   int num_dirs = 0;
++  bool path_mismatch = false;
+ 
+   FTSENT *ent;
+   while ((ent = fts_read(ftsp)) != 0)
+     {
+-      switch (ent->fts_info)
++      if (ent->fts_info != FTS_D && ent->fts_info != FTS_DP)
++	continue;
++      if (ent->fts_info == FTS_D)
++	num_dirs++;
++
++      /* Stop at the first wrong path, since the paths are large.  */
++      size_t len = tempdir_len + level_len * ent->fts_level;
++      if (ent->fts_pathlen != len
++	  || memcmp (ent->fts_path, full_path, len) != 0
++	  || ent->fts_path[len] != '\0')
+ 	{
+-	case FTS_D:
+-	  num_dirs++;
+-	  break;
+-	default:
++	  support_record_failure ();
++	  printf ("error: wrong fts_path for level %d (fts_pathlen %u, "
++		  "expected %zu)\n", ent->fts_level, ent->fts_pathlen, len);
++	  path_mismatch = true;
+ 	  break;
+ 	}
+     }
++  int err = errno;
+ 
+-  TEST_COMPARE (num_dirs, nested_depth + 1);
+-  TEST_COMPARE (errno, 0);
+-
+-  fts_close (ftsp);
++  TEST_COMPARE (fts_close (ftsp), 0);
+ 
+   do_cleanup ();
+ 
++  if (!path_mismatch)
++    {
++      TEST_COMPARE (num_dirs, expected_dirs);
++      TEST_COMPARE (err, expected_errno);
++    }
++
++  free (full_path);
+   return 0;
+ }
+ 
+diff --git a/io/tst-fts-bz34782.c b/io/tst-fts-bz34782.c
+new file mode 100644
+index 0000000000..578690611e
+--- /dev/null
++++ b/io/tst-fts-bz34782.c
+@@ -0,0 +1,23 @@
++/* Check that fts fails with ENAMETOOLONG, instead of returning corrupted
++   paths, when the paths get longer than USHRT_MAX (BZ 34782).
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
++#define BASENAME "tst-fts-bz34782."
++/* Enough levels for the paths to get longer than USHRT_MAX.  */
++#define NESTED_DEPTH 300
++#include "tst-fts-bz22944.c"
+
+commit 534e36bbf70c6209e4fbd1bb7df778d1ce8237fa
+Author: Adhemerval Zanella <adhemerval.zanella@linaro.org>
+Date:   Thu Oct 22 15:19:10 2026 -0300
+
+    io: Reject fts_open root arguments longer than USHRT_MAX (BZ 34782)
+    
+    FTSENT::fts_namelen and fts_pathlen are unsigned short in glibc, but
+    fts_alloc stores the length of a root argument without checking it.
+    With an argument longer than USHRT_MAX both lengths wrap around, and
+    the fts_path of the root entry is truncated and may not be
+    NUL-terminated.  glibc 2.43 failed with ENAMETOOLONG instead.
+    
+    Make fts_alloc fail with ENAMETOOLONG if the name does not fit, so
+    fts_open fails as before.
+    
+    Checked on x86_64-linux-gnu and i686-linux-gnu.
+    
+    Reviewed-by: Collin Funk <collin.funk1@gmail.com>
+    (cherry picked from commit 6b0ceace674c66fe7ca2e4941f20377d18df6bc7)
+
+diff --git a/io/Makefile b/io/Makefile
+index 427a14bec7..f80e8b8358 100644
+--- a/io/Makefile
++++ b/io/Makefile
+@@ -199,6 +199,7 @@ tests := \
+   tst-fts \
+   tst-fts-bz22944 \
+   tst-fts-bz34782 \
++  tst-fts-bz34782-root \
+   tst-fts-cwdfd-follow \
+   tst-fts-follow \
+   tst-fts-lfs \
+diff --git a/io/fts-common.c b/io/fts-common.c
+index d3219071d9..b3a75d2b90 100644
+--- a/io/fts-common.c
++++ b/io/fts-common.c
+@@ -2019,8 +2019,14 @@ fts_alloc (FTSOBJ *sp, const char *name, register size_t namelen)
+ #else
+ 	/*
+ 	 * For glibc, we use a wrapper struct to provide the extra required
+-	 * fields without changing the FSENT layout.
++	 * fields without changing the FSENT layout.  That layout also keeps
++	 * fts_namelen and fts_pathlen as unsigned short, so reject a name
++	 * that does not fit (only fts_open root arguments can be that long).
+ 	 */
++	if (namelen > USHRT_MAX) {
++		__set_errno (ENAMETOOLONG);
++		return (NULL);
++	}
+ 	len += sizeof (struct FTSENT_wrapper);
+ 	struct FTSENT_wrapper *wrapper = malloc(len);
+ 	if (wrapper == NULL)
+diff --git a/io/tst-fts-bz34782-root.c b/io/tst-fts-bz34782-root.c
+new file mode 100644
+index 0000000000..5df4b09bb5
+--- /dev/null
++++ b/io/tst-fts-bz34782-root.c
+@@ -0,0 +1,80 @@
++/* Check fts_open with root arguments around USHRT_MAX bytes (BZ 34782).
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
++#include <fts.h>
++#include <limits.h>
++#include <stdio.h>
++#include <stdlib.h>
++#include <string.h>
++#include <support/check.h>
++#include <support/support.h>
++
++/* FTSENT::fts_namelen and FTSENT::fts_pathlen are unsigned short, so
++   fts_open must reject a root argument longer than USHRT_MAX instead of
++   truncating its length.  */
++static void
++check_root (size_t len)
++{
++  char *root = xmalloc (len + 1);
++  memset (root, 'a', len);
++  root[len] = '\0';
++  char *paths[] = { root, NULL };
++
++  errno = 0;
++  FTS *ftsp = fts_open (paths, FTS_PHYSICAL, NULL);
++  if (len > USHRT_MAX)
++    {
++      if (ftsp != NULL)
++	{
++	  support_record_failure ();
++	  printf ("error: fts_open accepted a %zu byte root\n", len);
++	  fts_close (ftsp);
++	}
++      else
++	TEST_COMPARE (errno, ENAMETOOLONG);
++    }
++  else
++    {
++      TEST_VERIFY_EXIT (ftsp != NULL);
++      FTSENT *ent = fts_read (ftsp);
++      TEST_VERIFY_EXIT (ent != NULL);
++      /* The name does not exist (and is longer than PATH_MAX on Linux),
++	 but the entry must still describe it correctly.  */
++      TEST_COMPARE (ent->fts_info, FTS_NS);
++      TEST_COMPARE (ent->fts_namelen, len);
++      TEST_COMPARE (ent->fts_pathlen, len);
++      TEST_COMPARE (strnlen (ent->fts_path, len + 1), len);
++      TEST_VERIFY (memcmp (ent->fts_path, root, len) == 0);
++      TEST_COMPARE (fts_close (ftsp), 0);
++    }
++
++  free (root);
++}
++
++static int
++do_test (void)
++{
++  check_root (USHRT_MAX);
++  check_root (USHRT_MAX + 1);
++  check_root (USHRT_MAX + 2);
++  check_root (2 * (USHRT_MAX + 1) + 10);
++  return 0;
++}
++
++#include <support/test-driver.c>
+
+commit a527fd2510fe3407e93d0dc0d4b542ff13f65afb
+Author: Yury Khrustalev <yury.khrustalev@arm.com>
+Date:   Mon Aug 24 15:35:53 2026 +0100
+
+    tests: elf: Fix flaky thp tests
+    
+    Several tests rely on a madvise syscall to appear in strace output
+    (or not appear in case of 'disable' tests). This syscall may occur
+    in malloc. To avoid this from happening, we use malloc tunable to
+    disable hugetlb for these tests.
+    
+    Suggested-by: Adhemerval Zanella <adhemerval.zanella@linaro.org>
+    Reviewed-by: Adhemerval Zanella <adhemerval.zanella@linaro.org>
+    (cherry picked from commit 9c86ea03aa6879ec79972147b21d3f52cb921cdb)
+
+diff --git a/sysdeps/unix/sysv/linux/Makefile b/sysdeps/unix/sysv/linux/Makefile
+index 005847db7a..9a343695e5 100644
+--- a/sysdeps/unix/sysv/linux/Makefile
++++ b/sysdeps/unix/sysv/linux/Makefile
+@@ -845,7 +845,7 @@ $(objpfx)strace-tst-thp-1-enabled.out: \
+   $(objpfx)tst-thp-1
+ 	$(SHELL) $< '$(strace-test-via-rtld-prefix)' \
+ 		'$(test-wrapper-env)' \
+-		'$(run-program-env) GLIBC_TUNABLES=glibc.elf.thp=1' \
++		'$(run-program-env) GLIBC_TUNABLES=glibc.elf.thp=1:glibc.malloc.hugetlb=0' \
+ 		$(objpfx)tst-thp-1 > $@; \
+ 	  $(evaluate-test)
+ 
+@@ -854,7 +854,7 @@ $(objpfx)strace-tst-thp-1-disabled.out: \
+   $(objpfx)tst-thp-1
+ 	$(SHELL) $< '$(strace-test-via-rtld-prefix)' \
+ 		'$(test-wrapper-env)' \
+-		'$(run-program-env) GLIBC_TUNABLES=glibc.elf.thp=0' \
++		'$(run-program-env) GLIBC_TUNABLES=glibc.elf.thp=0:glibc.malloc.hugetlb=0' \
+ 		$(objpfx)tst-thp-1 > $@; \
+ 	  $(evaluate-test)
+ 
+@@ -863,7 +863,7 @@ $(objpfx)strace-tst-thp-1-pde-enabled.out: \
+   $(objpfx)tst-thp-1-pde
+ 	$(SHELL) $< '$(strace-test-via-rtld-prefix)' \
+ 		'$(test-wrapper-env)' \
+-		'$(run-program-env) GLIBC_TUNABLES=glibc.elf.thp=1' \
++		'$(run-program-env) GLIBC_TUNABLES=glibc.elf.thp=1:glibc.malloc.hugetlb=0' \
+ 		$(objpfx)tst-thp-1-pde > $@; \
+ 	  $(evaluate-test)
+ 
+@@ -872,7 +872,7 @@ $(objpfx)strace-tst-thp-1-pde-disabled.out: \
+   $(objpfx)tst-thp-1-pde
+ 	$(SHELL) $< '$(strace-test-via-rtld-prefix)' \
+ 		'$(test-wrapper-env)' \
+-		'$(run-program-env) GLIBC_TUNABLES=glibc.elf.thp=0' \
++		'$(run-program-env) GLIBC_TUNABLES=glibc.elf.thp=0:glibc.malloc.hugetlb=0' \
+ 		$(objpfx)tst-thp-1-pde > $@; \
+ 	  $(evaluate-test)
+ 
+@@ -880,7 +880,7 @@ $(objpfx)strace-tst-thp-1-static-enabled.out: \
+   $(..)sysdeps/unix/sysv/linux/strace-tst-thp.sh \
+   $(objpfx)tst-thp-1-static
+ 	$(SHELL) $< '' '$(test-wrapper-env)' \
+-		'$(run-program-env) GLIBC_TUNABLES=glibc.elf.thp=1' \
++		'$(run-program-env) GLIBC_TUNABLES=glibc.elf.thp=1:glibc.malloc.hugetlb=0' \
+ 		$(objpfx)tst-thp-1-static > $@; \
+ 	  $(evaluate-test)
+ 
+@@ -888,7 +888,7 @@ $(objpfx)strace-tst-thp-1-static-disabled.out: \
+   $(..)sysdeps/unix/sysv/linux/strace-tst-thp.sh \
+   $(objpfx)tst-thp-1-static
+ 	$(SHELL) $< '' '$(test-wrapper-env)' \
+-		'$(run-program-env) GLIBC_TUNABLES=glibc.elf.thp=0' \
++		'$(run-program-env) GLIBC_TUNABLES=glibc.elf.thp=0:glibc.malloc.hugetlb=0' \
+ 		$(objpfx)tst-thp-1-static > $@; \
+ 	  $(evaluate-test)
+ 
+@@ -896,7 +896,8 @@ $(objpfx)strace-tst-thp-align-default.out: \
+   $(..)sysdeps/unix/sysv/linux/strace-tst-thp.sh $(objpfx)ld.so \
+   $(objpfx)tst-thp-align $(objpfx)tst-thp-size-mod.so
+ 	$(SHELL) $< '$(strace-test-via-rtld-prefix)' \
+-		'$(test-wrapper-env)' '$(run-program-env)' \
++		'$(test-wrapper-env)' \
++		'$(run-program-env) GLIBC_TUNABLES=glibc.malloc.hugetlb=0' \
+ 		$(objpfx)tst-thp-align > $@; \
+ 	  $(evaluate-test)
+ 
+@@ -905,7 +906,7 @@ $(objpfx)strace-tst-thp-align-enabled.out: \
+   $(objpfx)tst-thp-align $(objpfx)tst-thp-size-mod.so
+ 	$(SHELL) $< '$(strace-test-via-rtld-prefix)' \
+ 		'$(test-wrapper-env)' \
+-		'$(run-program-env) GLIBC_TUNABLES=glibc.elf.thp=1' \
++		'$(run-program-env) GLIBC_TUNABLES=glibc.elf.thp=1:glibc.malloc.hugetlb=0' \
+ 		$(objpfx)tst-thp-align > $@; \
+ 	  $(evaluate-test)
+ 
+@@ -914,7 +915,7 @@ $(objpfx)strace-tst-thp-align-disabled.out: \
+   $(objpfx)tst-thp-align $(objpfx)tst-thp-size-mod.so
+ 	$(SHELL) $< '$(strace-test-via-rtld-prefix)' \
+ 		'$(test-wrapper-env)' \
+-		'$(run-program-env) GLIBC_TUNABLES=glibc.elf.thp=0' \
++		'$(run-program-env) GLIBC_TUNABLES=glibc.elf.thp=0:glibc.malloc.hugetlb=0' \
+ 		$(objpfx)tst-thp-align > $@; \
+ 	  $(evaluate-test)
+ endif # [madvise]
+
+commit 27fd010255e0e648a7755d0e34524d3299758975
+Author: Pierre Blanchard <pierre.blanchard@arm.com>
+Date:   Fri Oct 30 14:14:32 2026 +0000
+
+    AArch64: Fix SVE pow and powf negative-base predication [BZ #34920]
+    
+    Preserve positive-base lanes when checking whether exponents of
+    negative bases are integers.  Otherwise, a vector containing both
+    negative and positive bases returns NaN for the positive-base lanes.
+    
+    Co-authored-by: Dylan Fleming <Dylan.Fleming@arm.com>
+    Reviewed-by: Adhemerval Zanella  <adhemerval.zanella@linaro.org>
+    (cherry picked from commit 972ce192646cc300642fb73bc13e90f42ac5d15d)
+
+diff --git a/NEWS b/NEWS
+index 9f362f4560..6f96e9676b 100644
+--- a/NEWS
++++ b/NEWS
+@@ -32,6 +32,8 @@ The following bugs are resolved with this release:
+     than USHRT_MAX
+   [34875] string: 2.44 regression: Hygon non-temporal threshold can be
+     zero
++  [34920] math: Bug in SVE pow and powf with mixed positive and negative
++    base lanes with integer exponent
+ 
+ Version 2.44
+ 
+diff --git a/sysdeps/aarch64/fpu/sve/pow.c b/sysdeps/aarch64/fpu/sve/pow.c
+index 463a8cff0c..6fa3b44a41 100644
+--- a/sysdeps/aarch64/fpu/sve/pow.c
++++ b/sysdeps/aarch64/fpu/sve/pow.c
+@@ -102,8 +102,8 @@ svfloat64_t SV_NAME_D2 (pow) (svfloat64_t x, svfloat64_t y, const svbool_t pg)
+   svuint64_t vix = vix0;
+   if (__glibc_unlikely (svptest_any (pg, xisneg)))
+     {
+-      /* Determine nature of y.  */
+-      yint_or_xpos = sv_isint (xisneg, y);
++      /* Determine nature of y, preserving lanes where x isn't negative.  */
++      yint_or_xpos = svorn_z (pg, sv_isint (xisneg, y), xisneg);
+       svbool_t yisodd_xisneg = sv_isodd (xisneg, y);
+       /* ix set to abs(ix) if y is integer.  */
+       vix = svand_m (yint_or_xpos, vix0, 0x7fffffffffffffff);
+diff --git a/sysdeps/aarch64/fpu/sve/powf.c b/sysdeps/aarch64/fpu/sve/powf.c
+index 44a70105af..8f6da3be21 100644
+--- a/sysdeps/aarch64/fpu/sve/powf.c
++++ b/sysdeps/aarch64/fpu/sve/powf.c
+@@ -85,8 +85,8 @@ svfloat32_t SV_NAME_F2 (pow) (svfloat32_t x, svfloat32_t y, const svbool_t pg)
+   svuint32_t vix = vix0;
+   if (__glibc_unlikely (svptest_any (pg, xisneg)))
+     {
+-      /* Determine nature of y.  */
+-      yint_or_xpos = svisint (xisneg, y);
++      /* Determine nature of y, preserving lanes where x isn't negative.  */
++      yint_or_xpos = svorn_z (pg, svisint (xisneg, y), xisneg);
+       svbool_t yisodd_xisneg = svisodd (xisneg, y);
+       /* ix set to abs(ix) if y is integer.  */
+       vix = svand_m (yint_or_xpos, vix0, 0x7fffffff);
+
+commit b9b1e925b60493ca1247c64c721c1d1cf9f6aa67
+Author: Pierre Blanchard <pierre.blanchard@arm.com>
+Date:   Fri Oct 30 14:14:33 2026 +0000
+
+    AArch64: Preserve SVE pow/powf base magnitude across lanes [BZ #34921]
+    
+    When another lane needs subnormal normalization, svmul_m merges the
+    original signed x into lanes outside its predicate. This restores the
+    sign bit previously cleared for negative bases with integer exponents.
+    
+    (cherry picked from commit 82fe4d0162816a7f103da2e0a4a92bcf45fa483a)
+
+diff --git a/NEWS b/NEWS
+index 6f96e9676b..4bddfbe2d1 100644
+--- a/NEWS
++++ b/NEWS
+@@ -34,6 +34,8 @@ The following bugs are resolved with this release:
+     zero
+   [34920] math: Bug in SVE pow and powf with mixed positive and negative
+     base lanes with integer exponent
++  [34921] math: Bug in SVE pow and powf with mixed subnormal and
++    negative base lanes with integer exponent
+ 
+ Version 2.44
+ 
+diff --git a/SHARED-FILES b/SHARED-FILES
+index cf2a19c015..ebdced42fb 100644
+--- a/SHARED-FILES
++++ b/SHARED-FILES
+@@ -544,9 +544,9 @@ arm-optimized-routines:
+   sysdeps/aarch64/fpu/sve/log2p1f.c
+   # math/aarch64/sve/logf.c, revision 8ca4cc0
+   sysdeps/aarch64/fpu/sve/logf.c
+-  # math/aarch64/sve/pow.c, revision 2c38e83
++  # math/aarch64/sve/pow.c, revision 56dea8e
+   sysdeps/aarch64/fpu/sve/pow.c
+-  # math/aarch64/sve/powf.c, revision 2c38e83
++  # math/aarch64/sve/powf.c, revision 56dea8e
+   sysdeps/aarch64/fpu/sve/powf.c
+   # math/aarch64/sve/powr.c, revision 30da949
+   sysdeps/aarch64/fpu/sve/powr.c
+diff --git a/sysdeps/aarch64/fpu/sve/pow.c b/sysdeps/aarch64/fpu/sve/pow.c
+index 6fa3b44a41..6c72c7ef35 100644
+--- a/sysdeps/aarch64/fpu/sve/pow.c
++++ b/sysdeps/aarch64/fpu/sve/pow.c
+@@ -116,7 +116,8 @@ svfloat64_t SV_NAME_D2 (pow) (svfloat64_t x, svfloat64_t y, const svbool_t pg)
+   if (__glibc_unlikely (svptest_any (yint_or_xpos, x_is_subnormal)))
+     {
+       /* Normalize subnormal x so exponent becomes negative.  */
+-      vix = svreinterpret_u64 (svmul_m (x_is_subnormal, x, 0x1p52));
++      vix = svreinterpret_u64 (
++	  svmul_m (x_is_subnormal, svreinterpret_f64 (vix), 0x1p52));
+       vix = svand_m (x_is_subnormal, vix, 0x7fffffffffffffff);
+       vix = svsub_m (x_is_subnormal, vix, 52ULL << 52);
+     }
+diff --git a/sysdeps/aarch64/fpu/sve/powf.c b/sysdeps/aarch64/fpu/sve/powf.c
+index 8f6da3be21..9dcf54e286 100644
+--- a/sysdeps/aarch64/fpu/sve/powf.c
++++ b/sysdeps/aarch64/fpu/sve/powf.c
+@@ -104,7 +104,8 @@ svfloat32_t SV_NAME_F2 (pow) (svfloat32_t x, svfloat32_t y, const svbool_t pg)
+   if (__glibc_unlikely (svptest_any (yint_or_xpos, x_is_subnormal)))
+     {
+       /* Normalize subnormal x so exponent becomes negative.  */
+-      vix = svreinterpret_u32 (svmul_m (x_is_subnormal, x, 0x1p23f));
++      vix = svreinterpret_u32 (
++	  svmul_m (x_is_subnormal, svreinterpret_f32 (vix), 0x1p23f));
+       vix = svand_m (x_is_subnormal, vix, 0x7fffffff);
+       vix = svsub_m (x_is_subnormal, vix, d->subnormal_bias);
+     }
+
+commit 21442dba0d0be00d8b875349ba9fc71daa1639ce
+Author: Adhemerval Zanella <adhemerval.zanella@linaro.org>
+Date:   Wed Oct 21 10:54:11 2026 -0300
+
+    linux: Add C++ and multiple inclusion guards to sys/pidfd.h (BZ 34752)
+    
+    Checked on aarch64-linux-gnu.
+    
+    Reviewed-by: Carlos O'Donell <carlos@redhat.com>
+    (cherry picked from commit 69a7039b7507ed0568489ecef945c8a8e158af29)
+
+diff --git a/NEWS b/NEWS
+index 4bddfbe2d1..8274e5c3ab 100644
+--- a/NEWS
++++ b/NEWS
+@@ -25,6 +25,7 @@ The following bugs are resolved with this release:
+   [34699] build: Parallel build failures with make check xcheck
+   [34734] libc: sparc: tcgetattr returns uninitialized bytes in c_cc[17]
+     and c_cc[18]
++  [34752] libc: <sys/pidfd.h> not protected for C++
+   [34775] libc: Regression in fts with FTS_FOLLOW
+   [34781] libc: fts: FTS_CWDFD walk breaks after leaving a directory
+     followed with FTS_FOLLOW
+diff --git a/sysdeps/unix/sysv/linux/sys/pidfd.h b/sysdeps/unix/sysv/linux/sys/pidfd.h
+index 93c7defcac..e6c22d61c0 100644
+--- a/sysdeps/unix/sysv/linux/sys/pidfd.h
++++ b/sysdeps/unix/sysv/linux/sys/pidfd.h
+@@ -17,6 +17,7 @@
+    <https://www.gnu.org/licenses/>.  */
+ 
+ #ifndef _PIDFD_H
++#define _PIDFD_H 1
+ 
+ #include <fcntl.h>
+ #include <bits/types/siginfo_t.h>
+@@ -115,6 +116,8 @@ struct pidfd_info
+ 
+ #define PIDFD_GET_INFO                        _IOWR(PIDFS_IOCTL_MAGIC, 11, struct pidfd_info)
+ 
++__BEGIN_DECLS
++
+ /* Returns a file descriptor that refers to the process PID.  The
+    close-on-exec is set on the file descriptor.  */
+ extern int pidfd_open (__pid_t __pid, unsigned int __flags) __THROW;
+@@ -136,4 +139,6 @@ extern int pidfd_send_signal (int __pidfd, int __sig, siginfo_t *__info,
+    or -1 in case of an error.  */
+ extern pid_t pidfd_getpid (int __fd) __THROW;
+ 
++__END_DECLS
++
+ #endif /* _PIDFD_H  */
+
+commit f1bbb002b415bda2d0af50ff05be0356b78d44d8
+Author: Dylan Fleming <Dylan.Fleming@arm.com>
+Date:   Wed Nov 4 15:06:37 2026 +0000
+
+    aarch64: Fix SVE log1p helper mixed-lane shortcut [BZ #34923]
+    
+    The log1p helper only selects the original input for k == 0 when all
+    active lanes have k == 0. If another lane needs exponent reduction, the
+    shortcut is skipped even though the correction term is already zeroed
+    for k == 0. This loses accuracy in SVE acosh near 1, for example with
+    inputs [0x1.0000000000001p0, 2.0, ...].
+    
+    Select the original input for k == 0 independently in each lane by
+    removing the vector-wide condition around svsel.
+    
+    Reviewed-by: Adhemerval Zanella  <adhemerval.zanella@linaro.org>
+    (cherry picked from commit abdae8c703d5c0be3087183611b3ca007433e56f)
+
+diff --git a/NEWS b/NEWS
+index 8274e5c3ab..da0a814586 100644
+--- a/NEWS
++++ b/NEWS
+@@ -37,6 +37,8 @@ The following bugs are resolved with this release:
+     base lanes with integer exponent
+   [34921] math: Bug in SVE pow and powf with mixed subnormal and
+     negative base lanes with integer exponent
++  [34923] math: AArch64: SVE acosh loses accuracy near 1 depending on
++    other vector lanes
+ 
+ Version 2.44
+ 
+diff --git a/SHARED-FILES b/SHARED-FILES
+index ebdced42fb..0e0c0c82c3 100644
+--- a/SHARED-FILES
++++ b/SHARED-FILES
+@@ -588,7 +588,7 @@ arm-optimized-routines:
+   sysdeps/aarch64/fpu/sve/sv_expf_special_inline.h
+   # math/aarch64/sve/sv_expm1f_inline.h, revision 78cd003
+   sysdeps/aarch64/fpu/sve/sv_expm1f_inline.h
+-  # math/aarch64/sve/sv_log1p_inline.h, revision 7d08237
++  # math/aarch64/sve/sv_log1p_inline.h, revision 5e51e52
+   sysdeps/aarch64/fpu/sve/sv_log1p_inline.h
+   # math/aarch64/sve/sv_log1pf_inline.h, revision a386525
+   sysdeps/aarch64/fpu/sve/sv_log1pf_inline.h
+diff --git a/sysdeps/aarch64/fpu/sve/sv_log1p_inline.h b/sysdeps/aarch64/fpu/sve/sv_log1p_inline.h
+index 1b2c542851..2e17280cf6 100644
+--- a/sysdeps/aarch64/fpu/sve/sv_log1p_inline.h
++++ b/sysdeps/aarch64/fpu/sve/sv_log1p_inline.h
+@@ -102,10 +102,7 @@ sv_log1p_inline (svfloat64_t x, const svbool_t pg)
+      that the approximation is solely the polynomial.  */
+   svbool_t knot0 = svcmpne (pg, k, 0);
+   cm = svdiv_z (knot0, c, m);
+-  if (__glibc_likely (!svptest_any (pg, knot0)))
+-    {
+-      f = svsel (knot0, f, x);
+-    }
++  f = svsel (knot0, f, x);
+ #else
+   /* No shortcut.  */
+   cm = svdiv_x (pg, c, m);
+
+commit 71eeab669cd69e7df34d888f17eaf3ee1ccf6bf1
+Author: Dylan Fleming <Dylan.Fleming@arm.com>
+Date:   Wed Nov 4 15:06:39 2026 +0000
+
+    aarch64: Fix SVE log1pf special case results [BZ #34940]
+    
+    In the log1pf special case, inf was loaded as uint32_t,
+    and then negated with "-" operator. Negative uint32_t inf
+    when cast to float results in 0x1.01p+31, not -inf.
+    
+    Reviewed-by: Adhemerval Zanella  <adhemerval.zanella@linaro.org>
+    (cherry picked from commit a139f123b984dc22af63a7c2f0bca71b72d106fe)
+
+diff --git a/NEWS b/NEWS
+index da0a814586..530310e65c 100644
+--- a/NEWS
++++ b/NEWS
+@@ -39,6 +39,7 @@ The following bugs are resolved with this release:
+     negative base lanes with integer exponent
+   [34923] math: AArch64: SVE acosh loses accuracy near 1 depending on
+     other vector lanes
++  [34940] math: Bug in SVE log1pf special case
+ 
+ Version 2.44
+ 
+diff --git a/SHARED-FILES b/SHARED-FILES
+index 0e0c0c82c3..edf8605628 100644
+--- a/SHARED-FILES
++++ b/SHARED-FILES
+@@ -532,7 +532,7 @@ arm-optimized-routines:
+   sysdeps/aarch64/fpu/sve/log10p1f.c
+   # math/aarch64/sve/log1p.c, revision 1aad38d
+   sysdeps/aarch64/fpu/sve/log1p.c
+-  # math/aarch64/sve/log1pf.c, revision 1aad38d
++  # math/aarch64/sve/log1pf.c, revision 5e51e52
+   sysdeps/aarch64/fpu/sve/log1pf.c
+   # math/aarch64/sve/log2.c, revision 91b052e
+   sysdeps/aarch64/fpu/sve/log2.c
+diff --git a/sysdeps/aarch64/fpu/sve/log1pf.c b/sysdeps/aarch64/fpu/sve/log1pf.c
+index 450892cedf..3982911808 100644
+--- a/sysdeps/aarch64/fpu/sve/log1pf.c
++++ b/sysdeps/aarch64/fpu/sve/log1pf.c
+@@ -27,11 +27,11 @@ special_case (svfloat32_t x, svfloat32_t y, svbool_t pg, svbool_t special,
+ {
+   y = svsel_f32 (special, svreinterpret_f32 (sv_u32 (d->nan)), y);
+ 
+-  svbool_t ret_pinf = svcmpeq (pg, x, asfloat (d->inf));
++  svbool_t ret_pinf = svcmpeq (pg, x, INFINITY);
+   svbool_t ret_minf = svcmpeq (pg, x, -1.0f);
+ 
+-  y = svsel_f32 (ret_pinf, svreinterpret_f32 (sv_u32 (d->inf)), y);
+-  return svsel_f32 (ret_minf, sv_f32 (-d->inf), y);
++  y = svsel_f32 (ret_pinf, sv_f32 (INFINITY), y);
++  return svsel_f32 (ret_minf, sv_f32 (-INFINITY), y);
+ }
+ 
+ /* Vector log1pf approximation using polynomial on reduced interval. Worst-case
+@@ -43,7 +43,7 @@ svfloat32_t SV_NAME_F1 (log1p) (svfloat32_t x, svbool_t pg)
+ 
+   const struct sv_log1pf_data *d = ptr_barrier (&sv_log1pf_data);
+   /* x < -1, Inf/Nan.  */
+-  svbool_t special = svcmpeq (pg, svreinterpret_u32 (x), d->inf);
++  svbool_t special = svcmpeq (pg, x, INFINITY);
+   special = svorn_z (pg, special, svcmpge (pg, x, -1.0f));
+ 
+   if (__glibc_unlikely (svptest_any (pg, special)))
+
+commit a0b0ef791e0c74670097917c0c2196ac6c9de765
+Author: Dylan Fleming <Dylan.Fleming@arm.com>
+Date:   Wed Nov 4 15:06:40 2026 +0000
+
+    aarch64: Fix SVE tanf mixed-lane results [BZ #34922]
+    
+    The special-case path reciprocates every lane before calling scalar tanf
+    for large inputs. This also changes ordinary lanes which do not need the
+    reciprocal, so inputs [0.0f, 0x1p15f, ...] return infinity in the first
+    lane instead of zero.
+    
+    Fixed by passing the alternate-lane predicate to special_case and selecting
+    the reciprocal only where needed before handling the special lanes.
+    
+    Reviewed-by: Adhemerval Zanella  <adhemerval.zanella@linaro.org>
+    (cherry picked from commit 2adca4525327d0321570fda9cdab6e16fa24dba9)
+
+diff --git a/NEWS b/NEWS
+index 530310e65c..82e6e3ff29 100644
+--- a/NEWS
++++ b/NEWS
+@@ -37,6 +37,8 @@ The following bugs are resolved with this release:
+     base lanes with integer exponent
+   [34921] math: Bug in SVE pow and powf with mixed subnormal and
+     negative base lanes with integer exponent
++  [34922] math: AArch64: SVE tanf returns incorrect results when another
++    lane requires scalar fallback
+   [34923] math: AArch64: SVE acosh loses accuracy near 1 depending on
+     other vector lanes
+   [34940] math: Bug in SVE log1pf special case
+diff --git a/SHARED-FILES b/SHARED-FILES
+index edf8605628..9f17c6bf48 100644
+--- a/SHARED-FILES
++++ b/SHARED-FILES
+@@ -570,7 +570,7 @@ arm-optimized-routines:
+   sysdeps/aarch64/fpu/sve/sinpif.c
+   # math/aarch64/sve/tan.c, revision 1aad38d
+   sysdeps/aarch64/fpu/sve/tan.c
+-  # math/aarch64/sve/tanf.c, revision 1aad38d
++  # math/aarch64/sve/tanf.c, revision 5e51e52
+   sysdeps/aarch64/fpu/sve/tanf.c
+   # math/aarch64/sve/tanh.c, revision 1aad38d
+   sysdeps/aarch64/fpu/sve/tanh.c
+diff --git a/sysdeps/aarch64/fpu/sve/tanf.c b/sysdeps/aarch64/fpu/sve/tanf.c
+index 60d93fd7e2..4a627d31e0 100644
+--- a/sysdeps/aarch64/fpu/sve/tanf.c
++++ b/sysdeps/aarch64/fpu/sve/tanf.c
+@@ -47,8 +47,10 @@ static const struct data
+ };
+ 
+ static svfloat32_t NOINLINE
+-special_case (svfloat32_t x, svfloat32_t y, svbool_t cmp)
++special_case (svfloat32_t x, svfloat32_t y, svbool_t cmp, svbool_t pred_alt)
+ {
++  svfloat32_t inv_y = svdivr_x (svptrue_b32 (), y, 1.0f);
++  y = svsel (pred_alt, inv_y, y);
+   return sv_call_f32 (tanf, x, y, cmp);
+ }
+ 
+@@ -107,7 +109,7 @@ svfloat32_t SV_NAME_F1 (tan) (svfloat32_t x, const svbool_t pg)
+   /* Determine whether input is too large to perform fast regression.  */
+   svbool_t cmp = svacge (pg, x, d->range_val);
+   if (__glibc_unlikely (svptest_any (pg, cmp)))
+-    return special_case (x, svdivr_x (pg, y, 1.0f), cmp);
++    return special_case (x, y, cmp, pred_alt);
+ 
+   svfloat32_t inv_y = svdivr_x (pg, y, 1.0f);
+   return svsel (pred_alt, inv_y, y);
+
+commit c5c6fc6f449dbc95e3a68cacd61852dc0a48e57c
+Author: Adhemerval Zanella <adhemerval.zanella@linaro.org>
+Date:   Fri Nov 6 13:18:01 2026 -0300
+
+    elf: Set the library path for tst-ptrguard-static-dlopen (BZ 34966)
+    
+    The test is statically linked and dlopens its module by name.
+    
+    Checked on x86_64-linux-gnu and aarch64-linux-gnu.
+    
+    Suggested-by: João Reis <joaosreis@outlook.pt>
+    (cherry picked from commit 4e465e5c3ed634f71690e1fb40ea91c49a5fbae9)
+
+diff --git a/NEWS b/NEWS
+index 82e6e3ff29..a7372ff49e 100644
+--- a/NEWS
++++ b/NEWS
+@@ -42,6 +42,8 @@ The following bugs are resolved with this release:
+   [34923] math: AArch64: SVE acosh loses accuracy near 1 depending on
+     other vector lanes
+   [34940] math: Bug in SVE log1pf special case
++  [34966] dynamic-link: Static dlopen fail in elf/tst-ptrguard-static-
++    dlopen
+ 
+ Version 2.44
+ 
+diff --git a/elf/Makefile b/elf/Makefile
+index a9cafed56d..d3a8c485b8 100644
+--- a/elf/Makefile
++++ b/elf/Makefile
+@@ -3284,6 +3284,7 @@ tst-getauxval-static-ENV = LD_LIBRARY_PATH=$(objpfx):$(common-objpfx)
+ 
+ $(objpfx)tst-ptrguard-static-dlopen.out: \
+   $(objpfx)tst-ptrguard-static-dlopen-mod.so
++tst-ptrguard-static-dlopen-ENV = $(static-dlopen-environment)
+ 
+ $(objpfx)tst-dlmopen-gethostbyname.out: $(objpfx)tst-dlmopen-gethostbyname-mod.so
+ 
+
+commit 47e2b570410fab606de29f550534a721184852c3
+Author: Adhemerval Zanella <adhemerval.zanella@linaro.org>
+Date:   Thu Apr 2 14:01:29 2026 -0300
+
+    io: Fix silent readdir failures in ftw/nftw (BZ 33085)
+    
+    The {n}ftw functions fails to distinguish between the end of a directory
+    stream and an read error.  The existing implementation treated all
+    NULL returns as the end of the stream, silently swallowing file system
+    or I/O errors and incorrectly reporting a successful traversal.
+    
+    This patch fixes the issue in two places within io/ftw.c:
+    
+    1. In open_dir_stream (the fallback loop used when the file
+       descriptor limit is exhausted and directory entries must be cached).
+    
+    2. In ftw_dir (the main directory reading loop, specifically within
+       FTW_STATE_STREAM_LOOP).
+    
+    The testcasuse uses the FUSE libsupport to trigger getdents failure
+    in this two readdir calls.
+    
+    Checked on x86_64-linux-gnu and i686-linux-gnu.
+    
+    (cherry picked from commit 7510a659b83bedc45560d4405054f2709a8bdf95)
+
+diff --git a/NEWS b/NEWS
+index a7372ff49e..5445e1208d 100644
+--- a/NEWS
++++ b/NEWS
+@@ -9,6 +9,7 @@ Version 2.44.1
+ 
+ The following bugs are resolved with this release:
+ 
++  [33085] libc: nftw: readdir() errors are ignored
+   [34338] libc: Cancellable syscall wrappers are missing from backtraces
+     because they tail-call __syscall_cancel
+   [34438] build: non reproducible build failure: sigaltstack-offsets.h:
+diff --git a/io/Makefile b/io/Makefile
+index f80e8b8358..a01877481a 100644
+--- a/io/Makefile
++++ b/io/Makefile
+@@ -206,6 +206,7 @@ tests := \
+   tst-fts-newflags \
+   tst-ftw-bz26353 \
+   tst-ftw-bz28126 \
++  tst-ftw-bz33085 \
+   tst-ftw-lnk \
+   tst-futimens \
+   tst-futimes \
+diff --git a/io/ftw-common.c b/io/ftw-common.c
+index 07df0ab25a..17349a284d 100644
+--- a/io/ftw-common.c
++++ b/io/ftw-common.c
+@@ -246,8 +246,19 @@ open_dir_stream (int *dfdp, struct ftw_data *data, struct dir_data *dirp)
+ 	  struct dirent64 *d;
+ 	  size_t actsize = 0;
+ 
+-	  while ((d = __readdir64 (st)) != NULL)
++	  while (1)
+ 	    {
++	      errno = 0;
++	      d = __readdir64 (st);
++	      if (d == NULL)
++		{
++		  if (errno != 0)
++		    {
++		      free (buf);
++		      return -1;
++		    }
++		  break;
++		}
+ 	      size_t this_len = NAMLEN (d);
+ 	      if (actsize + this_len + 2 >= bufsize)
+ 		{
+@@ -607,6 +618,7 @@ ftw_dir (struct ftw_data *data, const struct STRUCT_STAT *st)
+ 	      continue;
+ 	    }
+ 
++	  errno = 0;
+ 	  struct dirent64 *d = __readdir64 (frame->dir.stream);
+ 	  if (d != NULL)
+ 	    {
+@@ -631,7 +643,11 @@ ftw_dir (struct ftw_data *data, const struct STRUCT_STAT *st)
+ 		}
+ 	    }
+ 	  else
+-	    frame->state = FTW_STATE_CLEANUP;
++	    {
++	      frame->state = FTW_STATE_CLEANUP;
++	      if (errno != 0)
++		result = -1;
++	    }
+ 	}
+       else if (frame->state == FTW_STATE_CONTENT_LOOP)
+ 	{
+diff --git a/io/tst-ftw-bz33085.c b/io/tst-ftw-bz33085.c
+new file mode 100644
+index 0000000000..c318b5a9f9
+--- /dev/null
++++ b/io/tst-ftw-bz33085.c
+@@ -0,0 +1,195 @@
++/* Test if nftw correctly handles readdir errors.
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
++#include <ftw.h>
++#include <dirent.h>
++#include <errno.h>
++#include <string.h>
++#include <stdio.h>
++#include <stdbool.h>
++#include <sys/stat.h>
++
++#include <support/check.h>
++#include <support/fuse.h>
++#include <support/support.h>
++
++/* The test stresses the readdir calls from nftw, where failures should not
++   handled as end of stream.  The first is at 'ftw_dir'
++   (FTW_STATE_STREAM_LOOP) for the default entries read.  The another one is
++   at open_dir_stream where it is triggered when there is a file description
++   exaustion and the code must close an existing stream to make room for the
++   new subdirectory stream.  */
++
++static _Atomic bool readdir_triggered = false;
++
++static void
++fuse_thread (struct support_fuse *f, void *closure)
++{
++  struct fuse_in_header *inh;
++
++  while ((inh = support_fuse_next (f)) != NULL)
++    {
++      switch (inh->opcode)
++        {
++        case FUSE_GETATTR:
++          {
++            /* We need to respond for both the root (1) and dir1 (2) */
++            if (inh->nodeid == 1 || inh->nodeid == 2)
++              {
++                struct fuse_attr_out out = { 0 };
++                out.attr_valid = 60;
++                out.attr.ino = inh->nodeid;
++                out.attr.mode = S_IFDIR | 0755;
++                out.attr.nlink = 3; /* Force nftw to look for subdirs */
++                support_fuse_reply (f, &out, sizeof (out));
++              }
++            else
++              support_fuse_reply_error (f, ENOENT);
++            break;
++          }
++
++        case FUSE_LOOKUP:
++          {
++            const char *name = (const char *) (inh + 1);
++            if (strcmp (name, "dir1") == 0)
++              {
++                struct fuse_entry_out out = { 0 };
++                out.nodeid = 2;
++                out.attr_valid = 60;
++                out.entry_valid = 60;
++                out.attr.ino = 2;
++                out.attr.mode = S_IFDIR | 0755;
++                out.attr.nlink = 2;
++                support_fuse_reply (f, &out, sizeof (out));
++              }
++            else
++              support_fuse_reply_error (f, ENOENT);
++            break;
++          }
++
++        case FUSE_OPENDIR:
++          {
++            struct fuse_open_out out = { 0 };
++            out.fh = inh->nodeid;
++            support_fuse_reply (f, &out, sizeof (out));
++            break;
++          }
++
++        case FUSE_READDIR:
++          {
++            const struct fuse_read_in *rin = support_fuse_cast (READ, inh);
++
++            if (inh->nodeid == 1) /* Reading the Root directory */
++              {
++                if (rin->offset == 0)
++                  {
++                    /* First readdir, this happens in FTW_STATE_STREAM_LOOP.
++                       We yield "dir1", prompting nftw to descend.  */
++                    char buf[256] = { 0 };
++                    struct fuse_dirent *d = (struct fuse_dirent *) buf;
++
++                    d->ino = 2;
++                    d->off = 1;
++                    d->type = DT_DIR;
++                    d->namelen = 4;
++                    strcpy (d->name, "dir1");
++
++                    size_t d_size =
++		      FUSE_DIRENT_ALIGN (sizeof (struct fuse_dirent)
++					 + d->namelen);
++                    support_fuse_reply (f, buf, d_size);
++                  }
++                else
++                  {
++		    /* Second readdir, this ONLY happens inside
++		       open_dir_stream() when nftw tries to cache the
++		       remaining entries before closing the stream to descend
++		       into "dir1".  */
++                    readdir_triggered = true;
++                    support_fuse_reply_error (f, EIO);
++                  }
++              }
++            else
++              /* Subdirectory logic (shouldn't be reached in this test) */
++              support_fuse_reply_empty (f);
++            break;
++          }
++
++        case FUSE_READDIRPLUS:
++          support_fuse_reply_error (f, EIO);
++          break;
++
++        case FUSE_ACCESS:
++        case FUSE_RELEASEDIR:
++          support_fuse_reply_empty (f);
++          break;
++
++        default:
++          support_fuse_reply_error (f, EIO);
++        }
++    }
++}
++
++static int
++nftw_cb (const char *fpath, const struct stat *sb, int typeflag,
++	 struct FTW *ftwbuf)
++{
++  return 0;
++}
++
++static int
++do_test (void)
++{
++  support_fuse_init ();
++  struct support_fuse *f = support_fuse_mount (fuse_thread, NULL);
++
++  {
++    /* This forces nftw to immediately exhaust its FD limit when it tries
++       to descend into 'dir1', forcing it into the open_dir_stream fallback
++       loop. */
++    errno = 0;
++    readdir_triggered = false;
++    int ret = nftw (support_fuse_mountpoint (f), nftw_cb, 1, FTW_PHYS);
++    /* Assert that we successfully hit the caching __readdir64 block */
++    TEST_VERIFY (readdir_triggered);
++
++    /* Assert that nftw correctly aborted and propagated the EIO */
++    TEST_COMPARE (ret, -1);
++    TEST_COMPARE (errno, EIO);
++  }
++
++  {
++    /* Use a high descriptor count (10) so nftw doesn't fall back to
++       caching */
++    errno = 0;
++    readdir_triggered = false;
++    int ret = nftw (support_fuse_mountpoint (f), nftw_cb, 10, FTW_PHYS);
++    /* Assert that the second readdir in the main loop was actually hit */
++    TEST_VERIFY (readdir_triggered);
++
++    /* Assert that nftw correctly aborts and propagates the EIO
++       This will fail until the `#if 0` block in ftw.c is patched) */
++    TEST_COMPARE (ret, -1);
++    TEST_COMPARE (errno, EIO);
++  }
++
++  support_fuse_unmount (f);
++  return 0;
++}
++
++#include <support/test-driver.c>
+
+commit 48fa38b9218add3a1e5c38c349a3e481a5fcf245
+Author: Pierre Blanchard <pierre.blanchard@arm.com>
+Date:   Wed Nov 11 11:29:11 2026 +0000
+
+    AArch64: Fix libmvec archive member collisions [BZ #34946]
+    
+    Give AdvSIMD and SVE objects distinct basenames, since ar drops
+    directory names. Otherwise, incremental builds can overwrite members,
+    losing symbols and duplicating definitions.
+    
+    Prefix object names with the ISA and use the generated sve_CFLAGS hook
+    for SVE options. The build directory stamps are no longer needed.
+    
+    Fixes bug 34946 introduced in 5a60281b88a7dfd4423648fc8e1e02609219a4b6
+    
+    Assisted-by: LLM
+    Reviewed-by: Adhemerval Zanella  <adhemerval.zanella@linaro.org>
+    (cherry picked from commit 30f5c72a422b271c6065eeecb941f6fa1b388e62)
+
+diff --git a/NEWS b/NEWS
+index 5445e1208d..6a1cdcefcc 100644
+--- a/NEWS
++++ b/NEWS
+@@ -43,6 +43,8 @@ The following bugs are resolved with this release:
+   [34923] math: AArch64: SVE acosh loses accuracy near 1 depending on
+     other vector lanes
+   [34940] math: Bug in SVE log1pf special case
++  [34946] math: AArch64: libmvec archive member collisions break
++    incremental builds
+   [34966] dynamic-link: Static dlopen fail in elf/tst-ptrguard-static-
+     dlopen
+ 
+diff --git a/sysdeps/aarch64/fpu/Makefile b/sysdeps/aarch64/fpu/Makefile
+index 67952cc5f2..28ef77be88 100644
+--- a/sysdeps/aarch64/fpu/Makefile
++++ b/sysdeps/aarch64/fpu/Makefile
+@@ -45,20 +45,15 @@ double-sve-funcs = $(libmvec-supported-funcs)
+ mathvec-types = float double
+ mathvec-subdirs = advsimd sve
+ 
+-ifeq ($(subdir),mathvec)
+-generated-dirs += $(mathvec-subdirs)
+-generated += $(addsuffix /stamp,$(mathvec-subdirs))
+-before-compile += $(addprefix $(objpfx),$(addsuffix /stamp,$(mathvec-subdirs)))
+-
+-$(addprefix $(objpfx),$(addsuffix /stamp,$(mathvec-subdirs))):
+-	$(make-target-directory)
+-	touch $@
+-
+-sysd-rules-patterns += $(foreach dir,$(mathvec-subdirs),$(dir)/%:$(dir)/%)
++# Archive members do not retain their directories, so use distinct basenames
++# for AdvSIMD and SVE objects.
++sysd-rules-patterns += $(foreach dir,$(mathvec-subdirs),\
++                        $(dir)_%:$(dir)/%)
+ 
++ifeq ($(subdir),mathvec)
+ define libmvec-routines-for
+-$(addprefix $(1)/,$(addsuffix f,$(float-$(1)-funcs))) \
+-$(addprefix $(1)/,$(double-$(1)-funcs))
++$(addprefix $(1)_,$(addsuffix f,$(float-$(1)-funcs))) \
++$(addprefix $(1)_,$(double-$(1)-funcs))
+ endef
+ 
+ libmvec-vector-routines = $(foreach dir,$(mathvec-subdirs),\
+@@ -128,11 +123,7 @@ $(foreach type,$(mathvec-types),\
+     $(eval $(call sve-bench-cflags-template,$(type),$(f)))))
+ 
+ # Specialize CFLAGS used for building SVE sources.
+-define sve-object-cflags-template
+-$(objpfx)sve/%$(1): CFLAGS += $(sve-cflags)
+-endef
+-
+-$(foreach o,$(all-object-suffixes),$(eval $(call sve-object-cflags-template,$(o))))
++sve_CFLAGS = $(sve-cflags)
+ 
+ CFLAGS-test-float-sve-wrappers.c = $(sve-cflags)
+ CFLAGS-test-double-sve-wrappers.c = $(sve-cflags)
+
+commit 438677ef498552b28c2060060c9e3947373f1e2c
+Author: Avinal Kumar <avinal.xlvii@gmail.com>
+Date:   Mon Nov 2 17:18:03 2026 -0300
+
+    intl: Restrict path traversal when using LANGUAGE env var [BZ #17142, CVE-2026-84243]
+    
+    The fix for CVE-2014-0475 (Bug 17137) added valid_locale_name() in
+    locale/findlocale.c to reject locale names containing ".." path
+    components.  However, the LANGUAGE environment variable processing in
+    intl/dcigettext.c was not covered by that fix.  An attacker who can
+    set LANGUAGE (e.g. via SSH AcceptEnv) can force any gettext-using
+    program to load a crafted .mo file from an arbitrary filesystem
+    location via directory traversal.  A crafted .mo file can crash the
+    program through out-of-range offsets or through format-string
+    translations that consume more arguments than the caller passes,
+    causing undefined behaviour in *printf.  glibc cannot fully protect
+    against the latter at the gettext level.  The safety of .mo files
+    normally relies on them being produced by msgmerge and msgfmt -c and
+    installed in read-only locations; path traversal bypasses this trust
+    model.
+    
+    Remove the ENABLE_SECURE gate from the IS_PATH_WITH_DIR check so it
+    applies to all binaries, not just SUID/SGID ones, and extend it to
+    also reject the bare ".." entry which contains no directory separator
+    but still names the parent directory.
+    
+    Add tst-gettext-path-traversal to verify that locale names containing
+    path separators or equal to ".." are rejected by the LANGUAGE processing loop.
+    
+    This fixes bug 17142 and CVE-2026-84243.
+    
+    Suggested-by: Adhemerval Zanella <adhemerval.zanella@linaro.org>
+    Signed-off-by: Avinal Kumar <avinal.xlvii@gmail.com>
+    Reviewed-by: Adhemerval Zanella <adhemerval.zanella@linaro.org>
+    (cherry picked from commit 03067f3c5e39aec5ec250a44bc1b395a1afd45e8)
+
+diff --git a/NEWS b/NEWS
+index 6a1cdcefcc..b3fcaba146 100644
+--- a/NEWS
++++ b/NEWS
+@@ -7,6 +7,11 @@ using `glibc' in the "product" field.
+ 
+ Version 2.44.1
+ 
++Deprecated and removed features, and other changes affecting compatibility:
++* The gettext functions now reject LANGUAGE values containing '/' or
++  equal to '..' for all programs.  Previously this check only applied
++  to SUID/SGID binaries.
++
+ The following bugs are resolved with this release:
+ 
+   [33085] libc: nftw: readdir() errors are ignored
+diff --git a/intl/Makefile b/intl/Makefile
+index a8b41a1993..2547de2744 100644
+--- a/intl/Makefile
++++ b/intl/Makefile
+@@ -61,6 +61,7 @@ $(objpfx)plural.o: $(objpfx)plural.c
+ ifeq ($(run-built-tests),yes)
+ ifeq (yes,$(build-shared))
+ ifneq ($(strip $(MSGFMT)),:)
++tests += tst-gettext-path-traversal
+ tests-special += \
+ 	$(objpfx)tst-translit.out \
+ 	$(objpfx)tst-gettext.out \
+@@ -125,6 +126,7 @@ $(objpfx)tst-plural-eval.out: tst-plural-eval.sh $(objpfx)tst-plural-eval
+ $(objpfx)tst-codeset.out: $(codeset_mo)
+ $(objpfx)tst-gettext3.out: $(codeset_mo)
+ $(objpfx)tst-gettext5.out: $(codeset_mo)
++$(objpfx)tst-gettext-path-traversal.out: $(codeset_mo)
+ endif
+ 
+ LOCALES := de_DE.ISO-8859-1 de_DE.UTF-8 en_US.ANSI_X3.4-1968 fr_FR.ISO-8859-1 \
+@@ -139,6 +141,7 @@ $(objpfx)tst-gettext4.out: $(gen-locales)
+ $(objpfx)tst-gettext5.out: $(gen-locales)
+ $(objpfx)tst-gettext6.out: $(gen-locales)
+ $(objpfx)tst-gettext-c-utf8.out: $(gen-locales)
++$(objpfx)tst-gettext-path-traversal.out: $(gen-locales)
+ $(objpfx)tst-translit.out: $(gen-locales)
+ endif
+ 
+@@ -159,6 +162,7 @@ CFLAGS-tst-gettext4.c += -DOBJPFX=\"$(objpfx)\"
+ CFLAGS-tst-gettext5.c += -DOBJPFX=\"$(objpfx)\"
+ CFLAGS-tst-gettext6.c += -DOBJPFX=\"$(objpfx)\"
+ CFLAGS-tst-plural-eval.c += -DOBJPFX=\"$(objpfx)\"
++CFLAGS-tst-gettext-path-traversal.c += -DOBJPFX=\"$(objpfx)\"
+ 
+ ifeq ($(have-thread-library),yes)
+ ifeq (yes,$(build-shared))
+diff --git a/intl/dcigettext.c b/intl/dcigettext.c
+index 43b99c2dea..e9611dae7a 100644
+--- a/intl/dcigettext.c
++++ b/intl/dcigettext.c
+@@ -591,10 +591,10 @@ DCIGETTEXT (const char *domainname, const char *msgid1, const char *msgid2,
+ 	    *cp++ = *categoryvalue++;
+ 	  *cp = '\0';
+ 
+-	  /* When this is a SUID binary we must not allow accessing files
+-	     outside the dedicated directories.  */
+-	  if (ENABLE_SECURE && IS_PATH_WITH_DIR (single_locale))
+-	    /* Ignore this entry.  */
++	  /* Do not allow accessing files outside the dedicated
++	     directories.  */
++	  if (IS_PATH_WITH_DIR (single_locale)
++	      || strcmp (single_locale, "..") == 0)
+ 	    continue;
+ 	}
+ 
+diff --git a/intl/tst-gettext-path-traversal.c b/intl/tst-gettext-path-traversal.c
+new file mode 100644
+index 0000000000..95ad326f64
+--- /dev/null
++++ b/intl/tst-gettext-path-traversal.c
+@@ -0,0 +1,83 @@
++/* Test that LANGUAGE values with path traversal are rejected [BZ #17142].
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
++#include <libintl.h>
++#include <locale.h>
++#include <stdlib.h>
++#include <support/check.h>
++#include <support/support.h>
++
++static const char *const domaindir = OBJPFX "domaindir";
++static const char *const localedir = OBJPFX "domaindir/de_DE";
++static const char *const msgdir = OBJPFX "domaindir/de_DE/LC_MESSAGES";
++
++static int
++do_test (void)
++{
++  unsetenv ("OUTPUT_CHARSET");
++  /* LANGUAGE is only consulted if the locale is not "C" or "C.<codeset>".
++     The catalog is in ISO-8859-1, as is the locale, so no conversion of
++     the translation takes place.  */
++  xsetlocale (LC_ALL, "de_DE.ISO-8859-1");
++  textdomain ("codeset");
++
++  /* Verify that a legitimate LANGUAGE value produces the expected
++     translation.  This exercises the normal lookup path and confirms
++     that the test .mo catalog is in place.  */
++  bindtextdomain ("codeset", domaindir);
++  setenv ("LANGUAGE", "de_DE", 1);
++  TEST_COMPARE_STRING (gettext ("cheese"), "K\344se");
++
++  /* A bare ".." must be rejected.  Without the fix this would resolve
++     to msgdir/../LC_MESSAGES/codeset.mo, which is the real catalog,
++     so the translation would succeed.  */
++  bindtextdomain ("codeset", msgdir);
++  setenv ("LANGUAGE", "..", 1);
++  TEST_COMPARE_STRING (gettext ("cheese"), "cheese");
++
++  /* A relative path that leaves and re-enters the catalog directory
++     must be rejected.  Without the fix this would resolve to
++     localedir/../de_DE/LC_MESSAGES/codeset.mo.  */
++  bindtextdomain ("codeset", localedir);
++  setenv ("LANGUAGE", "../de_DE", 1);
++  TEST_COMPARE_STRING (gettext ("cheese"), "cheese");
++
++  /* Multiple levels of directory traversal must be rejected.  Without
++     the fix this would resolve to
++     msgdir/../../de_DE/LC_MESSAGES/codeset.mo.  */
++  bindtextdomain ("codeset", msgdir);
++  setenv ("LANGUAGE", "../../de_DE", 1);
++  TEST_COMPARE_STRING (gettext ("cheese"), "cheese");
++
++  /* Invalid entries in a colon-separated LANGUAGE list must be
++     skipped individually; valid entries that follow are still
++     used.  */
++  bindtextdomain ("codeset", domaindir);
++  setenv ("LANGUAGE", "..:../de_DE:de_DE", 1);
++  TEST_COMPARE_STRING (gettext ("cheese"), "K\344se");
++
++  /* A path containing "/.." must be rejected.  Use localedir so the
++     binding changes, which invalidates the DCIGETTEXT result cache.  */
++  bindtextdomain ("codeset", localedir);
++  setenv ("LANGUAGE", "LC_MESSAGES/..", 1);
++  TEST_COMPARE_STRING (gettext ("cheese"), "cheese");
++
++  return 0;
++}
++
++#include <support/test-driver.c>
+
+commit fcfb867c58ab5dc402a072fe23534fa3b8ff2616
+Author: Adhemerval Zanella <adhemerval.zanella@linaro.org>
+Date:   Wed Nov 11 10:57:38 2026 -0300
+
+    posix: Fix double free after allocation failure in regcomp and regexec (BZ 34991, CVE-2026-100290)
+    
+    The re_dfa_add_node and build_range_exp grow paired arrays with consecutive
+    reallocs and store the results only after all of them succeed.  If a
+    later realloc fails, the structure keeps pointers to freed blocks, and
+    the cleanup frees them again (BZ 31935).  Store each result as soon as
+    its realloc succeeds, as gnulib commit 9db7e04d15 did for
+    re_dfa_add_node.
+    
+    Also, the match_ctx_add_entry frees bkref_ents when growing it fails but
+    keeps thepointer, so match_ctx_free frees it again.  Keep the old array
+    instead.
+    
+    The tst-regcomp-bracket-free now also covers the re_dfa_add_node and
+    build_range_exp paths.
+    
+    Checked on x86_64-linux-gnu and i686-linux-gnu.
+    
+    (cherry picked from commit 2a605083deb2c26e93b3be9943f5139e932c9f96)
+
+diff --git a/posix/Makefile b/posix/Makefile
+index 7478cc2174..e3a24c6a85 100644
+--- a/posix/Makefile
++++ b/posix/Makefile
+@@ -566,6 +566,7 @@ $(objpfx)tst-regexloc.out: $(gen-locales)
+ $(objpfx)tst-rxspencer.out: $(gen-locales)
+ $(objpfx)tst-rxspencer-no-utf8.out: $(gen-locales)
+ $(objpfx)tst-regcomp-truncated.out: $(gen-locales)
++$(objpfx)tst-regcomp-bracket-free.out: $(gen-locales)
+ endif
+ 
+ # If we will use the generic uname implementation, we must figure out what
+diff --git a/posix/regcomp.c b/posix/regcomp.c
+index 22b4d32de5..ff0b8f3dfa 100644
+--- a/posix/regcomp.c
++++ b/posix/regcomp.c
+@@ -2758,19 +2758,17 @@ build_range_exp (const reg_syntax_t syntax,
+ 	       are NULL if *range_alloc == 0.  */
+ 	    new_array_start = re_realloc (mbcset->range_starts, wchar_t,
+ 					  new_nranges);
++	    if (new_array_start != NULL)
++	      mbcset->range_starts = new_array_start;
+ 	    new_array_end = re_realloc (mbcset->range_ends, wchar_t,
+ 					new_nranges);
++	    if (new_array_end != NULL)
++	      mbcset->range_ends = new_array_end;
+ 
+ 	    if (__glibc_unlikely (new_array_start == NULL
+ 				  || new_array_end == NULL))
+-	      {
+-		re_free (new_array_start);
+-		re_free (new_array_end);
+-		return REG_ESPACE;
+-	      }
++	      return REG_ESPACE;
+ 
+-	    mbcset->range_starts = new_array_start;
+-	    mbcset->range_ends = new_array_end;
+ 	    *range_alloc = new_nranges;
+ 	  }
+ 
+@@ -2990,15 +2988,17 @@ build_range_exp (bitset_t sbcset, re_charset_t *mbcset, Idx *range_alloc,
+ 	  new_nranges = 2 * mbcset->nranges + 1;
+ 	  new_array_start = re_realloc (mbcset->range_starts, uint32_t,
+ 					new_nranges);
++	  if (new_array_start != NULL)
++	    mbcset->range_starts = new_array_start;
+ 	  new_array_end = re_realloc (mbcset->range_ends, uint32_t,
+ 				      new_nranges);
++	  if (new_array_end != NULL)
++	    mbcset->range_ends = new_array_end;
+ 
+           if (__glibc_unlikely (new_array_start == NULL
+                                 || new_array_end == NULL))
+ 	    return REG_ESPACE;
+ 
+-	  mbcset->range_starts = new_array_start;
+-	  mbcset->range_ends = new_array_end;
+ 	  *range_alloc = new_nranges;
+ 	}
+ 
+diff --git a/posix/regex_internal.c b/posix/regex_internal.c
+index 5e0925dff9..b820136c86 100644
+--- a/posix/regex_internal.c
++++ b/posix/regex_internal.c
+@@ -1430,24 +1430,22 @@ re_dfa_add_node (re_dfa_t *dfa, re_token_t token)
+       if (__glibc_unlikely (new_nodes == NULL))
+ 	return -1;
+       dfa->nodes = new_nodes;
++      dfa->nodes_alloc = new_nodes_alloc;
+       new_nexts = re_realloc (dfa->nexts, Idx, new_nodes_alloc);
++      if (new_nexts != NULL)
++	dfa->nexts = new_nexts;
+       new_indices = re_realloc (dfa->org_indices, Idx, new_nodes_alloc);
++      if (new_indices != NULL)
++	dfa->org_indices = new_indices;
+       new_edests = re_realloc (dfa->edests, re_node_set, new_nodes_alloc);
++      if (new_edests != NULL)
++	dfa->edests = new_edests;
+       new_eclosures = re_realloc (dfa->eclosures, re_node_set, new_nodes_alloc);
++      if (new_eclosures != NULL)
++	dfa->eclosures = new_eclosures;
+       if (__glibc_unlikely (new_nexts == NULL || new_indices == NULL
+ 			    || new_edests == NULL || new_eclosures == NULL))
+-	{
+-	   re_free (new_nexts);
+-	   re_free (new_indices);
+-	   re_free (new_edests);
+-	   re_free (new_eclosures);
+-	   return -1;
+-	}
+-      dfa->nexts = new_nexts;
+-      dfa->org_indices = new_indices;
+-      dfa->edests = new_edests;
+-      dfa->eclosures = new_eclosures;
+-      dfa->nodes_alloc = new_nodes_alloc;
++	return -1;
+     }
+   dfa->nodes[dfa->nodes_len] = token;
+   dfa->nodes[dfa->nodes_len].constraint = 0;
+diff --git a/posix/regexec.c b/posix/regexec.c
+index 9ac5565295..cf1d405018 100644
+--- a/posix/regexec.c
++++ b/posix/regexec.c
+@@ -4148,10 +4148,7 @@ match_ctx_add_entry (re_match_context_t *mctx, Idx node, Idx str_idx, Idx from,
+       new_entry = re_realloc (mctx->bkref_ents, struct re_backref_cache_entry,
+ 			      mctx->abkref_ents * 2);
+       if (__glibc_unlikely (new_entry == NULL))
+-	{
+-	  re_free (mctx->bkref_ents);
+-	  return REG_ESPACE;
+-	}
++	return REG_ESPACE;
+       mctx->bkref_ents = new_entry;
+       memset (mctx->bkref_ents + mctx->nbkref_ents, '\0',
+ 	      sizeof (struct re_backref_cache_entry) * mctx->abkref_ents);
+diff --git a/posix/tst-regcomp-bracket-free.c b/posix/tst-regcomp-bracket-free.c
+index 209b8802c6..f69c2292e6 100644
+--- a/posix/tst-regcomp-bracket-free.c
++++ b/posix/tst-regcomp-bracket-free.c
+@@ -1,4 +1,4 @@
+-/* Test regcomp bracket parsing with injected allocation failures (bug 33185).
++/* Test regcomp parsing with injected allocation failures (bug 33185).
+    Copyright (C) 2025-2026 Free Software Foundation, Inc.
+    This file is part of the GNU C Library.
+ 
+@@ -19,15 +19,25 @@
+ /* This test invokes regcomp multiple times, failing one memory
+    allocation in each call.  The function call should fail with
+    REG_ESPACE (or succeed if it can recover from the allocation
+-   failure).  Previously, there was double-free bug.  */
++   failure).  Previously, there were double-free bugs on the partial
++   allocation-failure paths of parse_bracket_exp (bug 33185),
++   re_dfa_add_node and build_range_exp (bugs 31935 and 34991).
++
++   To detect these deterministically, the allocator is interposed and
++   every pointer it hands out is tracked while a regcomp call is in
++   progress.  */
+ 
+ #include <errno.h>
++#include <locale.h>
+ #include <regex.h>
++#include <stdbool.h>
++#include <stddef.h>
+ #include <stdio.h>
+ #include <string.h>
+ #include <support/check.h>
+ #include <support/namespace.h>
+ #include <support/support.h>
++#include <support/xdlfcn.h>
+ 
+ /* Data structure allocated via MAP_SHARED, so that writes from the
+    subprocess are visible.  */
+@@ -39,8 +49,12 @@ struct shared_data
+   /* If this number is reached, one allocation fails.  */
+   volatile unsigned int failing_allocation;
+ 
+-  /* The subprocess stores the expected name here.  */
+-  char name[100];
++  /* Incremented by the free interposer when a double free or a free of
++     a stale pointer is detected during a tracked call.  */
++  volatile unsigned int corruption;
++
++  /* Set nonzero if the tracking registry overflows.  */
++  volatile unsigned int overflow;
+ };
+ 
+ /* Allocation count in shared mapping.  */
+@@ -60,7 +74,81 @@ fail_this_allocation (void)
+     return false;
+ }
+ 
+-/* Failure-injecting wrappers for allocation functions used by glibc.  */
++/* While TRACKING is set, every pointer returned by the allocator is recorded,
++   and free is validated against the recorded set.  The registry itself never
++   allocates.  */
++enum { HEAP_MAX = 8192 };
++static void *heap_ptr[HEAP_MAX];
++static bool heap_live[HEAP_MAX];
++static size_t heap_count;
++static bool tracking;
++
++static void *(*real_malloc) (size_t);
++static void *(*real_calloc) (size_t, size_t);
++static void *(*real_realloc) (void *, size_t);
++static void (*real_free) (void *);
++
++static void __attribute__ ((constructor))
++resolve_allocator (void)
++{
++  real_malloc = xdlsym (RTLD_NEXT, "malloc");
++  real_calloc = xdlsym (RTLD_NEXT, "calloc");
++  real_realloc = xdlsym (RTLD_NEXT, "realloc");
++  real_free = xdlsym (RTLD_NEXT, "free");
++}
++
++static void
++heap_track_reset (void)
++{
++  heap_count = 0;
++}
++
++static void
++heap_record_alloc (void *p)
++{
++  if (p == NULL)
++    return;
++  for (size_t i = 0; i < heap_count; ++i)
++    if (heap_ptr[i] == p)
++      {
++	heap_live[i] = true;
++	return;
++      }
++  if (heap_count < HEAP_MAX)
++    {
++      heap_ptr[heap_count] = p;
++      heap_live[heap_count] = true;
++      ++heap_count;
++    }
++  else if (shared != NULL)
++    shared->overflow = shared->overflow + 1;
++}
++
++/* Result of validating a free against the tracking registry.  */
++enum heap_free_status
++{
++  HEAP_FREE_OK,		/* P was live and is now marked released.  */
++  HEAP_FREE_DOUBLE,	/* P was already released (double or stale free).  */
++  HEAP_FREE_UNTRACKED,	/* P is not tracked (allocated before tracking).  */
++};
++
++/* Mark P as released and report whether the free is valid.  */
++static enum heap_free_status
++heap_record_free (void *p)
++{
++  for (size_t i = 0; i < heap_count; ++i)
++    if (heap_ptr[i] == p)
++      {
++	if (!heap_live[i])
++	  return HEAP_FREE_DOUBLE;
++	heap_live[i] = false;
++	return HEAP_FREE_OK;
++      }
++  return HEAP_FREE_UNTRACKED;
++}
++
++/* Failure-injecting, tracking wrappers for the allocation functions
++   used by glibc.  */
+ 
+ void *
+ malloc (size_t size)
+@@ -70,8 +158,10 @@ malloc (size_t size)
+       errno = ENOMEM;
+       return NULL;
+     }
+-  extern __typeof (malloc) __libc_malloc;
+-  return __libc_malloc (size);
++  void *p = real_malloc (size);
++  if (tracking)
++    heap_record_alloc (p);
++  return p;
+ }
+ 
+ void *
+@@ -82,8 +172,10 @@ calloc (size_t a, size_t b)
+       errno = ENOMEM;
+       return NULL;
+     }
+-  extern __typeof (calloc) __libc_calloc;
+-  return __libc_calloc (a, b);
++  void *p = real_calloc (a, b);
++  if (tracking)
++    heap_record_alloc (p);
++  return p;
+ }
+ 
+ void *
+@@ -94,8 +186,33 @@ realloc (void *ptr, size_t size)
+       errno = ENOMEM;
+       return NULL;
+     }
+-  extern __typeof (realloc) __libc_realloc;
+-  return __libc_realloc (ptr, size);
++  void *p = real_realloc (ptr, size);
++  if (tracking && p != NULL)
++    {
++      if (ptr != NULL && p != ptr)
++	heap_record_free (ptr);
++      heap_record_alloc (p);
++    }
++  return p;
++}
++
++void
++free (void *ptr)
++{
++  if (ptr == NULL)
++    return;
++  if (tracking)
++    {
++      if (heap_record_free (ptr) == HEAP_FREE_DOUBLE)
++	{
++	  /* Record it and drop the free so the heap is not corrupted
++	     further.  */
++	  if (shared != NULL)
++	    shared->corruption = shared->corruption + 1;
++	  return;
++	}
++    }
++  real_free (ptr);
+ }
+ 
+ /* No-op subprocess to verify that support_isolate_in_subprocess does
+@@ -105,6 +222,27 @@ no_op (void *ignored)
+ {
+ }
+ 
++/* regcomp flags for the pattern under test.  */
++static int test_cflags;
++
++static int
++compile_tracked (const char *regexp)
++{
++  regex_t reg;
++  heap_track_reset ();
++  shared->corruption = 0;
++  shared->overflow = 0;
++  tracking = true;
++  int ret = regcomp (&reg, regexp, test_cflags);
++  tracking = false;
++  if (ret == 0)
++    regfree (&reg);
++  TEST_COMPARE (shared->corruption, 0);
++  /* A registry overflow means tracking was incomplete.  */
++  TEST_COMPARE (shared->overflow, 0);
++  return ret;
++}
++
+ /* Perform a regcomp call in a subprocess.  Used to count its
+    allocations.  */
+ static void
+@@ -114,8 +252,7 @@ initialize (void *regexp1)
+ 
+   shared->allocation_count = 0;
+ 
+-  regex_t reg;
+-  TEST_COMPARE (regcomp (&reg, regexp, 0), 0);
++  TEST_COMPARE (compile_tracked (regexp), 0);
+ }
+ 
+ /* Perform regcomp in a subprocess with fault injection.  */
+@@ -125,8 +262,7 @@ test_in_subprocess (void *regexp1)
+   const char *regexp = regexp1;
+   unsigned int inject_at = shared->failing_allocation;
+ 
+-  regex_t reg;
+-  int ret = regcomp (&reg, regexp, 0);
++  int ret = compile_tracked (regexp);
+ 
+   if (ret != 0)
+     {
+@@ -137,27 +273,25 @@ test_in_subprocess (void *regexp1)
+     }
+ }
+ 
+-static int
+-do_test (void)
++static void
++run_pattern (const char *regexp, int cflags, const char *locale)
+ {
+-  char regexp[] = "[:alpha:]";
+-
+-  shared = support_shared_allocate (sizeof (*shared));
++  test_cflags = cflags;
+ 
+-  /* Disable fault injection.  */
++  /* Disable fault injection before switching locale, setlocale must not
++     see an injected failure.  */
+   shared->failing_allocation = ~0U;
++  xsetlocale (LC_ALL, locale == NULL ? "C" : locale);
+ 
+-  support_isolate_in_subprocess (no_op, NULL);
+-  TEST_COMPARE (shared->allocation_count, 0);
+-
+-  support_isolate_in_subprocess (initialize, regexp);
++  /* Count the allocations of a successful call.  */
++  support_isolate_in_subprocess (initialize, (void *) regexp);
+ 
+   /* The number of allocations in the successful case, plus some
+      slack.  Once the number of expected allocations is exceeded,
+      injecting further failures does not make a difference.  */
+   unsigned int maximum_allocation_count = shared->allocation_count;
+-  printf ("info: successful call performs %u allocations\n",
+-          maximum_allocation_count);
++  printf ("info: pattern \"%s\" (locale %s) performs %u allocations\n",
++	  regexp, locale == NULL ? "C" : locale, maximum_allocation_count);
+   maximum_allocation_count += 10;
+ 
+   for (unsigned int inject_at = 0; inject_at <= maximum_allocation_count;
+@@ -165,8 +299,33 @@ do_test (void)
+     {
+       shared->allocation_count = 0;
+       shared->failing_allocation = inject_at;
+-      support_isolate_in_subprocess (test_in_subprocess, regexp);
++      support_isolate_in_subprocess (test_in_subprocess, (void *) regexp);
+     }
++}
++
++static int
++do_test (void)
++{
++  shared = support_shared_allocate (sizeof (*shared));
++
++  /* Disable fault injection.  */
++  shared->failing_allocation = ~0U;
++
++  support_isolate_in_subprocess (no_op, NULL);
++  TEST_COMPARE (shared->allocation_count, 0);
++
++  /* Bracket expression parsing (parse_bracket_exp, bug 33185).  */
++  run_pattern ("[:alpha:]", 0, NULL);
++
++  /* NFA node array growth in re_dfa_add_node (bug 34991).  The initial
++     nodes_alloc is the pattern length + 1; the interval duplicates the
++     'a' node 64 times, so the node arrays are grown several times.  */
++  run_pattern ("a{64}", REG_EXTENDED, NULL);
++
++  /* Range array growth in build_range_exp (bugs 31935 and 34991).  A
++     multibyte locale stores the ranges in the mbcset arrays, and
++     multiple ranges force the growth realloc.  */
++  run_pattern ("[a-bc-de-fg-hi-jk-lm-no-pq-rs-t]", 0, "en_US.UTF-8");
+ 
+   support_shared_free (shared);
+ 
+
+commit 063fdd4c7e034dfc1a0f14dbf3a9718a502033cf
+Author: Adhemerval Zanella <adhemerval.zanella@linaro.org>
+Date:   Fri Oct 9 13:18:07 2026 -0300
+
+    stdio-common: Fix double null terminator in wide scanf %s and %[ (BZ 34989, CVE-2026-115819)
+    
+    For %s and %[ without the 'l' modifier, the wide scanf functions
+    convert the input into the char array with __wcrtomb.  To emit the
+    sequence that returns to the initial shift state, the conversion is
+    finished with __wcrtomb (buf, L'\0', &state), which also stores the
+    terminating null byte, and the N bytes are copied to the output.  The
+    code then appends another null byte, so two are written.
+    
+    If the input fills the field width, an array sized for the converted
+    string plus its terminator (as C requires) is written one byte past
+    its end, for instance:
+    
+      char buf[5];
+      swscanf (L"abcd", L"%4s", buf);
+    
+    stores "abcd\0\0".  The 'm' modifier allocated one extra byte for it,
+    which was later trimmed.
+    
+    Only append the null byte explicitly for the narrow scanf, and size
+    the 'm' buffer for the N bytes from __wcrtomb.
+    
+    The new test checks swscanf and fwscanf with the destination placed
+    right before a PROT_NONE page, in the C and a UTF-8 locale, and the
+    'm' modifier allocation for a range of string lengths.
+    
+    Checked on x86_64-linux-gnu.
+    
+    Reported-by: Russell Miller <rmiller@duskglow.com>
+    (cherry picked from commit 3ccbe46830772e17c460a1d28a884a7c59b03d35)
+
+diff --git a/stdio-common/Makefile b/stdio-common/Makefile
+index a948bfde8f..034bc8de3a 100644
+--- a/stdio-common/Makefile
++++ b/stdio-common/Makefile
+@@ -353,6 +353,7 @@ tests := \
+   tst-vfscanf-bz34008 \
+   tst-wc-printf \
+   tst-wscanf-bz34208 \
++  tst-wscanf-nul \
+   tstdiomisc \
+   tstgetln \
+   tstscanf \
+@@ -560,6 +561,7 @@ $(objpfx)tst-vfprintf-mbs-prec.out: $(gen-locales)
+ $(objpfx)tst-vfprintf-width-i18n.out: $(gen-locales)
+ $(objpfx)tst-grouping3.out: $(gen-locales)
+ $(objpfx)tst-scanf-to_inpunct.out: $(gen-locales)
++$(objpfx)tst-wscanf-nul.out: $(gen-locales)
+ endif
+ 
+ tst-printf-bz18872-ENV = MALLOC_TRACE=$(objpfx)tst-printf-bz18872.mtrace \
+diff --git a/stdio-common/tst-wscanf-nul.c b/stdio-common/tst-wscanf-nul.c
+new file mode 100644
+index 0000000000..bda1bcd7ed
+--- /dev/null
++++ b/stdio-common/tst-wscanf-nul.c
+@@ -0,0 +1,169 @@
++/* Test that wide scanf %s and %[ store a single null terminator.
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
++#include <array_length.h>
++#include <limits.h>
++#include <locale.h>
++#include <stdio.h>
++#include <stdlib.h>
++#include <string.h>
++#include <wchar.h>
++#include <support/check.h>
++#include <support/next_to_fault.h>
++#include <support/support.h>
++#include <support/test-driver.h>
++#include <support/xstdio.h>
++
++struct test
++{
++  const wchar_t *input;
++  const wchar_t *format;
++  /* The same conversion with the 'm' modifier.  */
++  const wchar_t *mformat;
++  /* Multibyte result, without the terminating null byte.  */
++  const char *expected;
++};
++
++static const struct test tests_c[] =
++  {
++    { L"abcd", L"%4s", L"%4ms", "abcd" },
++    { L"abcdef", L"%4s", L"%4ms", "abcd" },
++    { L"ab", L"%4s", L"%4ms", "ab" },
++    { L"abcd", L"%s", L"%ms", "abcd" },
++    { L"a", L"%1s", L"%1ms", "a" },
++    { L"abcd", L"%4[a-z]", L"%4m[a-z]", "abcd" },
++    { L"abcdef", L"%4[a-z]", L"%4m[a-z]", "abcd" },
++    { L"abcd", L"%[^x]", L"%m[^x]", "abcd" },
++  };
++
++static const struct test tests_utf8[] =
++  {
++    { L"\u00e4\u00f6\u00fc", L"%3s", L"%3ms", "\xc3\xa4\xc3\xb6\xc3\xbc" },
++    { L"\u00e4\u00f6\u00fcx", L"%3s", L"%3ms", "\xc3\xa4\xc3\xb6\xc3\xbc" },
++    { L"\u00e4\u00f6\u00fc", L"%s", L"%ms", "\xc3\xa4\xc3\xb6\xc3\xbc" },
++    { L"\u00e4\u00f6\u00fc", L"%3[^x]", L"%3m[^x]",
++      "\xc3\xa4\xc3\xb6\xc3\xbc" },
++    { L"\u00e4\u00f6\u00fcx", L"%[^x]", L"%m[^x]",
++      "\xc3\xa4\xc3\xb6\xc3\xbc" },
++  };
++
++/* Store the conversion into a buffer of exactly the size required for
++   the expected result and its terminator, followed by an inaccessible
++   page, so a write past the terminator faults.  */
++static void
++check_buffer (const struct test *t, FILE *fp)
++{
++  size_t size = strlen (t->expected) + 1;
++  struct support_next_to_fault ntf = support_next_to_fault_allocate (size);
++  memset (ntf.buffer, 0xff, size);
++
++  int r = fp == NULL
++	  ? swscanf (t->input, t->format, ntf.buffer)
++	  : fwscanf (fp, t->format, ntf.buffer);
++  TEST_COMPARE (r, 1);
++  TEST_COMPARE_BLOB (ntf.buffer, size, t->expected, size);
++
++  support_next_to_fault_free (&ntf);
++}
++
++/* Same as check_buffer, but with the 'm' modifier allocating the
++   result.  */
++static void
++check_malloc (const struct test *t, FILE *fp)
++{
++  char *p = NULL;
++  int r = fp == NULL
++	  ? swscanf (t->input, t->mformat, &p)
++	  : fwscanf (fp, t->mformat, &p);
++  TEST_COMPARE (r, 1);
++  TEST_COMPARE_STRING (p, t->expected);
++  free (p);
++}
++
++static void
++check_test (const struct test *t)
++{
++  if (test_verbose > 0)
++    printf ("info: input \"%ls\" format \"%ls\"\n", t->input, t->format);
++
++  check_buffer (t, NULL);
++  check_malloc (t, NULL);
++
++  /* fmemopen streams can not be wide oriented, so use a temporary
++     file instead.  */
++  FILE *fp = tmpfile ();
++  TEST_VERIFY_EXIT (fp != NULL);
++  TEST_VERIFY_EXIT (fputws (t->input, fp) >= 0);
++  rewind (fp);
++  check_buffer (t, fp);
++  rewind (fp);
++  check_malloc (t, fp);
++  xfclose (fp);
++}
++
++/* Exercise the 'm' modifier buffer growth for a range of input
++   lengths, where each input character converts to CHARLEN bytes.  */
++static void
++check_alloc (wchar_t wc, const char *mb, size_t charlen)
++{
++  enum { maxlen = 300 };
++  wchar_t input[maxlen + 1];
++  char expected[maxlen * MB_LEN_MAX + 1];
++
++  for (size_t len = 1; len <= maxlen; len++)
++    {
++      for (size_t i = 0; i < len; i++)
++	{
++	  input[i] = wc;
++	  memcpy (expected + i * charlen, mb, charlen);
++	}
++      input[len] = L'\0';
++      expected[len * charlen] = '\0';
++
++      char *p = NULL;
++      TEST_COMPARE (swscanf (input, L"%ms", &p), 1);
++      TEST_COMPARE_STRING (p, expected);
++      free (p);
++
++      p = NULL;
++      TEST_COMPARE (swscanf (input, L"%m[^x]", &p), 1);
++      TEST_COMPARE_STRING (p, expected);
++      free (p);
++    }
++}
++
++static int
++do_test (void)
++{
++  for (size_t i = 0; i < array_length (tests_c); i++)
++    check_test (&tests_c[i]);
++  check_alloc (L'a', "a", 1);
++
++  xsetlocale (LC_ALL, "de_DE.UTF-8");
++  for (size_t i = 0; i < array_length (tests_c); i++)
++    check_test (&tests_c[i]);
++  for (size_t i = 0; i < array_length (tests_utf8); i++)
++    check_test (&tests_utf8[i]);
++  check_alloc (L'a', "a", 1);
++  check_alloc (L'\u00e4', "\xc3\xa4", 2);
++  check_alloc (L'\u20ac', "\xe2\x82\xac", 3);
++
++  return 0;
++}
++
++#include <support/test-driver.c>
+diff --git a/stdio-common/vfscanf-internal.c b/stdio-common/vfscanf-internal.c
+index 5f548f709f..201d679809 100644
+--- a/stdio-common/vfscanf-internal.c
++++ b/stdio-common/vfscanf-internal.c
+@@ -1217,17 +1217,19 @@ __vfscanf_internal (FILE *s, const char *format, va_list argptr,
+ 		{
+ #ifdef COMPILE_WSCANF
+ 		  /* We have to emit the code to get into the initial
+-		     state.  */
++		     state.  __wcrtomb also stores the terminating null
++		     byte, which is included in N.  */
+ 		  char buf[MB_LEN_MAX];
+ 		  size_t n = __wcrtomb (buf, L'\0', &state);
+-		  if (n > 0 && (flags & MALLOC)
+-		      && str + n >= *strptr + strsize)
++		  if (__glibc_unlikely (n == (size_t) -1))
++		    encode_error ();
++		  if ((flags & MALLOC) && str - *strptr + n > strsize)
+ 		    {
+ 		      /* Enlarge the buffer.  */
+ 		      size_t strleng = str - *strptr;
+ 		      char *newstr;
+ 
+-		      newstr = (char *) realloc (*strptr, strleng + n + 1);
++		      newstr = (char *) realloc (*strptr, strleng + n);
+ 		      if (newstr == NULL)
+ 			{
+ 			  if (flags & POSIX_MALLOC)
+@@ -1247,13 +1249,14 @@ __vfscanf_internal (FILE *s, const char *format, va_list argptr,
+ 			{
+ 			  *strptr = newstr;
+ 			  str = newstr + strleng;
+-			  strsize = strleng + n + 1;
++			  strsize = strleng + n;
+ 			}
+ 		    }
+ 
+ 		  str = __mempcpy (str, buf, n);
+-#endif
++#else
+ 		  *str++ = '\0';
++#endif
+ 
+ 		  if ((flags & MALLOC) && str - *strptr != strsize)
+ 		    {
+@@ -3145,17 +3148,19 @@ digits_extended_fail:
+ 		{
+ #ifdef COMPILE_WSCANF
+ 		  /* We have to emit the code to get into the initial
+-		     state.  */
++		     state.  __wcrtomb also stores the terminating null
++		     byte, which is included in N.  */
+ 		  char buf[MB_LEN_MAX];
+ 		  size_t n = __wcrtomb (buf, L'\0', &state);
+-		  if (n > 0 && (flags & MALLOC)
+-		      && str + n >= *strptr + strsize)
++		  if (__glibc_unlikely (n == (size_t) -1))
++		    encode_error ();
++		  if ((flags & MALLOC) && str - *strptr + n > strsize)
+ 		    {
+ 		      /* Enlarge the buffer.  */
+ 		      size_t strleng = str - *strptr;
+ 		      char *newstr;
+ 
+-		      newstr = (char *) realloc (*strptr, strleng + n + 1);
++		      newstr = (char *) realloc (*strptr, strleng + n);
+ 		      if (newstr == NULL)
+ 			{
+ 			  if (flags & POSIX_MALLOC)
+@@ -3175,13 +3180,14 @@ digits_extended_fail:
+ 			{
+ 			  *strptr = newstr;
+ 			  str = newstr + strleng;
+-			  strsize = strleng + n + 1;
++			  strsize = strleng + n;
+ 			}
+ 		    }
+ 
+ 		  str = __mempcpy (str, buf, n);
+-#endif
++#else
+ 		  *str++ = '\0';
++#endif
+ 
+ 		  if ((flags & MALLOC) && str - *strptr != strsize)
+ 		    {
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 39e6512bf9d6..3461ca8980fa 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -51,7 +51,7 @@
 
 let
   version = "2.44";
-  patchSuffix = "-57";
+  patchSuffix = "-79";
   sha256 = "sha256-N/YA8r7zxegwAUcFlWiyouQKetbMxlzpQlVtSUKcxmc=";
 in
 
@@ -68,7 +68,7 @@ stdenv.mkDerivation (
     patches = [
       /*
         No tarballs for stable upstream branch, only https://sourceware.org/git/glibc.git and using git would complicate bootstrapping.
-         $ git fetch --all -p && git checkout origin/release/2.42/master && git describe
+         $ git fetch --all -p && git checkout origin/release/2.44/master && git describe
          glibc-2.44-57-g34106fee69
          $ git show --minimal --reverse glibc-2.44.. ':!ADVISORIES' > 2.44-master.patch
 
