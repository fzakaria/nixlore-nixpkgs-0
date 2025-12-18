From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rocmPackages: 6.4.3 -> 7.0.2
Date: Thu, 18 Dec 2025 23:38:49 +0000
Message-ID: <469378.c3672748746@nixpkgs.nixlore.dev>
In-Reply-To: <469378@nixpkgs.nixlore.dev>
References: <469378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469378#issuecomment-3672748746
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I tried to compile comfyui from nixified-ai with this pr I got 
```
; nix log '/nix/store/34dzx05j6v87pgnaiq2zydhqp6y0p1z6-shine-3.1.1.drv'
warning: binary cache 'http://127.0.0.1:12304' is for Nix stores with prefix 'Nix::Store::getStoreDir', not '/nix/store'
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/czj64c1lfqldjv7rgdblvmc2wfa619zk-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: autoreconfPhase
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I m4
aclocal: warning: couldn't open directory 'm4': No such file or directory
autoreconf: configure.ac: tracing
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in '.'.
libtoolize: copying file './ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
libtoolize: copying file 'm4/libtool.m4'
libtoolize: copying file 'm4/ltoptions.m4'
libtoolize: copying file 'm4/ltsugar.m4'
libtoolize: copying file 'm4/ltversion.m4'
libtoolize: copying file 'm4/lt~obsolete.m4'
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: aclocal --force -I m4
autoreconf: running: /nix/store/q1cg0fp1pk6zbfxnx862w6f2zzgn3llw-autoconf-2.72/bin/autoconf --force
configure.ac:6: warning: AC_OUTPUT should be used without arguments.
configure.ac:6: You should run autoupdate.
configure.ac:6: warning: AC_C_BIGENDIAN should be used with AC_CONFIG_HEADERS
autoreconf: configure.ac: not using Autoheader
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:3: installing './compile'
configure.ac:3: installing './config.guess'
configure.ac:3: installing './config.sub'
configure.ac:2: installing './install-sh'
configure.ac:2: installing './missing'
Makefile.am: installing './depcomp'
autoreconf: Leaving directory '.'
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing libtool script ./ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/g5115p6i24kjjkwgwxdsxg01k45gjpbk-bash-5.3p3/bin/sh"
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/pki63mdv0y6drxq0b0cckj24j595db3l-shine-3.1.1
checking for a BSD-compatible install... /nix/store/h3qcfcwxgljkvm1qm68i2mvrsc97b17r-coreutils-9.8/bin/install -c
checking whether sleep supports fractional seconds... yes
checking filesystem timestamp resolution... 0.01
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/h3qcfcwxgljkvm1qm68i2mvrsc97b17r-coreutils-9.8/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking xargs -n works... yes
checking whether UID '1000' is supported by ustar format... yes
checking whether GID '100' is supported by ustar format... yes
checking how to create a ustar tar archive... gnutar
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking how to print strings... printf
checking whether make supports the include directive... yes (GNU style)
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... none needed
checking whether gcc understands -c and -o together... yes
checking dependency style of gcc... none
checking for a sed that does not truncate output... /nix/store/pqbpfggmk41rlswfskrqzwflbfy1apph-gnused-4.9/bin/sed
checking for grep that handles long lines and -e... /nix/store/78qrk4hj44g324xvp58gs868gyk3f1mb-gnugrep-3.12/bin/grep
checking for egrep... /nix/store/78qrk4hj44g324xvp58gs868gyk3f1mb-gnugrep-3.12/bin/grep -E
checking for fgrep... /nix/store/78qrk4hj44g324xvp58gs868gyk3f1mb-gnugrep-3.12/bin/grep -F
checking for ld used by gcc... ld
checking if the linker (ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 1572864
checking how to convert x86_64-pc-linux-gnu file names to x86_64-pc-linux-gnu format... func_convert_file_noop
checking how to convert x86_64-pc-linux-gnu file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for file... file
checking for objdump... objdump
checking how to recognize dependent libraries... (cached) pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for ranlib... ranlib
checking for archiver @FILE support... @
checking for strip... strip
checking command to parse nm output from gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/h3qcfcwxgljkvm1qm68i2mvrsc97b17r-coreutils-9.8/bin/dd
checking how to truncate binary pipes... /nix/store/h3qcfcwxgljkvm1qm68i2mvrsc97b17r-coreutils-9.8/bin/dd bs=4096 count=1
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
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC -DPIC
checking if gcc PIC flag -fPIC -DPIC works... yes
checking if gcc static flag -static works... no
checking if gcc supports -c -o file.o... yes
checking if gcc supports -c -o file.o... (cached) yes
checking whether the gcc linker (ld -m elf_x86_64) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking whether byte ordering is bigendian... no
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating shine.pc
config.status: executing depfiles commands
config.status: executing libtool commands
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/g5115p6i24kjjkwgwxdsxg01k45gjpbk-bash-5.3p3/bin/bash
gcc -DPACKAGE_NAME=\"shine\" -DPACKAGE_TARNAME=\"shine\" -DPACKAGE_VERSION=\"3.1.0\" -DPACKAGE_STRING=\"shine\ 3.1.0\" -DPACKAGE_BUGREPORT=\"savonet-users@lists.sourceforge.net\" -DPACKAGE_URL=\"\" -DPACKAGE=\"shine\" -DVERSION=\"3.1.0\" -DHAVE_STDIO_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DSTDC_HEADERS=1 -DHAVE_DLFCN_H=1 -DLT_OBJDIR=\".libs/\" -I.    -Isrc/lib -g -O2 -funroll-loops -fno-exceptions -Wall -O2 -fsigned-char -c -o src/bin/shineenc-main.o `test -f 'src/bin/main.c' || echo './'`src/bin/main.c
gcc -DPACKAGE_NAME=\"shine\" -DPACKAGE_TARNAME=\"shine\" -DPACKAGE_VERSION=\"3.1.0\" -DPACKAGE_STRING=\"shine\ 3.1.0\" -DPACKAGE_BUGREPORT=\"savonet-users@lists.sourceforge.net\" -DPACKAGE_URL=\"\" -DPACKAGE=\"shine\" -DVERSION=\"3.1.0\" -DHAVE_STDIO_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DSTDC_HEADERS=1 -DHAVE_DLFCN_H=1 -DLT_OBJDIR=\".libs/\" -I.    -Isrc/lib -g -O2 -funroll-loops -fno-exceptions -Wall -O2 -fsigned-char -c -o src/bin/shineenc-wave.o `test -f 'src/bin/wave.c' || echo './'`src/bin/wave.c
/nix/store/g5115p6i24kjjkwgwxdsxg01k45gjpbk-bash-5.3p3/bin/bash ./libtool  --tag=CC   --mode=compile gcc -DPACKAGE_NAME=\"shine\" -DPACKAGE_TARNAME=\"shine\" -DPACKAGE_VERSION=\"3.1.0\" -DPACKAGE_STRING=\"shine\ 3.1.0\" -DPACKAGE_BUGREPORT=\"savonet-users@lists.sourceforge.net\" -DPACKAGE_URL=\"\" -DPACKAGE=\"shine\" -DVERSION=\"3.1.0\" -DHAVE_STDIO_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DSTDC_HEADERS=1 -DHAVE_DLFCN_H=1 -DLT_OBJDIR=\".libs/\" -I.     -g -O2 -funroll-loops -fno-exceptions -Wall -O2 -fsigned-char -c -o src/lib/bitstream.lo src/lib/bitstream.c
libtool: compile:  gcc -DPACKAGE_NAME=\"shine\" -DPACKAGE_TARNAME=\"shine\" -DPACKAGE_VERSION=\"3.1.0\" "-DPACKAGE_STRING=\"shine 3.1.0\"" -DPACKAGE_BUGREPORT=\"savonet-users@lists.sourceforge.net\" -DPACKAGE_URL=\"\" -DPACKAGE=\"shine\" -DVERSION=\"3.1.0\" -DHAVE_STDIO_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DSTDC_HEADERS=1 -DHAVE_DLFCN_H=1 -DLT_OBJDIR=\".libs/\" -I. -g -O2 -funroll-loops -fno-exceptions -Wall -O2 -fsigned-char -c src/lib/bitstream.c  -fPIC -DPIC -o src/lib/.libs/bitstream.o
/nix/store/g5115p6i24kjjkwgwxdsxg01k45gjpbk-bash-5.3p3/bin/bash ./libtool  --tag=CC   --mode=compile gcc -DPACKAGE_NAME=\"shine\" -DPACKAGE_TARNAME=\"shine\" -DPACKAGE_VERSION=\"3.1.0\" -DPACKAGE_STRING=\"shine\ 3.1.0\" -DPACKAGE_BUGREPORT=\"savonet-users@lists.sourceforge.net\" -DPACKAGE_URL=\"\" -DPACKAGE=\"shine\" -DVERSION=\"3.1.0\" -DHAVE_STDIO_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DSTDC_HEADERS=1 -DHAVE_DLFCN_H=1 -DLT_OBJDIR=\".libs/\" -I.     -g -O2 -funroll-loops -fno-exceptions -Wall -O2 -fsigned-char -c -o src/lib/huffman.lo src/lib/huffman.c
libtool: compile:  gcc -DPACKAGE_NAME=\"shine\" -DPACKAGE_TARNAME=\"shine\" -DPACKAGE_VERSION=\"3.1.0\" "-DPACKAGE_STRING=\"shine 3.1.0\"" -DPACKAGE_BUGREPORT=\"savonet-users@lists.sourceforge.net\" -DPACKAGE_URL=\"\" -DPACKAGE=\"shine\" -DVERSION=\"3.1.0\" -DHAVE_STDIO_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DSTDC_HEADERS=1 -DHAVE_DLFCN_H=1 -DLT_OBJDIR=\".libs/\" -I. -g -O2 -funroll-loops -fno-exceptions -Wall -O2 -fsigned-char -c src/lib/huffman.c  -fPIC -DPIC -o src/lib/.libs/huffman.o
/nix/store/g5115p6i24kjjkwgwxdsxg01k45gjpbk-bash-5.3p3/bin/bash ./libtool  --tag=CC   --mode=compile gcc -DPACKAGE_NAME=\"shine\" -DPACKAGE_TARNAME=\"shine\" -DPACKAGE_VERSION=\"3.1.0\" -DPACKAGE_STRING=\"shine\ 3.1.0\" -DPACKAGE_BUGREPORT=\"savonet-users@lists.sourceforge.net\" -DPACKAGE_URL=\"\" -DPACKAGE=\"shine\" -DVERSION=\"3.1.0\" -DHAVE_STDIO_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DSTDC_HEADERS=1 -DHAVE_DLFCN_H=1 -DLT_OBJDIR=\".libs/\" -I.     -g -O2 -funroll-loops -fno-exceptions -Wall -O2 -fsigned-char -c -o src/lib/l3bitstream.lo src/lib/l3bitstream.c
libtool: compile:  gcc -DPACKAGE_NAME=\"shine\" -DPACKAGE_TARNAME=\"shine\" -DPACKAGE_VERSION=\"3.1.0\" "-DPACKAGE_STRING=\"shine 3.1.0\"" -DPACKAGE_BUGREPORT=\"savonet-users@lists.sourceforge.net\" -DPACKAGE_URL=\"\" -DPACKAGE=\"shine\" -DVERSION=\"3.1.0\" -DHAVE_STDIO_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DSTDC_HEADERS=1 -DHAVE_DLFCN_H=1 -DLT_OBJDIR=\".libs/\" -I. -g -O2 -funroll-loops -fno-exceptions -Wall -O2 -fsigned-char -c src/lib/l3bitstream.c  -fPIC -DPIC -o src/lib/.libs/l3bitstream.o
/nix/store/g5115p6i24kjjkwgwxdsxg01k45gjpbk-bash-5.3p3/bin/bash ./libtool  --tag=CC   --mode=compile gcc -DPACKAGE_NAME=\"shine\" -DPACKAGE_TARNAME=\"shine\" -DPACKAGE_VERSION=\"3.1.0\" -DPACKAGE_STRING=\"shine\ 3.1.0\" -DPACKAGE_BUGREPORT=\"savonet-users@lists.sourceforge.net\" -DPACKAGE_URL=\"\" -DPACKAGE=\"shine\" -DVERSION=\"3.1.0\" -DHAVE_STDIO_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DSTDC_HEADERS=1 -DHAVE_DLFCN_H=1 -DLT_OBJDIR=\".libs/\" -I.     -g -O2 -funroll-loops -fno-exceptions -Wall -O2 -fsigned-char -c -o src/lib/l3loop.lo src/lib/l3loop.c
libtool: compile:  gcc -DPACKAGE_NAME=\"shine\" -DPACKAGE_TARNAME=\"shine\" -DPACKAGE_VERSION=\"3.1.0\" "-DPACKAGE_STRING=\"shine 3.1.0\"" -DPACKAGE_BUGREPORT=\"savonet-users@lists.sourceforge.net\" -DPACKAGE_URL=\"\" -DPACKAGE=\"shine\" -DVERSION=\"3.1.0\" -DHAVE_STDIO_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DSTDC_HEADERS=1 -DHAVE_DLFCN_H=1 -DLT_OBJDIR=\".libs/\" -I. -g -O2 -funroll-loops -fno-exceptions -Wall -O2 -fsigned-char -c src/lib/l3loop.c  -fPIC -DPIC -o src/lib/.libs/l3loop.o
src/lib/l3loop.c: In function 'calc_runlen':
src/lib/l3loop.c:452:3: warning: this 'for' clause does not guard... [-Wmisleading-indentation]
  452 |   for ( ; i > 3; i -= 4 )
      |   ^~~
src/lib/l3loop.c:461:5: note: ...this statement, but the latter is misleadingly indented as if it were guarded by the 'for'
  461 |     cod_info->big_values = i>>1;
      |     ^~~~~~~~
/nix/store/g5115p6i24kjjkwgwxdsxg01k45gjpbk-bash-5.3p3/bin/bash ./libtool  --tag=CC   --mode=compile gcc -DPACKAGE_NAME=\"shine\" -DPACKAGE_TARNAME=\"shine\" -DPACKAGE_VERSION=\"3.1.0\" -DPACKAGE_STRING=\"shine\ 3.1.0\" -DPACKAGE_BUGREPORT=\"savonet-users@lists.sourceforge.net\" -DPACKAGE_URL=\"\" -DPACKAGE=\"shine\" -DVERSION=\"3.1.0\" -DHAVE_STDIO_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DSTDC_HEADERS=1 -DHAVE_DLFCN_H=1 -DLT_OBJDIR=\".libs/\" -I.     -g -O2 -funroll-loops -fno-exceptions -Wall -O2 -fsigned-char -c -o src/lib/l3mdct.lo src/lib/l3mdct.c
libtool: compile:  gcc -DPACKAGE_NAME=\"shine\" -DPACKAGE_TARNAME=\"shine\" -DPACKAGE_VERSION=\"3.1.0\" "-DPACKAGE_STRING=\"shine 3.1.0\"" -DPACKAGE_BUGREPORT=\"savonet-users@lists.sourceforge.net\" -DPACKAGE_URL=\"\" -DPACKAGE=\"shine\" -DVERSION=\"3.1.0\" -DHAVE_STDIO_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DSTDC_HEADERS=1 -DHAVE_DLFCN_H=1 -DLT_OBJDIR=\".libs/\" -I. -g -O2 -funroll-loops -fno-exceptions -Wall -O2 -fsigned-char -c src/lib/l3mdct.c  -fPIC -DPIC -o src/lib/.libs/l3mdct.o
src/lib/l3mdct.c:33:6: error: conflicting types for 'shine_mdct_initialise'; have 'void(shine_global_config *)' {aka 'void(struct shine_global_flags *)'}
   33 | void shine_mdct_initialise(shine_global_config *config)
      |      ^~~~~~~~~~~~~~~~~~~~~
In file included from src/lib/l3mdct.c:4:
src/lib/l3mdct.h:4:6: note: previous declaration of 'shine_mdct_initialise' with type 'void(void)'
    4 | void shine_mdct_initialise();
      |      ^~~~~~~~~~~~~~~~~~~~~
make: *** [Makefile:601: src/lib/l3mdct.lo] Error 1
```
