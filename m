From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xonotic-sdl-unwrapped
Date: Tue, 23 Dec 2025 11:30:22 +0000
Message-ID: <473550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473550
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix build nixpkgs/staging-next#xonotic-sdl-unwrapped

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/316845189

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/xkdiwilvg2nw5a41fwmlhwqdsfg1li36-xonotic-0.8.6-source.zip
source root is Xonotic/source/darkplaces
setting SOURCE_DATE_EPOCH to timestamp 1682853752 of file "Xonotic/source/darkplaces/makefile.inc"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
/build/Xonotic/source/d0_blind_id /build/Xonotic/source/darkplaces
checking for a BSD-compatible install... /nix/store/843ahdalwl120986c7ilk5q1c47biyap-coreutils-9.8/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/843ahdalwl120986c7ilk5q1c47biyap-coreutils-9.8/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ISO C89... none needed
checking whether gcc understands -c and -o together... yes
checking whether make supports the include directive... yes (GNU style)
checking dependency style of gcc... gcc3
checking the archiver (ar) interface... ar
checking build system type... aarch64-unknown-linux-gnu
checking host system type... aarch64-unknown-linux-gnu
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/8zwvb1qn84dzl6z798qqsrqpbf0yk1xr-gnused-4.9/bin/sed
checking for grep that handles long lines and -e... /nix/store/8k346zbc6a05mya3j2lqd0shdinxd7s3-gnugrep-3.12/bin/grep
checking for egrep... /nix/store/8k346zbc6a05mya3j2lqd0shdinxd7s3-gnugrep-3.12/bin/grep -E
checking for fgrep... /nix/store/8k346zbc6a05mya3j2lqd0shdinxd7s3-gnugrep-3.12/bin/grep -F
checking for ld used by gcc... ld
checking if the linker (ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 1572864
checking how to convert aarch64-unknown-linux-gnu file names to aarch64-unknown-linux-gnu format... func_convert_file_noop
checking how to convert aarch64-unknown-linux-gnu file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for objdump... objdump
checking how to recognize dependent libraries... (cached) pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for archiver @FILE support... @
checking for strip... strip
checking for ranlib... ranlib
checking command to parse nm output from gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/843ahdalwl120986c7ilk5q1c47biyap-coreutils-9.8/bin/dd
checking how to truncate binary pipes... /nix/store/843ahdalwl120986c7ilk5q1c47biyap-coreutils-9.8/bin/dd bs=4096 count=1
checking for mt... no
checking if : is a manifest tool... no
checking how to run the C preprocessor... gcc -E
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking for dlfcn.h... yes
checking for objdir... .libs
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC -DPIC
checking if gcc PIC flag -fPIC -DPIC works... yes
checking if gcc static flag -static works... no
checking if gcc supports -c -o file.o... yes
checking if gcc supports -c -o file.o... (cached) yes
checking whether the gcc linker (ld) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... yes
checking for explicit_bzero... yes
checking for memset_s... no
checking for library containing __gmpz_init... -lgmp
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating d0_blind_id.pc
config.status: creating d0_rijndael.pc
config.status: executing depfiles commands
config.status: executing libtool commands
/build/Xonotic/source/darkplaces
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
make bin-release \
	DP_MAKE_TARGET=linux DP_SOUND_API=ALSA \
	EXE='darkplaces-dedicated' CFLAGS_FEATURES='' LDFLAGS_COMMON='-lm  -lz -ljpeg   -lrt -ldl' LEVEL=1
make[1]: Entering directory '/build/Xonotic/source/darkplaces'

========== darkplaces-dedicated (release) ==========
make prepare BUILD_DIR=build-obj/release/darkplaces-dedicated
make[2]: Entering directory '/build/Xonotic/source/darkplaces'
mkdir -p build-obj/release/darkplaces-dedicated
cp -f makefile.inc build-obj/release/darkplaces-dedicated/
cp -f makefile build-obj/release/darkplaces-dedicated/
make[2]: Leaving directory '/build/Xonotic/source/darkplaces'
make -C build-obj/release/darkplaces-dedicated darkplaces-dedicated \
	DP_MAKE_TARGET=linux DP_SOUND_API=ALSA \
	CFLAGS='-MMD   -Wall -Wold-style-definition -Wstrict-prototypes -Wsign-compare -Wdeclaration-after-statement -Wmissing-prototypes -DLINK_TO_ZLIB -DLINK_TO_LIBJPEG    -D_FILE_OFFSET_BITS=64 -D__KERNEL_STRICT_NAMES -I../../../    -O3 -fno-strict-aliasing -fno-math-errno -fno-trapping-math '\
	LDFLAGS='-O3 -fno-strict-aliasing -fno-math-errno -fno-trapping-math  -DSVNREVISION=`{ test -d .svn && svnversion; } || { test -d .git && git describe --always; } || echo -` -DBUILDTYPE=release -lm  -lz -ljpeg   -lrt -ldl' LEVEL=2
make[2]: Entering directory '/build/Xonotic/source/darkplaces/build-obj/release/darkplaces-dedicated'
gcc -MMD   -Wall -Wold-style-definition -Wstrict-prototypes -Wsign-compare -Wdeclaration-after-statement -Wmissing-prototypes -DLINK_TO_ZLIB -DLINK_TO_LIBJPEG    -D_FILE_OFFSET_BITS=64 -D__KERNEL_STRICT_NAMES -I../../../    -O3 -fno-strict-aliasing -fno-math-errno -fno-trapping-math  -c ../../../sys_linux.c -o sys_linux.o
gcc -MMD   -Wall -Wold-style-definition -Wstrict-prototypes -Wsign-compare -Wdeclaration-after-statement -Wmissing-prototypes -DLINK_TO_ZLIB -DLINK_TO_LIBJPEG    -D_FILE_OFFSET_BITS=64 -D__KERNEL_STRICT_NAMES -I../../../    -O3 -fno-strict-aliasing -fno-math-errno -fno-trapping-math  -c ../../../vid_null.c -o vid_null.o
gcc -MMD   -Wall -Wold-style-definition -Wstrict-prototypes -Wsign-compare -Wdeclaration-after-statement -Wmissing-prototypes -DLINK_TO_ZLIB -DLINK_TO_LIBJPEG    -D_FILE_OFFSET_BITS=64 -D__KERNEL_STRICT_NAMES -I../../../    -O3 -fno-strict-aliasing -fno-math-errno -fno-trapping-math  -c ../../../thread_null.c -o thread_null.o
gcc -MMD   -Wall -Wold-style-definition -Wstrict-prototypes -Wsign-compare -Wdeclaration-after-statement -Wmissing-prototypes -DLINK_TO_ZLIB -DLINK_TO_LIBJPEG    -D_FILE_OFFSET_BITS=64 -D__KERNEL_STRICT_NAMES -I../../../    -O3 -fno-strict-aliasing -fno-math-errno -fno-trapping-math  -c ../../../snd_null.c -o snd_null.o
gcc -MMD   -Wall -Wold-style-definition -Wstrict-prototypes -Wsign-compare -Wdeclaration-after-statement -Wmissing-prototypes -DLINK_TO_ZLIB -DLINK_TO_LIBJPEG    -D_FILE_OFFSET_BITS=64 -D__KERNEL_STRICT_NAMES -I../../../    -O3 -fno-strict-aliasing -fno-math-errno -fno-trapping-math  -c ../../../bih.c -o bih.o
gcc -MMD   -Wall -Wold-style-definition -Wstrict-prototypes -Wsign-compare -Wdeclaration-after-statement -Wmissing-prototypes -DLINK_TO_ZLIB -DLINK_TO_LIBJPEG    -D_FILE_OFFSET_BITS=64 -D__KERNEL_STRICT_NAMES -I../../../    -O3 -fno-strict-aliasing -fno-math-errno -fno-trapping-math  -c ../../../crypto.c -o crypto.o  
gcc -MMD   -Wall -Wold-style-definition -Wstrict-prototypes -Wsign-compare -Wdeclaration-after-statement -Wmissing-prototypes -DLINK_TO_ZLIB -DLINK_TO_LIBJPEG    -D_FILE_OFFSET_BITS=64 -D__KERNEL_STRICT_NAMES -I../../../    -O3 -fno-strict-aliasing -fno-math-errno -fno-trapping-math  -c ../../../cl_collision.c -o cl_collision.o
gcc -MMD   -Wall -Wold-style-definition -Wstrict-prototypes -Wsign-compare -Wdeclaration-after-statement -Wmissing-prototypes -DLINK_TO_ZLIB -DLINK_TO_LIBJPEG    -D_FILE_OFFSET_BITS=64 -D__KERNEL_STRICT_NAMES -I../../../    -O3 -fno-strict-aliasing -fno-math-errno -fno-trapping-math  -c ../../../cl_dyntexture.c -o cl_dyntexture.o
gcc -MMD   -Wall -Wold-style-definition -Wstrict-prototypes -Wsign-compare -Wdeclaration-after-statement -Wmissing-prototypes -DLINK_TO_ZLIB -DLINK_TO_LIBJPEG    -D_FILE_OFFSET_BITS=64 -D__KERNEL_STRICT_NAMES -I../../../    -O3 -fno-strict-aliasing -fno-math-errno -fno-trapping-math  -c ../../../cl_demo.c -o cl_demo.o
gcc -MMD   -Wall -Wold-style-definition -Wstrict-prototypes -Wsign-compare -Wdeclaration-after-statement -Wmissing-prototypes -DLINK_TO_ZLIB -DLINK_TO_LIBJPEG    -D_FILE_OFFSET_BITS=64 -D__KERNEL_STRICT_NAMES -I../../../    -O3 -fno-strict-aliasing -fno-math-errno -fno-trapping-math  -c ../../../cl_input.c -o cl_input.o
In file included from [01m[K../../../quakedef.h:49[m[K,
                 from [01m[K../../../crypto.c:1[m[K:
[01m[K../../../qtypes.h:9:26:[m[K [01;31m[Kerror: [m[Kcannot use keyword '[01m[Kfalse[m[K' as enumeration constant
    9 | typedef enum qboolean_e {[01;31m[Kfalse[m[K, true} qboolean;
      |                          [01;31m[K^~~~~[m[K
[01m[K../../../qtypes.h:9:26:[m[K [01;36m[Knote: [m[K'[01m[Kfalse[m[K' is a keyword with '[01m[K-std=c23[m[K' onwards
In file included from [01m[K../../../quakedef.h:49[m[K,
                 from [01m[K../../../vid_null.c:20[m[K:
[01m[K../../../qtypes.h:9:26:[m[K [01;31m[Kerror: [m[Kcannot use keyword '[01m[Kfalse[m[K' as enumeration constant
    9 | typedef enum qboolean_e {[01;31m[Kfalse[m[K, true} qboolean;
      |                          [01;31m[K^~~~~[m[K
[01m[K../../../qtypes.h:9:26:[m[K [01;36m[Knote: [m[K'[01m[Kfalse[m[K' is a keyword with '[01m[K-std=c23[m[K' onwards
In file included from [01m[K../../../quakedef.h:49[m[K,
                 from [01m[K../../../cl_demo.c:21[m[K:
[01m[K../../../qtypes.h:9:26:[m[K [01;31m[Kerror: [m[Kcannot use keyword '[01m[Kfalse[m[K' as enumeration constant
    9 | typedef enum qboolean_e {[01;31m[Kfalse[m[K, true} qboolean;
      |                          [01;31m[K^~~~~[m[K
[01m[K../../../qtypes.h:9:26:[m[K [01;36m[Knote: [m[K'[01m[Kfalse[m[K' is a keyword with '[01m[K-std=c23[m[K' onwards
In file included from [01m[K../../../quakedef.h:49[m[K,
                 from [01m[K../../../thread_null.c:1[m[K:
[01m[K../../../qtypes.h:9:26:[m[K [01;31m[Kerror: [m[Kcannot use keyword '[01m[Kfalse[m[K' as enumeration constant
    9 | typedef enum qboolean_e {[01;31m[Kfalse[m[K, true} qboolean;
      |                          [01;31m[K^~~~~[m[K
[01m[K../../../qtypes.h:9:26:[m[K [01;36m[Knote: [m[K'[01m[Kfalse[m[K' is a keyword with '[01m[K-std=c23[m[K' onwards
In file included from [01m[K../../../quakedef.h:49[m[K,
                 from [01m[K../../../cl_dyntexture.c:3[m[K:
[01m[K../../../qtypes.h:9:26:[m[K [01;31m[Kerror: [m[Kcannot use keyword '[01m[Kfalse[m[K' as enumeration constant
    9 | typedef enum qboolean_e {[01;31m[Kfalse[m[K, true} qboolean;
      |                          [01;31m[K^~~~~[m[K
[01m[K../../../qtypes.h:9:26:[m[K [01;36m[Knote: [m[K'[01m[Kfalse[m[K' is a keyword with '[01m[K-std=c23[m[K' onwards
make[2]: *** [makefile.inc:520: cl_demo.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [makefile.inc:520: vid_null.o] Error 1
In file included from [01m[K../../../quakedef.h:49[m[K,
                 from [01m[K../../../cl_collision.c:2[m[K:
[01m[K../../../qtypes.h:9:26:[m[K [01;31m[Kerror: [m[Kcannot use keyword '[01m[Kfalse[m[K' as enumeration constant
    9 | typedef enum qboolean_e {[01;31m[Kfalse[m[K, true} qboolean;
      |                          [01;31m[K^~~~~[m[K
[01m[K../../../qtypes.h:9:26:[m[K [01;36m[Knote: [m[K'[01m[Kfalse[m[K' is a keyword with '[01m[K-std=c23[m[K' onwards
[01m[K../../../cl_dyntexture.c:[m[K In function '[01m[Kcl_finddyntexture[m[K':
[01m[K../../../cl_dyntexture.c:32:21:[m[K [01;35m[Kwarning: [m[Kthe comparison will always evaluate as '[01m[Ktrue[m[K' for the address of '[01m[Kname[m[K' will never be NULL [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Waddress-Waddress]8;;[m[K]
   32 |                 if( [01;35m[Kdyntexture[m[K->name && strcmp( dyntexture->name, name ) == 0 ) {
      |                     [01;35m[K^~~~~~~~~~[m[K
[01m[K../../../cl_dyntexture.c:8:14:[m[K [01;36m[Knote: [m[K'[01m[Kname[m[K' declared here
    8 |         char [01;36m[Kname[m[K[ MAX_QPATH + 32 ];
      |              [01;36m[K^~~~[m[K
make[2]: *** [makefile.inc:520: cl_dyntexture.o] Error 1
In file included from [01m[K../../../quakedef.h:49[m[K,
                 from [01m[K../../../sys_linux.c:15[m[K:
[01m[K../../../qtypes.h:9:26:[m[K [01;31m[Kerror: [m[Kcannot use keyword '[01m[Kfalse[m[K' as enumeration constant
    9 | typedef enum qboolean_e {[01;31m[Kfalse[m[K, true} qboolean;
      |                          [01;31m[K^~~~~[m[K
[01m[K../../../qtypes.h:9:26:[m[K [01;36m[Knote: [m[K'[01m[Kfalse[m[K' is a keyword with '[01m[K-std=c23[m[K' onwards
make[2]: *** [makefile.inc:501: crypto.o] Error 1
[01m[K../../../cl_collision.c:[m[K In function '[01m[KCL_Cache_TraceLineSurfaces[m[K':
[01m[K../../../cl_collision.c:963:22:[m[K [01;35m[Kwarning: [m[Kthe comparison will always evaluate as '[01m[Ktrue[m[K' for the address of '[01m[Kframeblend[m[K' will never be NULL [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Waddress-Waddress]8;;[m[K]
  963 |                 if (([01;35m[Ktouch[m[K->priv.server->frameblend && (touch->priv.server->frameblend[0].lerp != 1.0 || touch->priv.server->frameblend[0].subframe != 0)) || touch->priv.server->skeleton.relativetransforms)
      |                      [01;35m[K^~~~~[m[K
In file included from [01m[K../../../quakedef.h:396[m[K:
[01m[K../../../progs.h:113:22:[m[K [01;36m[Knote: [m[K'[01m[Kframeblend[m[K' declared here
  113 |         frameblend_t [01;36m[Kframeblend[m[K[MAX_FRAMEBLENDS];
      |                      [01;36m[K^~~~~~~~~~[m[K
In file included from [01m[K../../../quakedef.h:49[m[K,
                 from [01m[K../../../snd_null.c:23[m[K:
[01m[K../../../qtypes.h:9:26:[m[K [01;31m[Kerror: [m[Kcannot use keyword '[01m[Kfalse[m[K' as enumeration constant
    9 | typedef enum qboolean_e {[01;31m[Kfalse[m[K, true} qboolean;
      |                          [01;31m[K^~~~~[m[K
[01m[K../../../qtypes.h:9:26:[m[K [01;36m[Knote: [m[K'[01m[Kfalse[m[K' is a keyword with '[01m[K-std=c23[m[K' onwards
make[2]: *** [makefile.inc:520: thread_null.o] Error 1
In file included from [01m[K../../../quakedef.h:49[m[K,
                 from [01m[K../../../cl_input.c:25[m[K:
[01m[K../../../qtypes.h:9:26:[m[K [01;31m[Kerror: [m[Kcannot use keyword '[01m[Kfalse[m[K' as enumeration constant
    9 | typedef enum qboolean_e {[01;31m[Kfalse[m[K, true} qboolean;
      |                          [01;31m[K^~~~~[m[K
[01m[K../../../qtypes.h:9:26:[m[K [01;36m[Knote: [m[K'[01m[Kfalse[m[K' is a keyword with '[01m[K-std=c23[m[K' onwards
make[2]: *** [makefile.inc:520: cl_collision.o] Error 1
make[2]: *** [makefile.inc:520: sys_linux.o] Error 1
make[2]: *** [makefile.inc:520: snd_null.o] Error 1
make[2]: *** [makefile.inc:520: cl_input.o] Error 1
make[2]: Leaving directory '/build/Xonotic/source/darkplaces/build-obj/release/darkplaces-dedicated'
make[1]: *** [makefile.inc:460: bin-release] Error 2
make[1]: Leaving directory '/build/Xonotic/source/darkplaces'
make: *** [makefile.inc:396: sv-release] Error 2
```

### Additional context

_No response_

### System metadata


 - system: `"aarch64-linux"`
 - host os: `Linux 6.17.12, NixOS, 26.05 (Yarara), 26.05.20251222.bc37e2b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.0-pre20251217-dev_32d7c02
System type: aarch64-linux
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yuka/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/yuka/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/yuka/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yuka/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/j3fiv25jhkvjxlllfj0z6ss79zv55ngc-lix-2.95.0-pre20251217-dev_32d7c02/share`
 - nixpkgs: `/nix/store/06r1pjygdm05qx4yc0959zb9wvny1x2g-source`

### Notify maintainers

@umazalakain 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/473550
