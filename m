From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphest: init at 1.8.2-unstable-2026-01-21
Date: Wed, 04 Feb 2026 17:03:49 +0000
Message-ID: <444217.c3848650444@nixpkgs.nixlore.dev>
In-Reply-To: <444217@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217#issuecomment-3848650444
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On aarch64-linux, `pkgsStatic.flint.override { withBlas = true; }` build fails.

Log
```
building '/nix/store/k64q2n31ykg39qanai4wk6f59d6fhcqm-flint-static-aarch64-unknown-linux-musl-3.4.0.drv'...
flint-static-aarch64-unknown-linux-musl> Running phase: unpackPhase
flint-static-aarch64-unknown-linux-musl> unpacking source archive /nix/store/bfqhkg2hs717apfb9j6xklidirijkv6k-flint-3.4.0.tar.gz
flint-static-aarch64-unknown-linux-musl> source root is flint-3.4.0
flint-static-aarch64-unknown-linux-musl> setting SOURCE_DATE_EPOCH to timestamp 1764079121 of file "flint-3.4.0/src/config.h.in"
flint-static-aarch64-unknown-linux-musl> Running phase: patchPhase
flint-static-aarch64-unknown-linux-musl> applying patch /nix/store/j8vffg20gmlnkza0967yl8jwabjjll7z-checkPhase.patch
flint-static-aarch64-unknown-linux-musl> patching file src/double_interval.h
flint-static-aarch64-unknown-linux-musl> Running phase: updateAutotoolsGnuConfigScriptsPhase
flint-static-aarch64-unknown-linux-musl> Updating Autotools / GNU config script to a newer upstream version: ./config/config.sub
flint-static-aarch64-unknown-linux-musl> Updating Autotools / GNU config script to a newer upstream version: ./config/config.guess
flint-static-aarch64-unknown-linux-musl> Running phase: configurePhase
flint-static-aarch64-unknown-linux-musl> Executing bootstrap.sh
flint-static-aarch64-unknown-linux-musl> autoreconf: export WARNINGS=all
flint-static-aarch64-unknown-linux-musl> autoreconf: Entering directory '.'
flint-static-aarch64-unknown-linux-musl> autoreconf: configure.ac: not using Gettext
flint-static-aarch64-unknown-linux-musl> autoreconf: running: aclocal
flint-static-aarch64-unknown-linux-musl> autoreconf: configure.ac: tracing
flint-static-aarch64-unknown-linux-musl> autoreconf: running: libtoolize --copy
flint-static-aarch64-unknown-linux-musl> libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, 'config'.
flint-static-aarch64-unknown-linux-musl> libtoolize: copying file 'config/ltmain.sh'
flint-static-aarch64-unknown-linux-musl> libtoolize: Consider adding 'AC_CONFIG_MACRO_DIRS([m4])' to configure.ac,
flint-static-aarch64-unknown-linux-musl> libtoolize: and rerunning libtoolize and aclocal.
flint-static-aarch64-unknown-linux-musl> libtoolize: Consider adding '-I m4' to ACLOCAL_AMFLAGS in Makefile.am.
flint-static-aarch64-unknown-linux-musl> autoreconf: configure.ac: not using Intltool
flint-static-aarch64-unknown-linux-musl> autoreconf: configure.ac: not using Gtkdoc
flint-static-aarch64-unknown-linux-musl> autoreconf: running: aclocal
flint-static-aarch64-unknown-linux-musl> autoreconf: running: /nix/store/2dx5xg84xpr6h7qrwqz0r14lxvgjplih-autoconf-2.72/bin/autoconf
flint-static-aarch64-unknown-linux-musl> autoreconf: running: /nix/store/2dx5xg84xpr6h7qrwqz0r14lxvgjplih-autoconf-2.72/bin/autoheader
flint-static-aarch64-unknown-linux-musl> autoreconf: configure.ac: not using Automake
flint-static-aarch64-unknown-linux-musl> autoreconf: Leaving directory '.'
flint-static-aarch64-unknown-linux-musl> fixing libtool script ./config/ltmain.sh
flint-static-aarch64-unknown-linux-musl> ./configure
flint-static-aarch64-unknown-linux-musl> patching script interpreter paths in ./configure
flint-static-aarch64-unknown-linux-musl> ./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/mxq13s0brxw1qdmh2qghdgd2gbk3hpwj-bash-5.3p9/bin/sh"
flint-static-aarch64-unknown-linux-musl> configure flags: --disable-dependency-tracking --prefix=/nix/store/j7hx3gv39lm7afzynxd9qvngbapklf85-flint-static-aarch64-unknown-linux-musl-3.4.0 --with-gmp=/nix/store/2dranlbf5sh63m3lqk6q13vg4cnpr997-gmp-with-cxx-static-aarch64-unknown-linux-musl-6.3.0 --with-mpfr=/nix/store/0dkqaaknldhmc9pbyg8c7p5qbr016z4m-mpfr-static-aarch64-unknown-linux-musl-4.2.2 --with-blas=/nix/store/jh8m9mcm55z9bdm3nmiq7hcd6rs9lq5m-openblas-static-aarch64-unknown-linux-musl-0.3.30 --with-ntl=/nix/store/ksqf6y834qzr0iz2wgg0blfhwl0rkfgj-ntl-static-aarch64-unknown-linux-musl-11.6.0 --enable-static --disable-shared --disable-shared --build=aarch64-unknown-linux-gnu --host=aarch64-unknown-linux-musl
flint-static-aarch64-unknown-linux-musl> checking build system type... aarch64-unknown-linux-gnu
flint-static-aarch64-unknown-linux-musl> checking host system type... aarch64-unknown-linux-musl
flint-static-aarch64-unknown-linux-musl> checking how to print strings... printf
flint-static-aarch64-unknown-linux-musl> checking for aarch64-unknown-linux-musl-gcc... aarch64-unknown-linux-musl-gcc
flint-static-aarch64-unknown-linux-musl> checking whether the C compiler works... yes
flint-static-aarch64-unknown-linux-musl> checking for C compiler default output file name... a.out
flint-static-aarch64-unknown-linux-musl> checking for suffix of executables...
flint-static-aarch64-unknown-linux-musl> checking whether we are cross compiling... yes
flint-static-aarch64-unknown-linux-musl> checking for suffix of object files... o
flint-static-aarch64-unknown-linux-musl> checking whether the compiler supports GNU C... yes
flint-static-aarch64-unknown-linux-musl> checking whether aarch64-unknown-linux-musl-gcc accepts -g... yes
flint-static-aarch64-unknown-linux-musl> checking for aarch64-unknown-linux-musl-gcc option to enable C11 features... none needed
flint-static-aarch64-unknown-linux-musl> checking for a sed that does not truncate output... /nix/store/wl7cvwbv3p0ag201jry906ydpij3a9ij-gnused-4.9/bin/sed
flint-static-aarch64-unknown-linux-musl> checking for grep that handles long lines and -e... /nix/store/r21ffchrdgccar73w3skkah0aj15mj2b-gnugrep-3.12/bin/grep
flint-static-aarch64-unknown-linux-musl> checking for egrep... /nix/store/r21ffchrdgccar73w3skkah0aj15mj2b-gnugrep-3.12/bin/grep -E
flint-static-aarch64-unknown-linux-musl> checking for fgrep... /nix/store/r21ffchrdgccar73w3skkah0aj15mj2b-gnugrep-3.12/bin/grep -F
flint-static-aarch64-unknown-linux-musl> checking for ld used by aarch64-unknown-linux-musl-gcc... aarch64-unknown-linux-musl-ld
flint-static-aarch64-unknown-linux-musl> checking if the linker (aarch64-unknown-linux-musl-ld) is GNU ld... yes
flint-static-aarch64-unknown-linux-musl> checking for BSD- or MS-compatible name lister (nm)... aarch64-unknown-linux-musl-nm
flint-static-aarch64-unknown-linux-musl> checking the name lister (aarch64-unknown-linux-musl-nm) interface... BSD nm
flint-static-aarch64-unknown-linux-musl> checking whether ln -s works... yes
flint-static-aarch64-unknown-linux-musl> checking the maximum length of command line arguments... 32768
flint-static-aarch64-unknown-linux-musl> checking how to convert aarch64-unknown-linux-gnu file names to aarch64-unknown-linux-musl format... func_convert_file_noop
flint-static-aarch64-unknown-linux-musl> checking how to convert aarch64-unknown-linux-gnu file names to toolchain format... func_convert_file_noop
flint-static-aarch64-unknown-linux-musl> checking for aarch64-unknown-linux-musl-ld option to reload object files... -r
flint-static-aarch64-unknown-linux-musl> checking for file... file
flint-static-aarch64-unknown-linux-musl> checking for aarch64-unknown-linux-musl-objdump... aarch64-unknown-linux-musl-objdump
flint-static-aarch64-unknown-linux-musl> checking how to recognize dependent libraries... (cached) pass_all
flint-static-aarch64-unknown-linux-musl> checking for aarch64-unknown-linux-musl-dlltool... no
flint-static-aarch64-unknown-linux-musl> checking for dlltool... no
flint-static-aarch64-unknown-linux-musl> checking how to associate runtime and link libraries... printf %s\n
flint-static-aarch64-unknown-linux-musl> checking for aarch64-unknown-linux-musl-ranlib... aarch64-unknown-linux-musl-ranlib
flint-static-aarch64-unknown-linux-musl> checking for aarch64-unknown-linux-musl-ar... aarch64-unknown-linux-musl-ar
flint-static-aarch64-unknown-linux-musl> checking for archiver @FILE support... @
flint-static-aarch64-unknown-linux-musl> checking for aarch64-unknown-linux-musl-strip... aarch64-unknown-linux-musl-strip
flint-static-aarch64-unknown-linux-musl> checking for gawk... gawk
flint-static-aarch64-unknown-linux-musl> checking command to parse aarch64-unknown-linux-musl-nm output from aarch64-unknown-linux-musl-gcc object... ok
flint-static-aarch64-unknown-linux-musl> checking for sysroot... no
flint-static-aarch64-unknown-linux-musl> checking for a working dd... /nix/store/5pwllqskykz2by85b87kp1a8af587vcn-coreutils-9.9/bin/dd
flint-static-aarch64-unknown-linux-musl> checking how to truncate binary pipes... /nix/store/5pwllqskykz2by85b87kp1a8af587vcn-coreutils-9.9/bin/dd bs=4096 count=1
flint-static-aarch64-unknown-linux-musl> checking for aarch64-unknown-linux-musl-mt... no
flint-static-aarch64-unknown-linux-musl> checking for mt... no
flint-static-aarch64-unknown-linux-musl> checking if : is a manifest tool... no
flint-static-aarch64-unknown-linux-musl> checking for stdio.h... yes
flint-static-aarch64-unknown-linux-musl> checking for stdlib.h... yes
flint-static-aarch64-unknown-linux-musl> checking for string.h... yes
flint-static-aarch64-unknown-linux-musl> checking for inttypes.h... yes
flint-static-aarch64-unknown-linux-musl> checking for stdint.h... yes
flint-static-aarch64-unknown-linux-musl> checking for strings.h... yes
flint-static-aarch64-unknown-linux-musl> checking for sys/stat.h... yes
flint-static-aarch64-unknown-linux-musl> checking for sys/types.h... yes
flint-static-aarch64-unknown-linux-musl> checking for unistd.h... yes
flint-static-aarch64-unknown-linux-musl> checking for dlfcn.h... yes
flint-static-aarch64-unknown-linux-musl> checking for objdir... .libs
flint-static-aarch64-unknown-linux-musl> checking if aarch64-unknown-linux-musl-gcc supports -fno-rtti -fno-exceptions... no
flint-static-aarch64-unknown-linux-musl> checking for aarch64-unknown-linux-musl-gcc option to produce PIC... -fPIC -DPIC
flint-static-aarch64-unknown-linux-musl> checking if aarch64-unknown-linux-musl-gcc PIC flag -fPIC -DPIC works... yes
flint-static-aarch64-unknown-linux-musl> checking if aarch64-unknown-linux-musl-gcc static flag -static works... yes
flint-static-aarch64-unknown-linux-musl> checking if aarch64-unknown-linux-musl-gcc supports -c -o file.o... yes
flint-static-aarch64-unknown-linux-musl> checking if aarch64-unknown-linux-musl-gcc supports -c -o file.o... (cached) yes
flint-static-aarch64-unknown-linux-musl> checking whether the aarch64-unknown-linux-musl-gcc linker (aarch64-unknown-linux-musl-ld) supports shared libraries... yes
flint-static-aarch64-unknown-linux-musl> checking dynamic linker characteristics... GNU/Linux ld.so
flint-static-aarch64-unknown-linux-musl> checking how to hardcode library paths into programs... immediate
flint-static-aarch64-unknown-linux-musl> checking whether stripping libraries is possible... yes
flint-static-aarch64-unknown-linux-musl> checking if libtool supports shared libraries... yes
flint-static-aarch64-unknown-linux-musl> checking whether to build shared libraries... no
flint-static-aarch64-unknown-linux-musl> checking whether to build static libraries... yes
flint-static-aarch64-unknown-linux-musl> checking for a race-free mkdir -p... /nix/store/5pwllqskykz2by85b87kp1a8af587vcn-coreutils-9.9/bin/mkdir -p
flint-static-aarch64-unknown-linux-musl> checking how to run the C preprocessor... aarch64-unknown-linux-musl-gcc -E
flint-static-aarch64-unknown-linux-musl> checking if compiler is GCC... yes
flint-static-aarch64-unknown-linux-musl> checking if compiler is Clang... no
flint-static-aarch64-unknown-linux-musl> checking for inline... inline
flint-static-aarch64-unknown-linux-musl> checking whether byte ordering is bigendian... no
flint-static-aarch64-unknown-linux-musl> checking if memory is strongly-ordered... unsure
flint-static-aarch64-unknown-linux-musl> checking for gmp.h... yes
flint-static-aarch64-unknown-linux-musl> checking if version of GMP is greater than 6.2.1... yes
flint-static-aarch64-unknown-linux-musl> checking if GMP defines mp_limb_t as unsigned long long int... no
flint-static-aarch64-unknown-linux-musl> checking for mpfr.h... yes
flint-static-aarch64-unknown-linux-musl> checking if version of MPFR is greater than 4.1.0... yes
flint-static-aarch64-unknown-linux-musl> checking for desired ABI... 64
flint-static-aarch64-unknown-linux-musl> checking for stdarg.h... yes
flint-static-aarch64-unknown-linux-musl> checking for math.h... yes
flint-static-aarch64-unknown-linux-musl> checking for float.h... yes
flint-static-aarch64-unknown-linux-musl> checking for errno.h... yes
flint-static-aarch64-unknown-linux-musl> checking for fenv.h... yes
flint-static-aarch64-unknown-linux-musl> checking for alloca.h... yes
flint-static-aarch64-unknown-linux-musl> checking for malloc.h... yes
flint-static-aarch64-unknown-linux-musl> checking for sys/param.h... yes
flint-static-aarch64-unknown-linux-musl> checking for windows.h... no
flint-static-aarch64-unknown-linux-musl> checking for pthread_np.h... no
flint-static-aarch64-unknown-linux-musl> checking for pthread.h... yes
flint-static-aarch64-unknown-linux-musl> checking for cblas.h... yes
flint-static-aarch64-unknown-linux-musl> checking whether the compiler supports GNU C++... yes
flint-static-aarch64-unknown-linux-musl> checking whether aarch64-unknown-linux-musl-g++ accepts -g... yes
flint-static-aarch64-unknown-linux-musl> checking for aarch64-unknown-linux-musl-g++ option to enable C++11 features... none needed
flint-static-aarch64-unknown-linux-musl> checking how to run the C++ preprocessor... aarch64-unknown-linux-musl-g++ -E
flint-static-aarch64-unknown-linux-musl> checking for ld used by aarch64-unknown-linux-musl-g++... aarch64-unknown-linux-musl-ld
flint-static-aarch64-unknown-linux-musl> checking if the linker (aarch64-unknown-linux-musl-ld) is GNU ld... yes
flint-static-aarch64-unknown-linux-musl> checking whether the aarch64-unknown-linux-musl-g++ linker (aarch64-unknown-linux-musl-ld) supports shared libraries... yes
flint-static-aarch64-unknown-linux-musl> checking for aarch64-unknown-linux-musl-g++ option to produce PIC... -fPIC -DPIC
flint-static-aarch64-unknown-linux-musl> checking if aarch64-unknown-linux-musl-g++ PIC flag -fPIC -DPIC works... yes
flint-static-aarch64-unknown-linux-musl> checking if aarch64-unknown-linux-musl-g++ static flag -static works... yes
flint-static-aarch64-unknown-linux-musl> checking if aarch64-unknown-linux-musl-g++ supports -c -o file.o... yes
flint-static-aarch64-unknown-linux-musl> checking if aarch64-unknown-linux-musl-g++ supports -c -o file.o... (cached) yes
flint-static-aarch64-unknown-linux-musl> checking whether the aarch64-unknown-linux-musl-g++ linker (aarch64-unknown-linux-musl-ld) supports shared libraries... yes
flint-static-aarch64-unknown-linux-musl> checking dynamic linker characteristics... (cached) GNU/Linux ld.so
flint-static-aarch64-unknown-linux-musl> checking how to hardcode library paths into programs... immediate
flint-static-aarch64-unknown-linux-musl> checking for NTL/ZZ.h... yes
flint-static-aarch64-unknown-linux-musl> checking for library containing atan2... none required
flint-static-aarch64-unknown-linux-musl> checking for library containing __gmpz_init... -lgmp
flint-static-aarch64-unknown-linux-musl> checking for library containing __gmpn_mul_basecase... none required
flint-static-aarch64-unknown-linux-musl> checking for library containing __gmpn_gcd_11... none required
flint-static-aarch64-unknown-linux-musl> checking for library containing __gmpn_div_q... none required
flint-static-aarch64-unknown-linux-musl> checking for library containing __gmpn_invert_limb... none required
flint-static-aarch64-unknown-linux-musl> checking for library containing __gmpn_modexact_1_odd... no
flint-static-aarch64-unknown-linux-musl> checking for library containing __gmpn_addmul_2... no
flint-static-aarch64-unknown-linux-musl> checking for library containing __gmpn_add_n_sub_n... none required
flint-static-aarch64-unknown-linux-musl> checking for library containing __gmpn_add_nc... none required
flint-static-aarch64-unknown-linux-musl> checking for library containing __gmpn_sub_nc... none required
flint-static-aarch64-unknown-linux-musl> checking for library containing __gmpn_addlsh1_n... none required
flint-static-aarch64-unknown-linux-musl> checking for library containing __gmpn_addlsh1_n_ip1... no
flint-static-aarch64-unknown-linux-musl> checking for library containing __gmpn_rsh1sub_n... none required
flint-static-aarch64-unknown-linux-musl> checking for library containing __gmpn_rsh1add_n... none required
flint-static-aarch64-unknown-linux-musl> checking for library containing mpfr_init... -lmpfr
flint-static-aarch64-unknown-linux-musl> checking for library containing mpfr_round_p... none required
flint-static-aarch64-unknown-linux-musl> checking for library containing mpfr_mulhigh_n... none required
flint-static-aarch64-unknown-linux-musl> checking for library containing mpfr_sqrhigh_n... none required
flint-static-aarch64-unknown-linux-musl> checking whether aarch64-unknown-linux-musl-gcc accepts -pthread... yes
flint-static-aarch64-unknown-linux-musl> checking for library containing cblas_dgemm... no
flint-static-aarch64-unknown-linux-musl> configure: error: BLAS library was not found.  If you indeed have BLAS installed, please
flint-static-aarch64-unknown-linux-musl> submit a bug report to <https://github.com/flintlib/flint/issues/> so
flint-static-aarch64-unknown-linux-musl> that we can either fix the issue or give a more proper error message.
error: Cannot build '/nix/store/k64q2n31ykg39qanai4wk6f59d6fhcqm-flint-static-aarch64-unknown-linux-musl-3.4.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/j7hx3gv39lm7afzynxd9qvngbapklf85-flint-static-aarch64-unknown-linux-musl-3.4.0
       Last 25 log lines:
       > checking for NTL/ZZ.h... yes
       > checking for library containing atan2... none required
       > checking for library containing __gmpz_init... -lgmp
       > checking for library containing __gmpn_mul_basecase... none required
       > checking for library containing __gmpn_gcd_11... none required
       > checking for library containing __gmpn_div_q... none required
       > checking for library containing __gmpn_invert_limb... none required
       > checking for library containing __gmpn_modexact_1_odd... no
       > checking for library containing __gmpn_addmul_2... no
       > checking for library containing __gmpn_add_n_sub_n... none required
       > checking for library containing __gmpn_add_nc... none required
       > checking for library containing __gmpn_sub_nc... none required
       > checking for library containing __gmpn_addlsh1_n... none required
       > checking for library containing __gmpn_addlsh1_n_ip1... no
       > checking for library containing __gmpn_rsh1sub_n... none required
       > checking for library containing __gmpn_rsh1add_n... none required
       > checking for library containing mpfr_init... -lmpfr
       > checking for library containing mpfr_round_p... none required
       > checking for library containing mpfr_mulhigh_n... none required
       > checking for library containing mpfr_sqrhigh_n... none required
       > checking whether aarch64-unknown-linux-musl-gcc accepts -pthread... yes
       > checking for library containing cblas_dgemm... no
       > configure: error: BLAS library was not found.  If you indeed have BLAS installed, please
       > submit a bug report to <https://github.com/flintlib/flint/issues/> so
       > that we can either fix the issue or give a more proper error message.
       For full logs, run:
         nix log /nix/store/k64q2n31ykg39qanai4wk6f59d6fhcqm-flint-static-aarch64-unknown-linux-musl-3.4.0.drv
```
