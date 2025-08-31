From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: php83Extensions.fileinfo
Date: Sun, 31 Aug 2025 12:25:51 +0000
Message-ID: <438882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438882
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. checkout master (currently for me this is 925e8b8962e95a54b079299bef7480694dfc0a42)
2. `nix-buld -A php83Extensions.fileinfo`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

hydra search is broken so I can't possibly say, and anyways, the commit is too fresh for hydra to build it I guess 

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/dz7cniiigwqfnn1j19smdbis36dnbc9v-php-8.3.25.tar.bz2
source root is php-8.3.25
setting SOURCE_DATE_EPOCH to timestamp 1756220730 of file "php-8.3.25/win32/wsyslog.c"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: genfiles
@nix { "action": "setPhase", "phase": "genfiles" }
genfiles: bison version 3.8.2 (ok)
genfiles: re2c version 4.3 (ok)
genfiles: Generating Zend parser and lexer files
make: 'Zend/zend_language_parser.c' is up to date.
make: 'Zend/zend_language_scanner.c' is up to date.
make: 'Zend/zend_ini_parser.c' is up to date.
make: 'Zend/zend_ini_scanner.c' is up to date.
genfiles: Generating phpdbg parser and lexer files
make: 'sapi/phpdbg/phpdbg_parser.c' is up to date.
make: 'sapi/phpdbg/phpdbg_lexer.c' is up to date.
genfiles: Generating json extension parser and lexer files
make: 'ext/json/json_parser.tab.c' is up to date.
make: 'ext/json/json_scanner.c' is up to date.
genfiles: Generating PDO lexer file
make: 'ext/pdo/pdo_sql_parser.c' is up to date.
genfiles: Generating standard extension lexer files
make: 'ext/standard/var_unserializer.c' is up to date.
make: 'ext/standard/url_scanner_ex.c' is up to date.
genfiles: Generating phar extension lexer file
make: 'ext/phar/phar_path_check.c' is up to date.
Running phase: cdToExtensionRootPhase
@nix { "action": "setPhase", "phase": "cdToExtensionRootPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Configuring for:
PHP Api Version:         20230831
Zend Module Api No:      20230831
Zend Extension Api No:   420230831
fixing libtool script ./build/ltmain.sh
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/sh"
configure flags: --disable-static --prefix=/nix/store/fgk26vrx7iqh310s9j0r5f70snwy5r86-php-fileinfo-8.3.25 --bindir=/nix/store/fgk26vrx7iqh310s9j0r5f70snwy5r86-php-fileinfo-8.3.25/bin --sbindir=/nix/store/fgk26vrx7iqh310s9j0r5f70snwy5r86-php-fileinfo-8.3.25/sbin --includedir=/nix/store/7bk074fxf8wlswjiy9xcjl1qy74qs2s7-php-fileinfo-8.3.25-dev/include --mandir=/nix/store/fgk26vrx7iqh310s9j0r5f70snwy5r86-php-fileinfo-8.3.25/share/man --infodir=/nix/store/fgk26vrx7iqh310s9j0r5f70snwy5r86-php-fileinfo-8.3.25/share/info --docdir=/nix/store/fgk26vrx7iqh310s9j0r5f70snwy5r86-php-fileinfo-8.3.25/share/doc/php-fileinfo --libdir=/nix/store/fgk26vrx7iqh310s9j0r5f70snwy5r86-php-fileinfo-8.3.25/lib --libexecdir=/nix/store/fgk26vrx7iqh310s9j0r5f70snwy5r86-php-fileinfo-8.3.25/libexec --localedir=/nix/store/fgk26vrx7iqh310s9j0r5f70snwy5r86-php-fileinfo-8.3.25/share/locale --enable-fileinfo
checking for grep that handles long lines and -e... /nix/store/5ygilvgz6l47fw3x5ylb0cz1afgc3737-gnugrep-3.12/bin/grep
checking for egrep... /nix/store/5ygilvgz6l47fw3x5ylb0cz1afgc3737-gnugrep-3.12/bin/grep -E
checking for a sed that does not truncate output... /nix/store/i74283mw5bncn16i0zbz0lvvq4sn0q87-gnused-4.9/bin/sed
checking pkg-config is at least version 0.9.0... yes
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... none needed
checking how to run the C preprocessor... gcc -E
checking for egrep -e... (cached) /nix/store/5ygilvgz6l47fw3x5ylb0cz1afgc3737-gnugrep-3.12/bin/grep -E
checking for icc... no
checking for suncc... no
checking for system library directory... lib
checking if compiler supports -Wl,-rpath,... yes
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking target system type... x86_64-pc-linux-gnu
checking for PHP prefix... /nix/store/z6lc58y1c49c91a6wy4c1b9qi9d2i42r-php-8.3.25
checking for PHP includes... -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib
checking for PHP extension directory... /nix/store/z6lc58y1c49c91a6wy4c1b9qi9d2i42r-php-8.3.25/lib/php/extensions
checking for PHP installed headers prefix... /nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php
checking if debug is enabled... no
checking if zts is enabled... no
checking for gawk... gawk
checking for fileinfo support... yes, shared
checking for strcasestr... yes
checking for utimes... yes
checking for strndup... yes
checking for a sed that does not truncate output... /nix/store/i74283mw5bncn16i0zbz0lvvq4sn0q87-gnused-4.9/bin/sed
checking for ld used by gcc... ld
checking if the linker (ld) is GNU ld... yes
checking for ld option to reload object files... -r
checking for BSD-compatible nm... nm
checking whether ln -s works... yes
checking how to recognize dependent libraries... (cached) pass_all
./configure: line 5729: /usr/bin/file: No such file or directory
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
checking the maximum length of command line arguments... 1572864
checking command to parse nm output from gcc object... ok
checking for objdir... .libs
checking for ar... ar
checking for ranlib... ranlib
checking for strip... strip
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC
checking if gcc PIC flag -fPIC works... yes
checking if gcc static flag -static works... no
checking if gcc supports -c -o file.o... yes
checking whether the gcc linker (ld) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no

creating libtool
appending configuration tag "CXX" to libtool
checking whether the g++ linker (ld) supports shared libraries... yes
checking for g++ option to produce PIC... 
checking if g++ static flag  works... yes
checking if g++ supports -c -o file.o... yes
checking whether the g++ linker (ld) supports shared libraries... yes
checking dynamic linker characteristics... GNU/Linux ld.so
(cached) (cached) checking how to hardcode library paths into programs... unsupported
configure: patching config.h.in
configure: creating ./config.status
config.status: creating config.h
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j32 SHELL=/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash
/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash /build/php-8.3.25/ext/fileinfo/libtool --tag=CC --mode=compile gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib  -DHAVE_CONFIG_H  -g -O2 -D_GNU_SOURCE   -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/fileinfo.c -o fileinfo.lo  -MMD -MF fileinfo.dep -MT fileinfo.lo
/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash /build/php-8.3.25/ext/fileinfo/libtool --tag=CC --mode=compile gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib  -DHAVE_CONFIG_H  -g -O2 -D_GNU_SOURCE   -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/php_libmagic.c -o php_libmagic.lo  -MMD -MF php_libmagic.dep -MT php_libmagic.lo
/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash /build/php-8.3.25/ext/fileinfo/libtool --tag=CC --mode=compile gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib  -DHAVE_CONFIG_H  -g -O2 -D_GNU_SOURCE   -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/apprentice.c -o libmagic/apprentice.lo  -MMD -MF libmagic/apprentice.dep -MT libmagic/apprentice.lo
/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash /build/php-8.3.25/ext/fileinfo/libtool --tag=CC --mode=compile gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib  -DHAVE_CONFIG_H  -g -O2 -D_GNU_SOURCE   -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/apptype.c -o libmagic/apptype.lo  -MMD -MF libmagic/apptype.dep -MT libmagic/apptype.lo
/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash /build/php-8.3.25/ext/fileinfo/libtool --tag=CC --mode=compile gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib  -DHAVE_CONFIG_H  -g -O2 -D_GNU_SOURCE   -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/ascmagic.c -o libmagic/ascmagic.lo  -MMD -MF libmagic/ascmagic.dep -MT libmagic/ascmagic.lo
/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash /build/php-8.3.25/ext/fileinfo/libtool --tag=CC --mode=compile gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib  -DHAVE_CONFIG_H  -g -O2 -D_GNU_SOURCE   -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/cdf.c -o libmagic/cdf.lo  -MMD -MF libmagic/cdf.dep -MT libmagic/cdf.lo
/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash /build/php-8.3.25/ext/fileinfo/libtool --tag=CC --mode=compile gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib  -DHAVE_CONFIG_H  -g -O2 -D_GNU_SOURCE   -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/cdf_time.c -o libmagic/cdf_time.lo  -MMD -MF libmagic/cdf_time.dep -MT libmagic/cdf_time.lo
/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash /build/php-8.3.25/ext/fileinfo/libtool --tag=CC --mode=compile gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib  -DHAVE_CONFIG_H  -g -O2 -D_GNU_SOURCE   -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/compress.c -o libmagic/compress.lo  -MMD -MF libmagic/compress.dep -MT libmagic/compress.lo
/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash /build/php-8.3.25/ext/fileinfo/libtool --tag=CC --mode=compile gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib  -DHAVE_CONFIG_H  -g -O2 -D_GNU_SOURCE   -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/encoding.c -o libmagic/encoding.lo  -MMD -MF libmagic/encoding.dep -MT libmagic/encoding.lo
/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash /build/php-8.3.25/ext/fileinfo/libtool --tag=CC --mode=compile gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib  -DHAVE_CONFIG_H  -g -O2 -D_GNU_SOURCE   -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/fsmagic.c -o libmagic/fsmagic.lo  -MMD -MF libmagic/fsmagic.dep -MT libmagic/fsmagic.lo
/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash /build/php-8.3.25/ext/fileinfo/libtool --tag=CC --mode=compile gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib  -DHAVE_CONFIG_H  -g -O2 -D_GNU_SOURCE   -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/funcs.c -o libmagic/funcs.lo  -MMD -MF libmagic/funcs.dep -MT libmagic/funcs.lo
/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash /build/php-8.3.25/ext/fileinfo/libtool --tag=CC --mode=compile gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib  -DHAVE_CONFIG_H  -g -O2 -D_GNU_SOURCE   -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/is_json.c -o libmagic/is_json.lo  -MMD -MF libmagic/is_json.dep -MT libmagic/is_json.lo
/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash /build/php-8.3.25/ext/fileinfo/libtool --tag=CC --mode=compile gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib  -DHAVE_CONFIG_H  -g -O2 -D_GNU_SOURCE   -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/is_tar.c -o libmagic/is_tar.lo  -MMD -MF libmagic/is_tar.dep -MT libmagic/is_tar.lo
/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash /build/php-8.3.25/ext/fileinfo/libtool --tag=CC --mode=compile gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib  -DHAVE_CONFIG_H  -g -O2 -D_GNU_SOURCE   -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/magic.c -o libmagic/magic.lo  -MMD -MF libmagic/magic.dep -MT libmagic/magic.lo
/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash /build/php-8.3.25/ext/fileinfo/libtool --tag=CC --mode=compile gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib  -DHAVE_CONFIG_H  -g -O2 -D_GNU_SOURCE   -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/print.c -o libmagic/print.lo  -MMD -MF libmagic/print.dep -MT libmagic/print.lo
/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash /build/php-8.3.25/ext/fileinfo/libtool --tag=CC --mode=compile gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib  -DHAVE_CONFIG_H  -g -O2 -D_GNU_SOURCE   -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/readcdf.c -o libmagic/readcdf.lo  -MMD -MF libmagic/readcdf.dep -MT libmagic/readcdf.lo
/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash /build/php-8.3.25/ext/fileinfo/libtool --tag=CC --mode=compile gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib  -DHAVE_CONFIG_H  -g -O2 -D_GNU_SOURCE   -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/softmagic.c -o libmagic/softmagic.lo  -MMD -MF libmagic/softmagic.dep -MT libmagic/softmagic.lo
/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash /build/php-8.3.25/ext/fileinfo/libtool --tag=CC --mode=compile gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib  -DHAVE_CONFIG_H  -g -O2 -D_GNU_SOURCE   -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/der.c -o libmagic/der.lo  -MMD -MF libmagic/der.dep -MT libmagic/der.lo
/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash /build/php-8.3.25/ext/fileinfo/libtool --tag=CC --mode=compile gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib  -DHAVE_CONFIG_H  -g -O2 -D_GNU_SOURCE   -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/buffer.c -o libmagic/buffer.lo  -MMD -MF libmagic/buffer.dep -MT libmagic/buffer.lo
/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash /build/php-8.3.25/ext/fileinfo/libtool --tag=CC --mode=compile gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib  -DHAVE_CONFIG_H  -g -O2 -D_GNU_SOURCE   -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/is_csv.c -o libmagic/is_csv.lo  -MMD -MF libmagic/is_csv.dep -MT libmagic/is_csv.lo
mkdir libmagic/.libs
mkdir libmagic/.libs
mkdir .libs
mkdir libmagic/.libs
mkdir: cannot create directory 'libmagic/.libs': File exists
mkdir: cannot create directory 'libmagic/.libs': File exists
 gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib -DHAVE_CONFIG_H -g -O2 -D_GNU_SOURCE -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/apprentice.c -MMD -MF libmagic/apprentice.dep -MT libmagic/apprentice.lo  -fPIC -DPIC -o libmagic/.libs/apprentice.o
 gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib -DHAVE_CONFIG_H -g -O2 -D_GNU_SOURCE -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/cdf.c -MMD -MF libmagic/cdf.dep -MT libmagic/cdf.lo  -fPIC -DPIC -o libmagic/.libs/cdf.o
 gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib -DHAVE_CONFIG_H -g -O2 -D_GNU_SOURCE -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/funcs.c -MMD -MF libmagic/funcs.dep -MT libmagic/funcs.lo  -fPIC -DPIC -o libmagic/.libs/funcs.o
 gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib -DHAVE_CONFIG_H -g -O2 -D_GNU_SOURCE -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/fileinfo.c -MMD -MF fileinfo.dep -MT fileinfo.lo  -fPIC -DPIC -o .libs/fileinfo.o
 gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib -DHAVE_CONFIG_H -g -O2 -D_GNU_SOURCE -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/cdf_time.c -MMD -MF libmagic/cdf_time.dep -MT libmagic/cdf_time.lo  -fPIC -DPIC -o libmagic/.libs/cdf_time.o
 gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib -DHAVE_CONFIG_H -g -O2 -D_GNU_SOURCE -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/apptype.c -MMD -MF libmagic/apptype.dep -MT libmagic/apptype.lo  -fPIC -DPIC -o libmagic/.libs/apptype.o
 gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib -DHAVE_CONFIG_H -g -O2 -D_GNU_SOURCE -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/compress.c -MMD -MF libmagic/compress.dep -MT libmagic/compress.lo  -fPIC -DPIC -o libmagic/.libs/compress.o
 gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib -DHAVE_CONFIG_H -g -O2 -D_GNU_SOURCE -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/is_tar.c -MMD -MF libmagic/is_tar.dep -MT libmagic/is_tar.lo  -fPIC -DPIC -o libmagic/.libs/is_tar.o
 gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib -DHAVE_CONFIG_H -g -O2 -D_GNU_SOURCE -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/fsmagic.c -MMD -MF libmagic/fsmagic.dep -MT libmagic/fsmagic.lo  -fPIC -DPIC -o libmagic/.libs/fsmagic.o
 gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib -DHAVE_CONFIG_H -g -O2 -D_GNU_SOURCE -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/encoding.c -MMD -MF libmagic/encoding.dep -MT libmagic/encoding.lo  -fPIC -DPIC -o libmagic/.libs/encoding.o
 gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib -DHAVE_CONFIG_H -g -O2 -D_GNU_SOURCE -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/magic.c -MMD -MF libmagic/magic.dep -MT libmagic/magic.lo  -fPIC -DPIC -o libmagic/.libs/magic.o
 gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib -DHAVE_CONFIG_H -g -O2 -D_GNU_SOURCE -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/softmagic.c -MMD -MF libmagic/softmagic.dep -MT libmagic/softmagic.lo  -fPIC -DPIC -o libmagic/.libs/softmagic.o
 gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib -DHAVE_CONFIG_H -g -O2 -D_GNU_SOURCE -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/php_libmagic.c -MMD -MF php_libmagic.dep -MT php_libmagic.lo  -fPIC -DPIC -o .libs/php_libmagic.o
 gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib -DHAVE_CONFIG_H -g -O2 -D_GNU_SOURCE -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/is_json.c -MMD -MF libmagic/is_json.dep -MT libmagic/is_json.lo  -fPIC -DPIC -o libmagic/.libs/is_json.o
 gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib -DHAVE_CONFIG_H -g -O2 -D_GNU_SOURCE -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/ascmagic.c -MMD -MF libmagic/ascmagic.dep -MT libmagic/ascmagic.lo  -fPIC -DPIC -o libmagic/.libs/ascmagic.o
 gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib -DHAVE_CONFIG_H -g -O2 -D_GNU_SOURCE -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/buffer.c -MMD -MF libmagic/buffer.dep -MT libmagic/buffer.lo  -fPIC -DPIC -o libmagic/.libs/buffer.o
 gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib -DHAVE_CONFIG_H -g -O2 -D_GNU_SOURCE -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/readcdf.c -MMD -MF libmagic/readcdf.dep -MT libmagic/readcdf.lo  -fPIC -DPIC -o libmagic/.libs/readcdf.o
 gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib -DHAVE_CONFIG_H -g -O2 -D_GNU_SOURCE -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/print.c -MMD -MF libmagic/print.dep -MT libmagic/print.lo  -fPIC -DPIC -o libmagic/.libs/print.o
 gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib -DHAVE_CONFIG_H -g -O2 -D_GNU_SOURCE -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/is_csv.c -MMD -MF libmagic/is_csv.dep -MT libmagic/is_csv.lo  -fPIC -DPIC -o libmagic/.libs/is_csv.o
 gcc -I. -I/build/php-8.3.25/ext/fileinfo -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib -DHAVE_CONFIG_H -g -O2 -D_GNU_SOURCE -I/build/php-8.3.25/ext/fileinfo/libmagic -DZEND_COMPILE_DL_EXT=1 -c /build/php-8.3.25/ext/fileinfo/libmagic/der.c -MMD -MF libmagic/der.dep -MT libmagic/der.lo  -fPIC -DPIC -o libmagic/.libs/der.o
/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash /build/php-8.3.25/ext/fileinfo/libtool --tag=CC --mode=link gcc -shared -I/build/php-8.3.25/ext/fileinfo/include -I/build/php-8.3.25/ext/fileinfo/main -I/build/php-8.3.25/ext/fileinfo -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/main -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/TSRM -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/Zend -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext -I/nix/store/14spcrb7fpm29429kszjl8vipv7lbjhm-php-8.3.25-dev/include/php/ext/date/lib  -DHAVE_CONFIG_H  -g -O2 -D_GNU_SOURCE    -o fileinfo.la -export-dynamic -avoid-version -prefer-pic -module -rpath /build/php-8.3.25/ext/fileinfo/modules  fileinfo.lo php_libmagic.lo libmagic/apprentice.lo libmagic/apptype.lo libmagic/ascmagic.lo libmagic/cdf.lo libmagic/cdf_time.lo libmagic/compress.lo libmagic/encoding.lo libmagic/fsmagic.lo libmagic/funcs.lo libmagic/is_json.lo libmagic/is_tar.lo libmagic/magic.lo libmagic/print.lo libmagic/readcdf.lo libmagic/softmagic.lo libmagic/der.lo libmagic/buffer.lo libmagic/is_csv.lo 
gcc -shared  .libs/fileinfo.o .libs/php_libmagic.o libmagic/.libs/apprentice.o libmagic/.libs/apptype.o libmagic/.libs/ascmagic.o libmagic/.libs/cdf.o libmagic/.libs/cdf_time.o libmagic/.libs/compress.o libmagic/.libs/encoding.o libmagic/.libs/fsmagic.o libmagic/.libs/funcs.o libmagic/.libs/is_json.o libmagic/.libs/is_tar.o libmagic/.libs/magic.o libmagic/.libs/print.o libmagic/.libs/readcdf.o libmagic/.libs/softmagic.o libmagic/.libs/der.o libmagic/.libs/buffer.o libmagic/.libs/is_csv.o   -Wl,-soname -Wl,fileinfo.so -o .libs/fileinfo.so
creating fileinfo.la
(cd .libs && rm -f fileinfo.la && ln -s ../fileinfo.la fileinfo.la)
/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash /build/php-8.3.25/ext/fileinfo/libtool --tag=CC --mode=install cp ./fileinfo.la /build/php-8.3.25/ext/fileinfo/modules
cp ./.libs/fileinfo.so /build/php-8.3.25/ext/fileinfo/modules/fileinfo.so
cp ./.libs/fileinfo.lai /build/php-8.3.25/ext/fileinfo/modules/fileinfo.la
PATH="$PATH:/sbin" ldconfig -n /build/php-8.3.25/ext/fileinfo/modules
----------------------------------------------------------------------
Libraries have been installed in:
   /build/php-8.3.25/ext/fileinfo/modules

If you ever happen to want to link against installed libraries
in a given directory, LIBDIR, you must either use libtool, and
specify the full pathname of the library, or use the `-LLIBDIR'
flag during linking and do at least one of the following:
   - add LIBDIR to the `LD_LIBRARY_PATH' environment variable
     during execution
   - add LIBDIR to the `LD_RUN_PATH' environment variable
     during linking
   - use the `-Wl,--rpath -Wl,LIBDIR' linker flag

See any operating system documentation about shared libraries for
more information, such as the ld(1) and ld.so(8) manual pages.
----------------------------------------------------------------------

Build complete.
Don't forget to run 'make test'.

Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }

Build complete.
Don't forget to run 'make test'.


=====================================================================
PHP         : /nix/store/z6lc58y1c49c91a6wy4c1b9qi9d2i42r-php-8.3.25/bin/php 
PHP_SAPI    : cli
PHP_VERSION : 8.3.25
ZEND_VERSION: 4.3.25
PHP_OS      : Linux - Linux localhost 6.12.41 #1-NixOS SMP PREEMPT_DYNAMIC Fri Aug  1 08:48:47 UTC 2025 x86_64
INI actual  : /build/php-8.3.25/ext/fileinfo/tmp-php.ini
More .INIs  :  
---------------------------------------------------------------------
PHP         : /nix/store/z6lc58y1c49c91a6wy4c1b9qi9d2i42r-php-8.3.25/bin/php-cgi 
PHP_SAPI    : cgi-fcgi
PHP_VERSION : 8.3.25
ZEND_VERSION: 4.3.25
PHP_OS      : Linux - Linux localhost 6.12.41 #1-NixOS SMP PREEMPT_DYNAMIC Fri Aug  1 08:48:47 UTC 2025 x86_64
INI actual  : /build/php-8.3.25/ext/fileinfo/tmp-php.ini
More .INIs  : 
--------------------------------------------------------------------- 
---------------------------------------------------------------------
PHP         : /nix/store/z6lc58y1c49c91a6wy4c1b9qi9d2i42r-php-8.3.25/bin/phpdbg 
PHP_SAPI    : phpdbg
PHP_VERSION : 8.3.25
ZEND_VERSION: 4.3.25
PHP_OS      : Linux - Linux localhost 6.12.41 #1-NixOS SMP PREEMPT_DYNAMIC Fri Aug  1 08:48:47 UTC 2025 x86_64
INI actual  : /build/php-8.3.25/ext/fileinfo/tmp-php.ini
More .INIs  : 
---------------------------------------------------------------------
CWD         : /build/php-8.3.25/ext/fileinfo
Extra dirs  : 
VALGRIND    : Not used
=====================================================================
TIME START 2025-08-31 12:22:18
=====================================================================
TEST 1/57 [tests/bug-gh11891.phpt]
[1;32mPASS[0m Bug GH-11891: fileinfo returns text/xml for some svg files [tests/bug-gh11891.phpt] 
TEST 2/57 [tests/bug57547.phpt]
[1;32mPASS[0m Bug #57547 Settings options on file doesn't give same result as constructor options [tests/bug57547.phpt] 
TEST 3/57 [tests/bug61173.phpt]
[1;32mPASS[0m Bug #61173: Unable to detect error from finfo constructor [tests/bug61173.phpt] 
TEST 4/57 [tests/bug61964-mb.phpt]
[1;32mPASS[0m Bug #61964 (finfo_open with directory cause invalid free) [tests/bug61964-mb.phpt] 
TEST 5/57 [tests/bug61964.phpt]
[1;32mPASS[0m Bug #61964 (finfo_open with directory cause invalid free) [tests/bug61964.phpt] 
TEST 6/57 [tests/bug67516.phpt]
[1;32mPASS[0m Bug #67516 wrong mimetypes with finfo_file(filename, FILEINFO_MIME_TYPE) [tests/bug67516.phpt] 
TEST 7/57 [tests/bug67647-mb.phpt]
[1;32mPASS[0m Bug #67647: Bundled libmagic 5.17 does not detect quicktime files correctly [tests/bug67647-mb.phpt] 
TEST 8/57 [tests/bug67647.phpt]
[1;32mPASS[0m Bug #67647: Bundled libmagic 5.17 does not detect quicktime files correctly [tests/bug67647.phpt] 
TEST 9/57 [tests/bug68398.phpt]
[1;32mPASS[0m Bug #68398: msooxml matches too many archives [tests/bug68398.phpt] 
TEST 10/57 [tests/bug68731.phpt]
[1;32mPASS[0m Bug #68731 finfo_buffer doesn't extract the correct mime with some gifs [tests/bug68731.phpt] 
TEST 11/57 [tests/bug68735.phpt]
[1;32mPASS[0m Bug #68735 fileinfo out-of-bounds memory access [tests/bug68735.phpt] 
TEST 12/57 [tests/bug68819_001.phpt]
[1;32mPASS[0m Bug #68819 Fileinfo on specific file causes spurious OOM and/or segfault, var 1 [tests/bug68819_001.phpt] 
TEST 13/57 [tests/bug68819_002.phpt]
[1;32mPASS[0m Bug #68819 Fileinfo on specific file causes spurious OOM and/or segfault, var 2 [tests/bug68819_002.phpt] 
TEST 14/57 [tests/bug68996.phpt]
[1;31mFAIL[0m Bug #68996 (Invalid free of CG(interned_empty_string)) [tests/bug68996.phpt] 
TEST 15/57 [tests/bug69107.phpt]
[1;32mPASS[0m Bug #69107 (finfo no longer detects PHP files) [tests/bug69107.phpt] 
TEST 16/57 [tests/bug69320.phpt]
[1;32mPASS[0m Bug #69320 libmagic crash when running laravel tests [tests/bug69320.phpt] 
TEST 17/57 [tests/bug71434.phpt]
[1;32mPASS[0m Bug #68735 fileinfo out-of-bounds memory access [tests/bug71434.phpt] 
TEST 18/57 [tests/bug71527-mb.phpt]
[1;32mPASS[0m Bug #71527 Buffer over-write in finfo_open with malformed magic file [tests/bug71527-mb.phpt] 
TEST 19/57 [tests/bug71527.phpt]
[1;32mPASS[0m Bug #71527 Buffer over-write in finfo_open with malformed magic file [tests/bug71527.phpt] 
TEST 20/57 [tests/bug74170.phpt]
[1;33mSKIP[0m Bug #74170 locale information change after mime_content_type [tests/bug74170.phpt] reason: Required extension missing: intl
TEST 21/57 [tests/bug77961.phpt]
[1;32mPASS[0m Bug #77961 (finfo_open crafted magic parsing SIGABRT) [tests/bug77961.phpt] 
TEST 22/57 [tests/bug78987.phpt]
[1;32mPASS[0m Bug #78987 High memory usage during encoding detection [tests/bug78987.phpt] 
TEST 23/57 [tests/bug79283.phpt]
[1;32mPASS[0m Bug #79283 (Segfault in libmagic patch contains a buffer overflow) [tests/bug79283.phpt] 
TEST 24/57 [tests/bug79756.phpt]
[1;32mPASS[0m Bug #79756 (finfo_file crash (FILEINFO_MIME)) [tests/bug79756.phpt] 
TEST 25/57 [tests/bug81723.phpt]
[1;32mPASS[0m Bug #81723 (Memory corruption in finfo_buffer()) [tests/bug81723.phpt] 
TEST 26/57 [tests/clone_serialize.phpt]
[1;32mPASS[0m Cloning and serializing finfo is not supported [tests/clone_serialize.phpt] 
TEST 27/57 [tests/cve-2014-1943-mb.phpt]
[1;32mPASS[0m Bug #66731: file: infinite recursion [tests/cve-2014-1943-mb.phpt] 
TEST 28/57 [tests/cve-2014-1943.phpt]
[1;32mPASS[0m Bug #66731: file: infinite recursion [tests/cve-2014-1943.phpt] 
TEST 29/57 [tests/cve-2014-3538-mb.phpt]
[1;33mSKIP[0m Bug #66731: file: extensive backtracking [tests/cve-2014-3538-mb.phpt] reason: performance sensitive test
TEST 30/57 [tests/cve-2014-3538-nojit.phpt]
[1;33mSKIP[0m Bug #66731: file: extensive backtracking, with pcre.jit=0 [tests/cve-2014-3538-nojit.phpt] reason: performance sensitive test
TEST 31/57 [tests/cve-2014-3538.phpt]
[1;33mSKIP[0m Bug #66731: file: extensive backtracking [tests/cve-2014-3538.phpt] reason: performance sensitive test
TEST 32/57 [tests/finfo_apple_flag.phpt]
[1;32mPASS[0m Test FILEINFO_APPLE flag [tests/finfo_apple_flag.phpt] 
TEST 33/57 [tests/finfo_buffer_basic-mb.phpt]
[1;32mPASS[0m Test finfo_buffer() function : basic functionality [tests/finfo_buffer_basic-mb.phpt] 
TEST 34/57 [tests/finfo_buffer_basic.phpt]
[1;32mPASS[0m Test finfo_buffer() function : basic functionality [tests/finfo_buffer_basic.phpt] 
TEST 35/57 [tests/finfo_buffer_variation1-mb.phpt]
[1;32mPASS[0m Test finfo_buffer() function : basic functionality [tests/finfo_buffer_variation1-mb.phpt] 
TEST 36/57 [tests/finfo_buffer_variation1.phpt]
[1;32mPASS[0m Test finfo_buffer() function : basic functionality [tests/finfo_buffer_variation1.phpt] 
TEST 37/57 [tests/finfo_close_basic.phpt]
[1;32mPASS[0m Test finfo_close() function : basic functionality [tests/finfo_close_basic.phpt] 
TEST 38/57 [tests/finfo_close_error.phpt]
[1;32mPASS[0m Test finfo_close() function : error conditions [tests/finfo_close_error.phpt] 
TEST 39/57 [tests/finfo_extension_flag.phpt]
[1;32mPASS[0m Test FILEINFO_EXTENSION flag [tests/finfo_extension_flag.phpt] 
TEST 40/57 [tests/finfo_file_001.phpt]
[1;32mPASS[0m finfo_file(): Testing file names [tests/finfo_file_001.phpt] 
TEST 41/57 [tests/finfo_file_002.phpt]
[1;32mPASS[0m finfo_file(): Testing mime types [tests/finfo_file_002.phpt] 
TEST 42/57 [tests/finfo_file_basic.phpt]
[1;32mPASS[0m Test finfo_file() function : basic functionality [tests/finfo_file_basic.phpt] 
TEST 43/57 [tests/finfo_file_regex.phpt]
[1;32mPASS[0m Test finfo_file() function : regex rules [tests/finfo_file_regex.phpt] 
TEST 44/57 [tests/finfo_file_stream_001.phpt]
[1;33mSKIP[0m finfo_file(): Files and directories inside an stream [tests/finfo_file_stream_001.phpt] reason: Required extension missing: zip
TEST 45/57 [tests/finfo_open_001.phpt]
[1;32mPASS[0m finfo_open(): Testing magic_file names [tests/finfo_open_001.phpt] 
TEST 46/57 [tests/finfo_open_002.phpt]
[1;32mPASS[0m FileInfo - Calling the constructor twice [tests/finfo_open_002.phpt] 
TEST 47/57 [tests/finfo_open_basic.phpt]
[1;32mPASS[0m Test finfo_open() function : basic functionality [tests/finfo_open_basic.phpt] 
TEST 48/57 [tests/finfo_open_error.phpt]
[1;32mPASS[0m Test finfo_open() function : error functionality [tests/finfo_open_error.phpt] 
TEST 49/57 [tests/finfo_open_variation1.phpt]
[1;32mPASS[0m Test finfo_open() function : variations in opening [tests/finfo_open_variation1.phpt] 
TEST 50/57 [tests/finfo_phpinfo_basic.phpt]
[1;32mPASS[0m Test finfo extension : loading into phpinfo() [tests/finfo_phpinfo_basic.phpt] 
TEST 51/57 [tests/finfo_set_flags_basic-mb.phpt]
[1;32mPASS[0m Test finfo_set_flags() function : basic functionality [tests/finfo_set_flags_basic-mb.phpt] 
TEST 52/57 [tests/finfo_set_flags_basic.phpt]
[1;32mPASS[0m Test finfo_set_flags() function : basic functionality [tests/finfo_set_flags_basic.phpt] 
TEST 53/57 [tests/finfo_upstream.phpt]
[1;32mPASS[0m Fileinfo run upstream tests [tests/finfo_upstream.phpt] 
TEST 54/57 [tests/gh13344.phpt]
[1;32mPASS[0m GH-13344 (finfo::buffer(): Failed identify data 0:(null)) [tests/gh13344.phpt] 
TEST 55/57 [tests/mime_content_type_001.phpt]
[1;32mPASS[0m mime_content_type(): Testing wrong parameters [tests/mime_content_type_001.phpt] 
TEST 56/57 [tests/mime_content_type_002.phpt]
[1;32mPASS[0m mime_content_type(): Testing parameter [tests/mime_content_type_002.phpt] 
TEST 57/57 [tests/precedural_finfo_in_method.phpt]
[1;32mPASS[0m Using procedural finfo API in a method [tests/precedural_finfo_in_method.phpt] 
=====================================================================
TIME END 2025-08-31 12:22:19

=====================================================================
TEST RESULT SUMMARY
---------------------------------------------------------------------
Exts skipped    :     0
Exts tested     :    12
---------------------------------------------------------------------

Number of tests :    57                52
Tests skipped   :     5 (  8.8%) --------
Tests warned    :     0 (  0.0%) (  0.0%)
Tests failed    :     1 (  1.8%) (  1.9%)
Tests passed    :    51 ( 89.5%) ( 98.1%)
---------------------------------------------------------------------
Time taken      :     1 seconds
=====================================================================

=====================================================================
FAILED TEST SUMMARY
---------------------------------------------------------------------
Bug #68996 (Invalid free of CG(interned_empty_string)) [tests/bug68996.phpt]
=====================================================================
make: *** [Makefile:139: test] Error 1
```

### Additional context

Related to this PR https://github.com/NixOS/nixpkgs/pull/438808

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/2fyl9bwhakvmp7gykgv3dhnpvwp9j8mn-source`



### Notify maintainers

@Ma27 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/438882
