From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isl{,_0_2{0,3,7}}, libffi{,Real,_3_3}, darwin.libffi: using `nixpkgs.hostPlatform.gcc.arch` as the value of config `--with-gcc-arch`
Date: Sun, 07 Jun 2026 19:54:56 +0000
Message-ID: <528642.c4643859150@nixpkgs.nixlore.dev>
In-Reply-To: <528642@nixpkgs.nixlore.dev>
References: <528642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528642#issuecomment-4643859150
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cross build it successfully with `nix build .#pkgsCross.riscv64.libffi`:
```log
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/llrva3nbji6g593izd02y0g1gk0py9d9-libffi-3.5.2.tar.gz
source root is libffi-3.5.2
setting SOURCE_DATE_EPOCH to timestamp 1754117919 of file "libffi-3.5.2/README.md"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/8dsrka2c5kz5ziz9cq94ybzrvhjw5rdq-freebsd-tsan-pthread.patch
patching file testsuite/lib/libffi.exp
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing libtool script ./ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/ma3a6d89f561d1lcwpmas1kb21a7ph64-bash-5.3p9/bin/sh"
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/psyfz4kvgbk2b8rghdaqfc43p7cq4rgw-libffi-riscv64-unknown-linux-gnu-3.5.2 --bindir=/nix/store/psyfz4kvgbk2b8rghdaqfc43p7cq4rgw-libffi-riscv64-unknown-linux-gnu-3.5.2/bin --sbindir=/nix/store/psyfz4kvgbk2b8rghdaqfc43p7cq4rgw-libffi-riscv64-unknown-linux-gnu-3.5.2/sbin --includedir=/nix/store/fiql1hxnyk801kc7c6aw7z13ln3kkvq1-libffi-riscv64-unknown-linux-gnu-3.5.2-dev/include --mandir=/nix/store/vs26nsqhrvrbffwqkn3j1gwc5vx6a79z-libffi-riscv64-unknown-linux-gnu-3.5.2-man/share/man --infodir=/nix/store/i8mvd5dz4af9n9caw3macdaxyiafpri1-libffi-riscv64-unknown-linux-gnu-3.5.2-info/share/info --docdir=/nix/store/psyfz4kvgbk2b8rghdaqfc43p7cq4rgw-libffi-riscv64-unknown-linux-gnu-3.5.2/share/doc/libffi --libdir=/nix/store/psyfz4kvgbk2b8rghdaqfc43p7cq4rgw-libffi-riscv64-unknown-linux-gnu-3.5.2/lib --libexecdir=/nix/store/psyfz4kvgbk2b8rghdaqfc43p7cq4rgw-libffi-riscv64-unknown-linux-gnu-3.5.2/libexec --localedir=/nix/store/psyfz4kvgbk2b8rghdaqfc43p7cq4rgw-libffi-riscv64-unknown-linux-gnu-3.5.2/share/locale --with-gcc-arch=x86-64 --enable-pax_emutramp --build=x86_64-unknown-linux-gnu --host=riscv64-unknown-linux-gnu
checking build system type... x86_64-unknown-linux-gnu
checking host system type... riscv64-unknown-linux-gnu
checking target system type... riscv64-unknown-linux-gnu
continue configure in default builddir "./riscv64-unknown-linux-gnu"
....exec /nix/store/ma3a6d89f561d1lcwpmas1kb21a7ph64-bash-5.3p9/bin/bash .././configure "--srcdir=.." "--enable-builddir=riscv64-unknown-linux-gnu" "linux
gnu"
checking build system type... x86_64-unknown-linux-gnu
checking host system type... riscv64-unknown-linux-gnu
checking target system type... riscv64-unknown-linux-gnu
checking for gsed... sed
checking for a BSD-compatible install... /nix/store/wxyp2n78jmwic5d019s0gzxmncq8q1wl-coreutils-9.11/bin/install -c
checking whether sleep supports fractional seconds... yes
checking filesystem timestamp resolution... 0.01
checking whether build environment is sane... yes
checking for riscv64-unknown-linux-gnu-strip... riscv64-unknown-linux-gnu-strip
checking for a race-free mkdir -p... /nix/store/wxyp2n78jmwic5d019s0gzxmncq8q1wl-coreutils-9.11/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking xargs -n works... yes
checking for riscv64-unknown-linux-gnu-gcc... riscv64-unknown-linux-gnu-gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... yes
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether riscv64-unknown-linux-gnu-gcc accepts -g... yes
checking for riscv64-unknown-linux-gnu-gcc option to enable C11 features... none needed
checking whether riscv64-unknown-linux-gnu-gcc understands -c and -o together... yes
checking whether make supports the include directive... yes (GNU style)
checking dependency style of riscv64-unknown-linux-gnu-gcc... none
checking whether the compiler supports GNU C++... yes
checking whether riscv64-unknown-linux-gnu-g++ accepts -g... yes
checking for riscv64-unknown-linux-gnu-g++ option to enable C++11 features... none needed
checking dependency style of riscv64-unknown-linux-gnu-g++... none
checking dependency style of riscv64-unknown-linux-gnu-gcc... none
checking for grep that handles long lines and -e... /nix/store/pm7g5vi71a5lapyg3n0lx1xnim7lmvpr-gnugrep-3.12/bin/grep
checking for egrep... /nix/store/pm7g5vi71a5lapyg3n0lx1xnim7lmvpr-gnugrep-3.12/bin/grep -E
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/53565pq0mcw7fr48hp8zxqdi52wgf65n-gnused-4.10/bin/sed
checking for fgrep... /nix/store/pm7g5vi71a5lapyg3n0lx1xnim7lmvpr-gnugrep-3.12/bin/grep -F
checking for ld used by riscv64-unknown-linux-gnu-gcc... riscv64-unknown-linux-gnu-ld
checking if the linker (riscv64-unknown-linux-gnu-ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... riscv64-unknown-linux-gnu-nm
checking the name lister (riscv64-unknown-linux-gnu-nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 32768
checking how to convert x86_64-unknown-linux-gnu file names to riscv64-unknown-linux-gnu format... func_convert_file_noop
checking how to convert x86_64-unknown-linux-gnu file names to toolchain format... func_convert_file_noop
checking for riscv64-unknown-linux-gnu-ld option to reload object files... -r
checking for file... file
checking for riscv64-unknown-linux-gnu-objdump... riscv64-unknown-linux-gnu-objdump
checking how to recognize dependent libraries... (cached) pass_all
checking for riscv64-unknown-linux-gnu-dlltool... no
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for riscv64-unknown-linux-gnu-ranlib... riscv64-unknown-linux-gnu-ranlib
checking for riscv64-unknown-linux-gnu-ar... riscv64-unknown-linux-gnu-ar
checking for archiver @FILE support... @
checking for riscv64-unknown-linux-gnu-strip... (cached) riscv64-unknown-linux-gnu-strip
checking command to parse riscv64-unknown-linux-gnu-nm output from riscv64-unknown-linux-gnu-gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/wxyp2n78jmwic5d019s0gzxmncq8q1wl-coreutils-9.11/bin/dd
checking how to truncate binary pipes... /nix/store/wxyp2n78jmwic5d019s0gzxmncq8q1wl-coreutils-9.11/bin/dd bs=4096 count=1
checking for riscv64-unknown-linux-gnu-mt... no
checking for mt... no
checking if : is a manifest tool... no
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for dlfcn.h... yes
checking for objdir... .libs
checking if riscv64-unknown-linux-gnu-gcc supports -fno-rtti -fno-exceptions... no
checking for riscv64-unknown-linux-gnu-gcc option to produce PIC... -fPIC -DPIC
checking if riscv64-unknown-linux-gnu-gcc PIC flag -fPIC -DPIC works... yes
checking if riscv64-unknown-linux-gnu-gcc static flag -static works... no
checking if riscv64-unknown-linux-gnu-gcc supports -c -o file.o... yes
checking if riscv64-unknown-linux-gnu-gcc supports -c -o file.o... (cached) yes
checking whether the riscv64-unknown-linux-gnu-gcc linker (riscv64-unknown-linux-gnu-ld) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking how to run the C++ preprocessor... riscv64-unknown-linux-gnu-g++ -E
checking for ld used by riscv64-unknown-linux-gnu-g++... riscv64-unknown-linux-gnu-ld
checking if the linker (riscv64-unknown-linux-gnu-ld) is GNU ld... yes
checking whether the riscv64-unknown-linux-gnu-g++ linker (riscv64-unknown-linux-gnu-ld) supports shared libraries... yes
checking for riscv64-unknown-linux-gnu-g++ option to produce PIC... -fPIC -DPIC
checking if riscv64-unknown-linux-gnu-g++ PIC flag -fPIC -DPIC works... yes
checking if riscv64-unknown-linux-gnu-g++ static flag -static works... no
checking if riscv64-unknown-linux-gnu-g++ supports -c -o file.o... yes
checking if riscv64-unknown-linux-gnu-g++ supports -c -o file.o... (cached) yes
checking whether the riscv64-unknown-linux-gnu-g++ linker (riscv64-unknown-linux-gnu-ld) supports shared libraries... yes
checking dynamic linker characteristics... (cached) GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking for riscv64-unknown-linux-gnu-readelf... riscv64-unknown-linux-gnu-readelf
checking size of size_t... 8
checking for C compiler vendor... gnu
checking whether the C compiler accepts -fstrict-aliasing... yes
checking whether the C compiler accepts -ffast-math... yes
checking for gcc architecture flag... 
checking whether the C compiler accepts -march=x86-64... no
checking whether the C compiler accepts -mcpu=x86-64... no
checking whether the C compiler accepts -mx86-64... no
checking for gcc architecture flag... unknown
checking whether the C compiler accepts  -O3 -fomit-frame-pointer -fstrict-aliasing -ffast-math... yes
checking CFLAGS for most reasonable warnings... -Wall
checking whether to enable maintainer-specific portions of Makefiles... no
checking for sys/memfd.h... no
checking for memfd_create... yes
checking for memcpy... yes
checking for alloca.h... yes
checking size of double... 8
checking size of long double... 16
checking whether byte ordering is bigendian... no
checking assembler .cfi pseudo-op support... yes
checking whether compiler supports pointer authentication... no
configure: WARNING: EMUTRAMP is experimental only.  Use --enable-pax_emutramp=experimental to enforce.
checking for _ prefix in compiled symbols... no
checking whether the C compiler accepts -fno-lto... yes
checking whether .eh_frame section should be read-only... yes
checking for __attribute__((visibility("hidden")))... yes
checking for shared libgcc... yes
configure: versioning on shared library symbols is gnu
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating include/Makefile
config.status: creating include/ffi.h
config.status: creating Makefile
config.status: creating testsuite/Makefile
config.status: creating man/Makefile
config.status: creating doc/Makefile
config.status: creating libffi.pc
config.status: creating fficonfig.h
config.status: executing buildir commands
config.status: create top_srcdir/Makefile guessed from local Makefile
config.status: build in riscv64-unknown-linux-gnu (HOST=)
config.status: executing depfiles commands
config.status: executing libtool commands
config.status: executing include commands
config.status: executing src commands
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j8 SHELL=/nix/store/ma3a6d89f561d1lcwpmas1kb21a7ph64-bash-5.3p9/bin/bash
MAKE x86_64-pc-linux-gnu : 0 * all-all
make[1]: Entering directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu'
make  all-recursive
make[2]: Entering directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu'
Making all in include
make[3]: Entering directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/include'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/include'
Making all in testsuite
make[3]: Entering directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/testsuite'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/testsuite'
Making all in man
make[3]: Entering directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/man'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/man'
Making all in doc
make[3]: Entering directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/doc'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/doc'
make[3]: Entering directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu'
riscv64-unknown-linux-gnu-gcc -DHAVE_CONFIG_H -I. -I..  -I. -I../include -Iinclude -I../src   -Wall  -O3 -fomit-frame-pointer -fstrict-aliasing -ffast-math -fexceptions -DRISCV -DGENERATE_LIBFFI_MAP \
 -E -x assembler-with-cpp -o libffi.map ../libffi.map.in
/nix/store/ma3a6d89f561d1lcwpmas1kb21a7ph64-bash-5.3p9/bin/bash ./libtool  --tag=CC   --mode=compile riscv64-unknown-linux-gnu-gcc -DHAVE_CONFIG_H -I. -I..  -I. -I../include -Iinclude -I../src   -Wall  -O3 -fomit-frame-pointer -fstrict-aliasing -ffast-math -fexceptions -c -o src/prep_cif.lo ../src/prep_cif.c
/nix/store/ma3a6d89f561d1lcwpmas1kb21a7ph64-bash-5.3p9/bin/bash ./libtool  --tag=CC   --mode=compile riscv64-unknown-linux-gnu-gcc -DHAVE_CONFIG_H -I. -I..  -I. -I../include -Iinclude -I../src   -Wall  -O3 -fomit-frame-pointer -fstrict-aliasing -ffast-math -fexceptions -c -o src/types.lo ../src/types.c
/nix/store/ma3a6d89f561d1lcwpmas1kb21a7ph64-bash-5.3p9/bin/bash ./libtool  --tag=CC   --mode=compile riscv64-unknown-linux-gnu-gcc -DHAVE_CONFIG_H -I. -I..  -I. -I../include -Iinclude -I../src   -Wall  -O3 -fomit-frame-pointer -fstrict-aliasing -ffast-math -fexceptions -c -o src/raw_api.lo ../src/raw_api.c
/nix/store/ma3a6d89f561d1lcwpmas1kb21a7ph64-bash-5.3p9/bin/bash ./libtool  --tag=CC   --mode=compile riscv64-unknown-linux-gnu-gcc -DHAVE_CONFIG_H -I. -I..  -I. -I../include -Iinclude -I../src   -Wall  -O3 -fomit-frame-pointer -fstrict-aliasing -ffast-math -fexceptions -c -o src/java_raw_api.lo ../src/java_raw_api.c
/nix/store/ma3a6d89f561d1lcwpmas1kb21a7ph64-bash-5.3p9/bin/bash ./libtool  --tag=CC   --mode=compile riscv64-unknown-linux-gnu-gcc -DHAVE_CONFIG_H -I. -I..  -I. -I../include -Iinclude -I../src   -Wall  -O3 -fomit-frame-pointer -fstrict-aliasing -ffast-math -fexceptions -c -o src/closures.lo ../src/closures.c
/nix/store/ma3a6d89f561d1lcwpmas1kb21a7ph64-bash-5.3p9/bin/bash ./libtool  --tag=CC   --mode=compile riscv64-unknown-linux-gnu-gcc -DHAVE_CONFIG_H -I. -I..  -I. -I../include -Iinclude -I../src   -Wall  -O3 -fomit-frame-pointer -fstrict-aliasing -ffast-math -fexceptions -c -o src/tramp.lo ../src/tramp.c
/nix/store/ma3a6d89f561d1lcwpmas1kb21a7ph64-bash-5.3p9/bin/bash ./libtool  --tag=CC   --mode=compile riscv64-unknown-linux-gnu-gcc -DHAVE_CONFIG_H -I. -I..  -I. -I../include -Iinclude -I../src   -Wall  -O3 -fomit-frame-pointer -fstrict-aliasing -ffast-math -fexceptions -c -o src/riscv/ffi.lo ../src/riscv/ffi.c
/nix/store/ma3a6d89f561d1lcwpmas1kb21a7ph64-bash-5.3p9/bin/bash ./libtool  --tag=CC   --mode=compile riscv64-unknown-linux-gnu-gcc -DHAVE_CONFIG_H -I. -I..  -I. -I../include -Iinclude -I../src  '-I. -I../include -Iinclude -I../src'  -c -o src/riscv/sysv.lo ../src/riscv/sysv.S
libtool: compile:  riscv64-unknown-linux-gnu-gcc -DHAVE_CONFIG_H -I. -I.. -I. -I../include -Iinclude -I../src -Wall -O3 -fomit-frame-pointer -fstrict-aliasing -ffast-math -fexceptions -c ../src/types.c  -fPIC -DPIC -o src/.libs/types.o
libtool: compile:  riscv64-unknown-linux-gnu-gcc -DHAVE_CONFIG_H -I. -I.. -I. -I../include -Iinclude -I../src -Wall -O3 -fomit-frame-pointer -fstrict-aliasing -ffast-math -fexceptions -c ../src/tramp.c  -fPIC -DPIC -o src/.libs/tramp.o
libtool: compile:  riscv64-unknown-linux-gnu-gcc -DHAVE_CONFIG_H -I. -I.. -I. -I../include -Iinclude -I../src -Wall -O3 -fomit-frame-pointer -fstrict-aliasing -ffast-math -fexceptions -c ../src/java_raw_api.c  -fPIC -DPIC -o src/.libs/java_raw_api.o
libtool: compile:  riscv64-unknown-linux-gnu-gcc -DHAVE_CONFIG_H -I. -I.. -I. -I../include -Iinclude -I../src -Wall -O3 -fomit-frame-pointer -fstrict-aliasing -ffast-math -fexceptions -c ../src/raw_api.c  -fPIC -DPIC -o src/.libs/raw_api.o
libtool: compile:  riscv64-unknown-linux-gnu-gcc -DHAVE_CONFIG_H -I. -I.. -I. -I../include -Iinclude -I../src -Wall -O3 -fomit-frame-pointer -fstrict-aliasing -ffast-math -fexceptions -c ../src/prep_cif.c  -fPIC -DPIC -o src/.libs/prep_cif.o
libtool: compile:  riscv64-unknown-linux-gnu-gcc -DHAVE_CONFIG_H -I. -I.. -I. -I../include -Iinclude -I../src -Wall -O3 -fomit-frame-pointer -fstrict-aliasing -ffast-math -fexceptions -c ../src/closures.c  -fPIC -DPIC -o src/.libs/closures.o
libtool: compile:  riscv64-unknown-linux-gnu-gcc -DHAVE_CONFIG_H -I. -I.. -I. -I../include -Iinclude -I../src -Wall -O3 -fomit-frame-pointer -fstrict-aliasing -ffast-math -fexceptions -c ../src/riscv/ffi.c  -fPIC -DPIC -o src/riscv/.libs/ffi.o
libtool: compile:  riscv64-unknown-linux-gnu-gcc -DHAVE_CONFIG_H -I. -I.. -I. -I../include -Iinclude -I../src "-I. -I../include -Iinclude -I../src" -c ../src/riscv/sysv.S  -fPIC -DPIC -o src/riscv/.libs/sysv.o
[01m[K../src/java_raw_api.c:[m[K In function '[01m[Kffi_java_raw_call[m[K':
[01m[K../src/java_raw_api.c:317:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kffi_java_raw_to_ptrarray[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  317 |   [01;35m[Kffi_java_raw_to_ptrarray[m[K (cif, raw, avalue);
      |   [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[K../src/java_raw_api.c:76:1:[m[K [01;36m[Knote: [m[Kdeclared here
   76 | [01;36m[Kffi_java_raw_to_ptrarray[m[K (ffi_cif *cif, ffi_java_raw *raw, void **args)
      | [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[K../src/java_raw_api.c:[m[K In function '[01m[Kffi_java_translate_args[m[K':
[01m[K../src/java_raw_api.c:328:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kffi_java_raw_size[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  328 |   [01;35m[Kffi_java_raw[m[K *raw = (ffi_java_raw*)alloca (ffi_java_raw_size (cif));
      |   [01;35m[K^~~~~~~~~~~~[m[K
[01m[K../src/java_raw_api.c:45:1:[m[K [01;36m[Knote: [m[Kdeclared here
   45 | [01;36m[Kffi_java_raw_size[m[K (ffi_cif *cif)
      | [01;36m[K^~~~~~~~~~~~~~~~~[m[K
[01m[K../src/java_raw_api.c:331:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kffi_java_ptrarray_to_raw[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  331 |   [01;35m[Kffi_java_ptrarray_to_raw[m[K (cif, avalue, raw);
      |   [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[K../src/java_raw_api.c:157:1:[m[K [01;36m[Knote: [m[Kdeclared here
  157 | [01;36m[Kffi_java_ptrarray_to_raw[m[K (ffi_cif *cif, void **args, ffi_java_raw *raw)
      | [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[K../src/java_raw_api.c:[m[K In function '[01m[Kffi_prep_java_raw_closure[m[K':
[01m[K../src/java_raw_api.c:369:3:[m[K [01;35m[Kwarning: [m[K'[01m[Kffi_prep_java_raw_closure_loc[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  369 |   [01;35m[Kreturn[m[K ffi_prep_java_raw_closure_loc (cl, cif, fun, user_data, cl);
      |   [01;35m[K^~~~~~[m[K
[01m[K../src/java_raw_api.c:337:1:[m[K [01;36m[Knote: [m[Kdeclared here
  337 | [01;36m[Kffi_prep_java_raw_closure_loc[m[K (ffi_java_raw_closure* cl,
      | [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
/nix/store/ma3a6d89f561d1lcwpmas1kb21a7ph64-bash-5.3p9/bin/bash ./libtool  --tag=CC   --mode=link riscv64-unknown-linux-gnu-gcc  -Wall  -O3 -fomit-frame-pointer -fstrict-aliasing -ffast-math -fexceptions   -o libffi_convenience.la  src/prep_cif.lo src/types.lo src/raw_api.lo src/java_raw_api.lo src/closures.lo src/tramp.lo   src/riscv/ffi.lo src/riscv/sysv.lo 
/nix/store/ma3a6d89f561d1lcwpmas1kb21a7ph64-bash-5.3p9/bin/bash ./libtool  --tag=CC   --mode=link riscv64-unknown-linux-gnu-gcc  -Wall  -O3 -fomit-frame-pointer -fstrict-aliasing -ffast-math -fexceptions -no-undefined -version-info `grep -v '^#' ../libtool-version` -Wl,--version-script,libffi.map    -o libffi.la -rpath /nix/store/psyfz4kvgbk2b8rghdaqfc43p7cq4rgw-libffi-riscv64-unknown-linux-gnu-3.5.2/lib src/prep_cif.lo src/types.lo src/raw_api.lo src/java_raw_api.lo src/closures.lo src/tramp.lo  src/riscv/ffi.lo src/riscv/sysv.lo 
libtool: link: riscv64-unknown-linux-gnu-gcc -shared  -fPIC -DPIC  src/.libs/prep_cif.o src/.libs/types.o src/.libs/raw_api.o src/.libs/java_raw_api.o src/.libs/closures.o src/.libs/tramp.o src/riscv/.libs/ffi.o src/riscv/.libs/sysv.o    -O3 -Wl,--version-script -Wl,libffi.map   -Wl,-soname -Wl,libffi.so.8 -o .libs/libffi.so.8.2.0
libtool: link: riscv64-unknown-linux-gnu-ar cr .libs/libffi_convenience.a src/.libs/prep_cif.o src/.libs/types.o src/.libs/raw_api.o src/.libs/java_raw_api.o src/.libs/closures.o src/.libs/tramp.o src/riscv/.libs/ffi.o src/riscv/.libs/sysv.o 
libtool: link: riscv64-unknown-linux-gnu-ranlib .libs/libffi_convenience.a
libtool: link: ( cd ".libs" && rm -f "libffi_convenience.la" && ln -s "../libffi_convenience.la" "libffi_convenience.la" )
libtool: link: (cd ".libs" && rm -f "libffi.so.8" && ln -s "libffi.so.8.2.0" "libffi.so.8")
libtool: link: (cd ".libs" && rm -f "libffi.so" && ln -s "libffi.so.8.2.0" "libffi.so")
libtool: link: ( cd ".libs" && rm -f "libffi.la" && ln -s "../libffi.la" "libffi.la" )
make[3]: Leaving directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu'
make[2]: Leaving directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu'
make[1]: Leaving directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu'
MAKE x86_64-pc-linux-gnu : 0 * all-configured
make[1]: Entering directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu'
make  all-recursive
make[2]: Entering directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu'
Making all in include
make[3]: Entering directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/include'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/include'
Making all in testsuite
make[3]: Entering directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/testsuite'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/testsuite'
Making all in man
make[3]: Entering directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/man'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/man'
Making all in doc
make[3]: Entering directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/doc'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/doc'
make[3]: Entering directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu'
make[3]: Leaving directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu'
make[2]: Leaving directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu'
make[1]: Leaving directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu'
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
install flags: -j8 SHELL=/nix/store/ma3a6d89f561d1lcwpmas1kb21a7ph64-bash-5.3p9/bin/bash pkgconfigdir=/nix/store/fiql1hxnyk801kc7c6aw7z13ln3kkvq1-libffi-riscv64-unknown-linux-gnu-3.5.2-dev/lib/pkgconfig m4datadir=/nix/store/fiql1hxnyk801kc7c6aw7z13ln3kkvq1-libffi-riscv64-unknown-linux-gnu-3.5.2-dev/share/aclocal aclocaldir=/nix/store/fiql1hxnyk801kc7c6aw7z13ln3kkvq1-libffi-riscv64-unknown-linux-gnu-3.5.2-dev/share/aclocal install
MAKE x86_64-pc-linux-gnu : 0 * install
make[1]: Entering directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu'
Making install in include
make[2]: Entering directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/include'
make[3]: Entering directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/include'
make[3]: Nothing to be done for 'install-exec-am'.
 /nix/store/wxyp2n78jmwic5d019s0gzxmncq8q1wl-coreutils-9.11/bin/mkdir -p '/nix/store/fiql1hxnyk801kc7c6aw7z13ln3kkvq1-libffi-riscv64-unknown-linux-gnu-3.5.2-dev/include'
 /nix/store/wxyp2n78jmwic5d019s0gzxmncq8q1wl-coreutils-9.11/bin/install -c -m 644 ffi.h ffitarget.h '/nix/store/fiql1hxnyk801kc7c6aw7z13ln3kkvq1-libffi-riscv64-unknown-linux-gnu-3.5.2-dev/include'
make[3]: Leaving directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/include'
make[2]: Leaving directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/include'
Making install in testsuite
make[2]: Entering directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/testsuite'
make[3]: Entering directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/testsuite'
make[3]: Nothing to be done for 'install-exec-am'.
make[3]: Nothing to be done for 'install-data-am'.
make[3]: Leaving directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/testsuite'
make[2]: Leaving directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/testsuite'
Making install in man
make[2]: Entering directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/man'
make[3]: Entering directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/man'
make[3]: Nothing to be done for 'install-exec-am'.
 /nix/store/wxyp2n78jmwic5d019s0gzxmncq8q1wl-coreutils-9.11/bin/mkdir -p '/nix/store/vs26nsqhrvrbffwqkn3j1gwc5vx6a79z-libffi-riscv64-unknown-linux-gnu-3.5.2-man/share/man/man3'
 /nix/store/wxyp2n78jmwic5d019s0gzxmncq8q1wl-coreutils-9.11/bin/install -c -m 644 ../../man/ffi.3 ../../man/ffi_call.3 ../../man/ffi_prep_cif.3 ../../man/ffi_prep_cif_var.3 '/nix/store/vs26nsqhrvrbffwqkn3j1gwc5vx6a79z-libffi-riscv64-unknown-linux-gnu-3.5.2-man/share/man/man3'
make[3]: Leaving directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/man'
make[2]: Leaving directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/man'
Making install in doc
make[2]: Entering directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/doc'
make[3]: Entering directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/doc'
make[3]: Nothing to be done for 'install-exec-am'.
 /nix/store/wxyp2n78jmwic5d019s0gzxmncq8q1wl-coreutils-9.11/bin/mkdir -p '/nix/store/i8mvd5dz4af9n9caw3macdaxyiafpri1-libffi-riscv64-unknown-linux-gnu-3.5.2-info/share/info'
 /nix/store/wxyp2n78jmwic5d019s0gzxmncq8q1wl-coreutils-9.11/bin/install -c -m 644 ../../doc/libffi.info '/nix/store/i8mvd5dz4af9n9caw3macdaxyiafpri1-libffi-riscv64-unknown-linux-gnu-3.5.2-info/share/info'
make[3]: Leaving directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/doc'
make[2]: Leaving directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu/doc'
make[2]: Entering directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu'
make[3]: Entering directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu'
 /nix/store/wxyp2n78jmwic5d019s0gzxmncq8q1wl-coreutils-9.11/bin/mkdir -p '/nix/store/psyfz4kvgbk2b8rghdaqfc43p7cq4rgw-libffi-riscv64-unknown-linux-gnu-3.5.2/lib'
 /nix/store/wxyp2n78jmwic5d019s0gzxmncq8q1wl-coreutils-9.11/bin/mkdir -p '/nix/store/psyfz4kvgbk2b8rghdaqfc43p7cq4rgw-libffi-riscv64-unknown-linux-gnu-3.5.2/lib/pkgconfig'
 /nix/store/ma3a6d89f561d1lcwpmas1kb21a7ph64-bash-5.3p9/bin/bash ./libtool   --mode=install /nix/store/wxyp2n78jmwic5d019s0gzxmncq8q1wl-coreutils-9.11/bin/install -c   libffi.la '/nix/store/psyfz4kvgbk2b8rghdaqfc43p7cq4rgw-libffi-riscv64-unknown-linux-gnu-3.5.2/lib'
 /nix/store/wxyp2n78jmwic5d019s0gzxmncq8q1wl-coreutils-9.11/bin/install -c -m 644 libffi.pc '/nix/store/psyfz4kvgbk2b8rghdaqfc43p7cq4rgw-libffi-riscv64-unknown-linux-gnu-3.5.2/lib/pkgconfig'
libtool: install: /nix/store/wxyp2n78jmwic5d019s0gzxmncq8q1wl-coreutils-9.11/bin/install -c .libs/libffi.so.8.2.0 /nix/store/psyfz4kvgbk2b8rghdaqfc43p7cq4rgw-libffi-riscv64-unknown-linux-gnu-3.5.2/lib/libffi.so.8.2.0
libtool: install: (cd /nix/store/psyfz4kvgbk2b8rghdaqfc43p7cq4rgw-libffi-riscv64-unknown-linux-gnu-3.5.2/lib && { ln -s -f libffi.so.8.2.0 libffi.so.8 || { rm -f libffi.so.8 && ln -s libffi.so.8.2.0 libffi.so.8; }; })
libtool: install: (cd /nix/store/psyfz4kvgbk2b8rghdaqfc43p7cq4rgw-libffi-riscv64-unknown-linux-gnu-3.5.2/lib && { ln -s -f libffi.so.8.2.0 libffi.so || { rm -f libffi.so && ln -s libffi.so.8.2.0 libffi.so; }; })
libtool: install: /nix/store/wxyp2n78jmwic5d019s0gzxmncq8q1wl-coreutils-9.11/bin/install -c .libs/libffi.lai /nix/store/psyfz4kvgbk2b8rghdaqfc43p7cq4rgw-libffi-riscv64-unknown-linux-gnu-3.5.2/lib/libffi.la
libtool: finish: PATH="/nix/store/9q7x9azffnxhhs8jxz4kd22n5f5qjjzy-patchelf-0.15.2/bin:/nix/store/hixiy9y48dhphsghpjrq1dshkrgp9lff-riscv64-unknown-linux-gnu-gcc-wrapper-15.2.0/bin:/nix/store/ash8j4x639rz1fwb687l0v1yl4fsms4x-riscv64-unknown-linux-gnu-gcc-15.2.0/bin:/nix/store/dc7igknipisj496hhdr4r196sfy8cb3k-glibc-riscv64-unknown-linux-gnu-2.42-67-bin/bin:/nix/store/wxyp2n78jmwic5d019s0gzxmncq8q1wl-coreutils-9.11/bin:/nix/store/gpi1yqhkkhmdr1cg4f5y5gaa4b9lsiks-riscv64-unknown-linux-gnu-binutils-wrapper-2.46/bin:/nix/store/337vfhyfijyfprv39qay4x4qyp6shj5z-riscv64-unknown-linux-gnu-binutils-2.46/bin:/nix/store/wxyp2n78jmwic5d019s0gzxmncq8q1wl-coreutils-9.11/bin:/nix/store/dv958da4010r7klxfvz0bhlj3kr55y6g-findutils-4.10.0/bin:/nix/store/6liqk9g1l4hsvzkj95jjaaf43i1i15q8-diffutils-3.12/bin:/nix/store/53565pq0mcw7fr48hp8zxqdi52wgf65n-gnused-4.10/bin:/nix/store/pm7g5vi71a5lapyg3n0lx1xnim7lmvpr-gnugrep-3.12/bin:/nix/store/sw1yyn3zah6bjzwfhmy3204n9kfnbcz6-gawk-5.4.0/bin:/nix/store/vfd46dyzmvacckm0h5ggdvw8h6zwwh5w-gnutar-1.35/bin:/nix/store/zak3nnrhxwblx9qkrvsq0wpskawz7z1j-gzip-1.14/bin:/nix/store/kz3dbnpxjc984vlpwpgp3sn2j5ib4qq0-bzip2-1.0.8-bin/bin:/nix/store/lcsb4z13bjggs9k8hsmmxjxyhac1jpsw-gnumake-4.4.1/bin:/nix/store/ma3a6d89f561d1lcwpmas1kb21a7ph64-bash-5.3p9/bin:/nix/store/0nxz8ifjwykzkjr32j40dwz7ajpcrji8-patch-2.8/bin:/nix/store/44a9wlcb1mbd6dj6fnr5gsqydji0857c-xz-5.8.3-bin/bin:/nix/store/d9ffslc6lqkq60gsyfw81phja8y0mlbr-file-5.47/bin:/sbin" ldconfig -n /nix/store/psyfz4kvgbk2b8rghdaqfc43p7cq4rgw-libffi-riscv64-unknown-linux-gnu-3.5.2/lib
/build/libffi-3.5.2/riscv64-unknown-linux-gnu/libtool: line 1900: /nix/store/dc7igknipisj496hhdr4r196sfy8cb3k-glibc-riscv64-unknown-linux-gnu-2.42-67-bin/bin/ldconfig: cannot execute binary file: Exec format error
----------------------------------------------------------------------
Libraries have been installed in:
   /nix/store/psyfz4kvgbk2b8rghdaqfc43p7cq4rgw-libffi-riscv64-unknown-linux-gnu-3.5.2/lib

If you ever happen to want to link against installed libraries
in a given directory, LIBDIR, you must either use libtool, and
specify the full pathname of the library, or use the '-LLIBDIR'
flag during linking and do at least one of the following:
   - add LIBDIR to the 'LD_LIBRARY_PATH' environment variable
     during execution
   - add LIBDIR to the 'LD_RUN_PATH' environment variable
     during linking
   - use the '-Wl,-rpath -Wl,LIBDIR' linker flag
   - have your system administrator run these commands:


See any operating system documentation about shared libraries for
more information, such as the ld(1) and ld.so(8) manual pages.
----------------------------------------------------------------------
make[3]: Leaving directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu'
make[2]: Leaving directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu'
make[1]: Leaving directory '/build/libffi-3.5.2/riscv64-unknown-linux-gnu'
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
Moving /nix/store/psyfz4kvgbk2b8rghdaqfc43p7cq4rgw-libffi-riscv64-unknown-linux-gnu-3.5.2/lib/pkgconfig to /nix/store/fiql1hxnyk801kc7c6aw7z13ln3kkvq1-libffi-riscv64-unknown-linux-gnu-3.5.2-dev/lib/pkgconfig
Patching '/nix/store/fiql1hxnyk801kc7c6aw7z13ln3kkvq1-libffi-riscv64-unknown-linux-gnu-3.5.2-dev/lib/pkgconfig/libffi.pc' includedir to output /nix/store/fiql1hxnyk801kc7c6aw7z13ln3kkvq1-libffi-riscv64-unknown-linux-gnu-3.5.2-dev
shrinking RPATHs of ELF executables and libraries in /nix/store/psyfz4kvgbk2b8rghdaqfc43p7cq4rgw-libffi-riscv64-unknown-linux-gnu-3.5.2
shrinking /nix/store/psyfz4kvgbk2b8rghdaqfc43p7cq4rgw-libffi-riscv64-unknown-linux-gnu-3.5.2/lib/libffi.so.8.2.0
checking for references to /build/ in /nix/store/psyfz4kvgbk2b8rghdaqfc43p7cq4rgw-libffi-riscv64-unknown-linux-gnu-3.5.2...
patching script interpreter paths in /nix/store/psyfz4kvgbk2b8rghdaqfc43p7cq4rgw-libffi-riscv64-unknown-linux-gnu-3.5.2
shrinking RPATHs of ELF executables and libraries in /nix/store/fiql1hxnyk801kc7c6aw7z13ln3kkvq1-libffi-riscv64-unknown-linux-gnu-3.5.2-dev
checking for references to /build/ in /nix/store/fiql1hxnyk801kc7c6aw7z13ln3kkvq1-libffi-riscv64-unknown-linux-gnu-3.5.2-dev...
patching script interpreter paths in /nix/store/fiql1hxnyk801kc7c6aw7z13ln3kkvq1-libffi-riscv64-unknown-linux-gnu-3.5.2-dev
shrinking RPATHs of ELF executables and libraries in /nix/store/vs26nsqhrvrbffwqkn3j1gwc5vx6a79z-libffi-riscv64-unknown-linux-gnu-3.5.2-man
checking for references to /build/ in /nix/store/vs26nsqhrvrbffwqkn3j1gwc5vx6a79z-libffi-riscv64-unknown-linux-gnu-3.5.2-man...
gzipping man pages under /nix/store/vs26nsqhrvrbffwqkn3j1gwc5vx6a79z-libffi-riscv64-unknown-linux-gnu-3.5.2-man/share/man/
patching script interpreter paths in /nix/store/vs26nsqhrvrbffwqkn3j1gwc5vx6a79z-libffi-riscv64-unknown-linux-gnu-3.5.2-man
shrinking RPATHs of ELF executables and libraries in /nix/store/i8mvd5dz4af9n9caw3macdaxyiafpri1-libffi-riscv64-unknown-linux-gnu-3.5.2-info
checking for references to /build/ in /nix/store/i8mvd5dz4af9n9caw3macdaxyiafpri1-libffi-riscv64-unknown-linux-gnu-3.5.2-info...
patching script interpreter paths in /nix/store/i8mvd5dz4af9n9caw3macdaxyiafpri1-libffi-riscv64-unknown-linux-gnu-3.5.2-info
```
```
[...]
checking whether the C compiler accepts -march=x86-64... no
checking whether the C compiler accepts -mcpu=x86-64... no
checking whether the C compiler accepts -mx86-64... no
checking for gcc architecture flag... unknown
[...]
```
It's guarded by https://github.com/autoconf-archive/autoconf-archive/blob/ce7e1be1c4b114ba5eb6dfa8b8253f5ca8522c65/m4/ax_gcc_archflag.m4#L243-L267 that will fallback the value of `ax_cv_gcc_archflag` to `unknown` when [`AX_CHECK_COMPILE_FLAG`](https://www.gnu.org/software/autoconf-archive/ax_check_compile_flag.html) fails against `-march`, `-mtune` and `-m` with the given value.
I've switched to the `unknown` value for `--with-gcc-arch` in https://github.com/NixOS/nixpkgs/compare/e8463cac022dac097336f5e83ec7b5cb6a15bfe9..3168b1d724e3dbb4d30cf4a45dec1cff558bc866#diff-11338eb6a725bb2138f7e0c318639d899ee92256ea12fdf429878031d358fd52
