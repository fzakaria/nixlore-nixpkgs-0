From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {xorg-server,xvfb}: refactor, move to pkgs/by-name, and rename from xorg.xorgserver
Date: Mon, 06 Oct 2025 05:57:29 +0000
Message-ID: <446052.c3370024932@nixpkgs.nixlore.dev>
In-Reply-To: <446052@nixpkgs.nixlore.dev>
References: <446052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446052#issuecomment-3370024932
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first xorg build fails to find pixman on darwin with the following log:

**Log** (click to expand)
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/w38li0h6p8mk1gg1f3ymwq8pg2rnjv1l-xorg-server-21.1.18.tar.xz
source root is xorg-server-21.1.18
setting SOURCE_DATE_EPOCH to timestamp 1750263980 of file "xorg-server-21.1.18/hw/xwin/winprefsyacc.h"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing libtool script ./ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/jrf8d5wncknvaiy7qxf4mp0i0hy4rqak-bash-5.3p3/bin/sh"
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/anxszsbm159r6ss88jg5xwp6a25x1ky0-xorg-server->
checking for a BSD-compatible install... /nix/store/rjc3vkzrk6xlbmxxchnkcxljkgk0ds2n-coreutils-9.7/bin/install -c
checking whether sleep supports fractional seconds... yes
checking filesystem timestamp resolution... 0.01
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/rjc3vkzrk6xlbmxxchnkcxljkgk0ds2n-coreutils-9.7/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking xargs -n works... yes
checking whether make supports the include directive... yes (GNU style)
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether clang accepts -g... yes
checking for clang option to enable C11 features... none needed
checking whether clang understands -c and -o together... yes
checking dependency style of clang... none
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for wchar.h... yes
checking for minix/config.h... no
checking whether it is safe to define __EXTENSIONS__... yes
checking whether _XOPEN_SOURCE should be defined... no
checking for clang options needed to detect all undeclared functions... none needed
checking whether __clang__ is declared... yes
checking whether __INTEL_COMPILER is declared... no
checking whether __SUNPRO_C is declared... no
checking pkg-config is at least version 0.9.0... yes
checking build system type... aarch64-apple-darwin24.6.0
checking host system type... aarch64-apple-darwin24.6.0
checking for a sed that does not truncate output... /nix/store/s2m77z1wys4h1a5hxakcmmv0vrwnp23i-gnused-4.9/bin/sed
checking if clang supports -Werror=unknown-warning-option... yes
checking if clang supports -Werror=unused-command-line-argument... yes
checking if clang supports -Wall... yes
checking if clang supports -Wpointer-arith... yes
checking if clang supports -Wmissing-declarations... yes
checking if clang supports -Wformat=2... yes
checking if clang supports -Wstrict-prototypes... yes
checking if clang supports -Wmissing-prototypes... yes
checking if clang supports -Wnested-externs... yes
checking if clang supports -Wbad-function-cast... yes
checking if clang supports -Wold-style-definition... yes
checking if clang supports -Wunused... yes
checking if clang supports -Wuninitialized... yes
checking if clang supports -Wshadow... yes
checking if clang supports -Wmissing-noreturn... yes
checking if clang supports -Wmissing-format-attribute... yes
checking if clang supports -Wredundant-decls... yes
checking if clang supports -Wlogical-op... no
checking if clang supports -Werror=implicit... yes
checking if clang supports -Werror=nonnull... yes
checking if clang supports -Werror=init-self... yes
checking if clang supports -Werror=main... yes
checking if clang supports -Werror=missing-braces... yes
checking if clang supports -Werror=sequence-point... yes
checking if clang supports -Werror=return-type... yes
checking if clang supports -Werror=trigraphs... yes
checking if clang supports -Werror=array-bounds... yes
checking if clang supports -Werror=write-strings... yes
checking if clang supports -Werror=address... yes
checking if clang supports -Werror=int-to-pointer-cast... yes
checking if clang supports -Werror=pointer-to-int-cast... yes
checking if clang supports -pedantic... yes
checking if clang supports -Werror... yes
checking if clang supports -Werror=attributes... yes
Package xorg-macros was not found in the pkg-config search path.
Perhaps you should add the directory containing `xorg-macros.pc'
to the PKG_CONFIG_PATH environment variable
No package 'xorg-macros' found
checking for doxygen... no
configure: WARNING: doxygen not found - documentation targets will be skipped
checking for X.Org SGML entities >= 1.8... no
checking whether to build documentation... yes
checking whether to build developer documentation... yes
checking for xmlto... no
configure: WARNING: xmlto not found - documentation targets will be skipped
checking for fop... no
configure: WARNING: fop not found - documentation targets will be skipped
checking for xsltproc... no
configure: WARNING: xsltproc not found - cannot transform XML documents
checking whether to build unit test cases... auto
checking whether the linker accepts -Wl,-wrap,exit... no
checking dependency style of clang... none
checking whether ln -s works... yes
checking how to print strings... printf
checking for a sed that does not truncate output... (cached) /nix/store/s2m77z1wys4h1a5hxakcmmv0vrwnp23i-gnused-4.9/bin/sed
checking for grep that handles long lines and -e... /nix/store/6zq80r7cpsqdh6cj5f0x1f17pi255hdw-gnugrep-3.12/bin/grep
checking for egrep... /nix/store/6zq80r7cpsqdh6cj5f0x1f17pi255hdw-gnugrep-3.12/bin/grep -E
checking for fgrep... /nix/store/6zq80r7cpsqdh6cj5f0x1f17pi255hdw-gnugrep-3.12/bin/grep -F
checking for ld used by clang... ld
checking if the linker (ld) is GNU ld... no
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking the maximum length of command line arguments... 49152
checking how to convert aarch64-apple-darwin24.6.0 file names to aarch64-apple-darwin24.6.0 format... func_convert_file_noop
checking how to convert aarch64-apple-darwin24.6.0 file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for file... file
checking for objdump... objdump
checking how to recognize dependent libraries... (cached) pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for ranlib... ranlib
checking for archiver @FILE support... @
checking for strip... strip
checking command to parse nm output from clang object... ok
checking for sysroot... no
checking for a working dd... /nix/store/rjc3vkzrk6xlbmxxchnkcxljkgk0ds2n-coreutils-9.7/bin/dd
checking how to truncate binary pipes... /nix/store/rjc3vkzrk6xlbmxxchnkcxljkgk0ds2n-coreutils-9.7/bin/dd bs=4096 count=1
checking for mt... no
checking if : is a manifest tool... no
checking for dsymutil... dsymutil
checking for nmedit... no
checking for lipo... lipo
checking for otool... otool
checking for otool64... no
checking for -single_module linker flag... yes
checking for -no_fixup_chains linker flag... yes
checking for -exported_symbols_list linker flag... yes
checking for -force_load linker flag... yes
checking for dlfcn.h... yes
checking for objdir... .libs
checking if clang supports -fno-rtti -fno-exceptions... yes
checking for clang option to produce PIC... -fno-common -DPIC
checking if clang PIC flag -fno-common -DPIC works... yes
checking if clang static flag -static works... no
checking if clang supports -c -o file.o... yes
checking if clang supports -c -o file.o... (cached) yes
checking whether the clang linker (ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin24.6.0 dyld
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking pkg-config is at least version 0.9.0... yes
checking for flex... no
checking for lex... no
checking for bison... no
checking for byacc... no
checking for clang option to enable large file support... none needed
checking how to run the C preprocessor... clang -E
checking for cpp... /nix/store/g7ghqr3yisdrsxmcbry4v6q8dssd81j0-clang-wrapper-21.1.1/bin/cpp
checking if /nix/store/g7ghqr3yisdrsxmcbry4v6q8dssd81j0-clang-wrapper-21.1.1/bin/cpp requires -undef... no
checking if /nix/store/g7ghqr3yisdrsxmcbry4v6q8dssd81j0-clang-wrapper-21.1.1/bin/cpp requires -traditional... yes
checking for dtrace... not_found
checking for dirent.h that defines DIR... yes
checking for library containing opendir... none required
checking for egrep... (cached) /nix/store/6zq80r7cpsqdh6cj5f0x1f17pi255hdw-gnugrep-3.12/bin/grep -E
checking for fcntl.h... yes
checking for stdlib.h... (cached) yes
checking for string.h... (cached) yes
checking for unistd.h... (cached) yes
checking for dlfcn.h... (cached) yes
checking for stropts.h... no
checking for fnmatch.h... yes
checking for sys/mkdev.h... no
checking for sys/sysmacros.h... no
checking for sys/utsname.h... yes
checking for an ANSI C-conforming const... yes
checking for typeof syntax and keyword spelling... typeof
checking whether byte ordering is bigendian... no
checking size of unsigned long... 8
checking for pid_t... yes
checking for dlopen... yes
checking for backtrace... yes
checking for geteuid... yes
checking for getuid... yes
checking for issetugid... yes
checking for getresuid... no
checking for getdtablesize... yes
checking for getifaddrs... yes
checking for getpeereid... yes
checking for getpeerucred... no
checking for getprogname... yes
checking for getzoneid... no
checking for mmap... yes
checking for posix_fallocate... no
checking for seteuid... yes
checking for shmctl64... no
checking for strncasecmp... yes
checking for vasprintf... yes
checking for vsnprintf... yes
checking for walkcontext... no
checking for setitimer... yes
checking for poll... yes
checking for epoll_create1... no
checking for mkostemp... yes
checking for memfd_create... no
checking for sigprocmask... yes
checking for isastream... no
checking for reallocarray... no
checking for strcasecmp... yes
checking for strcasestr... yes
checking for strlcat... yes
checking for strlcpy... yes
checking for strndup... yes
checking for timingsafe_memcmp... no
checking whether program_invocation_short_name is declared... no
checking for egrep -e... (cached) /nix/store/6zq80r7cpsqdh6cj5f0x1f17pi255hdw-gnugrep-3.12/bin/grep -E
checking for SO_PEERCRED in sys/socket.h... no
checking for sqrt in -lm... yes
checking for cbrt... yes
checking for linux/agpgart.h... no
checking for sys/agpio.h... no
checking for sys/agpgart.h... no
checking for linux/fb.h... no
checking for sys/linker.h... no
checking for SYSV IPC... yes
checking for execinfo.h... yes
checking for backtrace in -lc... yes
checking for fallback input driver... 
checking for root directory for font files... Package fontutil was not found in the pkg-config search path.
Perhaps you should add the directory containing `fontutil.pc'
to the PKG_CONFIG_PATH environment variable
No package 'fontutil' found
${datarootdir}/fonts/X11
checking for directory for misc files... ${FONTROOTDIR}/misc
checking for directory for OTF files... ${FONTROOTDIR}/OTF
checking for directory for TTF files... ${FONTROOTDIR}/TTF
checking for directory for Type1 files... ${FONTROOTDIR}/Type1
checking for directory for 75dpi files... ${FONTROOTDIR}/75dpi
checking for directory for 100dpi files... ${FONTROOTDIR}/100dpi
checking for default font path... ${FONTROOTDIR}/misc/,${FONTROOTDIR}/TTF/,${FONTROOTDIR}/OTF/,${FONTROOTDIR}/Type1/,${FONTROOTDI>
checking to see if we can install the Xorg server as root... no
checking if Xtrans should support UNIX socket connections... yes
checking if Xtrans should support TCP socket connections... yes
checking for library containing socket... none required
checking for library containing gethostbyname... none required
checking for getaddrinfo... yes
checking if IPv6 support should be built... yes
checking for struct sockaddr_in.sin_len... yes
checking for socklen_t... yes
checking for struct msghdr.msg_control... yes
checking if Xtrans should support os-specific local connections... no
checking for strcasecmp... (cached) yes
checking for strlcpy... (cached) yes
checking for authdes_seccreate... no
checking for authdes_create... no
checking if Secure RPC authentication ("SUN-DES-1") should be supported... no
checking for pixman-1 >= 0.27.2... no
configure: error: Package requirements (pixman-1 >= 0.27.2) were not met:

No package 'pixman-1' found

Consider adjusting the PKG_CONFIG_PATH environment variable if you
installed software in a non-standard prefix.

Alternatively, you may set the environment variables PIXMAN_CFLAGS
and PIXMAN_LIBS to avoid the need to call pkg-config.
See the pkg-config man page for more details.
```
