From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hdf5: enable szip with libaec
Date: Tue, 26 May 2026 08:34:48 +0000
Message-ID: <509836.c4542185312@nixpkgs.nixlore.dev>
In-Reply-To: <509836@nixpkgs.nixlore.dev>
References: <509836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509836#issuecomment-4542185312
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this change `pkgsStatic.hdf5` fails to build.

Build log
```
$ env NIX_PATH=nixpkgs=channel:nixos-26.05 nix-build -A pkgsStatic.hdf5 '<nixpkgs>'
this derivation will be built:
  /nix/store/9mn9dicxzkcvx1aa7clc2cll4i103rpl-hdf5-cpp-static-x86_64-unknown-linux-musl-1.14.6.drv
this path will be fetched (29.3 KiB download, 126.4 KiB unpacked):
  /nix/store/kgkwplrlrfrzh1ixbbq048z8ff4snv8m-libaec-static-x86_64-unknown-linux-musl-1.1.6
copying path '/nix/store/kgkwplrlrfrzh1ixbbq048z8ff4snv8m-libaec-static-x86_64-unknown-linux-musl-1.1.6' from 'https://hmenke.cachix.org'...
building '/nix/store/9mn9dicxzkcvx1aa7clc2cll4i103rpl-hdf5-cpp-static-x86_64-unknown-linux-musl-1.14.6.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/nfancv3w7yzdbm4cgbs01vcmg1zhgkp6-source
source root is source
Running phase: patchPhase
applying patch /nix/store/9vi629y7w8kjwisy3vfarjbybn343zfl-reproducible-build.patch
patching file src/H5build_settings.cmake.c.in
patching file src/libhdf5.settings.cmake.in
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./bin/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./bin/config.guess
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./bin/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./bin/config.guess
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/rqr4f5r3gs8rdzw05rbri9icdnpd8gzv-hdf5-cpp-static-x86_64-unknown-linux-musl-1.14.6/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/rqr4f5r3gs8rdzw05rbri9icdnpd8gzv-hdf5-cpp-static-x86_64-unknown-linux-musl-1.14.6/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/rqr4f5r3gs8rdzw05rbri9icdnpd8gzv-hdf5-cpp-static-x86_64-unknown-linux-musl-1.14.6/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/rqr4f5r3gs8rdzw05rbri9icdnpd8gzv-hdf5-cpp-static-x86_64-unknown-linux-musl-1.14.6/share/doc/HDF5 -DCMAKE_INSTALL_INFODIR=/nix/store/3xawkmxvv7rxz1zlzdj06n9q715fx1wj-hdf5-cpp-static-x86_64-unknown-linux-musl-1.14.6-bin/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/3xawkmxvv7rxz1zlzdj06n9q715fx1wj-hdf5-cpp-static-x86_64-unknown-linux-musl-1.14.6-bin/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/z85ip4kd0csr1ffxkdx1hc2i2izxjyay-hdf5-cpp-static-x86_64-unknown-linux-musl-1.14.6-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/3xawkmxvv7rxz1zlzdj06n9q715fx1wj-hdf5-cpp-static-x86_64-unknown-linux-musl-1.14.6-bin/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/3xawkmxvv7rxz1zlzdj06n9q715fx1wj-hdf5-cpp-static-x86_64-unknown-linux-musl-1.14.6-bin/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/rqr4f5r3gs8rdzw05rbri9icdnpd8gzv-hdf5-cpp-static-x86_64-unknown-linux-musl-1.14.6/lib -DCMAKE_STRIP=/nix/store/3wfhdw8sw94c4l0h2j0lrrip0w3r3qqz-x86_64-unknown-linux-musl-gcc-wrapper-15.2.0/bin/x86_64-unknown-linux-musl-strip -DCMAKE_RANLIB=/nix/store/3wfhdw8sw94c4l0h2j0lrrip0w3r3qqz-x86_64-unknown-linux-musl-gcc-wrapper-15.2.0/bin/x86_64-unknown-linux-musl-ranlib -DCMAKE_AR=/nix/store/3wfhdw8sw94c4l0h2j0lrrip0w3r3qqz-x86_64-unknown-linux-musl-gcc-wrapper-15.2.0/bin/x86_64-unknown-linux-musl-ar -DCMAKE_C_COMPILER=x86_64-unknown-linux-musl-gcc -DCMAKE_CXX_COMPILER=x86_64-unknown-linux-musl-g++ -DCMAKE_INSTALL_PREFIX=/nix/store/rqr4f5r3gs8rdzw05rbri9icdnpd8gzv-hdf5-cpp-static-x86_64-unknown-linux-musl-1.14.6 -DHDF5_INSTALL_CMAKE_DIR=/nix/store/z85ip4kd0csr1ffxkdx1hc2i2izxjyay-hdf5-cpp-static-x86_64-unknown-linux-musl-1.14.6-dev/lib/cmake -DBUILD_STATIC_LIBS:BOOL=TRUE -DBUILD_SHARED_LIBS:BOOL=FALSE -DHDF5_BUILD_CPP_LIB:BOOL=TRUE -DHDF5_BUILD_FORTRAN:BOOL=FALSE -DHDF5_ENABLE_SZIP_SUPPORT:BOOL=TRUE -DHDF5_ENABLE_PARALLEL:BOOL=FALSE -DHDF5_BUILD_JAVA:BOOL=FALSE -DHDF5_ENABLE_THREADSAFE:BOOL=FALSE -DHDF5_BUILD_HL_LIB:BOOL=TRUE -DHDF5_ENABLE_NONSTANDARD_FEATURE_FLOAT16:BOOL=TRUE -DBUILD_SHARED_LIBS:BOOL=OFF -DCMAKE_SKIP_INSTALL_RPATH=On -DCMAKE_SYSTEM_NAME=Linux -DCMAKE_SYSTEM_PROCESSOR=x86_64 -DCMAKE_HOST_SYSTEM_NAME=Linux -DCMAKE_HOST_SYSTEM_PROCESSOR=x86_64 -DCMAKE_CROSSCOMPILING_EMULATOR=env -DCMAKE_LINK_SEARCH_START_STATIC=ON
-- The C compiler identification is GNU 15.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/3wfhdw8sw94c4l0h2j0lrrip0w3r3qqz-x86_64-unknown-linux-musl-gcc-wrapper-15.2.0/bin/x86_64-unknown-linux-musl-gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Final: share
-- Looking for include file sys/file.h
-- Looking for include file sys/file.h - found
-- Looking for include files sys/file.h, sys/ioctl.h
-- Looking for include files sys/file.h, sys/ioctl.h - found
-- Looking for 3 include files sys/file.h, ..., sys/resource.h
-- Looking for 3 include files sys/file.h, ..., sys/resource.h - found
-- Looking for 4 include files sys/file.h, ..., sys/socket.h
-- Looking for 4 include files sys/file.h, ..., sys/socket.h - found
-- Looking for 5 include files sys/file.h, ..., sys/stat.h
-- Looking for 5 include files sys/file.h, ..., sys/stat.h - found
-- Looking for 6 include files sys/file.h, ..., sys/time.h
-- Looking for 6 include files sys/file.h, ..., sys/time.h - found
-- Looking for 7 include files sys/file.h, ..., sys/types.h
-- Looking for 7 include files sys/file.h, ..., sys/types.h - found
-- Looking for 8 include files sys/file.h, ..., features.h
-- Looking for 8 include files sys/file.h, ..., features.h - found
-- Looking for 9 include files sys/file.h, ..., dirent.h
-- Looking for 9 include files sys/file.h, ..., dirent.h - found
-- Looking for 10 include files sys/file.h, ..., unistd.h
-- Looking for 10 include files sys/file.h, ..., unistd.h - found
-- Looking for 11 include files sys/file.h, ..., pwd.h
-- Looking for 11 include files sys/file.h, ..., pwd.h - found
-- Looking for 12 include files sys/file.h, ..., pthread.h
-- Looking for 12 include files sys/file.h, ..., pthread.h - found
-- Looking for 13 include files sys/file.h, ..., dlfcn.h
-- Looking for 13 include files sys/file.h, ..., dlfcn.h - found
-- Looking for 14 include files sys/file.h, ..., netinet/in.h
-- Looking for 14 include files sys/file.h, ..., netinet/in.h - found
-- Looking for 15 include files sys/file.h, ..., netdb.h
-- Looking for 15 include files sys/file.h, ..., netdb.h - found
-- Looking for 16 include files sys/file.h, ..., arpa/inet.h
-- Looking for 16 include files sys/file.h, ..., arpa/inet.h - found
-- Looking for include file quadmath.h
-- Looking for include file quadmath.h - found
-- Looking for ceil in m;
-- Looking for ceil in m; - found
-- Looking for dlopen in dl;m
-- Looking for dlopen in dl;m - found
-- Looking for WSAStartup in ws2_32;m;dl
-- Looking for WSAStartup in ws2_32;m;dl - not found
-- Looking for gethostbyname in wsock32;m;dl
-- Looking for gethostbyname in wsock32;m;dl - not found
-- Looking for gethostname in ucb;m;dl
-- Looking for gethostname in ucb;m;dl - not found
-- Looking for sys/types.h
-- Looking for sys/types.h - found
-- Looking for stdint.h
-- Looking for stdint.h - found
-- Looking for stddef.h
-- Looking for stddef.h - found
-- Check size of char
-- Check size of char - done
-- Check size of short
-- Check size of short - done
-- Check size of int
-- Check size of int - done
-- Check size of unsigned
-- Check size of unsigned - done
-- Check size of long
-- Check size of long - done
-- Check size of long long
-- Check size of long long - done
-- Check size of float
-- Check size of float - done
-- Check size of double
-- Check size of double - done
-- Check size of long double
-- Check size of long double - done
-- Check size of int8_t
-- Check size of int8_t - done
-- Check size of uint8_t
-- Check size of uint8_t - done
-- Check size of int_least8_t
-- Check size of int_least8_t - done
-- Check size of uint_least8_t
-- Check size of uint_least8_t - done
-- Check size of int_fast8_t
-- Check size of int_fast8_t - done
-- Check size of uint_fast8_t
-- Check size of uint_fast8_t - done
-- Check size of int16_t
-- Check size of int16_t - done
-- Check size of uint16_t
-- Check size of uint16_t - done
-- Check size of int_least16_t
-- Check size of int_least16_t - done
-- Check size of uint_least16_t
-- Check size of uint_least16_t - done
-- Check size of int_fast16_t
-- Check size of int_fast16_t - done
-- Check size of uint_fast16_t
-- Check size of uint_fast16_t - done
-- Check size of int32_t
-- Check size of int32_t - done
-- Check size of uint32_t
-- Check size of uint32_t - done
-- Check size of int_least32_t
-- Check size of int_least32_t - done
-- Check size of uint_least32_t
-- Check size of uint_least32_t - done
-- Check size of int_fast32_t
-- Check size of int_fast32_t - done
-- Check size of uint_fast32_t
-- Check size of uint_fast32_t - done
-- Check size of int64_t
-- Check size of int64_t - done
-- Check size of uint64_t
-- Check size of uint64_t - done
-- Check size of int_least64_t
-- Check size of int_least64_t - done
-- Check size of uint_least64_t
-- Check size of uint_least64_t - done
-- Check size of int_fast64_t
-- Check size of int_fast64_t - done
-- Check size of uint_fast64_t
-- Check size of uint_fast64_t - done
-- Check size of size_t
-- Check size of size_t - done
-- Check size of ssize_t
-- Check size of ssize_t - done
-- Check size of ptrdiff_t
-- Check size of ptrdiff_t - done
-- Check size of off_t
-- Check size of off_t - done
-- Check size of time_t
-- Check size of time_t - done
-- Check size of _Bool
-- Check size of _Bool - done
-- Looking for CLOCK_MONOTONIC
-- Looking for CLOCK_MONOTONIC - not found
-- Performing Test H5_HAVE_TM_GMTOFF
-- Performing Test H5_HAVE_TM_GMTOFF - Success
-- Performing Test H5_HAVE___TM_GMTOFF
-- Performing Test H5_HAVE___TM_GMTOFF - Success
-- Performing Test H5_HAVE_STRUCT_TIMEZONE
-- Performing Test H5_HAVE_STRUCT_TIMEZONE - Failed
-- Looking for gettimeofday
-- Looking for gettimeofday - found
-- Performing Test H5_HAVE_STAT_ST_BLOCKS
-- Performing Test H5_HAVE_STAT_ST_BLOCKS - Success
-- Looking for ioctl
-- Looking for ioctl - found
-- Performing Test H5_HAVE_STRUCT_VIDEOCONFIG
-- Performing Test H5_HAVE_STRUCT_VIDEOCONFIG - Failed
-- Performing Test H5_HAVE_STRUCT_TEXT_INFO
-- Performing Test H5_HAVE_STRUCT_TEXT_INFO - Failed
-- Looking for _getvideoconfig
-- Looking for _getvideoconfig - not found
-- Looking for gettextinfo
-- Looking for gettextinfo - not found
-- Looking for _scrsize
-- Looking for _scrsize - not found
-- Looking for GetConsoleScreenBufferInfo
-- Looking for GetConsoleScreenBufferInfo - not found
-- Looking for TIOCGWINSZ
-- Looking for TIOCGWINSZ - found
-- Looking for TIOCGETD
-- Looking for TIOCGETD - found
-- Looking for alarm
-- Looking for alarm - found
-- Looking for fcntl
-- Looking for fcntl - found
-- Looking for flock
-- Looking for flock - found
-- Looking for fork
-- Looking for fork - found
-- Looking for gethostname
-- Looking for gethostname - found
-- Looking for getrusage
-- Looking for getrusage - found
-- Looking for pread
-- Looking for pread - found
-- Looking for pwrite
-- Looking for pwrite - found
-- Looking for rand_r
-- Looking for rand_r - found
-- Looking for random
-- Looking for random - found
-- Looking for strcasestr
-- Looking for strcasestr - found
-- Looking for strdup
-- Looking for strdup - found
-- Looking for symlink
-- Looking for symlink - found
-- Looking for tmpfile
-- Looking for tmpfile - found
-- Looking for asprintf
-- Looking for asprintf - found
-- Looking for vasprintf
-- Looking for vasprintf - found
-- Looking for waitpid
-- Looking for waitpid - found
-- Looking for sigsetjmp
-- Looking for sigsetjmp - found
-- Looking for clock_gettime
-- Looking for clock_gettime - found
-- Looking for clock_gettime in rt
-- Looking for clock_gettime in rt - found
-- Looking for clock_gettime in posix4
-- Looking for clock_gettime in posix4 - not found
-- Check size of CLOCK_MONOTONIC_COARSE
-- Check size of CLOCK_MONOTONIC_COARSE - done
-- Checking if _Float16 support is available
-- Check size of _Float16
-- Check size of _Float16 - done
-- Looking for FLT16_EPSILON
-- Looking for FLT16_EPSILON - not found
-- Looking for FLT16_MIN
-- Looking for FLT16_MIN - not found
-- Looking for FLT16_MAX
-- Looking for FLT16_MAX - not found
-- Looking for FLT16_MIN_10_EXP
-- Looking for FLT16_MIN_10_EXP - not found
-- Looking for FLT16_MAX_10_EXP
-- Looking for FLT16_MAX_10_EXP - not found
-- Looking for FLT16_MANT_DIG
-- Looking for FLT16_MANT_DIG - not found
-- _Float16 support has been disabled since the required macros (FLT16_MAX, FLT16_EPSILON, etc. were not found)
-- Could NOT find Perl (missing: PERL_EXECUTABLE) 
-- ... disable color and URL extended diagnostic messages
-- ....All Warnings are enabled
-- Found ZLIB: /nix/store/s3jbszdy529mw8db89m2wyp2frjfim2n-zlib-static-x86_64-unknown-linux-musl-1.3.2/lib/libz.a (found version "1.3.2")
CMake Error at /nix/store/kgkwplrlrfrzh1ixbbq048z8ff4snv8m-libaec-static-x86_64-unknown-linux-musl-1.1.6/lib/cmake/libaec/libaec-config.cmake:52 (include):
  include could not find requested file:

    /nix/store/kgkwplrlrfrzh1ixbbq048z8ff4snv8m-libaec-static-x86_64-unknown-linux-musl-1.1.6/lib/cmake/libaec/libaec_shared-targets.cmake
Call Stack (most recent call first):
  CMakeFilters.cmake:186 (find_package)
  CMakeLists.txt:921 (include)


CMake Warning at CMakeFilters.cmake:186 (find_package):
  Found package configuration file:

    /nix/store/kgkwplrlrfrzh1ixbbq048z8ff4snv8m-libaec-static-x86_64-unknown-linux-musl-1.1.6/lib/cmake/libaec/libaec-config.cmake

  but it set libaec_FOUND to FALSE so package "libaec" is considered to be
  NOT FOUND.  Reason given by package:

  SHARED versions of libaec::aec and libaec::sz not found.

Call Stack (most recent call first):
  CMakeLists.txt:921 (include)


CMake Warning at CMakeFilters.cmake:221 (message):
  SZIP support in HDF5 was enabled but not found
Call Stack (most recent call first):
  CMakeLists.txt:921 (include)


-- The CXX compiler identification is GNU 15.2.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/3wfhdw8sw94c4l0h2j0lrrip0w3r3qqz-x86_64-unknown-linux-musl-gcc-wrapper-15.2.0/bin/x86_64-unknown-linux-musl-g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- ... disable color and URL extended diagnostic messages
-- ....All Warnings are enabled
-- HDF5 Example H5EX_RESOURCES_DIR: /build/source/config/cmake
-- HDF5 H5_LIBVER_DIR: 114 HDF5_API_VERSION: v114
-- HDF5 Example link libs: hdf5-static;hdf5_hl-static;hdf5_cpp-static;hdf5_hl_cpp-static Includes: /build/source/src;/build/source/src/H5FDsubfiling;/build/source/build/src;/build/source/hl/src;/build/source/build/hl/src;/build/source/hl/c++/src;/build/source/build/hl/c++/src
-- HDF5 link libs: hdf5-static;hdf5_hl-static;hdf5_cpp-static;hdf5_hl_cpp-static
-- HDF5 H5_LIBVER_DIR: 114 HDF5_VERSION_MAJOR: 1.14
-- Configuring incomplete, errors occurred!
error: Cannot build '/nix/store/9mn9dicxzkcvx1aa7clc2cll4i103rpl-hdf5-cpp-static-x86_64-unknown-linux-musl-1.14.6.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/3xawkmxvv7rxz1zlzdj06n9q715fx1wj-hdf5-cpp-static-x86_64-unknown-linux-musl-1.14.6-bin
         /nix/store/rqr4f5r3gs8rdzw05rbri9icdnpd8gzv-hdf5-cpp-static-x86_64-unknown-linux-musl-1.14.6
         /nix/store/z85ip4kd0csr1ffxkdx1hc2i2izxjyay-hdf5-cpp-static-x86_64-unknown-linux-musl-1.14.6-dev
```
