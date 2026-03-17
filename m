From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fceux{,-qt5}
Date: Tue, 17 Mar 2026 03:12:16 +0000
Message-ID: <500611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500611
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)
- Unstable

### Steps to reproduce

- build `fceux` or `fceux-qt5`. `fceux-qt6` issues are unrelated.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/323145008

### Relevant log output
```console
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/l6nrxr79h4dixgs7zgikywnrsfxmmjbi-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./attic/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./attic/config.guess
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/15d82vsf5nafr6cb11a40l3x9f3yj7aj-fceux-2.6.6-unstable-2025-01-20/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/15d82vsf5nafr6cb11a40l3x9f3yj7aj-fceux-2.6.6-unstable-2025-01-20/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/15d82vsf5nafr6cb11a40l3x9f3yj7aj-fceux-2.6.6-unstable-2025-01-20/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/15d82vsf5nafr6cb11a40l3x9f3yj7aj-fceux-2.6.6-unstable-2025-01-20/share/doc/fceux -DCMAKE_INSTALL_INFODIR=/nix/store/15d82vsf5nafr6cb11a40l3x9f3yj7aj-fceux-2.6.6-unstable-2025-01-20/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/15d82vsf5nafr6cb11a40l3x9f3yj7aj-fceux-2.6.6-unstable-2025-01-20/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/15d82vsf5nafr6cb11a40l3x9f3yj7aj-fceux-2.6.6-unstable-2025-01-20/include -DCMAKE_INSTALL_SBINDIR=/nix/store/15d82vsf5nafr6cb11a40l3x9f3yj7aj-fceux-2.6.6-unstable-2025-01-20/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/15d82vsf5nafr6cb11a40l3x9f3yj7aj-fceux-2.6.6-unstable-2025-01-20/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/15d82vsf5nafr6cb11a40l3x9f3yj7aj-fceux-2.6.6-unstable-2025-01-20/lib -DCMAKE_STRIP=/nix/store/0j1ajvl2qwwb9n5a91hzd0j98fk9fa3k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/0j1ajvl2qwwb9n5a91hzd0j98fk9fa3k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/0j1ajvl2qwwb9n5a91hzd0j98fk9fa3k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/15d82vsf5nafr6cb11a40l3x9f3yj7aj-fceux-2.6.6-unstable-2025-01-20
CMake Deprecation Warning at CMakeLists.txt:2 (cmake_minimum_required):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.


-- The C compiler identification is GNU 14.3.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/0j1ajvl2qwwb9n5a91hzd0j98fk9fa3k-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/0j1ajvl2qwwb9n5a91hzd0j98fk9fa3k-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Attempting to determine Qt Version...
-- Found Qt Version: 5.15.18
-- GUI Frontend: Qt5
-- Qt5 Help Module Found
-- Qt5 Network Module Found
-- Qt5 Qml Module Found
-- Qt5 UiTools Module Found
-- OpenGL preference: LEGACY
-- Found PkgConfig: /nix/store/x06h0jfzv99c3dmb8pj8wbmy0v9wj6bd-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Found OpenGL: /nix/store/44iwa5fdrx4hgzf3l9j9q9y5zffwgigy-libglvnd-1.7.0/lib/libOpenGL.so
-- Found ZLIB: /nix/store/3j0jwcygamiza2n1ga69sdk6skaz5k3k-zlib-1.3.2/lib/libz.so (found version "1.3.2")
-- Address Sanitizer Disabled
-- Checking for module 'minizip'
--   Found minizip, version 1.3.2
-- Using System minizip 1.3.2
-- Checking for module 'libarchive'
--   No package 'libarchive' found
-- Checking for module 'x264'
--   Found x264, version 0.164.x
-- Using System X264 Encoder Library 0.164.x
-- Checking for module 'x265'
--   No package 'x265' found
-- Checking for modules 'libavcodec;libavformat;libavutil;libswresample;libswscale'
--   Found libavcodec, version 62.11.100
--   Found libavformat, version 62.3.100
--   Found libavutil, version 60.8.100
--   Found libswresample, version 6.1.100
--   Found libswscale, version 9.1.100
-- Using System Libav Library 
-- Checking for module 'x11'
--   Found x11, version 1.8.12
-- Has X11 Library 1.8.12
-- Checking for module 'xkbcommon'
--   Found xkbcommon, version 1.11.0
-- Has XKB Library 1.11.0
-- Checking for module 'sdl2'
--   Found sdl2, version 2.32.60
-- Checking for one of the modules 'lua5.1;lua-5.1'
-- Using System Lua 5.1.5
-- Using System zlib 1.3.2
-- Configuring done (1.6s)
-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j2 SHELL=/nix/store/6ph0zypyfc09fw6hlc1ygjvk2hv4j9vd-bash-5.3p3/bin/bash
[  0%] Built target fceux_autogen_timestamp_deps
[  1%] Automatic MOC and UIC for target fceux
AutoMoc: /build/source/src/drivers/Qt/HelpPages.h:0: Note: No relevant classes found. No output generated.
[  1%] Built target fceux_autogen
[  1%] Automatic RCC for ../resources.qrc
[  1%] Generating fceux_git_info.cpp
Output File: /build/source/build/src/fceux_git_info.cpp
/build/source/scripts/genGitHdr.sh: line 8: git: not found
/build/source/scripts/genGitHdr.sh: line 10: git: not found
Git URL:  
Git Rev:  
Generated /build/source/build/src/fceux_git_info.cpp
[  2%] Building CXX object src/CMakeFiles/fceux.dir/fceux_autogen/mocs_compilation.cpp.o
[  2%] Building CXX object src/CMakeFiles/fceux.dir/asm.cpp.o
[  2%] Building CXX object src/CMakeFiles/fceux.dir/cart.cpp.o
[  3%] Building CXX object src/CMakeFiles/fceux.dir/cheat.cpp.o
[  3%] Building CXX object src/CMakeFiles/fceux.dir/conddebug.cpp.o
[  3%] Building CXX object src/CMakeFiles/fceux.dir/config.cpp.o
[  4%] Building CXX object src/CMakeFiles/fceux.dir/debug.cpp.o
[  4%] Building CXX object src/CMakeFiles/fceux.dir/debugsymboltable.cpp.o
[  4%] Building CXX object src/CMakeFiles/fceux.dir/drawing.cpp.o
[  4%] Building CXX object src/CMakeFiles/fceux.dir/fceu.cpp.o
[  5%] Building CXX object src/CMakeFiles/fceux.dir/fds.cpp.o
[  5%] Building CXX object src/CMakeFiles/fceux.dir/file.cpp.o
In file included from /nix/store/k3qc3y1f6i8g2dgz5z0cf00dj4xc5rrv-gcc-14.3.0/include/c++/14.3.0/ios:42,
                 from /nix/store/k3qc3y1f6i8g2dgz5z0cf00dj4xc5rrv-gcc-14.3.0/include/c++/14.3.0/istream:40,
                 from /nix/store/k3qc3y1f6i8g2dgz5z0cf00dj4xc5rrv-gcc-14.3.0/include/c++/14.3.0/fstream:40,
                 from /build/source/src/file.cpp:28:
In static member function 'static constexpr std::size_t std::char_traits<char>::length(const char_type*)',
    inlined from 'std::__cxx11::basic_string<_CharT, _Traits, _Alloc>::basic_string(const _CharT*, const _Alloc&) [with <template-parameter-2-1> = std::allocator<char>; _CharT = char; _Traits = std::char_traits<char>; _Alloc = std::allocator<char>]' at /nix/store/k3qc3y1f6i8g2dgz5z0cf00dj4xc5rrv-gcc-14.3.0/include/c++/14.3.0/bits/basic_string.h:653:49,
    inlined from 'std::string FCEU_MakePath(int, const char*)' at /build/source/src/file.cpp:605:9:
/nix/store/k3qc3y1f6i8g2dgz5z0cf00dj4xc5rrv-gcc-14.3.0/include/c++/14.3.0/bits/char_traits.h:391:32: warning: 'ret' may be used uninitialized [-Wmaybe-uninitialized]
  391 |         return __builtin_strlen(__s);
      |                ~~~~~~~~~~~~~~~~^~~~~
<built-in>: In function 'std::string FCEU_MakePath(int, const char*)':
<built-in>: note: by argument 1 of type 'const char*' to 'long unsigned int __builtin_strlen(const char*)' declared here
/build/source/src/file.cpp:588:14: note: 'ret' declared here
  588 |         char ret[FILENAME_MAX];
      |              ^~~
In static member function 'static constexpr void std::char_traits<char>::assign(char_type&, const char_type&)',
    inlined from 'static void std::__cxx11::basic_string<_CharT, _Traits, _Alloc>::_S_copy(_CharT*, const _CharT*, size_type) [with _CharT = char; _Traits = std::char_traits<char>; _Alloc = std::allocator<char>]' at /nix/store/k3qc3y1f6i8g2dgz5z0cf00dj4xc5rrv-gcc-14.3.0/include/c++/14.3.0/bits/basic_string.h:433:23,
    inlined from 'static void std::__cxx11::basic_string<_CharT, _Traits, _Alloc>::_S_copy_chars(_CharT*, const _CharT*, const _CharT*) [with _CharT = char; _Traits = std::char_traits<char>; _Alloc = std::allocator<char>]' at /nix/store/k3qc3y1f6i8g2dgz5z0cf00dj4xc5rrv-gcc-14.3.0/include/c++/14.3.0/bits/basic_string.h:489:16,
    inlined from 'void std::__cxx11::basic_string<_CharT, _Traits, _Alloc>::_M_construct(_InIterator, _InIterator, std::forward_iterator_tag) [with _FwdIterator = const char*; _CharT = char; _Traits = std::char_traits<char>; _Alloc = std::allocator<char>]' at /nix/store/k3qc3y1f6i8g2dgz5z0cf00dj4xc5rrv-gcc-14.3.0/include/c++/14.3.0/bits/basic_string.tcc:247:21,
    inlined from 'std::__cxx11::basic_string<_CharT, _Traits, _Alloc>::basic_string(const _CharT*, const _Alloc&) [with <template-parameter-2-1> = std::allocator<char>; _CharT = char; _Traits = std::char_traits<char>; _Alloc = std::allocator<char>]' at /nix/store/k3qc3y1f6i8g2dgz5z0cf00dj4xc5rrv-gcc-14.3.0/include/c++/14.3.0/bits/basic_string.h:654:14,
    inlined from 'std::string FCEU_MakePath(int, const char*)' at /build/source/src/file.cpp:605:9:
/nix/store/k3qc3y1f6i8g2dgz5z0cf00dj4xc5rrv-gcc-14.3.0/include/c++/14.3.0/bits/char_traits.h:350:16: warning: 'ret' may be used uninitialized [-Wmaybe-uninitialized]
  350 |         __c1 = __c2;
      |                ^~~~
/build/source/src/file.cpp: In function 'std::string FCEU_MakePath(int, const char*)':
/build/source/src/file.cpp:588:14: note: 'ret' declared here
  588 |         char ret[FILENAME_MAX];
      |              ^~~
[  5%] Building CXX object src/CMakeFiles/fceux.dir/emufile.cpp.o
[  6%] Building CXX object src/CMakeFiles/fceux.dir/filter.cpp.o
[  6%] Building CXX object src/CMakeFiles/fceux.dir/ines.cpp.o
[  6%] Building CXX object src/CMakeFiles/fceux.dir/input.cpp.o
[  7%] Building CXX object src/CMakeFiles/fceux.dir/ld65dbg.cpp.o
[  7%] Building CXX object src/CMakeFiles/fceux.dir/movie.cpp.o
[  7%] Building CXX object src/CMakeFiles/fceux.dir/netplay.cpp.o
[  7%] Building CXX object src/CMakeFiles/fceux.dir/nsf.cpp.o
[  8%] Building CXX object src/CMakeFiles/fceux.dir/oldmovie.cpp.o
[  8%] Building CXX object src/CMakeFiles/fceux.dir/palette.cpp.o
[  8%] Building CXX object src/CMakeFiles/fceux.dir/profiler.cpp.o
[  9%] Building CXX object src/CMakeFiles/fceux.dir/ppu.cpp.o
[  9%] Building CXX object src/CMakeFiles/fceux.dir/sound.cpp.o
[  9%] Building CXX object src/CMakeFiles/fceux.dir/state.cpp.o
[ 10%] Building CXX object src/CMakeFiles/fceux.dir/unif.cpp.o
[ 10%] Building CXX object src/CMakeFiles/fceux.dir/video.cpp.o
[ 10%] Building CXX object src/CMakeFiles/fceux.dir/vsuni.cpp.o
[ 11%] Building CXX object src/CMakeFiles/fceux.dir/wave.cpp.o
[ 11%] Building CXX object src/CMakeFiles/fceux.dir/x6502.cpp.o
[ 11%] Building CXX object src/CMakeFiles/fceux.dir/lua-engine.cpp.o
[ 11%] Building CXX object src/CMakeFiles/fceux.dir/boards/01-222.cpp.o
[ 12%] Building CXX object src/CMakeFiles/fceux.dir/boards/09-034a.cpp.o
[ 12%] Building CXX object src/CMakeFiles/fceux.dir/boards/103.cpp.o
[ 12%] Building CXX object src/CMakeFiles/fceux.dir/boards/106.cpp.o
[ 13%] Building CXX object src/CMakeFiles/fceux.dir/boards/108.cpp.o
[ 13%] Building CXX object src/CMakeFiles/fceux.dir/boards/112.cpp.o
[ 13%] Building CXX object src/CMakeFiles/fceux.dir/boards/116.cpp.o
[ 14%] Building CXX object src/CMakeFiles/fceux.dir/boards/117.cpp.o
[ 14%] Building CXX object src/CMakeFiles/fceux.dir/boards/120.cpp.o
[ 14%] Building CXX object src/CMakeFiles/fceux.dir/boards/121.cpp.o
[ 14%] Building CXX object src/CMakeFiles/fceux.dir/boards/12in1.cpp.o
[ 15%] Building CXX object src/CMakeFiles/fceux.dir/boards/156.cpp.o
[ 15%] Building CXX object src/CMakeFiles/fceux.dir/boards/158B.cpp.o
[ 15%] Building CXX object src/CMakeFiles/fceux.dir/boards/15.cpp.o
[ 16%] Building CXX object src/CMakeFiles/fceux.dir/boards/164.cpp.o
[ 16%] Building CXX object src/CMakeFiles/fceux.dir/boards/168.cpp.o
[ 16%] Building CXX object src/CMakeFiles/fceux.dir/boards/170.cpp.o
[ 17%] Building CXX object src/CMakeFiles/fceux.dir/boards/175.cpp.o
[ 17%] Building CXX object src/CMakeFiles/fceux.dir/boards/176.cpp.o
[ 17%] Building CXX object src/CMakeFiles/fceux.dir/boards/177.cpp.o
[ 18%] Building CXX object src/CMakeFiles/fceux.dir/boards/178.cpp.o
[ 18%] Building CXX object src/CMakeFiles/fceux.dir/boards/183.cpp.o
[ 18%] Building CXX object src/CMakeFiles/fceux.dir/boards/185.cpp.o
[ 18%] Building CXX object src/CMakeFiles/fceux.dir/boards/186.cpp.o
[ 19%] Building CXX object src/CMakeFiles/fceux.dir/boards/187.cpp.o
[ 19%] Building CXX object src/CMakeFiles/fceux.dir/boards/189.cpp.o
[ 19%] Building CXX object src/CMakeFiles/fceux.dir/boards/18.cpp.o
[ 20%] Building CXX object src/CMakeFiles/fceux.dir/boards/190.cpp.o
[ 20%] Building CXX object src/CMakeFiles/fceux.dir/boards/193.cpp.o
[ 20%] Building CXX object src/CMakeFiles/fceux.dir/boards/199.cpp.o
[ 21%] Building CXX object src/CMakeFiles/fceux.dir/boards/206.cpp.o
[ 21%] Building CXX object src/CMakeFiles/fceux.dir/boards/208.cpp.o
[ 21%] Building CXX object src/CMakeFiles/fceux.dir/boards/222.cpp.o
[ 21%] Building CXX object src/CMakeFiles/fceux.dir/boards/225.cpp.o
[ 22%] Building CXX object src/CMakeFiles/fceux.dir/boards/228.cpp.o
[ 22%] Building CXX object src/CMakeFiles/fceux.dir/boards/230.cpp.o
[ 22%] Building CXX object src/CMakeFiles/fceux.dir/boards/232.cpp.o
[ 23%] Building CXX object src/CMakeFiles/fceux.dir/boards/234.cpp.o
[ 23%] Building CXX object src/CMakeFiles/fceux.dir/boards/235.cpp.o
[ 23%] Building CXX object src/CMakeFiles/fceux.dir/boards/244.cpp.o
[ 24%] Building CXX object src/CMakeFiles/fceux.dir/boards/246.cpp.o
[ 24%] Building CXX object src/CMakeFiles/fceux.dir/boards/252.cpp.o
[ 24%] Building CXX object src/CMakeFiles/fceux.dir/boards/253.cpp.o
[ 25%] Building CXX object src/CMakeFiles/fceux.dir/boards/28.cpp.o
[ 25%] Building CXX object src/CMakeFiles/fceux.dir/boards/32.cpp.o
[ 25%] Building CXX object src/CMakeFiles/fceux.dir/boards/33.cpp.o
[ 25%] Building CXX object src/CMakeFiles/fceux.dir/boards/34.cpp.o
[ 26%] Building CXX object src/CMakeFiles/fceux.dir/boards/354.cpp.o
[ 26%] Building CXX object src/CMakeFiles/fceux.dir/boards/413.cpp.o
[ 26%] Building CXX object src/CMakeFiles/fceux.dir/boards/471.cpp.o
[ 27%] Building CXX object src/CMakeFiles/fceux.dir/boards/451.cpp.o
[ 27%] Building CXX object src/CMakeFiles/fceux.dir/boards/36.cpp.o
[ 27%] Building CXX object src/CMakeFiles/fceux.dir/boards/3d-block.cpp.o
[ 28%] Building CXX object src/CMakeFiles/fceux.dir/boards/40.cpp.o
[ 28%] Building CXX object src/CMakeFiles/fceux.dir/boards/411120-c.cpp.o
[ 28%] Building CXX object src/CMakeFiles/fceux.dir/boards/41.cpp.o
[ 28%] Building CXX object src/CMakeFiles/fceux.dir/boards/42.cpp.o
[ 29%] Building CXX object src/CMakeFiles/fceux.dir/boards/43.cpp.o
[ 29%] Building CXX object src/CMakeFiles/fceux.dir/boards/46.cpp.o
[ 29%] Building CXX object src/CMakeFiles/fceux.dir/boards/50.cpp.o
[ 30%] Building CXX object src/CMakeFiles/fceux.dir/boards/51.cpp.o
[ 30%] Building CXX object src/CMakeFiles/fceux.dir/boards/57.cpp.o
[ 30%] Building CXX object src/CMakeFiles/fceux.dir/boards/603-5052.cpp.o
[ 31%] Building CXX object src/CMakeFiles/fceux.dir/boards/62.cpp.o
[ 31%] Building CXX object src/CMakeFiles/fceux.dir/boards/65.cpp.o
[ 31%] Building CXX object src/CMakeFiles/fceux.dir/boards/67.cpp.o
[ 32%] Building CXX object src/CMakeFiles/fceux.dir/boards/68.cpp.o
[ 32%] Building CXX object src/CMakeFiles/fceux.dir/boards/69.cpp.o
[ 32%] Building CXX object src/CMakeFiles/fceux.dir/boards/71.cpp.o
[ 32%] Building CXX object src/CMakeFiles/fceux.dir/boards/72.cpp.o
[ 33%] Building CXX object src/CMakeFiles/fceux.dir/boards/77.cpp.o
[ 33%] Building CXX object src/CMakeFiles/fceux.dir/boards/79.cpp.o
[ 33%] Building CXX object src/CMakeFiles/fceux.dir/boards/80013-B.cpp.o
[ 34%] Building CXX object src/CMakeFiles/fceux.dir/boards/80.cpp.o
[ 34%] Building CXX object src/CMakeFiles/fceux.dir/boards/8157.cpp.o
[ 34%] Building CXX object src/CMakeFiles/fceux.dir/boards/8237.cpp.o
[ 35%] Building CXX object src/CMakeFiles/fceux.dir/boards/82.cpp.o
[ 35%] Building CXX object src/CMakeFiles/fceux.dir/boards/830118C.cpp.o
[ 35%] Building CXX object src/CMakeFiles/fceux.dir/boards/88.cpp.o
[ 35%] Building CXX object src/CMakeFiles/fceux.dir/boards/8in1.cpp.o
[ 36%] Building CXX object src/CMakeFiles/fceux.dir/boards/90.cpp.o
[ 36%] Building CXX object src/CMakeFiles/fceux.dir/boards/91.cpp.o
[ 36%] Building CXX object src/CMakeFiles/fceux.dir/boards/96.cpp.o
[ 37%] Building CXX object src/CMakeFiles/fceux.dir/boards/99.cpp.o
[ 37%] Building CXX object src/CMakeFiles/fceux.dir/boards/a9746.cpp.o
[ 37%] Building CXX object src/CMakeFiles/fceux.dir/boards/ac-08.cpp.o
[ 38%] Building CXX object src/CMakeFiles/fceux.dir/boards/addrlatch.cpp.o
[ 38%] Building CXX object src/CMakeFiles/fceux.dir/boards/ax5705.cpp.o
[ 38%] Building CXX object src/CMakeFiles/fceux.dir/boards/bandai.cpp.o
[ 38%] Building CXX object src/CMakeFiles/fceux.dir/boards/bb.cpp.o
[ 39%] Building CXX object src/CMakeFiles/fceux.dir/boards/bmc13in1jy110.cpp.o
[ 39%] Building CXX object src/CMakeFiles/fceux.dir/boards/bmc42in1r.cpp.o
[ 39%] Building CXX object src/CMakeFiles/fceux.dir/boards/bmc64in1nr.cpp.o
[ 40%] Building CXX object src/CMakeFiles/fceux.dir/boards/bmc70in1.cpp.o
[ 40%] Building CXX object src/CMakeFiles/fceux.dir/boards/BMW8544.cpp.o
[ 40%] Building CXX object src/CMakeFiles/fceux.dir/boards/bonza.cpp.o
[ 41%] Building CXX object src/CMakeFiles/fceux.dir/boards/bs-5.cpp.o
[ 41%] Building CXX object src/CMakeFiles/fceux.dir/boards/bs4xxxr.cpp.o
[ 41%] Building CXX object src/CMakeFiles/fceux.dir/boards/cheapocabra.cpp.o
[ 42%] Building CXX object src/CMakeFiles/fceux.dir/boards/cityfighter.cpp.o
[ 42%] Building CXX object src/CMakeFiles/fceux.dir/boards/coolboy.cpp.o
[ 42%] Building CXX object src/CMakeFiles/fceux.dir/boards/coolgirl.cpp.o
[ 42%] Building CXX object src/CMakeFiles/fceux.dir/boards/dance2000.cpp.o
[ 43%] Building CXX object src/CMakeFiles/fceux.dir/boards/datalatch.cpp.o
[ 43%] Building CXX object src/CMakeFiles/fceux.dir/boards/dream.cpp.o
[ 43%] Building CXX object src/CMakeFiles/fceux.dir/boards/__dummy_mapper.cpp.o
[ 44%] Building CXX object src/CMakeFiles/fceux.dir/boards/edu2000.cpp.o
[ 44%] Building CXX object src/CMakeFiles/fceux.dir/boards/eh8813a.cpp.o
[ 44%] Building C object src/CMakeFiles/fceux.dir/boards/emu2413.c.o
[ 45%] Building CXX object src/CMakeFiles/fceux.dir/boards/et-100.cpp.o
[ 45%] Building CXX object src/CMakeFiles/fceux.dir/boards/et-4320.cpp.o
[ 45%] Building CXX object src/CMakeFiles/fceux.dir/boards/F-15.cpp.o
[ 45%] Building CXX object src/CMakeFiles/fceux.dir/boards/famicombox.cpp.o
[ 46%] Building CXX object src/CMakeFiles/fceux.dir/boards/ffe.cpp.o
[ 46%] Building CXX object src/CMakeFiles/fceux.dir/boards/fk23c.cpp.o
[ 46%] Building CXX object src/CMakeFiles/fceux.dir/boards/fns.cpp.o
[ 47%] Building CXX object src/CMakeFiles/fceux.dir/boards/ghostbusters63in1.cpp.o
[ 47%] Building CXX object src/CMakeFiles/fceux.dir/boards/gs-2004.cpp.o
[ 47%] Building CXX object src/CMakeFiles/fceux.dir/boards/gs-2013.cpp.o
[ 48%] Building CXX object src/CMakeFiles/fceux.dir/boards/h2288.cpp.o
[ 48%] Building CXX object src/CMakeFiles/fceux.dir/boards/hp10xx_hp20xx.cpp.o
[ 48%] Building CXX object src/CMakeFiles/fceux.dir/boards/hp898f.cpp.o
[ 49%] Building CXX object src/CMakeFiles/fceux.dir/boards/inlnsf.cpp.o
[ 49%] Building CXX object src/CMakeFiles/fceux.dir/boards/karaoke.cpp.o
[ 49%] Building CXX object src/CMakeFiles/fceux.dir/boards/kof97.cpp.o
[ 49%] Building CXX object src/CMakeFiles/fceux.dir/boards/ks7010.cpp.o
[ 50%] Building CXX object src/CMakeFiles/fceux.dir/boards/ks7012.cpp.o
[ 50%] Building CXX object src/CMakeFiles/fceux.dir/boards/ks7013.cpp.o
[ 50%] Building CXX object src/CMakeFiles/fceux.dir/boards/ks7016.cpp.o
[ 51%] Building CXX object src/CMakeFiles/fceux.dir/boards/ks7017.cpp.o
[ 51%] Building CXX object src/CMakeFiles/fceux.dir/boards/ks7030.cpp.o
[ 51%] Building CXX object src/CMakeFiles/fceux.dir/boards/ks7031.cpp.o
[ 52%] Building CXX object src/CMakeFiles/fceux.dir/boards/ks7032.cpp.o
[ 52%] Building CXX object src/CMakeFiles/fceux.dir/boards/ks7037.cpp.o
[ 52%] Building CXX object src/CMakeFiles/fceux.dir/boards/le05.cpp.o
[ 52%] Building CXX object src/CMakeFiles/fceux.dir/boards/ks7057.cpp.o
[ 53%] Building CXX object src/CMakeFiles/fceux.dir/boards/lh32.cpp.o
[ 53%] Building CXX object src/CMakeFiles/fceux.dir/boards/lh53.cpp.o
[ 53%] Building CXX object src/CMakeFiles/fceux.dir/boards/malee.cpp.o
[ 54%] Building CXX object src/CMakeFiles/fceux.dir/boards/mihunche.cpp.o
[ 54%] Building CXX object src/CMakeFiles/fceux.dir/boards/mmc1.cpp.o
[ 54%] Building CXX object src/CMakeFiles/fceux.dir/boards/mmc2and4.cpp.o
[ 55%] Building CXX object src/CMakeFiles/fceux.dir/boards/mmc3.cpp.o
[ 55%] Building CXX object src/CMakeFiles/fceux.dir/boards/mmc5.cpp.o
[ 55%] Building CXX object src/CMakeFiles/fceux.dir/boards/n106.cpp.o
[ 56%] Building CXX object src/CMakeFiles/fceux.dir/boards/n625092.cpp.o
[ 56%] Building CXX object src/CMakeFiles/fceux.dir/boards/novel.cpp.o
[ 56%] Building CXX object src/CMakeFiles/fceux.dir/boards/onebus.cpp.o
[ 56%] Building CXX object src/CMakeFiles/fceux.dir/boards/pec-586.cpp.o
[ 57%] Building CXX object src/CMakeFiles/fceux.dir/boards/rt-01.cpp.o
[ 57%] Building CXX object src/CMakeFiles/fceux.dir/boards/sa-9602b.cpp.o
[ 57%] Building CXX object src/CMakeFiles/fceux.dir/boards/sachen.cpp.o
[ 58%] Building CXX object src/CMakeFiles/fceux.dir/boards/sb-2000.cpp.o
[ 58%] Building CXX object src/CMakeFiles/fceux.dir/boards/sc-127.cpp.o
[ 58%] Building CXX object src/CMakeFiles/fceux.dir/boards/sheroes.cpp.o
[ 59%] Building CXX object src/CMakeFiles/fceux.dir/boards/sl1632.cpp.o
[ 59%] Building CXX object src/CMakeFiles/fceux.dir/boards/subor.cpp.o
[ 59%] Building CXX object src/CMakeFiles/fceux.dir/boards/super24.cpp.o
[ 59%] Building CXX object src/CMakeFiles/fceux.dir/boards/supervision.cpp.o
[ 60%] Building CXX object src/CMakeFiles/fceux.dir/boards/t-227-1.cpp.o
[ 60%] Building CXX object src/CMakeFiles/fceux.dir/boards/t-262.cpp.o
[ 60%] Building CXX object src/CMakeFiles/fceux.dir/boards/tengen.cpp.o
[ 61%] Building CXX object src/CMakeFiles/fceux.dir/boards/tf-1201.cpp.o
[ 61%] Building CXX object src/CMakeFiles/fceux.dir/boards/transformer.cpp.o
[ 61%] Building CXX object src/CMakeFiles/fceux.dir/boards/unrom512.cpp.o
[ 62%] Building CXX object src/CMakeFiles/fceux.dir/boards/vrc1.cpp.o
[ 62%] Building CXX object src/CMakeFiles/fceux.dir/boards/vrc2and4.cpp.o
[ 62%] Building CXX object src/CMakeFiles/fceux.dir/boards/vrc3.cpp.o
[ 63%] Building CXX object src/CMakeFiles/fceux.dir/boards/vrc5.cpp.o
[ 63%] Building CXX object src/CMakeFiles/fceux.dir/boards/vrc6.cpp.o
[ 63%] Building CXX object src/CMakeFiles/fceux.dir/boards/vrc7.cpp.o
[ 63%] Building CXX object src/CMakeFiles/fceux.dir/boards/vrc7p.cpp.o
[ 64%] Building CXX object src/CMakeFiles/fceux.dir/boards/yoko.cpp.o
[ 64%] Building CXX object src/CMakeFiles/fceux.dir/boards/inx007t.cpp.o
[ 64%] Building CXX object src/CMakeFiles/fceux.dir/input/arkanoid.cpp.o
[ 65%] Building CXX object src/CMakeFiles/fceux.dir/input/bworld.cpp.o
[ 65%] Building CXX object src/CMakeFiles/fceux.dir/input/cursor.cpp.o
[ 65%] Building CXX object src/CMakeFiles/fceux.dir/input/fkb.cpp.o
[ 66%] Building CXX object src/CMakeFiles/fceux.dir/input/fns.cpp.o
[ 66%] Building CXX object src/CMakeFiles/fceux.dir/input/ftrainer.cpp.o
[ 66%] Building CXX object src/CMakeFiles/fceux.dir/input/hypershot.cpp.o
[ 66%] Building CXX object src/CMakeFiles/fceux.dir/input/mahjong.cpp.o
[ 67%] Building CXX object src/CMakeFiles/fceux.dir/input/mouse.cpp.o
[ 67%] Building CXX object src/CMakeFiles/fceux.dir/input/oekakids.cpp.o
[ 67%] Building CXX object src/CMakeFiles/fceux.dir/input/pec586kb.cpp.o
[ 68%] Building CXX object src/CMakeFiles/fceux.dir/input/powerpad.cpp.o
[ 68%] Building CXX object src/CMakeFiles/fceux.dir/input/quiz.cpp.o
[ 68%] Building CXX object src/CMakeFiles/fceux.dir/input/shadow.cpp.o
[ 69%] Building CXX object src/CMakeFiles/fceux.dir/input/snesmouse.cpp.o
[ 69%] Building CXX object src/CMakeFiles/fceux.dir/input/suborkb.cpp.o
[ 69%] Building CXX object src/CMakeFiles/fceux.dir/input/toprider.cpp.o
[ 69%] Building CXX object src/CMakeFiles/fceux.dir/input/virtualboy.cpp.o
[ 70%] Building CXX object src/CMakeFiles/fceux.dir/input/lcdcompzapper.cpp.o
[ 70%] Building CXX object src/CMakeFiles/fceux.dir/input/zapper.cpp.o
[ 70%] Building CXX object src/CMakeFiles/fceux.dir/utils/backward.cpp.o
[ 71%] Building CXX object src/CMakeFiles/fceux.dir/utils/xstring.cpp.o
[ 71%] Building CXX object src/CMakeFiles/fceux.dir/utils/crc32.cpp.o
[ 71%] Building CXX object src/CMakeFiles/fceux.dir/utils/endian.cpp.o
[ 72%] Building CXX object src/CMakeFiles/fceux.dir/utils/general.cpp.o
[ 72%] Building CXX object src/CMakeFiles/fceux.dir/utils/guid.cpp.o
[ 72%] Building CXX object src/CMakeFiles/fceux.dir/utils/md5.cpp.o
[ 73%] Building CXX object src/CMakeFiles/fceux.dir/utils/memory.cpp.o
[ 73%] Building CXX object src/CMakeFiles/fceux.dir/utils/mutex.cpp.o
/build/source/src/utils/mutex.cpp: In constructor 'FCEU::mutex::mutex()':
/build/source/src/utils/mutex.cpp:20:45: warning: 'QMutex::QMutex(RecursionMode)' is deprecated: Use QRecursiveMutex instead of a recursive QMutex [-Wdeprecated-declarations]
   20 |         mtx = new QMutex( QMutex::Recursive );
      |                                             ^
In file included from /nix/store/sx5bmigjqhwaa3dq3yc8hmq1ja6vx1aw-qtbase-5.15.18-dev/include/QtCore/QMutex:1,
                 from /build/source/src/utils/mutex.h:5,
                 from /build/source/src/utils/mutex.cpp:4:
/nix/store/sx5bmigjqhwaa3dq3yc8hmq1ja6vx1aw-qtbase-5.15.18-dev/include/QtCore/qmutex.h:159:14: note: declared here
  159 |     explicit QMutex(RecursionMode mode);
      |              ^~~~~~
[ 73%] Building CXX object src/CMakeFiles/fceux.dir/utils/timeStamp.cpp.o
[ 73%] Building CXX object src/CMakeFiles/fceux.dir/drivers/common/args.cpp.o
[ 74%] Building CXX object src/CMakeFiles/fceux.dir/drivers/common/cheat.cpp.o
[ 74%] Building CXX object src/CMakeFiles/fceux.dir/drivers/common/configSys.cpp.o
[ 74%] Building CXX object src/CMakeFiles/fceux.dir/drivers/common/hq2x.cpp.o
[ 75%] Building CXX object src/CMakeFiles/fceux.dir/drivers/common/hq3x.cpp.o
[ 75%] Building CXX object src/CMakeFiles/fceux.dir/drivers/common/scale2x.cpp.o
[ 75%] Building CXX object src/CMakeFiles/fceux.dir/drivers/common/scale3x.cpp.o
[ 76%] Building CXX object src/CMakeFiles/fceux.dir/drivers/common/scalebit.cpp.o
[ 76%] Building CXX object src/CMakeFiles/fceux.dir/drivers/common/vidblit.cpp.o
[ 76%] Building CXX object src/CMakeFiles/fceux.dir/drivers/common/os_utils.cpp.o
[ 76%] Building C object src/CMakeFiles/fceux.dir/drivers/common/nes_ntsc.c.o
[ 77%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/main.cpp.o
[ 77%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/ConsoleWindow.cpp.o
[ 77%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/ConsoleViewerGL.cpp.o
[ 78%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/ConsoleViewerSDL.cpp.o
[ 78%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/ConsoleViewerQWidget.cpp.o
[ 78%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/ConsoleViewerInterface.cpp.o
[ 79%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/InputConf.cpp.o
[ 79%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/GamePadConf.cpp.o
[ 79%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/FamilyKeyboard.cpp.o
[ 80%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/HotKeyConf.cpp.o
[ 80%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/TimingConf.cpp.o
[ 80%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/FrameTimingStats.cpp.o
[ 80%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/PaletteConf.cpp.o
[ 81%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/PaletteEditor.cpp.o
[ 81%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/ColorMenu.cpp.o
[ 81%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/GuiConf.cpp.o
[ 82%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/HelpPages.cpp.o
[ 82%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/MoviePlay.cpp.o
[ 82%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/MovieRecord.cpp.o
[ 83%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/MovieOptions.cpp.o
[ 83%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/LuaControl.cpp.o
[ 83%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/CheatsConf.cpp.o
[ 83%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/GameGenie.cpp.o
[ 84%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/HexEditor.cpp.o
[ 84%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/MsgLogViewer.cpp.o
[ 84%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/CodeDataLogger.cpp.o
[ 85%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/SymbolicDebug.cpp.o
[ 85%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/ConsoleDebugger.cpp.o
[ 85%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/ConsoleUtilities.cpp.o
[ 86%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/ConsoleVideoConf.cpp.o
/build/source/src/drivers/Qt/ConsoleDebugger.cpp: In member function 'void QAsmView::updateAssemblyView()':
/build/source/src/drivers/Qt/ConsoleDebugger.cpp:3984:79: warning: writing 1 byte into a region of size 0 [-Wstringop-overflow=]
 3984 |                                 snprintf(chr, sizeof(chr), "%02X ", opcode[j] = GetMem(addr++));
      |                                                                     ~~~~~~~~~~^~~~~~~~~~~~~~~~
/build/source/src/drivers/Qt/ConsoleDebugger.cpp:3830:15: note: at offset 3 into destination object 'opcode' of size 3
 3830 |         uint8 opcode[3];
      |               ^~~~~~
[ 86%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/ConsoleSoundConf.cpp.o
[ 86%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/StateRecorderConf.cpp.o
[ 87%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/iNesHeaderEditor.cpp.o
[ 87%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/QtScriptManager.cpp.o
[ 87%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/SplashScreen.cpp.o
[ 87%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/TraceLogger.cpp.o
[ 88%] Building CXX object src/CMakeFiles/fceux.dir/drivers/Qt/AboutWindow.cpp.o
/build/source/src/drivers/Qt/AboutWindow.cpp:26:10: fatal error: unzip.h: No such file or directory
   26 | #include <unzip.h>
      |          ^~~~~~~~~
compilation terminated.
make[2]: *** [src/CMakeFiles/fceux.dir/build.make:4089: src/CMakeFiles/fceux.dir/drivers/Qt/AboutWindow.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:109: src/CMakeFiles/fceux.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.68, NixOS, 25.11 (Xantusia), 25.11.20260131.41e216c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/sqnf0zd85zwg3rrxl5mqbdwj396qk5sy-source`

### Notify maintainers

@sbruder

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/500611
