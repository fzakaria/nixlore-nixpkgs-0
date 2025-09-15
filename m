From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: file: build failure with ca-derivations
Date: Mon, 15 Sep 2025 18:01:24 +0000
Message-ID: <443230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443230
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I recently enabled ca-derivations (`nixpkgs.config.contentAddressedByDefault`) and found that I can't rebuild my x86-linux nixos system due to failure to build `file-5.45`.

Hoping this is an appropriate bug submission, as according to [the "call for testers" forum post](https://discourse.nixos.org/t/content-addressed-nix-call-for-testers/12881?u=n8henrie):

> And like above, anything that used to work but doesn’t anymore is probably a bug, so please do submit it!

### Steps to reproduce
```console
$ nix build \
    --print-out-paths \
    --print-build-logs \
    /nix/store/al8k6l718wf38x3l899a6s35xzv2hmra-file-5.45.drv^*
```
### Expected behaviour

Successful build

### Screenshots

_No response_

### Relevant log output
```console
file> Running phase: unpackPhase
file> unpacking source archive /nix/store/v0m59igyinq3qrbx7fibyal1dx5f6rcq-file-5.45.tar.gz
file> source root is file-5.45
file> setting SOURCE_DATE_EPOCH to timestamp 1690487205 of file "file-5.45/tests/Makefile.in"
file> Running phase: patchPhase
file> applying patch /nix/store/kf7fzzm4nz10qaxv9lpjwqqxxgbrz50m-32-bit-time_t.patch
file> patching file src/file.h
file> Running phase: updateAutotoolsGnuConfigScriptsPhase
file> Updating Autotools / GNU config script to a newer upstream version: ./config.sub
file> Updating Autotools / GNU config script to a newer upstream version: ./config.guess
file> Running phase: updateAutotoolsGnuConfigScriptsPhase
file> Updating Autotools / GNU config script to a newer upstream version: ./config.sub
file> Updating Autotools / GNU config script to a newer upstream version: ./config.guess
file> Running phase: configurePhase
file> fixing libtool script ./ltmain.sh
file> ./configure
file> patching script interpreter paths in ./configure
file> ./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/vaj90mas6hnrhza2d1j8d452j1v6xf86-bash-5.3p3/bin/sh"
file> configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/qwjp5bw8alppyw4sr7c2v9dnyph233d2-file-5.45 --bindir=/nix/store/qwjp5bw8alppyw4sr7c2v9dnyph233d2-file-5.45/bin --sbindir=/nix/store/qwjp5bw8a
file> checking for a BSD-compatible install... /nix/store/4ah41pk3qjlr4w6kxhpnrn7s0xlkg20f-coreutils-9.7/bin/install -c
file> checking whether build environment is sane... yes
file> checking for a race-free mkdir -p... /nix/store/4ah41pk3qjlr4w6kxhpnrn7s0xlkg20f-coreutils-9.7/bin/mkdir -p
file> checking for gawk... gawk
file> checking whether make sets $(MAKE)... yes
file> checking whether make supports nested variables... yes
file> checking whether make supports nested variables... (cached) yes
file> checking for builtin ELF support... yes
file> checking for ELF core file support... yes
file> checking for zlib support...
file> checking for bzlib support...
file> checking for xzlib support...
file> checking for zstdlib support...
file> checking for lzlib support...
file> checking for libseccomp support...
file> checking for file formats in man section 5... no
file> checking build system type... x86_64-pc-linux-gnu
file> checking host system type... x86_64-pc-linux-gnu
file> checking for gcc... gcc
file> checking whether the C compiler works... yes
file> checking for C compiler default output file name... a.out
file> checking for suffix of executables...
file> checking whether we are cross compiling... no
file> checking for suffix of object files... o
file> checking whether the compiler supports GNU C... yes
file> checking whether gcc accepts -g... yes
file> checking for gcc option to enable C11 features... none needed
file> checking whether gcc understands -c and -o together... yes
file> checking whether make supports the include directive... yes (GNU style)
file> checking dependency style of gcc... none
file> checking for stdio.h... yes
file> checking for stdlib.h... yes
file> checking for string.h... yes
file> checking for inttypes.h... yes
file> checking for stdint.h... yes
file> checking for strings.h... yes
file> checking for sys/stat.h... yes
file> checking for sys/types.h... yes
file> checking for unistd.h... yes
file> checking for wchar.h... yes
file> checking for minix/config.h... no
file> checking for sys/param.h... yes
file> checking for vfork.h... no
file> checking whether it is safe to define __EXTENSIONS__... yes
file> checking whether _XOPEN_SOURCE should be defined... no
file> checking whether byte ordering is bigendian... no
file> checking whether ln -s works... yes
file> checking how to print strings... printf
file> checking for a sed that does not truncate output... /nix/store/ckcy6jvhmyar87bbmq1a76wr6xqli9am-gnused-4.9/bin/sed
file> checking for grep that handles long lines and -e... /nix/store/7lpcvlswcsb1i2yabqiwxa874z88yd5j-gnugrep-3.12/bin/grep
file> checking for egrep... /nix/store/7lpcvlswcsb1i2yabqiwxa874z88yd5j-gnugrep-3.12/bin/grep -E
file> checking for fgrep... /nix/store/7lpcvlswcsb1i2yabqiwxa874z88yd5j-gnugrep-3.12/bin/grep -F
file> checking for ld used by gcc... ld
file> checking if the linker (ld) is GNU ld... yes
file> checking for BSD- or MS-compatible name lister (nm)... nm
file> checking the name lister (nm) interface... BSD nm
file> checking the maximum length of command line arguments... 1572864
file> checking how to convert x86_64-pc-linux-gnu file names to x86_64-pc-linux-gnu format... func_convert_file_noop
file> checking how to convert x86_64-pc-linux-gnu file names to toolchain format... func_convert_file_noop
file> checking for ld option to reload object files... -r
file> checking for objdump... objdump
file> checking how to recognize dependent libraries... (cached) pass_all
file> checking for dlltool... no
file> checking how to associate runtime and link libraries... printf %s\n
file> checking for archiver @FILE support... @
file> checking for strip... strip
file> checking for ranlib... ranlib
file> checking command to parse nm output from gcc object... ok
file> checking for sysroot... no
file> checking for a working dd... /nix/store/4ah41pk3qjlr4w6kxhpnrn7s0xlkg20f-coreutils-9.7/bin/dd
file> checking how to truncate binary pipes... /nix/store/4ah41pk3qjlr4w6kxhpnrn7s0xlkg20f-coreutils-9.7/bin/dd bs=4096 count=1
file> checking for mt... no
file> checking if : is a manifest tool... no
file> checking for dlfcn.h... yes
file> checking for objdir... .libs
file> checking if gcc supports -fno-rtti -fno-exceptions... no
file> checking for gcc option to produce PIC... -fPIC -DPIC
file> checking if gcc PIC flag -fPIC -DPIC works... yes
file> checking if gcc static flag -static works... no
file> checking if gcc supports -c -o file.o... yes
file> checking if gcc supports -c -o file.o... (cached) yes
file> checking whether the gcc linker (ld -m elf_x86_64) supports shared libraries... yes
file> checking whether -lc should be explicitly linked in... no
file> checking dynamic linker characteristics... GNU/Linux ld.so
file> checking how to hardcode library paths into programs... immediate
file> checking whether stripping libraries is possible... yes
file> checking if libtool supports shared libraries... yes
file> checking whether to build shared libraries... yes
file> checking whether to build static libraries... no
file> checking whether the -Werror option is usable... yes
file> checking for simple visibility declarations... yes
file> checking for sys/mkdev.h... no
file> checking for sys/sysmacros.h... yes
file> checking for sys/wait.h that is POSIX.1 compatible... yes
file> checking for stdint.h... (cached) yes
file> checking for fcntl.h... yes
file> checking for inttypes.h... (cached) yes
file> checking for unistd.h... (cached) yes
file> checking for byteswap.h... yes
file> checking for spawn.h... yes
file> checking for utime.h... yes
file> checking for wchar.h... (cached) yes
file> checking for wctype.h... yes
file> checking for getopt.h... yes
file> checking for err.h... yes
file> checking for xlocale.h... no
file> checking for sys/bswap.h... no
file> checking for sys/mman.h... yes
file> checking for sys/stat.h... (cached) yes
file> checking for sys/types.h... (cached) yes
file> checking for sys/utime.h... no
file> checking for sys/time.h... yes
file> checking for sys/sysmacros.h... (cached) yes
file> checking for sys/ioctl.h... yes
file> checking for zlib.h... yes
file> checking for bzlib.h... no
file> checking for lzma.h... no
file> checking for zstd.h... no
file> checking for zstd_errors.h... no
file> checking for lzlib.h... no
file> checking for sig_t... yes
file> checking for off_t... yes
file> checking for size_t... yes
file> checking for struct stat.st_rdev... yes
file> checking for struct tm.tm_gmtoff... yes
file> checking whether struct tm is in sys/time.h or time.h... time.h
file> checking for gcc options needed to detect all undeclared functions... none needed
file> checking for struct tm.tm_zone... yes
file> checking for tm_zone in struct tm... yes
file> checking whether tzname is declared... yes
file> checking for tzname... yes
file> checking for tm_isdst in struct tm... yes
file> checking whether daylight is declared... yes
file> checking for daylight... yes
file> checking for special C compiler options needed for large files... no
file> checking for _FILE_OFFSET_BITS value needed for large files... no
file> checking for _LARGEFILE_SOURCE value needed for large files... no
file> checking for mbstate_t... yes
file> checking for struct option in getopt... yes
file> checking for pid_t... yes
file> checking for uint8_t... yes
file> checking for uint16_t... yes
file> checking for uint32_t... yes
file> checking for int32_t... yes
file> checking for uint64_t... yes
file> checking for int64_t... yes
file> checking for intptr_t... yes
file> checking for uintptr_t... yes
file> checking for getpagesize... yes
file> checking for fork... yes
file> checking for vfork... yes
file> checking for working mmap... yes
file> checking for working fork... yes
file> checking for working vfork... (cached) yes
file> checking whether mbrtowc and mbstate_t are properly declared... yes
file> checking for gcc compiler warnings... yes
file> checking for strndup... yes
file> checking for mkstemp... yes
file> checking for mkostemp... yes
file> checking for utimes... yes
file> checking for utime... yes
file> checking for wcwidth... yes
file> checking for strtof... yes
file> checking for newlocale... yes
file> checking for uselocale... yes
file> checking for freelocale... yes
file> checking for memmem... yes
file> checking for pipe2... yes
file> checking for posix_spawnp... yes
file> checking for getopt_long... yes
file> checking for asprintf... yes
file> checking for vasprintf... yes
file> checking for strlcpy... yes
file> checking for strlcat... yes
file> checking for getline... yes
file> checking for ctime_r... yes
file> checking for asctime_r... yes
file> checking for localtime_r... yes
file> checking for gmtime_r... yes
file> checking for pread... yes
file> checking for strcasestr... yes
file> checking for fmtcheck... no
file> checking for dprintf... yes
file> checking for gzopen in -lz... yes
file> checking for BZ2_bzCompressInit in -lbz2... no
file> checking for lzma_stream_decoder in -llzma... no
file> checking for ZSTD_createDStream in -lzstd... no
file> checking for LZ_decompress_open in -llz... no
file> checking for seccomp_init in -lseccomp... no
file> checking that generated files are newer than configure... done
file> configure: creating ./config.status
file> config.status: creating Makefile
file> config.status: creating src/Makefile
file> config.status: creating magic/Makefile
file> config.status: creating tests/Makefile
file> config.status: creating doc/Makefile
file> config.status: creating python/Makefile
file> config.status: creating libmagic.pc
file> config.status: creating config.h
file> config.status: executing depfiles commands
file> config.status: executing libtool commands
file> Running phase: buildPhase
file> build flags: -j16 SHELL=/nix/store/vaj90mas6hnrhza2d1j8d452j1v6xf86-bash-5.3p3/bin/bash
file> make  all-recursive
file> make[1]: Entering directory '/build/file-5.45'
file> Making all in src
file> make[2]: Entering directory '/build/file-5.45/src'
file> sed -e "s/X.YY/$(echo 5.45 | tr -d .)/" < ../src/magic.h.in > magic.h
file> make  all-am
file> make[3]: Entering directory '/build/file-5.45/src'
file>   CC       file.o
file>   CC       seccomp.o
file>   CC       buffer.lo
file>   CC       magic.lo
file>   CC       apprentice.lo
file>   CC       softmagic.lo
file>   CC       ascmagic.lo
file>   CC       encoding.lo
file>   CC       compress.lo
file>   CC       is_csv.lo
file>   CC       is_json.lo
file>   CC       is_simh.lo
file>   CC       is_tar.lo
file>   CC       readelf.lo
file>   CC       print.lo
file>   CC       fsmagic.lo
file>   CC       funcs.lo
file>   CC       apptype.lo
file>   CC       der.lo
file>   CC       cdf.lo
file>   CC       cdf_time.lo
file>   CC       readcdf.lo
file>   CC       fmtcheck.lo
file>   CCLD     libmagic.la
file>   CCLD     file
file> make[3]: Leaving directory '/build/file-5.45/src'
file> make[2]: Leaving directory '/build/file-5.45/src'
file> Making all in magic
file> make[2]: Entering directory '/build/file-5.45/magic'
file> ../src/file -C -m magic
file> make[2]: Leaving directory '/build/file-5.45/magic'
file> Making all in tests
file> make[2]: Entering directory '/build/file-5.45/tests'
file> make[2]: Nothing to be done for 'all'.
file> make[2]: Leaving directory '/build/file-5.45/tests'
file> Making all in doc
file> make[2]: Entering directory '/build/file-5.45/doc'
file> sed -e s@__CSECTION__@1@g \
file>     -e s@__FSECTION__@4@g \
file>     -e s@__VERSION__@5.45@g \
file>     -e s@__MAGIC__@/nix/store/qwjp5bw8alppyw4sr7c2v9dnyph233d2-file-5.45/share/misc/magic@g ./libmagic.man > libmagic.3
file> sed -e s@__CSECTION__@1@g \
file>     -e s@__FSECTION__@4@g \
file>     -e s@__VERSION__@5.45@g \
file>     -e s@__MAGIC__@/nix/store/qwjp5bw8alppyw4sr7c2v9dnyph233d2-file-5.45/share/misc/magic@g ./file.man > file.1
file> sed -e s@__CSECTION__@1@g \
file>     -e s@__FSECTION__@4@g \
file>     -e s@__VERSION__@5.45@g \
file>     -e s@__MAGIC__@/nix/store/qwjp5bw8alppyw4sr7c2v9dnyph233d2-file-5.45/share/misc/magic@g ./magic.man > magic.4
file> make[2]: Leaving directory '/build/file-5.45/doc'
file> Making all in python
file> make[2]: Entering directory '/build/file-5.45/python'
file> make[2]: Nothing to be done for 'all'.
file> make[2]: Leaving directory '/build/file-5.45/python'
file> make[2]: Entering directory '/build/file-5.45'
file> make[2]: Leaving directory '/build/file-5.45'
file> make[1]: Leaving directory '/build/file-5.45'
file> Running phase: checkPhase
file> check flags: -j16 SHELL=/nix/store/vaj90mas6hnrhza2d1j8d452j1v6xf86-bash-5.3p3/bin/bash VERBOSE=y check
file> Making check in src
file> make[1]: Entering directory '/build/file-5.45/src'
file> make  check-am
file> make[2]: Entering directory '/build/file-5.45/src'
file> make[2]: Nothing to be done for 'check-am'.
file> make[2]: Leaving directory '/build/file-5.45/src'
file> make[1]: Leaving directory '/build/file-5.45/src'
file> Making check in magic
file> make[1]: Entering directory '/build/file-5.45/magic'
file> make[1]: Nothing to be done for 'check'.
file> make[1]: Leaving directory '/build/file-5.45/magic'
file> Making check in tests
file> make[1]: Entering directory '/build/file-5.45/tests'
file> make  test
file> make[2]: Entering directory '/build/file-5.45/tests'
file>   CC       test-test.o
file>   CCLD     test
file> make[2]: Leaving directory '/build/file-5.45/tests'
file> make  check-local
file> make[2]: Entering directory '/build/file-5.45/tests'
file> set -e; \
file> for i in ../tests/*.testfile; do \
file>   t=${i%%.testfile}; \
file>   echo Running test: $t; \
file>   m=; \
file>   for j in $(eval echo ${t}\*.magic); do \
file>           if [ -f "$j" ]; then \
file>                   if [ -z "$m" ]; then \
file>                           m=$j; \
file>                   else \
file>                           m=$m:$j; \
file>                   fi \
file>           fi \
file>   done; \
file>   if [ -z "$m" ]; then \
file>           m=../magic/magic; \
file>   fi; \
file>   f=-e; \
file>   if [ -f ${t}.flags ]; then \
file>           f=$f$(cat ${t}.flags); \
file>   fi; \
file>   echo TZ=UTC MAGIC=$m ./test $f $i ${t}.result; \
file>   TZ=UTC MAGIC=$m ./test $f $i ${t}.result; \
file> done
file> Running test: ../tests/CVE-2014-1943
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/CVE-2014-1943.testfile ../tests/CVE-2014-1943.result
file> ../tests/CVE-2014-1943.testfile: Apple Driver Map, blocksize 0
file> Running test: ../tests/HWP2016.hwp
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/HWP2016.hwp.testfile ../tests/HWP2016.hwp.result
file> ../tests/HWP2016.hwp.testfile: Hancom HWP (Hangul Word Processor) file, version 5.0
file> Running test: ../tests/HWP2016.hwpx.zip
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/HWP2016.hwpx.zip.testfile ../tests/HWP2016.hwpx.zip.result
file> ../tests/HWP2016.hwpx.zip.testfile: Hancom HWP (Hangul Word Processor) file, HWPX
file> Running test: ../tests/HWP97.hwp
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/HWP97.hwp.testfile ../tests/HWP97.hwp.result
file> ../tests/HWP97.hwp.testfile: Hancom HWP (Hangul Word Processor) file, version 3.0
file> Running test: ../tests/JW07022A.mp3
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/JW07022A.mp3.testfile ../tests/JW07022A.mp3.result
file> ../tests/JW07022A.mp3.testfile: Audio file with ID3 version 2.2.0, contains: MPEG ADTS, layer III, v1, 96 kbps, 44.1 kHz, Monaural
file> Running test: ../tests/android-vdex-1
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/android-vdex-1.testfile ../tests/android-vdex-1.result
file> ../tests/android-vdex-1.testfile: Android vdex file, verifier deps version: 021, dex section version: 002, number of dex files: 4, verifier deps size: 106328
file> Running test: ../tests/android-vdex-2
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/android-vdex-2.testfile ../tests/android-vdex-2.result
file> ../tests/android-vdex-2.testfile: Android vdex file, being processed by dex2oat, verifier deps version: 019, dex section version: 002, number of dex files: 1, verifier deps size: 1016
file> Running test: ../tests/arj
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/arj.testfile ../tests/arj.result
file> ../tests/arj.testfile: ARJ archive data, v11, slash-switched, created 5 1980+48, original name: example_m0.arj, os: Unix
file> Running test: ../tests/bcachefs
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/bcachefs.testfile ../tests/bcachefs.result
file> ../tests/bcachefs.testfile: bcachefs, UUID=46bd306f-80ad-4cd0-af4f-147e7d85f393, label "Label", version 13, min version 13, device 0/UUID=72a60ede-4cb6-4374-aa70-cb38a50af5ef, 1 devices
file> Running test: ../tests/bcachefs2
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/bcachefs2.testfile ../tests/bcachefs2.result
file> ../tests/bcachefs2.testfile: bcachefs, UUID=4fa11b1e-75e6-4210-9167-34e1769c0fe1, label "Label", version 26, min version 26, device 0/UUID=0a3643b7-c515-47f8-a0ea-91fc38d043d1, 1 devices (unclean)
file> Running test: ../tests/cl8m8ocofedso
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/cl8m8ocofedso.testfile ../tests/cl8m8ocofedso.result
file> ../tests/cl8m8ocofedso.testfile: Audio file with ID3 version 2.4.0, contains: MPEG ADTS, layer III, v1, 192 kbps, 44.1 kHz, JntStereo
file> Running test: ../tests/cmd1
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/cmd1.testfile ../tests/cmd1.result
file> ../tests/cmd1.testfile: a /usr/bin/cmd1 script, ASCII text executable
file> Running test: ../tests/cmd2
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/cmd2.testfile ../tests/cmd2.result
file> ../tests/cmd2.testfile: a /usr/bin/cmd2 script, ASCII text executable
file> Running test: ../tests/cmd3
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/cmd3.testfile ../tests/cmd3.result
file> ../tests/cmd3.testfile: a /usr/bin/cmd3 script executable (binary data)
file> Running test: ../tests/cmd4
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/cmd4.testfile ../tests/cmd4.result
file> ../tests/cmd4.testfile: a /usr/bin/cmd4 script executable (binary data)
file> Running test: ../tests/dsd64-dff
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/dsd64-dff.testfile ../tests/dsd64-dff.result
file> ../tests/dsd64-dff.testfile: DSDIFF audio bitstream data, 1 bit, mono, "DSD 64" 2822400 Hz, no compression, ID3 version 2.0.0
file> Running test: ../tests/dsd64-dsf
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/dsd64-dsf.testfile ../tests/dsd64-dsf.result
file> ../tests/dsd64-dsf.testfile: DSF audio bitstream data, 1 bit, mono, "DSD 64" 2822400 Hz, no compression, ID3 version 2.3.0
file> Running test: ../tests/escapevel
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/escapevel.testfile ../tests/escapevel.result
file> ../tests/escapevel.testfile: Zip data (MIME type "application/vnd.nz.gen.geek_central.ti5x"?)
file> Running test: ../tests/ext4
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/ext4.testfile ../tests/ext4.result
file> ../tests/ext4.testfile: Linux rev 1.0 ext4 filesystem data, UUID=d32bbb08-3a76-4510-a064-3045f887dbdf (extents) (64bit) (large files) (huge files)
file> Running test: ../tests/fit-map-data
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/fit-map-data.testfile ../tests/fit-map-data.result
file> ../tests/fit-map-data.testfile: FIT Map data, unit id 65536, serial 3879446968, Sat May 31 10:00:34 2014, manufacturer 1 (garmin), product 1632, type 4 (Activity)
file> Running test: ../tests/gedcom
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/gedcom.testfile ../tests/gedcom.result
file> ../tests/gedcom.testfile: GEDCOM genealogy text version 5.5, ASCII text
file> Running test: ../tests/gpkg-1-zst
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/gpkg-1-zst.testfile ../tests/gpkg-1-zst.result
file> ../tests/gpkg-1-zst.testfile: Gentoo GLEP 78 (GPKG) binary package for "inkscape-1.2.1-r2-1" using zstd compression
file> Running test: ../tests/hddrawcopytool
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/hddrawcopytool.testfile ../tests/hddrawcopytool.result
file> ../tests/hddrawcopytool.testfile: HDD Raw Copy Tool 1.10 - HD model: ST500DM0 02-1BD142 serial: 51D20233A7C0
file> Running test: ../tests/hello-racket_rkt
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/hello-racket_rkt.testfile ../tests/hello-racket_rkt.result
file> ../tests/hello-racket_rkt.testfile: Racket bytecode (version 8.5)
file> Running test: ../tests/issue311docx
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/issue311docx.testfile ../tests/issue311docx.result
file> ../tests/issue311docx.testfile: Microsoft Word 2007+
file> Running test: ../tests/issue359xlsx
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/issue359xlsx.testfile ../tests/issue359xlsx.result
file> ../tests/issue359xlsx.testfile: Microsoft Excel 2007+
file> Running test: ../tests/jpeg-text
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/jpeg-text.testfile ../tests/jpeg-text.result
file> ../tests/jpeg-text.testfile: ASCII text, with no line terminators
file> Running test: ../tests/json1
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/json1.testfile ../tests/json1.result
file> ../tests/json1.testfile: JSON text data
file> Running test: ../tests/json2
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/json2.testfile ../tests/json2.result
file> ../tests/json2.testfile: JSON text data
file> Running test: ../tests/json3
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/json3.testfile ../tests/json3.result
file> ../tests/json3.testfile: JSON text data
file> Running test: ../tests/json4
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/json4.testfile ../tests/json4.result
file> ../tests/json4.testfile: JSON text data
file> Running test: ../tests/json5
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/json5.testfile ../tests/json5.result
file> ../tests/json5.testfile: ASCII text
file> Running test: ../tests/json6
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/json6.testfile ../tests/json6.result
file> ../tests/json6.testfile: JSON text data
file> Running test: ../tests/json7
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/json7.testfile ../tests/json7.result
file> ../tests/json7.testfile: ASCII text
file> Running test: ../tests/json8
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/json8.testfile ../tests/json8.result
file> ../tests/json8.testfile: JSON text data
file> Running test: ../tests/jsonlines1
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/jsonlines1.testfile ../tests/jsonlines1.result
file> ../tests/jsonlines1.testfile: New Line Delimited JSON text data
file> Running test: ../tests/matilde.arm
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/matilde.arm.testfile ../tests/matilde.arm.result
file> ../tests/matilde.arm.testfile: Adaptive Multi-Rate Codec (GSM telephony)
file> Running test: ../tests/multiple
file> TZ=UTC MAGIC=../tests/multiple-A.magic:../tests/multiple-B.magic ./test -ek ../tests/multiple.testfile ../tests/multiple.result
file> Warning: using regular magic file `../tests/multiple-B.magic'
file> ../tests/multiple.testfile: RTF1.0\012- Viva File 2.0\012- ABCD File\012- Test File 1.0, ASCII text, with no line terminators
file> Running test: ../tests/pcjr
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/pcjr.testfile ../tests/pcjr.result
file> ../tests/pcjr.testfile: PCjr Cartridge image
file> Running test: ../tests/pgp-binary-key-v2-phil
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/pgp-binary-key-v2-phil.testfile ../tests/pgp-binary-key-v2-phil.result
file> ../tests/pgp-binary-key-v2-phil.testfile: OpenPGP Public Key Version 2, Created Fri May 21 05:20:00 1993, RSA (Encrypt or Sign, 1024 bits); User ID; Signature; OpenPGP Certificate
file> Running test: ../tests/pgp-binary-key-v3-lutz
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/pgp-binary-key-v3-lutz.testfile ../tests/pgp-binary-key-v3-lutz.result
file> ../tests/pgp-binary-key-v3-lutz.testfile: OpenPGP Public Key Version 3, Created Mon Mar 17 11:14:30 1997, RSA (Encrypt or Sign, 1127 bits); User ID; Signature; OpenPGP Certificate
file> Running test: ../tests/pgp-binary-key-v4-dsa
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/pgp-binary-key-v4-dsa.testfile ../tests/pgp-binary-key-v4-dsa.result
file> ../tests/pgp-binary-key-v4-dsa.testfile: OpenPGP Public Key Version 4, Created Mon Apr  7 22:23:01 1997, DSA (1024 bits); User ID; Signature; OpenPGP Certificate
file> Running test: ../tests/pgp-binary-key-v4-ecc-no-userid-secret
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/pgp-binary-key-v4-ecc-no-userid-secret.testfile ../tests/pgp-binary-key-v4-ecc-no-userid-secret.result
file> ../tests/pgp-binary-key-v4-ecc-no-userid-secret.testfile: OpenPGP Secret Key Version 4, Created Wed Aug 26 20:52:13 2020, EdDSA; Signature; Secret Subkey; OpenPGP Certificate
file> Running test: ../tests/pgp-binary-key-v4-ecc-secret-key
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/pgp-binary-key-v4-ecc-secret-key.testfile ../tests/pgp-binary-key-v4-ecc-secret-key.result
file> ../tests/pgp-binary-key-v4-ecc-secret-key.testfile: OpenPGP Secret Key Version 4, Created Sat Aug 22 14:07:46 2020, EdDSA; User ID; Signature; OpenPGP Certificate
file> Running test: ../tests/pgp-binary-key-v4-rsa-key
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/pgp-binary-key-v4-rsa-key.testfile ../tests/pgp-binary-key-v4-rsa-key.result
file> ../tests/pgp-binary-key-v4-rsa-key.testfile: OpenPGP Secret Key Version 4, Created Sat Aug 22 14:05:57 2020, RSA (Encrypt or Sign, 3072 bits); User ID; Signature; OpenPGP Certificate
file> Running test: ../tests/pgp-binary-key-v4-rsa-no-userid-secret
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/pgp-binary-key-v4-rsa-no-userid-secret.testfile ../tests/pgp-binary-key-v4-rsa-no-userid-secret.result
file> ../tests/pgp-binary-key-v4-rsa-no-userid-secret.testfile: OpenPGP Secret Key Version 4, Created Sat Aug 22 20:13:52 2020, RSA (Encrypt or Sign, 3072 bits); Signature; Secret Subkey; OpenPGP Certificate
file> Running test: ../tests/pgp-binary-key-v4-rsa-secret-key
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/pgp-binary-key-v4-rsa-secret-key.testfile ../tests/pgp-binary-key-v4-rsa-secret-key.result
file> ../tests/pgp-binary-key-v4-rsa-secret-key.testfile: OpenPGP Secret Key Version 4, Created Sat Aug 22 14:05:57 2020, RSA (Encrypt or Sign, 3072 bits); User ID; Signature; OpenPGP Certificate
file> Running test: ../tests/pnm1
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/pnm1.testfile ../tests/pnm1.result
file> ../tests/pnm1.testfile: Netpbm image data, size = 2 x 2, greymap, ASCII text
file> Running test: ../tests/pnm2
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/pnm2.testfile ../tests/pnm2.result
file> ../tests/pnm2.testfile: Netpbm image data, size = 2 x 2, rawbits, greymap
file> Running test: ../tests/pnm3
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/pnm3.testfile ../tests/pnm3.result
file> ../tests/pnm3.testfile: Netpbm image data, size = 10 x 20, pixmap, ASCII text
file> Running test: ../tests/regex-eol
file> TZ=UTC MAGIC=../tests/regex-eol.magic ./test -e ../tests/regex-eol.testfile ../tests/regex-eol.result
file> ../tests/regex-eol.testfile: Ansible Vault text, version 1.1, using AES256 encryption
file> Running test: ../tests/registry-pol
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/registry-pol.testfile ../tests/registry-pol.result
file> ../tests/registry-pol.testfile: Group Policy Registry Policy, Version=1
file> Running test: ../tests/uf2
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/uf2.testfile ../tests/uf2.result
file> ../tests/uf2.testfile: UF2 firmware image, family ESP32-S2, address 00000000, 4829 total blocks
file> Running test: ../tests/xclbin
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/xclbin.testfile ../tests/xclbin.result
file> ../tests/xclbin.testfile: AMD/Xilinx accelerator AXLF (xclbin) file, 46226070 bytes, created Fri Mar 25 00:51:37 2022, shell "xilinx_u55c_gen3x16_xdma_3_202210_1", uuid e106e953-cf90-4024-e075-282d1a7d820b, 11 sections
file> Running test: ../tests/zstd-v0.2-FF
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/zstd-v0.2-FF.testfile ../tests/zstd-v0.2-FF.result
file> ../tests/zstd-v0.2-FF.testfile: Zstandard compressed data (v0.2)
file> Running test: ../tests/zstd-v0.3-FF
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/zstd-v0.3-FF.testfile ../tests/zstd-v0.3-FF.result
file> ../tests/zstd-v0.3-FF.testfile: Zstandard compressed data (v0.3)
file> Running test: ../tests/zstd-v0.4-FF
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/zstd-v0.4-FF.testfile ../tests/zstd-v0.4-FF.result
file> ../tests/zstd-v0.4-FF.testfile: Zstandard compressed data (v0.4)
file> Running test: ../tests/zstd-v0.5-FF
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/zstd-v0.5-FF.testfile ../tests/zstd-v0.5-FF.result
file> ../tests/zstd-v0.5-FF.testfile: Zstandard compressed data (v0.5)
file> Running test: ../tests/zstd-v0.6-FF
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/zstd-v0.6-FF.testfile ../tests/zstd-v0.6-FF.result
file> ../tests/zstd-v0.6-FF.testfile: Zstandard compressed data (v0.6)
file> Running test: ../tests/zstd-v0.7-21
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/zstd-v0.7-21.testfile ../tests/zstd-v0.7-21.result
file> ../tests/zstd-v0.7-21.testfile: Zstandard compressed data (v0.7), Dictionary ID: 1
file> Running test: ../tests/zstd-v0.7-22
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/zstd-v0.7-22.testfile ../tests/zstd-v0.7-22.result
file> ../tests/zstd-v0.7-22.testfile: Zstandard compressed data (v0.7), Dictionary ID: 513
file> Running test: ../tests/zstd-v0.8-01
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/zstd-v0.8-01.testfile ../tests/zstd-v0.8-01.result
file> ../tests/zstd-v0.8-01.testfile: Zstandard compressed data (v0.8+), Dictionary ID: 2
file> Running test: ../tests/zstd-v0.8-02
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/zstd-v0.8-02.testfile ../tests/zstd-v0.8-02.result
file> ../tests/zstd-v0.8-02.testfile: Zstandard compressed data (v0.8+), Dictionary ID: 770
file> Running test: ../tests/zstd-v0.8-03
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/zstd-v0.8-03.testfile ../tests/zstd-v0.8-03.result
file> ../tests/zstd-v0.8-03.testfile: Zstandard compressed data (v0.8+), Dictionary ID: 84148994
file> Running test: ../tests/zstd-v0.8-16
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/zstd-v0.8-16.testfile ../tests/zstd-v0.8-16.result
file> ../tests/zstd-v0.8-16.testfile: Zstandard compressed data (v0.8+), Dictionary ID: 770
file> Running test: ../tests/zstd-v0.8-20
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/zstd-v0.8-20.testfile ../tests/zstd-v0.8-20.result
file> ../tests/zstd-v0.8-20.testfile: Zstandard compressed data (v0.8+), Dictionary ID: None
file> Running test: ../tests/zstd-v0.8-21
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/zstd-v0.8-21.testfile ../tests/zstd-v0.8-21.result
file> ../tests/zstd-v0.8-21.testfile: Zstandard compressed data (v0.8+), Dictionary ID: 1
file> Running test: ../tests/zstd-v0.8-22
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/zstd-v0.8-22.testfile ../tests/zstd-v0.8-22.result
file> ../tests/zstd-v0.8-22.testfile: Zstandard compressed data (v0.8+), Dictionary ID: 513
file> Running test: ../tests/zstd-v0.8-23
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/zstd-v0.8-23.testfile ../tests/zstd-v0.8-23.result
file> ../tests/zstd-v0.8-23.testfile: Zstandard compressed data (v0.8+), Dictionary ID: 67305985
file> Running test: ../tests/zstd-v0.8-F4
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/zstd-v0.8-F4.testfile ../tests/zstd-v0.8-F4.result
file> ../tests/zstd-v0.8-F4.testfile: Zstandard compressed data (v0.8+), Dictionary ID: None
file> Running test: ../tests/zstd-v0.8-FF
file> TZ=UTC MAGIC=../magic/magic ./test -e ../tests/zstd-v0.8-FF.testfile ../tests/zstd-v0.8-FF.result
file> ../tests/zstd-v0.8-FF.testfile: Zstandard compressed data (v0.8+), Dictionary ID: 67305985
file> make[2]: Leaving directory '/build/file-5.45/tests'
file> make[1]: Leaving directory '/build/file-5.45/tests'
file> Making check in doc
file> make[1]: Entering directory '/build/file-5.45/doc'
file> make[1]: Nothing to be done for 'check'.
file> make[1]: Leaving directory '/build/file-5.45/doc'
file> Making check in python
file> make[1]: Entering directory '/build/file-5.45/python'
file> make[1]: Nothing to be done for 'check'.
file> make[1]: Leaving directory '/build/file-5.45/python'
file> make[1]: Entering directory '/build/file-5.45'
file> make[1]: Leaving directory '/build/file-5.45'
file> Running phase: installPhase
file> install flags: -j16 SHELL=/nix/store/vaj90mas6hnrhza2d1j8d452j1v6xf86-bash-5.3p3/bin/bash pkgconfigdir=/nix/store/9cy25s6av1jalrf8h6v0438n3rddap6a-file-5.45-dev/lib/pkgconfig m4datadir=/nix/store/9cy25s6av1jalrf8h6v0438n3rddap6a-file-5.45-dev/share/aclocal aclocaldir=/nix/store/9cy25s6av1jalrf8h6v0438n3rddap6a-file-5.45-dev/share/aclocal install
file> Making install in src
file> make[1]: Entering directory '/build/file-5.45/src'
file> make  install-am
file> make[2]: Entering directory '/build/file-5.45/src'
file> make[3]: Entering directory '/build/file-5.45/src'
file>  /nix/store/4ah41pk3qjlr4w6kxhpnrn7s0xlkg20f-coreutils-9.7/bin/mkdir -p '/nix/store/qwjp5bw8alppyw4sr7c2v9dnyph233d2-file-5.45/lib'
file>  /nix/store/4ah41pk3qjlr4w6kxhpnrn7s0xlkg20f-coreutils-9.7/bin/mkdir -p '/nix/store/9cy25s6av1jalrf8h6v0438n3rddap6a-file-5.45-dev/include'
file>  /nix/store/vaj90mas6hnrhza2d1j8d452j1v6xf86-bash-5.3p3/bin/bash ../libtool   --mode=install /nix/store/4ah41pk3qjlr4w6kxhpnrn7s0xlkg20f-coreutils-9.7/bin/install -c   libmagic.la '/nix/store/qwjp5bw8alppyw4sr7c2v9dnyph233d2-file-5.45/lib'
file>  /nix/store/4ah41pk3qjlr4w6kxhpnrn7s0xlkg20f-coreutils-9.7/bin/install -c -m 644 magic.h '/nix/store/9cy25s6av1jalrf8h6v0438n3rddap6a-file-5.45-dev/include'
file> libtool: install: /nix/store/4ah41pk3qjlr4w6kxhpnrn7s0xlkg20f-coreutils-9.7/bin/install -c .libs/libmagic.so.1.0.0 /nix/store/qwjp5bw8alppyw4sr7c2v9dnyph233d2-file-5.45/lib/libmagic.so.1.0.0
file> install: cannot remove '/nix/store/qwjp5bw8alppyw4sr7c2v9dnyph233d2-file-5.45/lib/libmagic.so.1.0.0': Permission denied
file> make[3]: *** [Makefile:467: install-libLTLIBRARIES] Error 1
file> make[3]: Leaving directory '/build/file-5.45/src'
file> make[2]: *** [Makefile:709: install-am] Error 2
file> make[2]: Leaving directory '/build/file-5.45/src'
file> make[1]: *** [Makefile:702: install] Error 2
file> make[1]: Leaving directory '/build/file-5.45/src'
file> make: *** [Makefile:464: install-recursive] Error 1
error: builder for '/nix/store/al8k6l718wf38x3l899a6s35xzv2hmra-file-5.45.drv' failed with exit code 2;
       last 25 log lines:
       > make[1]: Entering directory '/build/file-5.45/python'
       > make[1]: Nothing to be done for 'check'.
       > make[1]: Leaving directory '/build/file-5.45/python'
       > make[1]: Entering directory '/build/file-5.45'
       > make[1]: Leaving directory '/build/file-5.45'
       > Running phase: installPhase
       > install flags: -j16 SHELL=/nix/store/vaj90mas6hnrhza2d1j8d452j1v6xf86-bash-5.3p3/bin/bash pkgconfigdir=/nix/store/9cy25s6av1jalrf8h6v0438n3rddap6a-file-5.45-dev/lib/pkgconfig m4datadir=/nix/store/9cy25s6av1jalrf8h6v0438n3rddap6a-file-5.45-dev/share/aclocal aclocaldir=/nix/store/9cy25s6av1jalrf8h6v0438n3rddap6a-file-5.45-dev/share/aclocal install
       > Making install in src
       > make[1]: Entering directory '/build/file-5.45/src'
       > make  install-am
       > make[2]: Entering directory '/build/file-5.45/src'
       > make[3]: Entering directory '/build/file-5.45/src'
       >  /nix/store/4ah41pk3qjlr4w6kxhpnrn7s0xlkg20f-coreutils-9.7/bin/mkdir -p '/nix/store/qwjp5bw8alppyw4sr7c2v9dnyph233d2-file-5.45/lib'
       >  /nix/store/4ah41pk3qjlr4w6kxhpnrn7s0xlkg20f-coreutils-9.7/bin/mkdir -p '/nix/store/9cy25s6av1jalrf8h6v0438n3rddap6a-file-5.45-dev/include'
       >  /nix/store/vaj90mas6hnrhza2d1j8d452j1v6xf86-bash-5.3p3/bin/bash ../libtool   --mode=install /nix/store/4ah41pk3qjlr4w6kxhpnrn7s0xlkg20f-coreutils-9.7/bin/install -c   libmagic.la '/nix/store/qwjp5bw8alppyw4sr7c2v9dnyph233d2-file-5.45/lib'
       >  /nix/store/4ah41pk3qjlr4w6kxhpnrn7s0xlkg20f-coreutils-9.7/bin/install -c -m 644 magic.h '/nix/store/9cy25s6av1jalrf8h6v0438n3rddap6a-file-5.45-dev/include'
       > libtool: install: /nix/store/4ah41pk3qjlr4w6kxhpnrn7s0xlkg20f-coreutils-9.7/bin/install -c .libs/libmagic.so.1.0.0 /nix/store/qwjp5bw8alppyw4sr7c2v9dnyph233d2-file-5.45/lib/libmagic.so.1.0.0
       > install: cannot remove '/nix/store/qwjp5bw8alppyw4sr7c2v9dnyph233d2-file-5.45/lib/libmagic.so.1.0.0': Permission denied
       > make[3]: *** [Makefile:467: install-libLTLIBRARIES] Error 1
       > make[3]: Leaving directory '/build/file-5.45/src'
       > make[2]: *** [Makefile:709: install-am] Error 2
       > make[2]: Leaving directory '/build/file-5.45/src'
       > make[1]: *** [Makefile:702: install] Error 2
       > make[1]: Leaving directory '/build/file-5.45/src'
       > make: *** [Makefile:464: install-recursive] Error 1
       For full logs, run:
         nix log /nix/store/al8k6l718wf38x3l899a6s35xzv2hmra-file-5.45.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11.20250913.c23193b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `""`
 - nixpkgs: `/nix/store/lvwgkdy9nrki8qcrdsqnpfrk7562m1dc-source`

### Notify maintainers

@doronbehar

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/443230
