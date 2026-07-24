From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/28] openmpi: preserve compiler roles and runtime interfaces
Date: Fri, 24 Jul 2026 02:02:49 +0000
Message-ID: <545092.patch.7088eeaa3be7@nixpkgs.nixlore.dev>
In-Reply-To: <545092@nixpkgs.nixlore.dev>
References: <545092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545092/commits/7088eeaa3be78f529186090b81271a5ce5ae758f
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Select HOST compilers for installed wrappers and retain cross Fortran ABI handling. Preserve datatype representations, complete UCX fences through their asynchronous callbacks, and match CUDA diagnostic argument types.

Assisted-by: Codex
Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../op/openmpi/cuda-diagnostic-formats.patch  |  72 +++++++
 .../float128-complex-and-external32.patch     |  87 ++++++++
 .../op/openmpi/fortran-cross-probes.patch     | 145 +++++++++++++
 .../op/openmpi/oshmem-language-metadata.patch | 116 ++++++++++
 pkgs/by-name/op/openmpi/package.nix           | 170 ++++++++++++---
 pkgs/by-name/op/openmpi/tests/README.md       |  38 ++++
 .../openmpi/tests/cuda-diagnostic-formats.py  |  57 +++++
 pkgs/by-name/op/openmpi/tests/floating-c.c    | 118 +++++++++++
 .../op/openmpi/tests/floating-fortran.f90     | 148 +++++++++++++
 pkgs/by-name/op/openmpi/tests/pkg-config.nix  |  57 +++++
 .../op/openmpi/tests/quad-configure.sh        |  58 +++++
 pkgs/by-name/op/openmpi/tests/run-floating.sh |  24 +++
 .../op/openmpi/tests/ucx-fence-control.py     | 117 ++++++++++
 pkgs/by-name/op/openmpi/tests/ucx-fence.nix   |  29 +++
 .../op/openmpi/ucx-fence-completion.patch     | 199 ++++++++++++++++++
 pkgs/by-name/pr/prrte/package.nix             |   7 +-
 16 files changed, 1406 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/op/openmpi/cuda-diagnostic-formats.patch
 create mode 100644 pkgs/by-name/op/openmpi/float128-complex-and-external32.patch
 create mode 100644 pkgs/by-name/op/openmpi/fortran-cross-probes.patch
 create mode 100644 pkgs/by-name/op/openmpi/oshmem-language-metadata.patch
 create mode 100644 pkgs/by-name/op/openmpi/tests/README.md
 create mode 100644 pkgs/by-name/op/openmpi/tests/cuda-diagnostic-formats.py
 create mode 100644 pkgs/by-name/op/openmpi/tests/floating-c.c
 create mode 100644 pkgs/by-name/op/openmpi/tests/floating-fortran.f90
 create mode 100644 pkgs/by-name/op/openmpi/tests/pkg-config.nix
 create mode 100644 pkgs/by-name/op/openmpi/tests/quad-configure.sh
 create mode 100644 pkgs/by-name/op/openmpi/tests/run-floating.sh
 create mode 100644 pkgs/by-name/op/openmpi/tests/ucx-fence-control.py
 create mode 100644 pkgs/by-name/op/openmpi/tests/ucx-fence.nix
 create mode 100644 pkgs/by-name/op/openmpi/ucx-fence-completion.patch

diff --git a/pkgs/by-name/op/openmpi/cuda-diagnostic-formats.patch b/pkgs/by-name/op/openmpi/cuda-diagnostic-formats.patch
new file mode 100644
index 000000000000..5a505603f229
--- /dev/null
+++ b/pkgs/by-name/op/openmpi/cuda-diagnostic-formats.patch
@@ -0,0 +1,72 @@
+From be0c3c79457d064753661779ace34f2fc3c81832 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:28:46 -0700
+Subject: [PATCH] Match CUDA registration diagnostics to their arguments
+
+Match byte-count and allocation field formats to the callers and retain the
+registration-cache argument only at the call that supplies it. The focused
+format control compiles extracted calls with strict format diagnostics and
+runs them under ASan/UBSan.
+
+Upstream-Status: Pending
+---
+ opal/mca/accelerator/cuda/accelerator_cuda.c        | 4 ++--
+ opal/mca/accelerator/cuda/help-accelerator-cuda.txt | 9 ++++-----
+ 2 files changed, 6 insertions(+), 7 deletions(-)
+
+diff --git a/opal/mca/accelerator/cuda/accelerator_cuda.c b/opal/mca/accelerator/cuda/accelerator_cuda.c
+index 89056e0..cf3a53c 100644
+--- a/opal/mca/accelerator/cuda/accelerator_cuda.c
++++ b/opal/mca/accelerator/cuda/accelerator_cuda.c
+@@ -662,13 +662,13 @@ static int accelerator_cuda_memmove(int dest_dev_id, int src_dev_id, void *dest,
+     }
+     result = cuMemcpyAsync(tmp, (CUdeviceptr) src, size, opal_accelerator_cuda_memcpy_stream);
+     if (OPAL_UNLIKELY(CUDA_SUCCESS != result)) {
+-        opal_show_help("help-accelerator-cuda.txt", "cuMemcpyAsync failed", true, tmp, src, size,
++        opal_show_help("help-accelerator-cuda.txt", "cuMemcpyAsync failed", true, (void *) (uintptr_t) tmp, src, size,
+                        result);
+         return OPAL_ERROR;
+     }
+     result = cuMemcpyAsync((CUdeviceptr) dest, tmp, size, opal_accelerator_cuda_memcpy_stream);
+     if (OPAL_UNLIKELY(CUDA_SUCCESS != result)) {
+-        opal_show_help("help-accelerator-cuda.txt", "cuMemcpyAsync failed", true, dest, tmp,
++        opal_show_help("help-accelerator-cuda.txt", "cuMemcpyAsync failed", true, dest, (void *) (uintptr_t) tmp,
+                        size, result);
+         return OPAL_ERROR;
+     }
+diff --git a/opal/mca/accelerator/cuda/help-accelerator-cuda.txt b/opal/mca/accelerator/cuda/help-accelerator-cuda.txt
+index 5637d5e..edbb98e 100644
+--- a/opal/mca/accelerator/cuda/help-accelerator-cuda.txt
++++ b/opal/mca/accelerator/cuda/help-accelerator-cuda.txt
+@@ -47,19 +47,18 @@ NOTE: You can turn off this warning by setting the MCA parameter
+       mpi_common_cuda_warning to 0.
+ #
+ [cuMemHostRegister during init failed]
+-The call to cuMemHostRegister(%p, %d, 0) failed.
++The call to cuMemHostRegister(%p, %zu, 0) failed.
+   Host:  %s
+   cuMemHostRegister return value:  %d
+   Registration cache:  %s
+ #
+ [cuMemHostRegister failed]
+-The call to cuMemHostRegister(%p, %d, 0) failed.
++The call to cuMemHostRegister(%p, %zu, 0) failed.
+   Host:  %s
+   cuMemHostRegister return value:  %d
+-  Registration cache:  %s
+ #
+ [cuMemHostUnregister failed]
+-The call to cuMemHostRegister(%p) failed.
++The call to cuMemHostUnregister(%p) failed.
+   Host:  %s
+   cuMemHostUnregister return value:  %d
+ #
+@@ -115,7 +114,7 @@ of the node will clear the problem.
+ [cuMemcpyAsync failed]
+ The call to cuMemcpyAsync failed. This is a unrecoverable error and will
+ cause the program to abort.
+-  cuMemcpyAsync(%p, %p, %d) returned value %d
++  cuMemcpyAsync(%p, %p, %zu) returned value %d
+ Check the cuda.h file for what the return value means.
+ #
+ [cuEventCreate failed]
diff --git a/pkgs/by-name/op/openmpi/float128-complex-and-external32.patch b/pkgs/by-name/op/openmpi/float128-complex-and-external32.patch
new file mode 100644
index 000000000000..7897dd476db5
--- /dev/null
+++ b/pkgs/by-name/op/openmpi/float128-complex-and-external32.patch
@@ -0,0 +1,87 @@
+From 6eab3613ace5d063ef5c0b7ba03fc475bb53c8ee Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:28:46 -0700
+Subject: [PATCH] Preserve stable datatype slots and external32 precision
+
+Apply after the datatype fixes merged in upstream PRs 13714 and 14478.
+The 5.0.x COMPLEX*32 candidate list still misspells __float128. Keep
+existing operation indices unchanged by appending the new complex slot.
+
+FLOAT12 denotes x87 precision even when long double occupies 16 bytes;
+retain its external32 representation conversion. IEEE binary128 complex
+needs only byte-order conversion, not the x87 conversion.
+
+The installed floating regression checks real and complex reductions and
+independently specified external32 bytes for both Fortran quad types and
+C long-double types.
+
+Upstream: https://github.com/open-mpi/ompi/pull/14478
+Upstream-Status: Pending (stable-branch residual and external32 fixes)
+---
+ config/ompi_setup_mpi_fortran.m4                  | 2 +-
+ ompi/mca/op/op.h                                  | 5 +++--
+ opal/datatype/opal_copy_functions_heterogeneous.c | 7 ++++---
+ 3 files changed, 8 insertions(+), 6 deletions(-)
+
+diff --git a/config/ompi_setup_mpi_fortran.m4 b/config/ompi_setup_mpi_fortran.m4
+index e868b5f..ca81f5f 100644
+--- a/config/ompi_setup_mpi_fortran.m4
++++ b/config/ompi_setup_mpi_fortran.m4
+@@ -227,7 +227,7 @@ AC_DEFUN([OMPI_SETUP_MPI_FORTRAN],[
+                    [long double _Complex, double _Complex, float _Complex, short float _Complex, opal_short_float_complex_t],
+                    [16], [no])
+     OMPI_FORTRAN_CHECK([COMPLEX*32], [no],
+-                   [_Float128 _Complex, __float _Complex, long double _Complex, double _Complex, float _Complex, short float _Complex, opal_short_float_complex_t],
++                   [_Float128 _Complex, __float128 _Complex, long double _Complex, double _Complex, float _Complex, short float _Complex, opal_short_float_complex_t],
+                    [32], [no])
+     # Double precision complex types are not standard, but many
+     # compilers support it.  Code should be wrapped with #ifdef
+diff --git a/ompi/mca/op/op.h b/ompi/mca/op/op.h
+index 8157c6b..674d288 100644
+--- a/ompi/mca/op/op.h
++++ b/ompi/mca/op/op.h
+@@ -168,8 +168,6 @@ enum {
+     OMPI_OP_BASE_TYPE_C_DOUBLE_COMPLEX,
+     /* long double complex */
+     OMPI_OP_BASE_TYPE_C_LONG_DOUBLE_COMPLEX,
+-    /* quad precision complex (the C type behind Fortran COMPLEX*32) */
+-    OMPI_OP_BASE_TYPE_C_FLOAT128_COMPLEX,
+ 
+     /** Byte */
+     OMPI_OP_BASE_TYPE_BYTE,
+@@ -202,6 +200,9 @@ enum {
+     /** 2 location C: wchar_t */
+     OMPI_OP_BASE_TYPE_WCHAR,
+ 
++    /* quad precision complex (the C type behind Fortran COMPLEX*32) */
++    OMPI_OP_BASE_TYPE_C_FLOAT128_COMPLEX,
++
+     /** Maximum type */
+     OMPI_OP_BASE_TYPE_MAX
+ };
+diff --git a/opal/datatype/opal_copy_functions_heterogeneous.c b/opal/datatype/opal_copy_functions_heterogeneous.c
+index c62d33b..544198b 100644
+--- a/opal/datatype/opal_copy_functions_heterogeneous.c
++++ b/opal/datatype/opal_copy_functions_heterogeneous.c
+@@ -1020,7 +1020,8 @@ COPY_TYPE_HETEROGENEOUS(float8, opal_short_float_t)
+ #endif
+ 
+ #if SIZEOF_LONG_DOUBLE == OPAL_SIZEOF_FLOAT12
+-COPY_TYPE_HETEROGENEOUS(float12, long double)
++/* FLOAT12 denotes x87 precision even when its storage occupies 16 bytes. */
++COPY_TYPE_HETEROGENEOUS_INTERNAL(float12, long double, 1)
+ #elif SIZEOF_DOUBLE == OPAL_SIZEOF_FLOAT12
+ COPY_TYPE_HETEROGENEOUS(float12, double)
+ #elif SIZEOF_FLOAT == OPAL_SIZEOF_FLOAT12
+@@ -1069,9 +1070,9 @@ COPY_2SAMETYPE_HETEROGENEOUS(double_complex, double)
+ COPY_2SAMETYPE_HETEROGENEOUS_INTERNAL(long_double_complex, long double, 1)
+ 
+ #if defined(HAVE__FLOAT128) && defined(HAVE__FLOAT128__COMPLEX)
+-COPY_2SAMETYPE_HETEROGENEOUS_INTERNAL(float128_complex, _Float128, 1)
++COPY_2SAMETYPE_HETEROGENEOUS(float128_complex, _Float128)
+ #elif defined(HAVE___FLOAT128) && defined(HAVE___FLOAT128__COMPLEX)
+-COPY_2SAMETYPE_HETEROGENEOUS_INTERNAL(float128_complex, __float128, 1)
++COPY_2SAMETYPE_HETEROGENEOUS(float128_complex, __float128)
+ #else
+ /* #error No _Float128 _Complex support available */
+ #    define copy_float128_complex_heterogeneous NULL
diff --git a/pkgs/by-name/op/openmpi/fortran-cross-probes.patch b/pkgs/by-name/op/openmpi/fortran-cross-probes.patch
new file mode 100644
index 000000000000..cb9d0a4b5ec0
--- /dev/null
+++ b/pkgs/by-name/op/openmpi/fortran-cross-probes.patch
@@ -0,0 +1,145 @@
+From ab4c20bf5d7480f969c7b96debc6f31b9b325440 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:28:46 -0700
+Subject: [PATCH] Allow a runner for Fortran ABI configure probes
+
+Use OMPI_FORTRAN_RUNNER only for the Fortran ABI probes that must execute
+HOST binaries. Keep configure in cross-compiling mode for every other
+probe. With no runner, preserve the original cross-compilation rejection;
+with an empty native runner, execute each probe directly as before.
+
+Upstream-Status: Pending (cross execution integration)
+---
+ config/ompi_fortran_check_real16_c_equiv.m4 |  4 ++--
+ config/ompi_fortran_get_alignment.m4        | 12 ++++++------
+ config/ompi_fortran_get_kind_value.m4       | 10 ++++++----
+ config/ompi_fortran_get_sizeof.m4           |  4 ++--
+ config/ompi_fortran_get_value_true.m4       |  4 ++--
+ 5 files changed, 18 insertions(+), 16 deletions(-)
+
+diff --git a/config/ompi_fortran_check_real16_c_equiv.m4 b/config/ompi_fortran_check_real16_c_equiv.m4
+index 129b30f..1b1c725 100644
+--- a/config/ompi_fortran_check_real16_c_equiv.m4
++++ b/config/ompi_fortran_check_real16_c_equiv.m4
+@@ -157,10 +157,10 @@ EOF
+     AS_IF([test "$fortran_real16_happy" = "no"],
+         [AC_MSG_RESULT([Could not determine if REAL*16 bit-matches C type])],
+         # If it worked so far, try running to see what we get
+-        [AS_IF([test "$fortran_real16_happy" = "yes" && test "$cross_compiling" = "yes"],
++        [AS_IF([test "$fortran_real16_happy" = "yes" && test "$cross_compiling" = "yes" && test -z "$OMPI_FORTRAN_RUNNER"],
+              [AC_MSG_RESULT([Error!])
+               AC_MSG_ERROR([Can not determine if REAL*16 bit-matches C if cross compiling])],
+-             [OPAL_LOG_COMMAND([./conftest],
++             [OPAL_LOG_COMMAND([$OMPI_FORTRAN_RUNNER ./conftest],
+                  [fortran_real16_happy=`cat conftestval | xargs`],
+                  [AC_MSG_RESULT([Error!])
+                   AC_MSG_ERROR([Could not determine if REAL*16 bit-matches C type])
+diff --git a/config/ompi_fortran_get_alignment.m4 b/config/ompi_fortran_get_alignment.m4
+index fef5058..45dfe5e 100644
+--- a/config/ompi_fortran_get_alignment.m4
++++ b/config/ompi_fortran_get_alignment.m4
+@@ -122,10 +122,10 @@ EOF
+             AC_MSG_ERROR([Could not determine alignment of $1])
+         fi
+ 
+-        AS_IF([test "$cross_compiling" = "yes"],
++        AS_IF([test "$cross_compiling" = "yes" && test -z "$OMPI_FORTRAN_RUNNER"],
+             [AC_MSG_RESULT([Error!])
+              AC_MSG_ERROR([Can not determine alignment of $1 when cross-compiling])],
+-            [OPAL_LOG_COMMAND([./conftest],
++            [OPAL_LOG_COMMAND([$OMPI_FORTRAN_RUNNER ./conftest],
+                 [AS_VAR_SET(type_var, [`cat conftestval`])],
+                 [AC_MSG_RESULT([Error!])
+                  AC_MSG_ERROR([Could not determine alignment of $1])])])
+@@ -165,9 +165,9 @@ program falignment
+    CLOSE(10)
+ 
+ end program]])],
+-                          [AS_IF([test "$cross_compiling" = "yes"],
++                          [AS_IF([test "$cross_compiling" = "yes" && test -z "$OMPI_FORTRAN_RUNNER"],
+                                  [AC_MSG_ERROR([Can not determine alignment of $1 when cross-compiling])],
+-                                 [OPAL_LOG_COMMAND([./conftest],
++                                 [OPAL_LOG_COMMAND([$OMPI_FORTRAN_RUNNER ./conftest],
+                                                    [AS_VAR_SET(type_var, [`cat conftestval`])],
+                                                    [AC_MSG_ERROR([Could not determine alignment of $1])])])],
+ 
+@@ -200,9 +200,9 @@ AC_DEFUN([OMPI_FORTRAN_GET_COMMON_ALIGNMENT],[
+    CLOSE(10)
+ 
+ end program]])],
+-                          [AS_IF([test "$cross_compiling" = "yes"],
++                          [AS_IF([test "$cross_compiling" = "yes" && test -z "$OMPI_FORTRAN_RUNNER"],
+                                  [AC_MSG_ERROR([Can not determine common alignment when cross-compiling])],
+-                                 [OPAL_LOG_COMMAND([./conftest],
++                                 [OPAL_LOG_COMMAND([$OMPI_FORTRAN_RUNNER ./conftest],
+                                                    [AS_VAR_SET(ompi_cv_fortran_common_alignment, [`cat conftestval | xargs`])],
+                                                    [AC_MSG_ERROR([Could not determine common alignment])])])],
+ 
+diff --git a/config/ompi_fortran_get_kind_value.m4 b/config/ompi_fortran_get_kind_value.m4
+index ef25d7e..ed55a98 100644
+--- a/config/ompi_fortran_get_kind_value.m4
++++ b/config/ompi_fortran_get_kind_value.m4
+@@ -37,13 +37,14 @@ AC_DEFUN([OMPI_FORTRAN_GET_KIND_VALUE],[
+          else
+              AC_LANG_PUSH([Fortran])
+              value=
+-             AC_RUN_IFELSE(AC_LANG_PROGRAM(, [[
++             AC_LINK_IFELSE(AC_LANG_PROGRAM(, [[
+         use, intrinsic :: ISO_C_BINDING
+         implicit none
+         open(unit = 7, file = "conftest.out")
+         write(7, *) $1
+         close(7)
+-]]), [value=`cat conftest.out | awk '{print [$]1}'`], [value=no], [value=cross])
++]]), [OPAL_LOG_COMMAND([$OMPI_FORTRAN_RUNNER ./conftest$ac_exeext],
++                       [value=`cat conftest.out | awk '{print [$]1}'`], [value=no])], [value=no])
+              rm -f conftest.out
+          fi
+ 
+@@ -82,11 +83,12 @@ AC_DEFUN([_OMPI_FORTRAN_SELECTED_INT_KIND],[
+                 test $ompi_fortran_happy -eq 1],
+                [rm -f conftest.out
+                 AC_LANG_PUSH([Fortran])
+-                AC_RUN_IFELSE(AC_LANG_PROGRAM(, [[
++                AC_LINK_IFELSE(AC_LANG_PROGRAM(, [[
+         open(8, file="conftest.out")
+         write(8, fmt="(I5)") selected_int_kind($1)
+         close(8)
+-]]), [outval=`cat conftest.out | awk '{print [$]1}'`], [outval=no], [outval=cross])
++]]), [OPAL_LOG_COMMAND([$OMPI_FORTRAN_RUNNER ./conftest$ac_exeext],
++                       [outval=`cat conftest.out | awk '{print [$]1}'`], [outval=no])], [outval=no])
+                 rm -f conftest.out
+                 AC_LANG_POP([Fortran])
+                ])
+diff --git a/config/ompi_fortran_get_sizeof.m4 b/config/ompi_fortran_get_sizeof.m4
+index da597c9..82dd2a2 100644
+--- a/config/ompi_fortran_get_sizeof.m4
++++ b/config/ompi_fortran_get_sizeof.m4
+@@ -76,9 +76,9 @@ EOF
+              AC_MSG_ERROR([Cannot continue])
+          fi
+ 
+-         AS_IF([test "$cross_compiling" = "yes"],
++         AS_IF([test "$cross_compiling" = "yes" && test -z "$OMPI_FORTRAN_RUNNER"],
+              [AC_MSG_ERROR([Can not determine size of $2 when cross-compiling])],
+-             [OPAL_LOG_COMMAND([./conftest],
++             [OPAL_LOG_COMMAND([$OMPI_FORTRAN_RUNNER ./conftest],
+                  [AS_VAR_SET(type_var, [`cat conftestval | xargs`])],
+                  [AC_MSG_ERROR([Could not determine size of $2])])])
+ 
+diff --git a/config/ompi_fortran_get_value_true.m4 b/config/ompi_fortran_get_value_true.m4
+index 8e68a86..5042332 100644
+--- a/config/ompi_fortran_get_value_true.m4
++++ b/config/ompi_fortran_get_value_true.m4
+@@ -111,9 +111,9 @@ EOF
+                           [AC_MSG_ERROR([Could not compile Fortran .TRUE. test.  Aborting.])
+                           ])
+ 
+-             AS_IF([test "$cross_compiling" = "yes"],
++             AS_IF([test "$cross_compiling" = "yes" && test -z "$OMPI_FORTRAN_RUNNER"],
+                  [AC_MSG_ERROR([Can not determine value of .TRUE. when cross-compiling])],
+-                 [OPAL_LOG_COMMAND([./conftest],
++                 [OPAL_LOG_COMMAND([$OMPI_FORTRAN_RUNNER ./conftest],
+                      [value=`sed 's/  *//' conftestval`],
+                      [AC_MSG_ERROR([Could not determine value of Fotran .TRUE..  Aborting.])])])
+          fi
diff --git a/pkgs/by-name/op/openmpi/oshmem-language-metadata.patch b/pkgs/by-name/op/openmpi/oshmem-language-metadata.patch
new file mode 100644
index 000000000000..6b843805b1a6
--- /dev/null
+++ b/pkgs/by-name/op/openmpi/oshmem-language-metadata.patch
@@ -0,0 +1,116 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Wed, 7 Oct 2026 17:27:50 -0700
+Subject: [PATCH] wrappers: match language metadata to enabled bindings
+
+Use OpenSHMEM dependencies for its C++ pkg-config module and keep Fortran include flags separate from C flags. Select OpenSHMEM Fortran bindings from the interpreted project decision, which includes the Linux default.
+
+Publish MPI and OpenSHMEM Fortran modules only when their bindings are built. Preserve installed wrappers and use the existing OpenSHMEM unsupported-language diagnostic for disabled bindings.
+
+Assisted-by: Codex (gpt-6-astra)
+---
+ config/opal_setup_wrappers.m4                       | 12 +++++-------
+ configure.ac                                        |  2 +-
+ ompi/tools/wrappers/Makefile.am                     |  4 +++-
+ oshmem/tools/wrappers/Makefile.am                   |  5 ++++-
+ oshmem/tools/wrappers/oshmem-cxx.pc.in              | 10 +++++-----
+ oshmem/tools/wrappers/shmemfort-wrapper-data.txt.in |  2 +-
+ 6 files changed, 19 insertions(+), 16 deletions(-)
+
+diff --git a/config/opal_setup_wrappers.m4 b/config/opal_setup_wrappers.m4
+index 697f465..08f8f39 100644
+--- a/config/opal_setup_wrappers.m4
++++ b/config/opal_setup_wrappers.m4
+@@ -891,9 +891,7 @@ AC_DEFUN([OPAL_SETUP_WRAPPER_FINAL],[
+        AC_SUBST([OSHMEM_WRAPPER_CXX_REQUIRED_FILE])
+ 
+-       if test "$OMPI_TRY_FORTRAN_BINDINGS" -gt "$OMPI_FORTRAN_NO_BINDINGS" ; then
+-          OSHMEM_WRAPPER_FORTRAN_REQUIRED_FILE=""
+-       else
+-          OSHMEM_WRAPPER_FORTRAN_REQUIRED_FILE="not supported"
+-       fi
++       AM_COND_IF([OSHMEM_BUILD_FORTRAN_BINDINGS],
++                  [OSHMEM_WRAPPER_FORTRAN_REQUIRED_FILE=""],
++                  [OSHMEM_WRAPPER_FORTRAN_REQUIRED_FILE="not supported"])
+        AC_SUBST([OSHMEM_WRAPPER_FORTRAN_REQUIRED_FILE])
+ 
+@@ -936,6 +934,6 @@ AC_DEFUN([OPAL_SETUP_WRAPPER_FINAL],[
+ 
+        AC_MSG_CHECKING([for OSHMEM pkg-config Fortran Cflags])
+-       OSHMEM_PC_CFLAGS="${OSHMEM_WRAPPER_FCFLAGS} ${OSHMEM_WRAPPER_FCFLAGS_PREFIX}"
+-       OSHMEM_PC_CFLAGS=`echo ${OSHMEM_PC_CFLAGS} | sed -e 's/@{/\${/g'`
++       OSHMEM_PC_FC_CFLAGS="${OSHMEM_WRAPPER_FCFLAGS} ${OSHMEM_WRAPPER_FCFLAGS_PREFIX}"
++       OSHMEM_PC_FC_CFLAGS=`echo ${OSHMEM_PC_FC_CFLAGS} | sed -e 's/@{/\${/g'`
+        AC_SUBST([OSHMEM_PC_FC_CFLAGS])
+        AC_MSG_RESULT([${OSHMEM_PC_FC_CFLAGS}])
+diff --git a/configure.ac b/configure.ac
+index a96ba48..89a4864 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -673,5 +673,5 @@ AM_CONDITIONAL(MAN_PAGE_BUILD_USEMPIF08_BINDINGS,
+ 
+ AM_CONDITIONAL(OSHMEM_BUILD_FORTRAN_BINDINGS,
+-    [test "$enable_oshmem" = "yes" && \
++    [test "$project_oshmem_amc" = "true" && \
+      test "$ompi_fortran_happy" = "1" && \
+      test "$OMPI_TRY_FORTRAN_BINDINGS" -gt "$OMPI_FORTRAN_NO_BINDINGS" && \
+diff --git a/ompi/tools/wrappers/Makefile.am b/ompi/tools/wrappers/Makefile.am
+index 1d5b24a..7f44abc 100644
+--- a/ompi/tools/wrappers/Makefile.am
++++ b/ompi/tools/wrappers/Makefile.am
+@@ -31,5 +31,5 @@ pkgconfig_DATA += ompi-cxx.pc
+ endif
+ 
+-if OMPI_HAVE_FORTRAN_COMPILER
++if OMPI_BUILD_ANY_FORTRAN_BINDINGS
+ pkgconfig_DATA += ompi-fort.pc
+ endif
+@@ -124,4 +124,6 @@ if OMPI_HAVE_FORTRAN_COMPILER
+ 	(cd $(DESTDIR)$(pkgdatadir); rm -f mpif77-wrapper-data.txt; $(LN_S) mpifort-wrapper-data.txt mpif77-wrapper-data.txt)
+ 	(cd $(DESTDIR)$(pkgdatadir); rm -f mpif90-wrapper-data.txt; $(LN_S) mpifort-wrapper-data.txt mpif90-wrapper-data.txt)
++endif
++if OMPI_BUILD_ANY_FORTRAN_BINDINGS
+ 	(cd $(DESTDIR)$(pkgconfigdir); rm -f ompi-f77.pc; $(LN_S) ompi-fort.pc ompi-f77.pc)
+ 	(cd $(DESTDIR)$(pkgconfigdir); rm -f ompi-f90.pc; $(LN_S) ompi-fort.pc ompi-f90.pc)
+diff --git a/oshmem/tools/wrappers/Makefile.am b/oshmem/tools/wrappers/Makefile.am
+index f026266..8f1755b 100644
+--- a/oshmem/tools/wrappers/Makefile.am
++++ b/oshmem/tools/wrappers/Makefile.am
+@@ -16,5 +16,8 @@ if PROJECT_OSHMEM
+ 
+ pkgconfigdir = $(libdir)/pkgconfig
+-pkgconfig_DATA = oshmem.pc oshmem-c.pc oshmem-cxx.pc oshmem-fort.pc
++pkgconfig_DATA = oshmem.pc oshmem-c.pc oshmem-cxx.pc
++if OSHMEM_BUILD_FORTRAN_BINDINGS
++pkgconfig_DATA += oshmem-fort.pc
++endif
+ 
+ nodist_oshmemdata_DATA =  \
+diff --git a/oshmem/tools/wrappers/oshmem-cxx.pc.in b/oshmem/tools/wrappers/oshmem-cxx.pc.in
+index 8c2ff28..a600e3f 100644
+--- a/oshmem/tools/wrappers/oshmem-cxx.pc.in
++++ b/oshmem/tools/wrappers/oshmem-cxx.pc.in
+@@ -15,7 +15,7 @@ libdir=@libdir@
+ pkgincludedir=@opalincludedir@
+ 
+-Libs: @OMPI_PC_LIBS@
+-Libs.private: @OMPI_PC_LIBS_PRIVATE@
+-Cflags: @OMPI_PC_CFLAGS@
+-Requires: @OMPI_PC_MODULES@
+-Requires.private: @OMPI_PC_MODULES_PRIVATE@
++Libs: @OSHMEM_PC_LIBS@
++Libs.private: @OSHMEM_PC_LIBS_PRIVATE@
++Cflags: @OSHMEM_PC_CFLAGS@
++Requires: @OSHMEM_PC_MODULES@
++Requires.private: @OSHMEM_PC_MODULES_PRIVATE@
+diff --git a/oshmem/tools/wrappers/shmemfort-wrapper-data.txt.in b/oshmem/tools/wrappers/shmemfort-wrapper-data.txt.in
+index 009cce3..8247ab4 100644
+--- a/oshmem/tools/wrappers/shmemfort-wrapper-data.txt.in
++++ b/oshmem/tools/wrappers/shmemfort-wrapper-data.txt.in
+@@ -32,5 +32,5 @@ libs_static=@OSHMEM_WRAPPER_LIBS_STATIC@
+ dyn_lib_file=liboshmem.@OPAL_DYN_LIB_SUFFIX@
+ static_lib_file=liboshmem.a
+-required_file=@OMPI_WRAPPER_FORTRAN_REQUIRED_FILE@
++required_file=@OSHMEM_WRAPPER_FORTRAN_REQUIRED_FILE@
+ includedir=${includedir}
+ libdir=${libdir}
diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
index b99dd9da3008..230ea12f91a3 100644
--- a/pkgs/by-name/op/openmpi/package.nix
+++ b/pkgs/by-name/op/openmpi/package.nix
@@ -1,6 +1,10 @@
 {
   lib,
   stdenv,
+  buildPackages,
+  callPackage,
+  autoreconfHook,
+  fetchpatch,
   fetchurl,
   removeReferencesTo,
   gfortran,
@@ -11,7 +15,7 @@
   numactl,
   libevent,
   hwloc,
-  targetPackages,
+  pkgsHostHost,
   libpsm2,
   libfabric,
   pmix,
@@ -20,6 +24,7 @@
   prrte,
   makeWrapper,
   python3,
+  pkg-config,
   config,
   # Enable CUDA support
   cudaSupport ? config.cudaSupport,
@@ -43,6 +48,21 @@
 
 assert cudaSupport -> !rocmSupport;
 
+let
+  crossFortranSupported = stdenv.hostPlatform.emulatorAvailable buildPackages;
+  crossFortran =
+    fortranSupport
+    && !(lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform)
+    && crossFortranSupported;
+
+  # Installed MPI wrappers compile and link against HOST's MPI libraries.
+  runtimeCC =
+    if lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform then
+      stdenv.cc
+    else
+      pkgsHostHost.targetPackages.stdenv.cc;
+  runtimeFC = gfortran.__spliced.hostHost or gfortran;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "openmpi";
   version = "5.0.11";
@@ -52,29 +72,93 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-5mijxKzVDEHcIEyKbdmKYR4PJq+Jz2d1d/qb6KJpgAM=";
   };
 
+  patches = [
+    # OpenMPI 5.0.11 already includes the REAL16 datatype fixes from PR 13714.
+    # PR 14478 supplies the remaining _Quad guard, COMPLEX*32 kind, and quad-complex
+    # reductions. Only stable-branch and external32 repairs remain local.
+    (fetchpatch {
+      url = "https://github.com/open-mpi/ompi/commit/33a56031b0ea8e04c159bd2cb740e34373811efe.patch";
+      hash = "sha256-DkEGm2jyfsw7xXbAwD0v6i2/NN27iR+4MMScfv/wUdc=";
+    })
+    (fetchpatch {
+      url = "https://github.com/open-mpi/ompi/commit/a6df34efc3f9fcb623aa8972c155fe081e97854a.patch";
+      hash = "sha256-owwNqhJTuFRFiFd30ZZaLpzV/QXnTqse9KdWD1FLVFY=";
+    })
+    (fetchpatch {
+      url = "https://github.com/open-mpi/ompi/commit/9817e9d3195451544caa1f6c8f9564e61fd0e39b.patch";
+      hash = "sha256-7p+17Ua1J38CRs2hwfgvDBuzgiFEFJfCvsesn9GjBCw=";
+      # The same commit adds independent AVX/SVE complex-sum optimizations
+      # for upstream main; backport only the missing base quad operations.
+      excludes = [
+        "ompi/mca/op/aarch64/op_aarch64_functions.c"
+        "ompi/mca/op/avx/op_avx_functions.c"
+      ];
+    })
+    ./float128-complex-and-external32.patch
+    ./cuda-diagnostic-formats.patch
+    ./ucx-fence-completion.patch
+    ./oshmem-language-metadata.patch
+  ]
+  ++ lib.optionals crossFortran [ ./fortran-cross-probes.patch ];
+
   postPatch = ''
     patchShebangs ./
+  '';
 
-    # This is dynamically detected. Configure does not provide fine grained options
-    # We just disable the check in the configure script for now
-    ${lib.pipe (finalAttrs.passthru.defaultAvxOptions // avxOptions) [
-      (lib.mapAttrsToList (
-        option: val: ''
-          substituteInPlace configure \
-            --replace-fail \
-              ompi_cv_op_avx_check_${option}=yes \
-              ompi_cv_op_avx_check_${option}=${lib.boolToYesNo val}
-        ''
-      ))
-      (lib.concatStringsSep "\n")
-    ]}
+  # Retain the bundled dependency configure scripts and generated component
+  # lists while regenerating the top-level datatype checks and headers.
+  autoreconfFlags = [
+    "--install"
+    "--force"
+    "--verbose"
+    "--no-recursive"
+    "-I"
+    "config"
+    "-I"
+    "config/oac"
+  ];
+  preAutoreconf = ''
+    autom4te --language=m4sh -I config config/opal_get_version.m4sh > config/opal_get_version.sh
+    chmod +x config/opal_get_version.sh
+    patchShebangs config/opal_get_version.sh
   '';
 
+  postAutoreconf =
+    lib.optionalString
+      (!stdenv.buildPlatform.canExecute stdenv.hostPlatform && stdenv.hostPlatform.isLinux)
+      ''
+        # The libnl ABI-conflict check needs transitive ELF dependencies. ldd would
+        # execute HOST's loader; lddtree reads the same dependency graph on BUILD.
+        substituteInPlace configure \
+          --replace-fail 'ldd conftest' '${lib.getExe' buildPackages.pax-utils "lddtree"} conftest'
+      ''
+    + ''
+
+      # This is dynamically detected. Configure does not provide fine grained options
+      # We just disable the check in the configure script for now
+      ${lib.pipe (finalAttrs.passthru.defaultAvxOptions // avxOptions) [
+        (lib.mapAttrsToList (
+          option: val: ''
+            substituteInPlace configure \
+              --replace-fail \
+                ompi_cv_op_avx_check_${option}=yes \
+                ompi_cv_op_avx_check_${option}=${lib.boolToYesNo val}
+          ''
+        ))
+        (lib.concatStringsSep "\n")
+      ]}
+    '';
+
   # Ensure build is reproducible according to manual
   # https://docs.open-mpi.org/en/v5.0.x/release-notes/general.html#general-notes
   env = {
     USER = "nixbld";
     HOSTNAME = "localhost";
+  }
+  // lib.optionalAttrs crossFortran {
+    # Execute only the original Fortran ABI probes, keeping all other
+    # configure logic in cross-compilation mode.
+    OMPI_FORTRAN_RUNNER = stdenv.hostPlatform.emulator buildPackages;
   };
 
   outputs = [
@@ -120,6 +204,8 @@ stdenv.mkDerivation (finalAttrs: {
     perl
     removeReferencesTo
     makeWrapper
+    pkg-config
+    autoreconfHook
   ]
   ++ lib.optionals cudaSupport [ cudaPackages.cuda_nvcc ]
   ++ lib.optionals fortranSupport [ gfortran ];
@@ -131,17 +217,18 @@ stdenv.mkDerivation (finalAttrs: {
     # From some reason, without this the darwin build fails with cyclic
     # references between $dev and $out
     "--with-pmix=${lib.getDev pmix}"
-    "--with-pmix-libdir=${lib.getLib pmix}/lib"
     # Puts a "default OMPI_PRTERUN" value to mpirun / mpiexec executables
     (lib.withFeatureAs true "prrte" (lib.getBin prrte))
     (lib.withFeature enableSGE "sge")
     (lib.enableFeature enablePrefix "mpirun-prefix-by-default")
-    # TODO: add UCX support, which is recommended to use with cuda for the most robust OpenMPI build
-    # https://github.com/openucx/ucx
-    # https://www.open-mpi.org/faq/?category=buildcuda
-    # NOTE: Open MPI requires the header files specifically, which are in the `include` output.
-    (lib.withFeatureAs cudaSupport "cuda" (lib.getOutput "include" cudaPackages.cuda_cudart))
-    (lib.withFeatureAs cudaSupport "cuda-libdir" "${lib.getLib cudaPackages.cuda_cudart}/lib")
+    # Open MPI probes the CUDA driver API, whose link-time stub is separate
+    # from libcudart. The existing CUDA hook removes stub runtime search paths.
+    (lib.withFeatureAs cudaSupport "cuda" (
+      lib.getOutput cudaPackages.cuda_cudart.outputInclude cudaPackages.cuda_cudart
+    ))
+    (lib.withFeatureAs cudaSupport "cuda-libdir"
+      "${lib.getOutput cudaPackages.cuda_cudart.outputStubs cudaPackages.cuda_cudart}/lib/stubs"
+    )
     (lib.enableFeature cudaSupport "dlopen")
     (lib.withFeatureAs rocmSupport "rocm" rocmPackages.clr)
     (lib.withFeatureAs fabricSupport "psm2" (lib.getDev libpsm2))
@@ -152,6 +239,14 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals rocmSupport [ "--with-rocm-libdir=${lib.getLib rocmPackages.clr}/lib" ]
   ++ lib.optionals fabricSupport [ "--with-ofi-libdir=${lib.getLib libfabric}/lib" ];
 
+  postConfigure = lib.optionalString cudaSupport ''
+    # Upstream can silently disable CUDA even with --with-cuda requested.
+    grep -q '^#define OPAL_CUDA_SUPPORT 1$' opal/include/opal_config.h || {
+      echo "Open MPI did not enable the requested CUDA support" >&2
+      exit 1
+    }
+  '';
+
   enableParallelBuilding = true;
 
   postInstall =
@@ -170,8 +265,7 @@ stdenv.mkDerivation (finalAttrs: {
           "c++"
           "cxx"
           "cc"
-        ]
-        ++ lib.optionals fortranSupport [
+          # OpenSHMEM installs unsupported-language wrappers even without Fortran.
           "f77"
           "f90"
           "fort"
@@ -187,20 +281,18 @@ stdenv.mkDerivation (finalAttrs: {
           # commands to the name of the compiler ("clang" for Darwin and
           # "gcc" for Linux)
           "$CC"
-          "${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}$CC"
+          (lib.getExe' runtimeCC "${runtimeCC.targetPrefix}cc")
         ];
         "c++" = [
           # Same as with $CC
           "$CXX"
-          "${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}$CXX"
+          (lib.getExe' runtimeCC "${runtimeCC.targetPrefix}c++")
         ];
       }
       // lib.optionalAttrs fortranSupport {
         "fort" = [
-          "gfortran"
-          "${targetPackages.gfortran or gfortran}/bin/${
-            targetPackages.gfortran.targetPrefix or gfortran.targetPrefix
-          }gfortran"
+          "$FC"
+          (lib.getExe' runtimeFC "${runtimeFC.targetPrefix}gfortran")
         ];
       };
       # The -wrapper-data.txt files that are not symlinks, need to be iterated as
@@ -224,6 +316,7 @@ stdenv.mkDerivation (finalAttrs: {
       # The main wrapper that all the rest of the commonly used binaries are
       # symlinked to
       moveToOutput "bin/opal_wrapper" "''${!outputDev}"
+      moveToOutput "share/openmpi/help-opal-wrapper.txt" "''${!outputDev}"
       # All of the following files are symlinks to opal_wrapper
       ${lib.pipe fileNamesToIterate [
         (lib.mapCartesianProduct (
@@ -236,8 +329,7 @@ stdenv.mkDerivation (finalAttrs: {
         ))
         (lib.concatStringsSep "\n")
       ]}
-      # default compilers should be indentical to the
-      # compilers at build time
+      # These wrappers run on HOST and compile against HOST's MPI libraries.
       ${lib.pipe wrapperDataFileNames [
         (lib.mapCartesianProduct (
           { part1, part2 }:
@@ -274,6 +366,17 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
 
   passthru = {
+    tests = {
+      ucxFence = buildPackages.callPackage ./tests/ucx-fence.nix {
+        inherit (finalAttrs) src patches;
+      };
+    }
+    // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+      pkgConfig = callPackage ./tests/pkg-config.nix {
+        openmpi = finalAttrs.finalPackage;
+        inherit fortranSupport;
+      };
+    };
     defaultAvxOptions = {
       sse3 = true;
       sse41 = true;
@@ -295,7 +398,8 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
-    # checking size of Fortran CHARACTER... configure: error: Can not determine size of CHARACTER when cross-compiling
-    broken = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+    # Cross Fortran ABI probes need an emulator for the selected HOST platform.
+    broken =
+      fortranSupport && !stdenv.buildPlatform.canExecute stdenv.hostPlatform && !crossFortranSupported;
   };
 })
diff --git a/pkgs/by-name/op/openmpi/tests/README.md b/pkgs/by-name/op/openmpi/tests/README.md
new file mode 100644
index 000000000000..e5724a35e44d
--- /dev/null
+++ b/pkgs/by-name/op/openmpi/tests/README.md
@@ -0,0 +1,38 @@
+Run the floating-point regression on the installed package's HOST:
+
+```sh
+bash run-floating.sh /nix/store/...-openmpi-dev /nix/store/...-openmpi
+```
+
+Additional arguments are passed to `mpiexec`. `MPI_TEST_RANKS` defaults to two;
+one rank still checks local reductions, packing and communication with itself.
+For a cross-built package, copy its outputs and compiler closure to HOST first.
+The harness uses the installed `mpicc` and `mpifort`, so it also checks their
+runtime compiler selection. It creates and removes only its temporary binaries.
+
+The C control preserves `MPI_LONG_DOUBLE` and `MPI_C_LONG_DOUBLE_COMPLEX`.
+The Fortran test uses `mpi_f08`, `MPI_REAL16` and `MPI_COMPLEX32`, with values
+requiring more than x87's 64 significant bits. Both cover local and collective
+SUM/PROD, real MIN/MAX, send/receive, native pack/unpack and external32.
+External32 checks canonical IEEE binary128 bytes and separately unpacks those
+bytes: a broken pack/unpack pair cannot pass merely by undoing its own mistake.
+
+The Fortran test requires a compiler supporting IEEE binary128; compilation
+failure is not treated as a successful test. These programs cover local CPU
+datatypes, not CUDA buffers, RDMA, inter-node transport or mixed-version ranks.
+
+`bash quad-configure.sh APPLIED_SOURCE/config/ompi_fortran_check_real16_c_equiv.m4`
+checks the actual Autoconf macro's `_Quad` fallback using controlled availability
+and representation answers. It needs Autoconf and a working C compiler. The
+upstream inverted availability guard fails this test; the corrected guard enters
+the probe and preserves both its matching and nonmatching outcomes; unavailable
+types never reach that probe. This is a
+configure branch control, not a build or ABI validation with an Intel compiler.
+
+`python3 cuda-diagnostic-formats.py APPLIED_SOURCE` compiles the CUDA help
+messages with the argument types used by their callers, strict printf-format
+checking and AddressSanitizer/UndefinedBehaviorSanitizer. It checks a byte count
+larger than 32 bits and the registration-cache field supplied only during init.
+Use `--expect-invalid` against the unpatched source for the negative control;
+use `--cc` to select a compiler supporting those sanitizers. This tests diagnostic
+formatting, not CUDA transfers or the reason a driver registration failed.
diff --git a/pkgs/by-name/op/openmpi/tests/cuda-diagnostic-formats.py b/pkgs/by-name/op/openmpi/tests/cuda-diagnostic-formats.py
new file mode 100644
index 000000000000..e4c6a30113ef
--- /dev/null
+++ b/pkgs/by-name/op/openmpi/tests/cuda-diagnostic-formats.py
@@ -0,0 +1,57 @@
+#!/usr/bin/env python3
+"""Compile and execute exact CUDA help formats with their callers' argument types."""
+import argparse
+import json
+from pathlib import Path
+import re
+import shlex
+import subprocess
+import tempfile
+
+parser = argparse.ArgumentParser(description=__doc__)
+parser.add_argument("source", type=Path, help="Open MPI source after applying patches")
+parser.add_argument("--cc", default="cc")
+parser.add_argument("--expect-invalid", action="store_true")
+args = parser.parse_args()
+help_file = args.source / "opal/mca/accelerator/cuda/help-accelerator-cuda.txt"
+sections = dict(re.findall(r"^\[([^\]]+)\]\n(.*?)(?=^\[|\Z)", help_file.read_text(), re.M | re.S))
+# Mirror the actual call-site types, including a count exceeding 32 bits.
+cases = {
+    "cuMemHostRegister failed": "pointer, count, host, status",
+    "cuMemHostRegister during init failed": 'pointer, count, host, status, "checkmem"',
+    "cuMemHostUnregister failed": "pointer, host, status",
+    "cuMemcpyAsync failed": "pointer, pointer, count, status",
+}
+formats = {name: "\n".join(line for line in sections[name].splitlines() if not line.startswith("#")) + "\n" for name in cases}
+body = "\n".join(f"  printf({json.dumps(formats[name])}, {arguments});" for name, arguments in cases.items())
+program = """#include <stdio.h>
+#include <stdint.h>
+int main(void) {
+  int object;
+  void *pointer = &object;
+  size_t count = ((size_t) 1 << 33) + 17;
+  const char *host = "format-control-host";
+  int status = 1;
+""" + body + "\n  return 0;\n}\n"
+with tempfile.TemporaryDirectory(prefix="mpi-cuda-formats-") as work:
+    source = Path(work) / "formats.c"
+    binary = Path(work) / "formats"
+    source.write_text(program)
+    command = shlex.split(args.cc) + ["-Wall", "-Wextra", "-Wformat=2", "-Werror=format", "-fsanitize=address,undefined", "-g", str(source), "-o", str(binary)]
+    compiled = subprocess.run(command, text=True, capture_output=True)
+    print(compiled.stderr, end="")
+    if args.expect_invalid:
+        assert compiled.returncode != 0, "Original malformed formats unexpectedly compiled"
+        assert "format" in compiled.stderr, "Compilation did not fail with a format diagnostic"
+        print("PASS: original help formats rejected by compiler")
+    else:
+        compiled.check_returncode()
+        executed = subprocess.run([str(binary)], text=True, capture_output=True)
+        print(executed.stdout, end="")
+        print(executed.stderr, end="")
+        executed.check_returncode()
+        assert executed.stdout.count("8589934609") == 3, "Byte count was truncated"
+        assert executed.stdout.count("Registration cache:") == 1, "Unexpected registration-cache field"
+        assert "Registration cache:  checkmem" in executed.stdout
+        assert not executed.stderr, "Sanitizer emitted diagnostics"
+        print("PASS: corrected help formats preserve size_t and caller arguments under ASan/UBSan")
diff --git a/pkgs/by-name/op/openmpi/tests/floating-c.c b/pkgs/by-name/op/openmpi/tests/floating-c.c
new file mode 100644
index 000000000000..3f7f43f4be97
--- /dev/null
+++ b/pkgs/by-name/op/openmpi/tests/floating-c.c
@@ -0,0 +1,118 @@
+#include <complex.h>
+#include <float.h>
+#include <mpi.h>
+#include <stdio.h>
+#include <string.h>
+
+static int failures, rank, ranks;
+
+static void check(int condition, const char *name)
+{
+    if (!condition) {
+        fprintf(stderr, "rank %d: FAIL %s\n", rank, name);
+        ++failures;
+    }
+}
+
+static void external(const void *input, void *output, MPI_Datatype type, int complex_value)
+{
+    /* external32 is IEEE binary128, including when local long double is x87. */
+    unsigned char expected[32] = {0x3f, 0xff, 0x80}; /* 1.5 */
+    unsigned char bytes[128] = {0};
+    MPI_Aint position = 0, size = 0;
+    if (complex_value) { /* imaginary part -2.25 */
+        expected[16] = 0xc0;
+        expected[17] = 0x00;
+        expected[18] = 0x20;
+    }
+    check(MPI_Pack_external_size("external32", 1, type, &size) == MPI_SUCCESS,
+          "C external32 size call");
+    check(size == (complex_value ? 32 : 16), "C external32 size");
+    if (size != (complex_value ? 32 : 16)) return;
+    check(MPI_Pack_external("external32", input, 1, type, bytes, sizeof bytes,
+                            &position) == MPI_SUCCESS, "C external32 pack");
+    check(position == size, "C external32 packed position");
+    check(memcmp(bytes, expected, (size_t)size) == 0, "C external32 canonical bytes");
+    /* Unpack canonical bytes independently; a broken round trip can cancel. */
+    position = 0;
+    check(MPI_Unpack_external("external32", expected, size, &position, output, 1,
+                              type) == MPI_SUCCESS, "C external32 unpack canonical bytes");
+    check(position == size, "C external32 unpacked position");
+}
+
+#define TRANSPORT(TYPE, MPI_TYPE, VALUES, LABEL) do { \
+    const TYPE *input = VALUES; TYPE output[3] = {0}; \
+    unsigned char packed[256] = {0}; \
+    int position = 0, packed_size; \
+    check(MPI_Sendrecv(input, 3, MPI_TYPE, (rank + 1) % ranks, 7, output, 3, MPI_TYPE, \
+                      (rank + ranks - 1) % ranks, 7, MPI_COMM_WORLD, MPI_STATUS_IGNORE) \
+          == MPI_SUCCESS, LABEL " sendrecv"); \
+    for (int i = 0; i < 3; ++i) check(output[i] == input[i], LABEL " sendrecv values"); \
+    check(MPI_Pack(input, 3, MPI_TYPE, packed, sizeof packed, &position, MPI_COMM_WORLD) \
+          == MPI_SUCCESS, LABEL " pack"); \
+    packed_size = position; position = 0; memset(output, 0, sizeof output); \
+    check(MPI_Unpack(packed, packed_size, &position, output, 3, MPI_TYPE, MPI_COMM_WORLD) \
+          == MPI_SUCCESS, LABEL " unpack"); \
+    for (int i = 0; i < 3; ++i) check(output[i] == input[i], LABEL " unpack values"); \
+} while (0)
+
+int main(int argc, char **argv)
+{
+    MPI_Init(&argc, &argv);
+    MPI_Comm_rank(MPI_COMM_WORLD, &rank);
+    MPI_Comm_size(MPI_COMM_WORLD, &ranks);
+    MPI_Comm_set_errhandler(MPI_COMM_WORLD, MPI_ERRORS_RETURN);
+    MPI_Comm_set_errhandler(MPI_COMM_SELF, MPI_ERRORS_RETURN);
+
+    MPI_Op operations[] = {MPI_SUM, MPI_PROD, MPI_MIN, MPI_MAX};
+    const long double local_expected[] = {3.75L, 3.375L, 1.5L, 2.25L};
+    for (int op = 0; op < 4; ++op) {
+        long double input = 1.5L, output = 2.25L, expected = op == 1 ? 1 : 0;
+        check(MPI_Reduce_local(&input, &output, 1, MPI_LONG_DOUBLE, operations[op])
+              == MPI_SUCCESS, "C long double reduce_local");
+        check(output == local_expected[op], "C long double reduce_local value");
+        input += rank;
+        for (int r = 0; r < ranks; ++r) {
+            if (op == 0) expected += 1.5L + r;
+            if (op == 1) expected *= 1.5L + r;
+        }
+        if (op == 2) expected = 1.5L;
+        if (op == 3) expected = 0.5L + ranks;
+        check(MPI_Allreduce(&input, &output, 1, MPI_LONG_DOUBLE, operations[op],
+                             MPI_COMM_WORLD) == MPI_SUCCESS, "C long double allreduce");
+        check(output == expected, "C long double allreduce value");
+    }
+    for (int op = 0; op < 2; ++op) {
+        long double complex input = 1.5L + 2.0Li, output = 2.25L - 0.5Li;
+        long double complex expected = op ? input * output : input + output;
+        check(MPI_Reduce_local(&input, &output, 1, MPI_C_LONG_DOUBLE_COMPLEX,
+                               operations[op]) == MPI_SUCCESS, "C complex reduce_local");
+        check(output == expected, "C complex reduce_local value");
+        input += rank;
+        expected = op ? 1 : 0;
+        for (int r = 0; r < ranks; ++r) {
+            if (op) expected *= 1.5L + r + 2.0Li;
+            else expected += 1.5L + r + 2.0Li;
+        }
+        check(MPI_Allreduce(&input, &output, 1, MPI_C_LONG_DOUBLE_COMPLEX,
+                             operations[op], MPI_COMM_WORLD) == MPI_SUCCESS,
+              "C complex allreduce");
+        check(output == expected, "C complex allreduce value");
+    }
+    /* Parenthesized compound literals keep the array commas inside macro args. */
+    TRANSPORT(long double, MPI_LONG_DOUBLE, ((long double[3]){1.5L, -2.25L, 0}), "C real");
+    TRANSPORT(long double complex, MPI_C_LONG_DOUBLE_COMPLEX,
+              ((long double complex[3]){1.5L - 2.25Li, 3.0L + 4.0Li, 0}), "C complex");
+    long double real_in = 1.5L, real_out = 0;
+    long double complex complex_in = 1.5L - 2.25Li, complex_out = 0;
+    external(&real_in, &real_out, MPI_LONG_DOUBLE, 0);
+    check(real_out == real_in, "C real external32 canonical value");
+    external(&complex_in, &complex_out, MPI_C_LONG_DOUBLE_COMPLEX, 1);
+    check(complex_out == complex_in, "C complex external32 canonical value");
+    int total = 0;
+    MPI_Allreduce(&failures, &total, 1, MPI_INT, MPI_SUM, MPI_COMM_WORLD);
+    if (rank == 0) printf("%s C floating ABI: long double storage=%zu mantissa=%d ranks=%d failures=%d\n",
+                          total ? "FAIL" : "PASS", sizeof(long double), LDBL_MANT_DIG, ranks, total);
+    MPI_Finalize();
+    return total != 0;
+}
diff --git a/pkgs/by-name/op/openmpi/tests/floating-fortran.f90 b/pkgs/by-name/op/openmpi/tests/floating-fortran.f90
new file mode 100644
index 000000000000..cac62234539c
--- /dev/null
+++ b/pkgs/by-name/op/openmpi/tests/floating-fortran.f90
@@ -0,0 +1,148 @@
+program floating_fortran
+  use mpi_f08
+  use iso_c_binding, only: c_int8_t
+  implicit none
+  integer, parameter :: q = selected_real_kind(33, 4931)
+  integer :: rank, ranks, ierr, failures = 0, total, op, r, position, packed_size
+  integer(kind=MPI_ADDRESS_KIND) :: external_size, external_position
+  type(MPI_Op) :: operations(4)
+  real(q) :: epsilon, a, b, expected, real_input(3), real_output(3)
+  complex(q) :: ca, cb, complex_expected, complex_input(3), complex_output(3)
+  integer(c_int8_t) :: packed(256), canonical(32)
+
+  call MPI_Init(ierr)
+  call MPI_Comm_rank(MPI_COMM_WORLD, rank, ierr)
+  call MPI_Comm_size(MPI_COMM_WORLD, ranks, ierr)
+  call MPI_Comm_set_errhandler(MPI_COMM_WORLD, MPI_ERRORS_RETURN, ierr)
+  call MPI_Comm_set_errhandler(MPI_COMM_SELF, MPI_ERRORS_RETURN, ierr)
+  operations = [MPI_SUM, MPI_PROD, MPI_MIN, MPI_MAX]
+  ! This term survives binary128 but not x87 long double or binary64.
+  epsilon = 2.0_q**(-100)
+  do op = 1, 4
+    a = 1.0_q + epsilon
+    b = 1.0_q + 2.0_q * epsilon
+    select case (op)
+    case (1)
+      expected = a + b
+    case (2)
+      expected = a * b
+    case (3)
+      expected = min(a, b)
+    case (4)
+      expected = max(a, b)
+    end select
+    call MPI_Reduce_local(a, b, 1, MPI_REAL16, operations(op), ierr)
+    call check(ierr == MPI_SUCCESS, 'REAL16 reduce_local')
+    call check(b == expected, 'REAL16 reduce_local value')
+    a = real(rank + 1, q) + epsilon
+    expected = 0
+    if (op == 2) expected = 1
+    do r = 0, ranks - 1
+      if (op == 1) expected = expected + real(r + 1, q) + epsilon
+      if (op == 2) expected = expected * (real(r + 1, q) + epsilon)
+    end do
+    if (op == 3) expected = 1.0_q + epsilon
+    if (op == 4) expected = real(ranks, q) + epsilon
+    call MPI_Allreduce(a, b, 1, MPI_REAL16, operations(op), MPI_COMM_WORLD, ierr)
+    call check(ierr == MPI_SUCCESS, 'REAL16 allreduce')
+    call check(b == expected, 'REAL16 allreduce value')
+  end do
+  do op = 1, 2
+    ca = cmplx(1.0_q + epsilon, 2.0_q, q)
+    cb = cmplx(3.0_q + epsilon, -4.0_q, q)
+    if (op == 1) complex_expected = ca + cb
+    if (op == 2) complex_expected = ca * cb
+    call MPI_Reduce_local(ca, cb, 1, MPI_COMPLEX32, operations(op), ierr)
+    call check(ierr == MPI_SUCCESS, 'COMPLEX32 reduce_local')
+    call check(cb == complex_expected, 'COMPLEX32 reduce_local value')
+    ca = cmplx(real(rank + 1, q) + epsilon, 2.0_q, q)
+    complex_expected = 0
+    if (op == 2) complex_expected = 1
+    do r = 0, ranks - 1
+      if (op == 1) complex_expected = complex_expected + cmplx(real(r + 1, q) + epsilon, 2.0_q, q)
+      if (op == 2) complex_expected = complex_expected * cmplx(real(r + 1, q) + epsilon, 2.0_q, q)
+    end do
+    call MPI_Allreduce(ca, cb, 1, MPI_COMPLEX32, operations(op), MPI_COMM_WORLD, ierr)
+    call check(ierr == MPI_SUCCESS, 'COMPLEX32 allreduce')
+    call check(cb == complex_expected, 'COMPLEX32 allreduce value')
+  end do
+
+  real_input = [1.0_q + epsilon, -2.25_q, 0.0_q]
+  real_output = 0
+  call MPI_Sendrecv(real_input, 3, MPI_REAL16, modulo(rank + 1, ranks), 8, &
+                    real_output, 3, MPI_REAL16, modulo(rank - 1, ranks), 8, &
+                    MPI_COMM_WORLD, MPI_STATUS_IGNORE, ierr)
+  call check(ierr == MPI_SUCCESS, 'REAL16 sendrecv')
+  call check(all(real_output == real_input), 'REAL16 sendrecv values')
+  position = 0
+  call MPI_Pack(real_input, 3, MPI_REAL16, packed, size(packed), position, MPI_COMM_WORLD, ierr)
+  call check(ierr == MPI_SUCCESS, 'REAL16 pack')
+  packed_size = position
+  position = 0
+  real_output = 0
+  call MPI_Unpack(packed, packed_size, position, real_output, 3, MPI_REAL16, MPI_COMM_WORLD, ierr)
+  call check(ierr == MPI_SUCCESS, 'REAL16 unpack')
+  call check(all(real_output == real_input), 'REAL16 unpack values')
+
+  complex_input = [cmplx(1.0_q + epsilon, -2.25_q, q), cmplx(3.0_q, 4.0_q, q), cmplx(0.0_q, 0.0_q, q)]
+  complex_output = 0
+  call MPI_Sendrecv(complex_input, 3, MPI_COMPLEX32, modulo(rank + 1, ranks), 9, &
+                    complex_output, 3, MPI_COMPLEX32, modulo(rank - 1, ranks), 9, &
+                    MPI_COMM_WORLD, MPI_STATUS_IGNORE, ierr)
+  call check(ierr == MPI_SUCCESS, 'COMPLEX32 sendrecv')
+  call check(all(complex_output == complex_input), 'COMPLEX32 sendrecv values')
+  position = 0
+  call MPI_Pack(complex_input, 3, MPI_COMPLEX32, packed, size(packed), position, MPI_COMM_WORLD, ierr)
+  call check(ierr == MPI_SUCCESS, 'COMPLEX32 pack')
+  packed_size = position
+  position = 0
+  complex_output = 0
+  call MPI_Unpack(packed, packed_size, position, complex_output, 3, MPI_COMPLEX32, MPI_COMM_WORLD, ierr)
+  call check(ierr == MPI_SUCCESS, 'COMPLEX32 unpack')
+  call check(all(complex_output == complex_input), 'COMPLEX32 unpack values')
+
+  ! Independent canonical IEEE binary128 values: 1.5 and -2.25.
+  canonical = 0
+  canonical(1:3) = [63_c_int8_t, -1_c_int8_t, int(z'80', c_int8_t)]
+  canonical(17:19) = [-64_c_int8_t, 0_c_int8_t, 32_c_int8_t]
+  a = 1.5_q
+  b = 0
+  packed = 0
+  external_position = 0
+  call MPI_Pack_external_size('external32', 1, MPI_REAL16, external_size, ierr)
+  call check(ierr == MPI_SUCCESS .and. external_size == 16, 'REAL16 external32 size')
+  call MPI_Pack_external('external32', a, 1, MPI_REAL16, packed, &
+                         int(size(packed), MPI_ADDRESS_KIND), external_position, ierr)
+  call check(ierr == MPI_SUCCESS .and. external_position == 16, 'REAL16 external32 pack')
+  call check(all(packed(1:16) == canonical(1:16)), 'REAL16 external32 canonical bytes')
+  external_position = 0
+  call MPI_Unpack_external('external32', canonical, 16_MPI_ADDRESS_KIND, external_position, b, 1, MPI_REAL16, ierr)
+  call check(ierr == MPI_SUCCESS .and. b == a, 'REAL16 external32 canonical value')
+  ca = cmplx(1.5_q, -2.25_q, q)
+  cb = 0
+  packed = 0
+  external_position = 0
+  call MPI_Pack_external_size('external32', 1, MPI_COMPLEX32, external_size, ierr)
+  call check(ierr == MPI_SUCCESS .and. external_size == 32, 'COMPLEX32 external32 size')
+  call MPI_Pack_external('external32', ca, 1, MPI_COMPLEX32, packed, &
+                         int(size(packed), MPI_ADDRESS_KIND), external_position, ierr)
+  call check(ierr == MPI_SUCCESS .and. external_position == 32, 'COMPLEX32 external32 pack')
+  call check(all(packed(1:32) == canonical), 'COMPLEX32 external32 canonical bytes')
+  external_position = 0
+  call MPI_Unpack_external('external32', canonical, 32_MPI_ADDRESS_KIND, external_position, cb, 1, MPI_COMPLEX32, ierr)
+  call check(ierr == MPI_SUCCESS .and. cb == ca, 'COMPLEX32 external32 canonical value')
+
+  call MPI_Allreduce(failures, total, 1, MPI_INTEGER, MPI_SUM, MPI_COMM_WORLD, ierr)
+  if (rank == 0) print *, 'Fortran floating ABI: kind=', q, ' digits=', digits(a), ' ranks=', ranks, ' failures=', total
+  call MPI_Finalize(ierr)
+  if (total /= 0) stop 1
+contains
+  subroutine check(condition, name)
+    logical, intent(in) :: condition
+    character(*), intent(in) :: name
+    if (.not. condition) then
+      print *, 'rank', rank, ': FAIL ', name
+      failures = failures + 1
+    end if
+  end subroutine
+end program
diff --git a/pkgs/by-name/op/openmpi/tests/pkg-config.nix b/pkgs/by-name/op/openmpi/tests/pkg-config.nix
new file mode 100644
index 000000000000..cc42932ce4ca
--- /dev/null
+++ b/pkgs/by-name/op/openmpi/tests/pkg-config.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  pkg-config,
+  gfortran,
+  openmpi,
+  fortranSupport,
+}:
+
+stdenv.mkDerivation {
+  name = "openmpi-oshmem-pkg-config";
+  dontUnpack = true;
+  strictDeps = true;
+  nativeBuildInputs = [ pkg-config ] ++ lib.optional fortranSupport gfortran;
+
+  buildPhase = ''
+    runHook preBuild
+    # Do not add OpenMPI to buildInputs: its setup flags would mask incomplete .pc files.
+    test -f ${lib.getDev openmpi}/share/openmpi/help-opal-wrapper.txt
+    export PKG_CONFIG_LIBDIR=${lib.getDev openmpi}/lib/pkgconfig
+    unset PKG_CONFIG_PATH
+    cat > consumer.c <<'EOF'
+    #include <shmem.h>
+    int main(void) { shmem_init(); shmem_finalize(); return 0; }
+    EOF
+    $CC consumer.c $("$PKG_CONFIG" --cflags --libs oshmem-c) -o consumer-c
+    $CXX -x c++ consumer.c $("$PKG_CONFIG" --cflags --libs oshmem-cxx) -o consumer-cxx
+  ''
+  + lib.optionalString fortranSupport ''
+    "$PKG_CONFIG" --exists ompi-fort ompi-f77 ompi-f90
+    cat > consumer.f90 <<'EOF'
+    program consumer
+      include 'shmem.fh'
+      call start_pes(0)
+      call shmem_barrier_all()
+      call shmem_finalize()
+    end program
+    EOF
+    $FC consumer.f90 $("$PKG_CONFIG" --cflags --libs oshmem-fort) -o consumer-fortran
+  ''
+  + lib.optionalString (!fortranSupport) ''
+    for module in oshmem-fort ompi-fort ompi-f77 ompi-f90; do
+      ! "$PKG_CONFIG" --exists "$module"
+    done
+  ''
+  + ''
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp consumer-c consumer-cxx ${lib.optionalString fortranSupport "consumer-fortran"} $out/bin/
+  '';
+
+  # Compile and link HOST binaries; executing them requires an MPI runtime.
+  meta.platforms = lib.platforms.linux;
+}
diff --git a/pkgs/by-name/op/openmpi/tests/quad-configure.sh b/pkgs/by-name/op/openmpi/tests/quad-configure.sh
new file mode 100644
index 000000000000..8b361cdd37c4
--- /dev/null
+++ b/pkgs/by-name/op/openmpi/tests/quad-configure.sh
@@ -0,0 +1,58 @@
+#!/usr/bin/env bash
+set -euo pipefail
+if (( $# != 1 )); then
+    echo "usage: $0 APPLIED_SOURCE/config/ompi_fortran_check_real16_c_equiv.m4" >&2
+    exit 2
+fi
+testDir=$(mktemp -d)
+trap 'rm -rf "$testDir"' EXIT
+cp "$1" "$testDir/real16.m4"
+cd "$testDir"
+cat > configure.ac <<'M4'
+AC_INIT([openmpi-quad-branch-control], [1])
+AC_PROG_CC
+AC_DEFUN([OPAL_VAR_SCOPE_PUSH], [])
+AC_DEFUN([OPAL_VAR_SCOPE_POP], [])
+AC_DEFUN([OPAL_FLAGS_APPEND_UNIQ], [])
+m4_include([real16.m4])
+AC_DEFUN([AC_CHECK_TYPES], [ac_cv_type__Quad=$quad_available])
+dnl Exercise the real outer macro with controlled type/representation answers.
+dnl No claim is made that BUILD's compiler implements Intel's _Quad type.
+AC_DEFUN([OMPI_FORTRAN_CHECK_REAL16_EQUIV_TYPE], [
+    echo "$1" >> probes
+    case "$1" in
+      _Quad) fortran_real16_happy=$quad_matches ;;
+      *) fortran_real16_happy=no ;;
+    esac
+])
+OMPI_TRY_FORTRAN_BINDINGS=1
+OMPI_FORTRAN_NO_BINDINGS=0
+OMPI_HAVE_FORTRAN_REAL16=1
+OMPI_FORTRAN_REAL16_C_TYPE="long double"
+ac_cv_type__Float128=no
+ac_cv_type___float128=no
+ac_cv_type__Quad=$quad_available
+OMPI_FORTRAN_CHECK_REAL16_C_EQUIV
+AS_ECHO(["$ompi_real16_matches_c:$OMPI_FORTRAN_REAL16_C_TYPE"]) > result
+AC_OUTPUT
+M4
+autoconf
+for match in yes no; do
+    rm -f probes
+    quad_available=yes quad_matches=$match ./configure > "configure-$match.log" 2>&1
+    grep -qx '_Quad' probes
+    if [[ $match == yes ]]; then
+        grep -qx 'yes:_Quad' result
+    else
+        grep -qx 'no:long double' result
+    fi
+    echo "PASS available _Quad representation=$match"
+done
+rm -f probes
+quad_available=no quad_matches=yes ./configure > configure-unavailable.log 2>&1
+if grep -qx '_Quad' probes; then
+    echo "unavailable _Quad unexpectedly reached representation probe" >&2
+    exit 1
+fi
+grep -qx 'no:long double' result
+echo "PASS unavailable _Quad is not probed"
diff --git a/pkgs/by-name/op/openmpi/tests/run-floating.sh b/pkgs/by-name/op/openmpi/tests/run-floating.sh
new file mode 100644
index 000000000000..6132a321c517
--- /dev/null
+++ b/pkgs/by-name/op/openmpi/tests/run-floating.sh
@@ -0,0 +1,24 @@
+#!/usr/bin/env bash
+set -euo pipefail
+
+if (( $# < 2 )); then
+    echo "usage: $0 MPI_DEV MPI_OUT [mpiexec options...]" >&2
+    exit 2
+fi
+mpiDev=$1
+mpiOut=$2
+shift 2
+sourceDir=$(cd "$(dirname "$0")" && pwd)
+testDir=$(mktemp -d)
+trap 'rm -rf "$testDir"' EXIT
+
+"$mpiDev/bin/mpicc" -std=gnu11 -O2 "$sourceDir/floating-c.c" -o "$testDir/floating-c"
+"$mpiDev/bin/mpifort" -O2 "$sourceDir/floating-fortran.f90" -o "$testDir/floating-fortran"
+
+# Continue after either failure so the C controls and Fortran regression both
+# produce evidence. Two ranks exercise communication and collective reductions.
+status=0
+for executable in floating-c floating-fortran; do
+    "$mpiOut/bin/mpiexec" "$@" -n "${MPI_TEST_RANKS:-2}" "$testDir/$executable" || status=1
+done
+exit "$status"
diff --git a/pkgs/by-name/op/openmpi/tests/ucx-fence-control.py b/pkgs/by-name/op/openmpi/tests/ucx-fence-control.py
new file mode 100644
index 000000000000..6d279f253aa6
--- /dev/null
+++ b/pkgs/by-name/op/openmpi/tests/ucx-fence-control.py
@@ -0,0 +1,117 @@
+"""Generate a lifecycle fixture from the patched OpenMPI source in cwd.
+
+This is a source-level lifecycle regression, not an MPI/UCX transport test.
+"""
+from pathlib import Path
+source = Path.cwd()
+c = (source / "opal/mca/common/ucx/common_ucx.c").read_text()
+h = (source / "opal/mca/common/ucx/common_ucx.h").read_text()
+internal = (source / "opal/mca/pmix/pmix-internal.h").read_text()
+def function(text,name):
+ start=text.rfind('\n',0,text.index(name))+1
+ brace=text.index('{',text.index(name));depth=1;i=brace+1
+ while depth:
+  depth += (text[i]=='{')-(text[i]=='}');i+=1
+ return text[start:i]+'\n'
+def macro(name):
+ lines=internal.splitlines();i=next(i for i,x in enumerate(lines) if x.startswith('#define '+name));out=[]
+ while True:
+  out.append(lines[i]);i+=1
+  if not out[-1].endswith('\\'):break
+ return '\n'.join(out)+'\n'
+start=internal.index('typedef struct {',internal.index('typedef opal_cond_t'));end=internal.index('} opal_pmix_lock_t;',start)+len('} opal_pmix_lock_t;')
+parts=[internal[start:end],macro('OPAL_PMIX_CONSTRUCT_LOCK'),macro('OPAL_PMIX_DESTRUCT_LOCK'),macro('OPAL_PMIX_WAKEUP_THREAD'),function(h,'opal_common_ucx_mca_pmix_fence_completed('),function(c,'opal_common_ucx_mca_fence_complete_cb('),function(c,'opal_common_ucx_mca_fence_lock_complete_cb('),function(c,'opal_common_ucx_mca_pmix_fence_start('),function(c,'opal_common_ucx_mca_pmix_fence_nb('),function(c,'opal_common_ucx_mca_pmix_fence_nb_lock('),function(c,'opal_common_ucx_mca_pmix_fence(ucp_worker_h')]
+spml=(source/'oshmem/mca/spml/ucx/spml_ucx_component.c').read_text()
+start=spml.index('    OPAL_PMIX_CONSTRUCT_LOCK(&fenced);');end=spml.index('    OPAL_PMIX_DESTRUCT_LOCK(&fenced);',start)+len('    OPAL_PMIX_DESTRUCT_LOCK(&fenced);');spml_wait=spml[start:end]
+prefix=r'''#include <assert.h>
+#include <stdbool.h>
+#include <stdlib.h>
+#include <pthread.h>
+#include <stdatomic.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <time.h>
+#include <unistd.h>
+#define OPAL_DECLSPEC
+#define OPAL_SUCCESS 0
+#define PMIX_SUCCESS 0
+#define PMIX_OPERATION_SUCCEEDED 1
+typedef void *ucp_worker_h;
+typedef void (*pmix_op_cbfunc_t)(int,void *);
+typedef pthread_mutex_t opal_mutex_t;
+typedef pthread_cond_t opal_pmix_condition_t;
+static int constructed,destructed;
+#define OBJ_CONSTRUCT(p,t) do { assert(0==pthread_mutex_init(p,NULL));constructed++; } while(0)
+#define OBJ_DESTRUCT(p) do { assert(0==pthread_mutex_destroy(p));destructed++; } while(0)
+#define opal_cond_init(p) assert(0==pthread_cond_init(p,NULL))
+#define opal_cond_destroy(p) assert(0==pthread_cond_destroy(p))
+#define opal_mutex_lock(p) assert(0==pthread_mutex_lock(p))
+#define opal_mutex_unlock(p) assert(0==pthread_mutex_unlock(p))
+#define opal_pmix_condition_broadcast(p) assert(0==pthread_cond_broadcast(p))
+#define OPAL_POST_OBJECT(p) atomic_thread_fence(memory_order_release)
+#define OPAL_ACQUIRE_OBJECT(p) atomic_thread_fence(memory_order_acquire)
+static struct { bool is_singleton; } opal_process_info;
+static atomic_int progress_calls;
+static int mode,submissions,callbacks;
+static pthread_t thread;
+static bool threaded;
+static void (*scheduled)(int,void*);
+static void *scheduled_data;
+static void *complete_async(void *unused) {
+ (void)unused;
+ while(atomic_load_explicit(&progress_calls,memory_order_relaxed)<3) sched_yield();
+ scheduled(mode==4?-77:0,scheduled_data); callbacks++;
+ return NULL;
+}
+static int PMIx_Fence_nb(void *procs,size_t np,void *info,size_t ni,void (*cb)(int,void*),void *data) {
+ (void)procs;(void)np;(void)info;(void)ni;submissions++;
+ if(mode==1)return PMIX_OPERATION_SUCCEEDED;
+ if(mode==2)return -9;
+ if(mode==0||mode==5) {cb(mode==5?-77:0,data);callbacks++;return PMIX_SUCCESS;}
+ scheduled=cb;scheduled_data=data;threaded=true;assert(0==pthread_create(&thread,NULL,complete_async,NULL));return PMIX_SUCCESS;
+}
+static int warnings;
+#define SPML_UCX_WARN(...) do { warnings++; } while(0)
+#define PMIx_Error_string(rc) "mock error"
+static void progress(ucp_worker_h worker){(void)worker;atomic_fetch_add_explicit(&progress_calls,1,memory_order_relaxed);}
+static void ucp_worker_progress(ucp_worker_h worker){progress(worker);}
+struct mock_ctx { ucp_worker_h ucp_worker[1]; };
+static struct mock_ctx ctx;
+static struct mock_ctx *contexts[]={&ctx};
+static struct { struct { int ctxs_count; struct mock_ctx **ctxs; } active_array,idle_array; unsigned ucp_workers;struct mock_ctx *aux_ctx;} mca_spml_ucx={{1,contexts},{1,contexts},1,&ctx};
+static struct mock_ctx mca_spml_ucx_ctx_default;
+#define MCA_COMMON_UCX_PROGRESS_LOOP(worker) for(;;progress(worker))
+'''
+suffix=r'''
+static void run_nonblocking(void) {
+ opal_pmix_lock_t fenced; int ret,i;
+ EXACT_SPML_WAIT
+}
+static void run_legacy(void) {
+ int flag=0;
+ int ret=opal_common_ucx_mca_pmix_fence_nb(&flag);
+ if(threaded) {atomic_store(&progress_calls,3);assert(0==pthread_join(thread,NULL));threaded=false;}
+ assert(ret==(mode==2?-9:0));assert(flag==(mode==2?0:1));
+}
+int main(void) {
+ alarm(20);
+ int cases=0;
+ for(int repetition=0;repetition<200;repetition++)for(int nonblocking=0;nonblocking<3;nonblocking++)for(mode=0;mode<7;mode++) {
+  opal_process_info.is_singleton=mode==6;threaded=false;atomic_store(&progress_calls,0);submissions=callbacks=0;int before=constructed,after=destructed;
+  if(nonblocking==2)run_legacy();
+  else if(nonblocking)run_nonblocking();
+  else {int ret=opal_common_ucx_mca_pmix_fence(NULL);assert(ret==(mode==2?-9:0));}
+  if(threaded)assert(0==pthread_join(thread,NULL));
+  assert(constructed-before==destructed-after);
+  assert(submissions==(mode==6?0:1));
+  assert(callbacks==((mode==0||mode==3||mode==4||mode==5)?1:0));
+  if(mode==3||mode==4)assert(atomic_load(&progress_calls)>=3);
+  cases++;
+ }
+ if(cases!=4200 || constructed!=2600 || destructed!=2600)return 1;
+ printf("{\"passed\":true,\"cases\":%d,\"modes\":[\"callback-before-return\",\"immediate-success\",\"submission-error\",\"asynchronous-success\",\"asynchronous-error-preserved\",\"inline-error-preserved\",\"singleton\"],\"constructed\":%d,\"destructed\":%d}\n",cases,constructed,destructed);
+}
+'''
+suffix=suffix.replace(' EXACT_SPML_WAIT',spml_wait)
+parts.append('/* Exact OpenSHMEM wait fragment retained in test function. */')
+print(prefix+'\n'.join(parts)+suffix)
diff --git a/pkgs/by-name/op/openmpi/tests/ucx-fence.nix b/pkgs/by-name/op/openmpi/tests/ucx-fence.nix
new file mode 100644
index 000000000000..d2d922f3945e
--- /dev/null
+++ b/pkgs/by-name/op/openmpi/tests/ucx-fence.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  stdenv,
+  python3,
+  src,
+  patches,
+  threadSanitizer ? false,
+}:
+stdenv.mkDerivation {
+  pname = "openmpi-ucx-fence-control";
+  version = "1";
+  inherit src patches;
+  nativeBuildInputs = [ python3 ];
+  dontConfigure = true;
+  buildPhase = ''
+    runHook preBuild
+    python3 ${./ucx-fence-control.py} > ucx-fence-control.c
+    timeout 120 $CC -std=c11 -O2 -Wall -pthread \
+      ${lib.optionalString threadSanitizer "-g -fsanitize=thread -no-pie"} \
+      ucx-fence-control.c -o ucx-fence-control
+    ${lib.optionalString threadSanitizer "export TSAN_OPTIONS=halt_on_error=1"}
+    timeout 30 ./ucx-fence-control > results.json
+    runHook postBuild
+  '';
+  installPhase = ''
+    mkdir -p "$out"
+    cp results.json "$out/"
+  '';
+}
diff --git a/pkgs/by-name/op/openmpi/ucx-fence-completion.patch b/pkgs/by-name/op/openmpi/ucx-fence-completion.patch
new file mode 100644
index 000000000000..26ef37c3ef93
--- /dev/null
+++ b/pkgs/by-name/op/openmpi/ucx-fence-completion.patch
@@ -0,0 +1,199 @@
+From ed3f2fd2ec19c0515044bd91195d905de4e42496 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:28:46 -0700
+Subject: [PATCH] Synchronize UCX fence completion through PMIx locks
+
+Use the existing PMIx lock and wakeup primitives instead of unsynchronized
+volatile polling. Share submission handling between the legacy callback
+and lock-based callers, retaining singleton, immediate-completion, and
+submission-error behavior. Destroy locks after all completion paths.
+
+The source-derived lifecycle fixture exercises inline and asynchronous
+callbacks, immediate completion, errors, and singleton operation.
+
+Upstream-Status: Pending
+---
+ opal/mca/common/ucx/common_ucx.c         | 66 ++++++++++++------------
+ opal/mca/common/ucx/common_ucx.h         | 13 +++++
+ oshmem/mca/spml/ucx/spml_ucx_component.c | 11 ++--
+ 3 files changed, 54 insertions(+), 36 deletions(-)
+
+diff --git a/opal/mca/common/ucx/common_ucx.c b/opal/mca/common/ucx/common_ucx.c
+index b88e24f..9115f68 100644
+--- a/opal/mca/common/ucx/common_ucx.c
++++ b/opal/mca/common/ucx/common_ucx.c
+@@ -369,6 +369,12 @@ static void opal_common_ucx_mca_fence_complete_cb(int status, void *fenced)
+     *(int *) fenced = 1;
+ }
+ 
++static void opal_common_ucx_mca_fence_lock_complete_cb(int status, void *fenced)
++{
++    opal_pmix_lock_t *lock = (opal_pmix_lock_t *) fenced;
++    OPAL_PMIX_WAKEUP_THREAD(lock);
++}
++
+ #if HAVE_DECL_UCM_TEST_EVENTS
+ static ucs_status_t opal_common_ucx_mca_test_external_events(int events)
+ {
+@@ -413,31 +419,38 @@ void opal_common_ucx_mca_proc_added(void)
+ #endif
+ }
+ 
+-OPAL_DECLSPEC int opal_common_ucx_mca_pmix_fence_nb(int *fenced)
++static int opal_common_ucx_mca_pmix_fence_start(pmix_op_cbfunc_t callback, void *fenced)
+ {
+     int ret;
+-    
+-    /* Singleton processes don't need PMIx fence */
++
++    /* Singleton processes don't need PMIx fence. */
+     if (opal_process_info.is_singleton) {
+-        *fenced = 1;
++        callback(PMIX_SUCCESS, fenced);
+         return OPAL_SUCCESS;
+     }
+-    
+-    ret = PMIx_Fence_nb(NULL, 0, NULL, 0, opal_common_ucx_mca_fence_complete_cb, (void *) fenced);
+-    
++
++    ret = PMIx_Fence_nb(NULL, 0, NULL, 0, callback, fenced);
+     if (PMIX_OPERATION_SUCCEEDED == ret) {
+-        /* Fence completed immediately, callback will not be invoked by PMIx.
+-         * We need to call it explicitly */
+-        opal_common_ucx_mca_fence_complete_cb(PMIX_SUCCESS, (void *) fenced);
++        /* PMIx will not invoke the callback for an immediately completed fence. */
++        callback(PMIX_SUCCESS, fenced);
+         return OPAL_SUCCESS;
+     }
+-    
+     return ret;
+ }
+ 
++OPAL_DECLSPEC int opal_common_ucx_mca_pmix_fence_nb(int *fenced)
++{
++    return opal_common_ucx_mca_pmix_fence_start(opal_common_ucx_mca_fence_complete_cb, fenced);
++}
++
++OPAL_DECLSPEC int opal_common_ucx_mca_pmix_fence_nb_lock(opal_pmix_lock_t *fenced)
++{
++    return opal_common_ucx_mca_pmix_fence_start(opal_common_ucx_mca_fence_lock_complete_cb, fenced);
++}
++
+ OPAL_DECLSPEC int opal_common_ucx_mca_pmix_fence(ucp_worker_h worker)
+ {
+-    volatile int fenced = 0;
++    opal_pmix_lock_t fenced;
+     int ret;
+ 
+     /* Singleton processes don't need PMIx fence */
+@@ -445,28 +458,17 @@ OPAL_DECLSPEC int opal_common_ucx_mca_pmix_fence(ucp_worker_h worker)
+         return OPAL_SUCCESS;
+     }
+ 
+-    ret = PMIx_Fence_nb(NULL, 0, NULL, 0, opal_common_ucx_mca_fence_complete_cb,
+-                        (void *) &fenced);
+-    
+-    if (PMIX_OPERATION_SUCCEEDED == ret) {
+-        /* Fence completed immediately, callback will not be invoked by PMIx.
+-         * We need to call it explicitly to maintain the contract. */
+-        opal_common_ucx_mca_fence_complete_cb(PMIX_SUCCESS, (void *) &fenced);
+-        return OPAL_SUCCESS;
+-    }
+-    
+-    if (PMIX_SUCCESS != ret) {
+-        return ret;
+-    }
+-
+-    /* PMIX_SUCCESS means operation is in progress, callback will be invoked */
+-    MCA_COMMON_UCX_PROGRESS_LOOP(worker) {
+-        if(fenced) {
+-            break;
++    OPAL_PMIX_CONSTRUCT_LOCK(&fenced);
++    ret = opal_common_ucx_mca_pmix_fence_nb_lock(&fenced);
++    if (PMIX_SUCCESS == ret) {
++        MCA_COMMON_UCX_PROGRESS_LOOP(worker) {
++            if (opal_common_ucx_mca_pmix_fence_completed(&fenced)) {
++                break;
++            }
+         }
+     }
+-
+-    return OPAL_SUCCESS;
++    OPAL_PMIX_DESTRUCT_LOCK(&fenced);
++    return ret;
+ }
+ 
+ static void opal_common_ucx_wait_all_requests(void **reqs, int count, ucp_worker_h worker)
+diff --git a/opal/mca/common/ucx/common_ucx.h b/opal/mca/common/ucx/common_ucx.h
+index 13e6989..a24d329 100644
+--- a/opal/mca/common/ucx/common_ucx.h
++++ b/opal/mca/common/ucx/common_ucx.h
+@@ -26,6 +26,7 @@
+ #include "opal/include/opal/constants.h"
+ #include "opal/mca/mca.h"
+ #include "opal/runtime/opal_progress.h"
++#include "opal/mca/pmix/pmix-internal.h"
+ #include "opal/util/output.h"
+ 
+ BEGIN_C_DECLS
+@@ -120,7 +121,19 @@ OPAL_DECLSPEC opal_common_ucx_support_level_t opal_common_ucx_support_level(ucp_
+ OPAL_DECLSPEC void opal_common_ucx_mca_proc_added(void);
+ OPAL_DECLSPEC void opal_common_ucx_empty_complete_cb(void *request, ucs_status_t status);
+ OPAL_DECLSPEC int opal_common_ucx_mca_pmix_fence(ucp_worker_h worker);
++/* Legacy flag API: synchronization is the caller's responsibility. */
+ OPAL_DECLSPEC int opal_common_ucx_mca_pmix_fence_nb(int *fenced);
++OPAL_DECLSPEC int opal_common_ucx_mca_pmix_fence_nb_lock(opal_pmix_lock_t *fenced);
++
++/* Keep progressing UCX while the PMIx progress thread completes the fence. */
++static inline bool opal_common_ucx_mca_pmix_fence_completed(opal_pmix_lock_t *fenced)
++{
++    bool completed;
++    opal_mutex_lock(&fenced->mutex);
++    completed = !fenced->active;
++    opal_mutex_unlock(&fenced->mutex);
++    return completed;
++}
+ OPAL_DECLSPEC int opal_common_ucx_del_procs(opal_common_ucx_del_proc_t *procs, size_t count,
+                                             size_t my_rank, size_t max_disconnect,
+                                             ucp_worker_h worker);
+diff --git a/oshmem/mca/spml/ucx/spml_ucx_component.c b/oshmem/mca/spml/ucx/spml_ucx_component.c
+index a57c987..ea53ca3 100644
+--- a/oshmem/mca/spml/ucx/spml_ucx_component.c
++++ b/oshmem/mca/spml/ucx/spml_ucx_component.c
+@@ -465,7 +465,7 @@ static void mca_spml_ucx_ctx_fini(mca_spml_ucx_ctx_t *ctx)
+ 
+ static int mca_spml_ucx_component_fini(void)
+ {
+-    volatile int fenced = 0;
++    opal_pmix_lock_t fenced;
+     int i;
+     int ret = OSHMEM_SUCCESS;
+ 
+@@ -497,14 +497,15 @@ static int mca_spml_ucx_component_fini(void)
+     }
+ 
+ 
+-    ret = opal_common_ucx_mca_pmix_fence_nb(&fenced);
++    OPAL_PMIX_CONSTRUCT_LOCK(&fenced);
++    ret = opal_common_ucx_mca_pmix_fence_nb_lock(&fenced);
+     if (ret != PMIX_SUCCESS) {
+         SPML_UCX_WARN("pmix fence failed: %s", PMIx_Error_string(ret));
+         /* In case of pmix fence failure just continue cleanup */
+-        fenced = 1;
++        OPAL_PMIX_WAKEUP_THREAD(&fenced);
+     }
+ 
+-    while (!fenced) {
++    while (!opal_common_ucx_mca_pmix_fence_completed(&fenced)) {
+         for (i = 0; i < mca_spml_ucx.active_array.ctxs_count; i++) {
+             ucp_worker_progress(mca_spml_ucx.active_array.ctxs[i]->ucp_worker[0]);
+         }
+@@ -522,6 +523,8 @@ static int mca_spml_ucx_component_fini(void)
+         }
+     }
+ 
++    OPAL_PMIX_DESTRUCT_LOCK(&fenced);
++
+     for (i = 0; i < mca_spml_ucx.active_array.ctxs_count; i++) {
+         mca_spml_ucx_ctx_fini(mca_spml_ucx.active_array.ctxs[i]);
+     }
diff --git a/pkgs/by-name/pr/prrte/package.nix b/pkgs/by-name/pr/prrte/package.nix
index 48e132e0f8dd..352d49ee4490 100644
--- a/pkgs/by-name/pr/prrte/package.nix
+++ b/pkgs/by-name/pr/prrte/package.nix
@@ -54,7 +54,9 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput "bin/prte_info" "''${!outputDev}"
     moveToOutput "bin/prte-info" "''${!outputDev}"
     # Fix a broken symlink, created due to FHS assumptions
-    rm "$out/bin/pcc"
+    # The upstream configure probe cannot run HOST pmixcc when cross-compiling,
+    # so it may omit this optional symlink.
+    rm -f "$out/bin/pcc"
     ln -s ${lib.getDev pmix}/bin/pmixcc "''${!outputDev}"/bin/pcc
 
     remove-references-to -t "''${!outputDev}" $(readlink -f $out/lib/libprrte${stdenv.hostPlatform.extensions.library})
@@ -79,10 +81,9 @@ stdenv.mkDerivation (finalAttrs: {
     pmix
   ];
 
-  # Setting this manually, required for RiscV cross-compile
+  # PMIx's pkg-config file is in dev; it supplies the separate library output.
   configureFlags = [
     "--with-pmix=${lib.getDev pmix}"
-    "--with-pmix-libdir=${lib.getLib pmix}/lib"
   ];
 
   enableParallelBuilding = true;
