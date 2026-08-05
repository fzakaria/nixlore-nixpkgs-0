From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: add `doc` & `man` outputs
Date: Wed, 05 Aug 2026 23:44:27 +0000
Message-ID: <530122.c5198655869@nixpkgs.nixlore.dev>
In-Reply-To: <530122@nixpkgs.nixlore.dev>
References: <530122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530122#issuecomment-5198655869
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how to feel about splitting the outputs as they are both very small in size. Generally outputs seem to be splitt when they become too large. I could be a bit outdated on that one though + there shouldn't really be any disadvantages of splitting them.
The other changes seem mostly good, although setting `strictDeps` is currently breaking the build on `darwin` which is definitely a blocker.

Logs
```log
structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/9vyxzg1z432bgsrh7di12lvrndbcj8dn-fontconfig-2.18.1.tar.xz
source root is fontconfig-2.18.1
setting SOURCE_DATE_EPOCH to timestamp 1780401549 of file "fontconfig-2.18.1/test/Makefile.in"
Running phase: patchPhase
patching script interpreter paths in doc/check-whitespace-in-args.py doc/check-missing-doc.py
doc/check-whitespace-in-args.py: interpreter directive changed from "#! /usr/bin/env python3" to "/nix/store/0788rbnl2p558jnyjlm2s2f9r5sxpq3h-python3-3.14.6/bin/python3"
doc/check-missing-doc.py: interpreter directive changed from "#! /usr/bin/env python3" to "/nix/store/0788rbnl2p558jnyjlm2s2f9r5sxpq3h-python3-3.14.6/bin/python3"
Running phase: autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: running: autopoint --force
Copying file m4/extern-inline.m4
autoreconf: running: aclocal --force -I m4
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
autoreconf: configure.ac: not running autopoint a second time
autoreconf: running: aclocal --force -I m4
autoreconf: running: /nix/store/49mnmsnra2vh5hd113v80wwhg022bx8r-autoconf-2.73/bin/autoconf --force
configure.ac:189: warning: The macro 'AC_TRY_COMPILE' is obsolete.
configure.ac:189: You should run autoupdate.
./lib/autoconf/general.m4:2903: AC_TRY_COMPILE is expanded from...
lib/m4sugar/m4sh.m4:689: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:696: AS_IF is expanded from...
./lib/autoconf/general.m4:2305: AC_CACHE_VAL is expanded from...
m4/ax_create_stdint_h.m4:134: AX_CREATE_STDINT_H is expanded from...
configure.ac:189: the top level
autoreconf: running: /nix/store/49mnmsnra2vh5hd113v80wwhg022bx8r-autoconf-2.73/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:45: installing './compile'
configure.ac:37: installing './missing'
fc-cache/Makefile.am: installing './depcomp'
test/Makefile.am:74: warning: variable 'test_crbug1004254_LDADD' is defined but no program or
test/Makefile.am:74: library has 'test_crbug1004254' as canonical name (possible typo)
autoreconf: configure.ac: not running make: --make not given
autoreconf: Leaving directory '.'
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
fixing libtool script ./ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/n51n6xlxqwf2i95k5v6pi4z1862ikfg5-bash-5.3p15/bin/sh"
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/iic59m80s8n5bx2px4yjrh2h9k6fb2a5-fontconfig-2.18.1 --bindir=/nix/store/8bc4534p7zhjkymgnajb0i84cgcyh4if-fontconfig-2.18.1-bin/bin --sbindir=/nix/store/8bc4534p7zhjkymgnajb0i84cgcyh4if-fontconfig-2.18.1-bin/sbin --includedir=/nix/store/dp3ywm3a1z9xrlb0hbh3xr3w90rnh267-fontconfig-2.18.1-dev/include --mandir=/nix/store/lil9avwb263lppzhyccxqb1pisvb1jnw-fontconfig-2.18.1-man/share/man --infodir=/nix/store/8bc4534p7zhjkymgnajb0i84cgcyh4if-fontconfig-2.18.1-bin/share/info --docdir=/nix/store/l3p8npi8k9c81m73jlxwqcp6wyqfv2r3-fontconfig-2.18.1-doc/share/doc/fontconfig --libdir=/nix/store/nwz785g6hav31sphpqcy7h9mhjq2g4dm-fontconfig-2.18.1-lib/lib --libexecdir=/nix/store/nwz785g6hav31sphpqcy7h9mhjq2g4dm-fontconfig-2.18.1-lib/libexec --localedir=/nix/store/nwz785g6hav31sphpqcy7h9mhjq2g4dm-fontconfig-2.18.1-lib/share/locale --sysconfdir=/etc --with-arch=aarch64 --with-cache-dir=/var/cache/fontconfig --with-default-fonts=/nix/store/d2dvrr18p9xd2s6bp874nndqv4jgdmhc-dejavu-fonts-minimal-2.37
checking for a BSD-compatible install... /nix/store/h4pzlycrx2dp24ga9zvx9dj7zlw5qbki-coreutils-9.11/bin/install -c
checking whether sleep supports fractional seconds... yes
checking filesystem timestamp resolution... 0.01
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/h4pzlycrx2dp24ga9zvx9dj7zlw5qbki-coreutils-9.11/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking xargs -n works... yes
checking whether UID '360' is supported by ustar format... yes
checking whether GID '350' is supported by ustar format... yes
checking how to create a ustar tar archive... gnutar
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether clang accepts -g... yes
checking for clang option to enable C23 features... -std=gnu23
checking whether clang -std=gnu23 understands -c and -o together... yes
checking whether make supports the include directive... yes (GNU style)
checking dependency style of clang -std=gnu23... none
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
checking for sys/param.h... yes
checking whether it is safe to define __EXTENSIONS__... yes
checking whether _XOPEN_SOURCE should be defined... no
checking for clang -std=gnu23 option to support large files... none needed
checking whether ln -s works... yes
checking whether make sets $(MAKE)... (cached) yes
checking pkg-config is at least version 0.9.0... yes
checking for a Python interpreter with version >= 3... python
checking for python... /nix/store/0788rbnl2p558jnyjlm2s2f9r5sxpq3h-python3-3.14.6/bin/python
checking for python version... 3.14
checking for python platform... darwin
checking for GNU default python prefix... ${prefix}
checking for GNU default python exec_prefix... ${exec_prefix}
checking for python script directory (pythondir)... ${PYTHON_PREFIX}/lib/python3.14/site-packages
checking for python extension module directory (pyexecdir)... ${PYTHON_EXEC_PREFIX}/lib/python3.14/site-packages
checking for RM macro... rm -f
checking build system type... aarch64-apple-darwin24.6.0
checking host system type... aarch64-apple-darwin24.6.0
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/ih0w1wi18sw0iw6bbic7gihjyawnqzxp-gnused-4.10/bin/sed
checking for grep that handles long lines and -e... /nix/store/vph45zfv50gd0jqii29sr0ipzhadh4yj-gnugrep-3.12/bin/grep
checking for egrep... /nix/store/vph45zfv50gd0jqii29sr0ipzhadh4yj-gnugrep-3.12/bin/grep -E
checking for fgrep... /nix/store/vph45zfv50gd0jqii29sr0ipzhadh4yj-gnugrep-3.12/bin/grep -F
checking for ld used by clang -std=gnu23... ld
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
checking command to parse nm output from clang -std=gnu23 object... ok
checking for sysroot... no
checking for a working dd... /nix/store/h4pzlycrx2dp24ga9zvx9dj7zlw5qbki-coreutils-9.11/bin/dd
checking how to truncate binary pipes... /nix/store/h4pzlycrx2dp24ga9zvx9dj7zlw5qbki-coreutils-9.11/bin/dd bs=4096 count=1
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
checking if clang -std=gnu23 supports -fno-rtti -fno-exceptions... yes
checking for clang -std=gnu23 option to produce PIC... -fno-common -DPIC
checking if clang -std=gnu23 PIC flag -fno-common -DPIC works... yes
checking if clang -std=gnu23 static flag -static works... no
checking if clang -std=gnu23 supports -c -o file.o... yes
checking if clang -std=gnu23 supports -c -o file.o... (cached) yes
checking whether the clang -std=gnu23 linker (ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin24.6.0 dyld
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking whether NLS is requested... yes
checking for msgfmt... /nix/store/pwsnwk78m2i31m9bphnvqmb4nc853kn4-gettext-1.0/bin/msgfmt
checking for gmsgfmt... /nix/store/pwsnwk78m2i31m9bphnvqmb4nc853kn4-gettext-1.0/bin/msgfmt
checking for xgettext... /nix/store/pwsnwk78m2i31m9bphnvqmb4nc853kn4-gettext-1.0/bin/xgettext
checking for msgmerge... /nix/store/pwsnwk78m2i31m9bphnvqmb4nc853kn4-gettext-1.0/bin/msgmerge
checking for ld used by clang -std=gnu23... ld
checking if the linker (ld) is GNU ld... no
checking for shared library run path origin... done
checking how to run the C preprocessor... clang -std=gnu23 -E
checking for egrep -e... (cached) /nix/store/vph45zfv50gd0jqii29sr0ipzhadh4yj-gnugrep-3.12/bin/grep -E
checking for CFPreferencesCopyAppValue... yes
checking for CFLocaleCopyCurrent... yes
checking for GNU gettext in libc... no
checking for iconv... yes
checking for working iconv... yes
checking how to link with libiconv... -liconv
checking for GNU gettext in libintl... no
checking whether to use NLS... no
checking for clang -std=gnu23 options to detect undeclared functions... none needed
checking for clang -std=gnu23 options to ignore future-version functions... -Werror=unguarded-availability-new
checking whether __SUNPRO_C is declared... no
checking for dirent.h that defines DIR... yes
checking for library containing opendir... none required
checking for egrep... (cached) /nix/store/vph45zfv50gd0jqii29sr0ipzhadh4yj-gnugrep-3.12/bin/grep -E
checking for dirent.h... yes
checking for fcntl.h... yes
checking for stdlib.h... (cached) yes
checking for string.h... (cached) yes
checking for unistd.h... (cached) yes
checking for sys/statvfs.h... yes
checking for sys/vfs.h... no
checking for sys/statfs.h... no
checking for sys/param.h... (cached) yes
checking for sys/mount.h... yes
checking for stdint types... stdint.h (shortcircuit)
make use of stdint.h in src/fcstdint.h (assuming C99 compatible system)
checking for an ANSI C-conforming const... yes
checking for inline... inline
checking for flexible array members... yes
checking for pid_t... yes
./configure: line 19597: AX_FUNC_SNPRINTF: command not found
checking for vprintf... yes
checking for getpagesize... yes
checking for working mmap... yes
checking for link... yes
checking for mkstemp... yes
checking for _mktemp_s... no
checking for mkdtemp... yes
checking for getopt... yes
checking for getopt_long... yes
checking for getprogname... yes
checking for getexecname... no
checking for rand... yes
checking for random... yes
checking for lrand48... yes
checking for random_r... no
checking for rand_r... yes
checking for readlink... yes
checking for fstatvfs... yes
checking for fstatfs... yes
checking for lstat... yes
checking for strerror... yes
checking for strerror_r... yes
checking for strdup... yes
checking for vasprintf... yes
checking whether mkostemp is declared... no
checking for library containing fabs... none required
checking for posix_fadvise in fcntl.h... no
checking for struct stat.st_mtim... no
checking for struct statvfs.f_basetype... no
checking for struct statvfs.f_fstypename... no
checking for struct statfs.f_flags... yes
checking for struct statfs.f_fstypename... yes
checking for struct dirent.d_type... yes
checking The type of len parameter of gperf hash/lookup function... size_t
checking for va_copy() function... yes
checking Whether vsnprintf is C99-compliant... yes
checking for FREETYPE... yes
checking for FT_Get_BDF_Property... yes
checking for FT_Get_PS_Font_Info... yes
checking for FT_Has_PS_Glyph_Names... yes
checking for FT_Get_X11_Font_Format... yes
checking for FT_Done_MM_Var... yes
checking for EXPAT... yes
checking for expat.h... yes
checking for XML_SetDoctypeDeclHandler... yes
checking for JSONC... no
checking stdatomic.h atomic primitives... true
checking for Intel atomic primitives... true
checking for Solaris atomic operations... false
checking if compiler needs -Werror to reject unknown flags... yes
checking whether pthreads work with -pthread... yes
checking for joinable pthread attribute... PTHREAD_CREATE_JOINABLE
checking if more special flags are required for pthreads... -D_THREAD_SAFE
checking for PTHREAD_PRIO_INHERIT... yes
checking for docbook2html... no
DOCMAN3 FcAtomicCreate.3 FcAtomicLock.3 FcAtomicNewFile.3 FcAtomicOrigFile.3 FcAtomicReplaceOrig.3 FcAtomicDeleteNew.3 FcAtomicUnlock.3 FcAtomicDestroy.3 FcBlanksCreate.3 FcBlanksDestroy.3 FcBlanksAdd.3 FcBlanksIsMember.3 FcCacheDir.3 FcCacheCopySet.3 FcCacheSubdir.3 FcCacheNumSubdir.3 FcCacheNumFont.3 FcDirCacheClean.3 FcCacheCreateTagFile.3 FcDirCacheCreateUUID.3 FcDirCacheDeleteUUID.3 FcCharSetCreate.3 FcCharSetDestroy.3 FcCharSetAddChar.3 FcCharSetDelChar.3 FcCharSetCopy.3 FcCharSetEqual.3 FcCharSetIntersect.3 FcCharSetUnion.3 FcCharSetSubtract.3 FcCharSetMerge.3 FcCharSetHasChar.3 FcCharSetCount.3 FcCharSetIntersectCount.3 FcCharSetSubtractCount.3 FcCharSetIsSubset.3 FcCharSetFirstPage.3 FcCharSetNextPage.3 FcCharSetCoverage.3 FcCharSetNew.3 FcConfigFileGenerate.3 FcConfigCreate.3 FcConfigReference.3 FcConfigDestroy.3 FcConfigSetCurrent.3 FcConfigGetCurrent.3 FcConfigSetFontSetFilter.3 FcConfigAcceptFilter.3 FcConfigUptoDate.3 FcConfigHome.3 FcConfigEnableHome.3 FcConfigBuildFonts.3 FcConfigGetConfigDirs.3 FcConfigGetFontDirs.3 FcConfigGetConfigFiles.3 FcConfigGetCache.3 FcConfigGetCacheDirs.3 FcConfigGetFonts.3 FcConfigGetBlanks.3 FcConfigGetRescanInterval.3 FcConfigSetRescanInterval.3 FcConfigAppFontAddFile.3 FcConfigAppFontAddDir.3 FcConfigAppFontClear.3 FcConfigSetWarningFlags.3 FcConfigGetWarningFlags.3 FcConfigSubstituteWithPat.3 FcConfigSubstitute.3 FcFontMatch.3 FcFontSort.3 FcFontRenderPrepare.3 FcFontList.3 FcConfigFilename.3 FcConfigGetFilename.3 FcConfigParseAndLoad.3 FcConfigParseAndLoadFromMemory.3 FcConfigGetSysRoot.3 FcConfigSetSysRoot.3 FcConfigFileInfoIterInit.3 FcConfigFileInfoIterNext.3 FcConfigFileInfoIterGet.3 FcConfigAcceptFont.3 FcConfigPreferAppFont.3 FcNameRegisterConstants.3 FcNameUnregisterConstants.3 FcNameGetConstant.3 FcNameGetConstantFor.3 FcNameConstant.3 FcNameGetConstantNameFrom.3 FcDirCacheUnlink.3 FcDirCacheValid.3 FcDirCacheLoad.3 FcDirCacheRescan.3 FcDirCacheRead.3 FcDirCacheLoadFile.3 FcDirCacheUnload.3 FcFileScan.3 FcFileIsDir.3 FcDirScan.3 FcDirSave.3 FcFontationsQueryAll.3 FcFontSetCreate.3 FcFontSetDestroy.3 FcFontSetAdd.3 FcFontSetList.3 FcFontSetMatch.3 FcFontSetPrint.3 FcFontSetSort.3 FcFontSetSortDestroy.3 FcPatternFormat.3 FcFreeTypeCharIndex.3 FcFreeTypeCharSet.3 FcFreeTypeCharSetAndSpacing.3 FcFreeTypeQuery.3 FcFreeTypeQueryAll.3 FcFreeTypeQueryFace.3 FcInitLoadConfig.3 FcInitLoadConfigAndFonts.3 FcInit.3 FcFini.3 FcGetVersion.3 FcInitReinitialize.3 FcInitBringUptoDate.3 FcLangSetCreate.3 FcLangSetDestroy.3 FcLangSetCopy.3 FcLangSetAdd.3 FcLangSetDel.3 FcLangSetUnion.3 FcLangSetSubtract.3 FcLangSetCompare.3 FcLangSetContains.3 FcLangSetEqual.3 FcLangSetHash.3 FcLangSetHasLang.3 FcGetDefaultLangs.3 FcConfigGetDefaultLangs.3 FcLangSetGetLangs.3 FcGetLangs.3 FcLangNormalize.3 FcLangGetCharSet.3 FcMatrixInit.3 FcMatrixCopy.3 FcMatrixEqual.3 FcMatrixMultiply.3 FcMatrixRotate.3 FcMatrixScale.3 FcMatrixShear.3 FcObjectSetCreate.3 FcObjectSetAdd.3 FcObjectSetDestroy.3 FcObjectSetBuild.3 FcNameRegisterObjectTypes.3 FcNameUnregisterObjectTypes.3 FcNameGetObjectType.3 FcPatternCreate.3 FcPatternDuplicate.3 FcPatternReference.3 FcPatternDestroy.3 FcPatternObjectCount.3 FcPatternEqual.3 FcPatternEqualSubset.3 FcPatternFilter.3 FcPatternHash.3 FcPatternAdd.3 FcPatternAddWeak.3 FcPatternAdd-Type.3 FcPatternGetWithBinding.3 FcPatternGet.3 FcPatternGet-Type.3 FcPatternBuild.3 FcPatternDel.3 FcPatternRemove.3 FcPatternIterStart.3 FcPatternIterNext.3 FcPatternIterEqual.3 FcPatternFindIter.3 FcPatternIterIsValid.3 FcPatternIterGetObject.3 FcPatternIterValueCount.3 FcPatternIterGetValue.3 FcPatternPrint.3 FcDefaultSubstitute.3 FcConfigSetDefaultSubstitute.3 FcNameParse.3 FcNameUnparse.3 FcRangeCopy.3 FcRangeCreateDouble.3 FcRangeCreateInteger.3 FcRangeDestroy.3 FcRangeGetDouble.3 FcUtf8ToUcs4.3 FcUcs4ToUtf8.3 FcUtf8Len.3 FcUtf16ToUcs4.3 FcUtf16Len.3 FcIsLower.3 FcIsUpper.3 FcToLower.3 FcStrCopy.3 FcStrDowncase.3 FcStrCopyFilename.3 FcStrCmp.3 FcStrCmpIgnoreCase.3 FcStrStr.3 FcStrStrIgnoreCase.3 FcStrPlus.3 FcStrFree.3 FcStrBuildFilename.3 FcStrDirname.3 FcStrBasename.3 FcStrSetCreate.3 FcStrSetMember.3 FcStrSetEqual.3 FcStrSetAdd.3 FcStrSetAddFilename.3 FcStrSetDel.3 FcStrSetDestroy.3 FcStrListCreate.3 FcStrListFirst.3 FcStrListNext.3 FcStrListDone.3 FcValueDestroy.3 FcValueSave.3 FcValuePrint.3 FcValueEqual.3 FcWeightFromOpenTypeDouble.3 FcWeightToOpenTypeDouble.3 FcWeightFromOpenType.3 FcWeightToOpenType.3
checking whether byte ordering is bigendian... no
checking size of void *... 8
checking alignment of double... 8
checking alignment of void *... 8
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating fontconfig/Makefile
config.status: creating fc-lang/Makefile
config.status: creating fc-case/Makefile
config.status: creating src/Makefile
config.status: creating conf.d/Makefile
config.status: creating fc-cache/Makefile
config.status: creating fc-cat/Makefile
config.status: creating fc-conflist/Makefile
config.status: creating fc-const/Makefile
config.status: creating fc-genconf/Makefile
config.status: creating fc-list/Makefile
config.status: creating fc-match/Makefile
config.status: creating fc-pattern/Makefile
config.status: creating fc-query/Makefile
config.status: creating fc-scan/Makefile
config.status: creating fc-validate/Makefile
config.status: creating fontconfig/fontconfig.h
config.status: creating doc/Makefile
config.status: creating doc/cache-version.sgml
config.status: creating doc/version.sgml
config.status: creating its/Makefile
config.status: creating po/Makefile.in
config.status: creating po-conf/Makefile.in
config.status: creating test/Makefile
config.status: creating fontconfig.pc
config.status: creating fontconfig-zip
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands
config.status: executing po-directories commands
config.status: creating po/POTFILES
config.status: creating po/Makefile
config.status: creating po-conf/POTFILES
config.status: creating po-conf/Makefile
config.status: executing src/fcstdint.h commands
config.status: creating src/fcstdint.h : _FONTCONFIG_SRC_FCSTDINT_H
Running phase: buildPhase
build flags: -j2 SHELL=/nix/store/n51n6xlxqwf2i95k5v6pi4z1862ikfg5-bash-5.3p15/bin/bash
  GEN      .gitignore
make  all-recursive
make[1]: Entering directory '/nix/var/nix/builds/nix-2024-1692998558/fontconfig-2.18.1'
Making all in fontconfig
make[2]: Entering directory '/nix/var/nix/builds/nix-2024-1692998558/fontconfig-2.18.1/fontconfig'
  GEN      .gitignore
make[2]: Leaving directory '/nix/var/nix/builds/nix-2024-1692998558/fontconfig-2.18.1/fontconfig'
Making all in fc-case
make[2]: Entering directory '/nix/var/nix/builds/nix-2024-1692998558/fontconfig-2.18.1/fc-case'
  GEN      fcalias.h
  GEN      fcaliastail.h
  GEN      .gitignore
make  all-am
make[3]: Entering directory '/nix/var/nix/builds/nix-2024-1692998558/fontconfig-2.18.1/fc-case'
  GEN      fccase.h
make[3]: Leaving directory '/nix/var/nix/builds/nix-2024-1692998558/fontconfig-2.18.1/fc-case'
make[2]: Leaving directory '/nix/var/nix/builds/nix-2024-1692998558/fontconfig-2.18.1/fc-case'
Making all in fc-lang
make[2]: Entering directory '/nix/var/nix/builds/nix-2024-1692998558/fontconfig-2.18.1/fc-lang'
  GEN      fcalias.h
  GEN      fcaliastail.h
  GEN      ../conf.d/35-lang-normalize.conf
  GEN      .gitignore
make  all-am
make[3]: Entering directory '/nix/var/nix/builds/nix-2024-1692998558/fontconfig-2.18.1/fc-lang'
  GEN      fclang.h
make[3]: Leaving directory '/nix/var/nix/builds/nix-2024-1692998558/fontconfig-2.18.1/fc-lang'
make[2]: Leaving directory '/nix/var/nix/builds/nix-2024-1692998558/fontconfig-2.18.1/fc-lang'
Making all in fc-const
make[2]: Entering directory '/nix/var/nix/builds/nix-2024-1692998558/fontconfig-2.18.1/fc-const'
  GEN      fcconst.h
make[2]: Leaving directory '/nix/var/nix/builds/nix-2024-1692998558/fontconfig-2.18.1/fc-const'
Making all in src
make[2]: Entering directory '/nix/var/nix/builds/nix-2024-1692998558/fontconfig-2.18.1/src'
  GEN      fcftalias.h
  GEN      fcalias.h
  GEN      stamp-fcstdint
config.status: executing src/fcstdint.h commands
config.status: creating src/fcstdint.h : _FONTCONFIG_SRC_FCSTDINT_H
config.status: src/fcstdint.h is unchanged
  GEN      stamp-fcobjshash.gperf
  GEN      .gitignore
make[3]: Entering directory '/nix/var/nix/builds/nix-2024-1692998558/fontconfig-2.18.1/src'
  GEN      stamp-fcobjshash.gperf
make[3]: Leaving directory '/nix/var/nix/builds/nix-2024-1692998558/fontconfig-2.18.1/src'
  GEN      fcobjshash.h
make  all-am
make[3]: Entering directory '/nix/var/nix/builds/nix-2024-1692998558/fontconfig-2.18.1/src'
  CC       fcarch.o
  CC       fcatomic.lo
In file included from fcarch.c:24:
./fcint.h:678:9: error: unknown type name 'locale_t'
  678 | typedef locale_t FcLocale;
      |         ^
./fcint.h:680:19: error: use of undeclared identifier 'LC_CTYPE_MASK'
  680 |     FC_LC_CTYPE = LC_CTYPE_MASK,
      |                   ^~~~~~~~~~~~~
./fcint.h:681:21: error: use of undeclared identifier 'LC_NUMERIC_MASK'
  681 |     FC_LC_NUMERIC = LC_NUMERIC_MASK,
      |                     ^~~~~~~~~~~~~~~
./fcint.h:682:18: error: use of undeclared identifier 'LC_TIME_MASK'
  682 |     FC_LC_TIME = LC_TIME_MASK,
      |                  ^~~~~~~~~~~~
./fcint.h:683:21: error: use of undeclared identifier 'LC_COLLATE_MASK'
  683 |     FC_LC_COLLATE = LC_COLLATE_MASK,
      |                     ^~~~~~~~~~~~~~~
./fcint.h:684:22: error: use of undeclared identifier 'LC_MONETARY_MASK'
  684 |     FC_LC_MONETARY = LC_MONETARY_MASK,
      |                      ^~~~~~~~~~~~~~~~
./fcint.h:685:22: error: use of undeclared identifier 'LC_MESSAGES_MASK'
  685 |     FC_LC_MESSAGES = LC_MESSAGES_MASK,
      |                      ^~~~~~~~~~~~~~~~
./fcint.h:689:19: error: use of undeclared identifier 'LC_ALL_MASK'
  689 |     FC_LC_PAPER = LC_ALL_MASK,
      |                   ^~~~~~~~~~~
./fcint.h:694:18: error: use of undeclared identifier 'LC_ALL_MASK'
  694 |     FC_LC_NAME = LC_ALL_MASK,
      |                  ^~~~~~~~~~~
./fcint.h:699:21: error: use of undeclared identifier 'LC_ALL_MASK'
  699 |     FC_LC_ADDRESS = LC_ALL_MASK,
      |                     ^~~~~~~~~~~
./fcint.h:704:23: error: use of undeclared identifier 'LC_ALL_MASK'
  704 |     FC_LC_TELEPHONE = LC_ALL_MASK,
      |                       ^~~~~~~~~~~
./fcint.h:709:25: error: use of undeclared identifier 'LC_ALL_MASK'
  709 |     FC_LC_MEASUREMENT = LC_ALL_MASK,
      |                         ^~~~~~~~~~~
./fcint.h:714:28: error: use of undeclared identifier 'LC_ALL_MASK'
  714 |     FC_LC_IDENTIFICATION = LC_ALL_MASK,
      |                            ^~~~~~~~~~~
./fcint.h:716:17: error: use of undeclared identifier 'LC_ALL_MASK'
  716 |     FC_LC_ALL = LC_ALL_MASK,
      |                 ^~~~~~~~~~~
14 errors generated.
make[3]: *** [Makefile:688: fcarch.o] Error 1
make[3]: *** Waiting for unfinished jobs....
In file included from fcatomic.c:54:
./fcint.h:678:9: error: unknown type name 'locale_t'
  678 | typedef locale_t FcLocale;
      |         ^
./fcint.h:680:19: error: use of undeclared identifier 'LC_CTYPE_MASK'
  680 |     FC_LC_CTYPE = LC_CTYPE_MASK,
      |                   ^~~~~~~~~~~~~
./fcint.h:681:21: error: use of undeclared identifier 'LC_NUMERIC_MASK'
  681 |     FC_LC_NUMERIC = LC_NUMERIC_MASK,
      |                     ^~~~~~~~~~~~~~~
./fcint.h:682:18: error: use of undeclared identifier 'LC_TIME_MASK'
  682 |     FC_LC_TIME = LC_TIME_MASK,
      |                  ^~~~~~~~~~~~
./fcint.h:683:21: error: use of undeclared identifier 'LC_COLLATE_MASK'
  683 |     FC_LC_COLLATE = LC_COLLATE_MASK,
      |                     ^~~~~~~~~~~~~~~
./fcint.h:684:22: error: use of undeclared identifier 'LC_MONETARY_MASK'
  684 |     FC_LC_MONETARY = LC_MONETARY_MASK,
      |                      ^~~~~~~~~~~~~~~~
./fcint.h:685:22: error: use of undeclared identifier 'LC_MESSAGES_MASK'
  685 |     FC_LC_MESSAGES = LC_MESSAGES_MASK,
      |                      ^~~~~~~~~~~~~~~~
./fcint.h:689:19: error: use of undeclared identifier 'LC_ALL_MASK'
  689 |     FC_LC_PAPER = LC_ALL_MASK,
      |                   ^~~~~~~~~~~
./fcint.h:694:18: error: use of undeclared identifier 'LC_ALL_MASK'
  694 |     FC_LC_NAME = LC_ALL_MASK,
      |                  ^~~~~~~~~~~
./fcint.h:699:21: error: use of undeclared identifier 'LC_ALL_MASK'
  699 |     FC_LC_ADDRESS = LC_ALL_MASK,
      |                     ^~~~~~~~~~~
./fcint.h:704:23: error: use of undeclared identifier 'LC_ALL_MASK'
  704 |     FC_LC_TELEPHONE = LC_ALL_MASK,
      |                       ^~~~~~~~~~~
./fcint.h:709:25: error: use of undeclared identifier 'LC_ALL_MASK'
  709 |     FC_LC_MEASUREMENT = LC_ALL_MASK,
      |                         ^~~~~~~~~~~
./fcint.h:714:28: error: use of undeclared identifier 'LC_ALL_MASK'
  714 |     FC_LC_IDENTIFICATION = LC_ALL_MASK,
      |                            ^~~~~~~~~~~
./fcint.h:716:17: error: use of undeclared identifier 'LC_ALL_MASK'
  716 |     FC_LC_ALL = LC_ALL_MASK,
      |                 ^~~~~~~~~~~
14 errors generated.
make[3]: *** [Makefile:702: fcatomic.lo] Error 1
make[3]: Leaving directory '/nix/var/nix/builds/nix-2024-1692998558/fontconfig-2.18.1/src'
make[2]: *** [Makefile:563: all] Error 2
make[2]: Leaving directory '/nix/var/nix/builds/nix-2024-1692998558/fontconfig-2.18.1/src'
make[1]: *** [Makefile:636: all-recursive] Error 1
make[1]: Leaving directory '/nix/var/nix/builds/nix-2024-1692998558/fontconfig-2.18.1'
make: *** [Makefile:522: all] Error 2
```
