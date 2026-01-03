From: "JohannesNakayama" <JohannesNakayama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: polybar
Date: Sat, 03 Jan 2026 14:59:45 +0000
Message-ID: <476620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476620
X-GitHub-Login: JohannesNakayama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix-build -E "with <nixpkgs> {}; polybar"`

(Same for `polybarFull`: `nix-build -E "with <nixpkgs> {}; polybarFull"`)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/317896181

### Relevant log output
```console
this derivation will be built:
  /nix/store/gb99cwmakrs4vvdppfzcak3xrymml306-polybar-3.7.2.drv
building '/nix/store/gb99cwmakrs4vvdppfzcak3xrymml306-polybar-3.7.2.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/6xj94qxa9lmv5ad8ixl3xscxky33ddqr-source
source root is source
Running phase: patchPhase
applying patch /nix/store/yfd3qh8qg63rrzzhpmkmi3sabcs7ida6-remove-hardcoded-etc.diff
patching file src/utils/file.cpp
substituteStream() in derivation polybar-3.7.2: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'CMakeLists.txt')
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/wgz50yhvyn10kp68g3ffa0h1khzb55rf-polybar-3.7.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/wgz50yhvyn10kp68g3ffa0h1khzb55rf-polybar-3.7.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/wgz50yhvyn10kp68g3ffa0h1khzb55rf-polybar-3.7.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/wgz50yhvyn10kp68g3ffa0h1khzb55rf-polybar-3.7.2/share/doc/polybar -DCMAKE_INSTALL_INFODIR=/nix/store/wgz50yhvyn10kp68g3ffa0h1khzb55rf-polybar-3.7.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/wgz50yhvyn10kp68g3ffa0h1khzb55rf-polybar-3.7.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/wgz50yhvyn10kp68g3ffa0h1khzb55rf-polybar-3.7.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/wgz50yhvyn10kp68g3ffa0h1khzb55rf-polybar-3.7.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/wgz50yhvyn10kp68g3ffa0h1khzb55rf-polybar-3.7.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/wgz50yhvyn10kp68g3ffa0h1khzb55rf-polybar-3.7.2/lib -DCMAKE_STRIP=/nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/ranlib -DCMAKE_AR=/nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/wgz50yhvyn10kp68g3ffa0h1khzb55rf-polybar-3.7.2
CMake Deprecation Warning at CMakeLists.txt:4 (cmake_minimum_required):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.


-- The CXX compiler identification is GNU 15.2.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Could not detect version with git, falling back to built-in version information.
CMake Warning (dev) at cmake/04-targets.cmake:40 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
Call Stack (most recent call first):
  CMakeLists.txt:42 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at cmake/04-targets.cmake:48 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
Call Stack (most recent call first):
  CMakeLists.txt:42 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at cmake/04-targets.cmake:57 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
Call Stack (most recent call first):
  CMakeLists.txt:42 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at cmake/04-targets.cmake:65 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
Call Stack (most recent call first):
  CMakeLists.txt:42 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Couldn't locate ccache, disabling ccache...
-- Performing Test HAS_SUGGEST_OVERRIDE
-- Performing Test HAS_SUGGEST_OVERRIDE - Success
-- Using supported compiler GNU-15.2.0
-- Found PkgConfig: /nix/store/hxn2qrz1zmk5q01wsb7n3d58brzrsizb-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Checking for module 'cairo-fc'
--   Found cairo-fc, version 1.18.4
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
-- Found CairoFC: /nix/store/wd6lqkzpll686i5q9snd1c9c7glhcqqi-cairo-1.18.4-dev/include;/nix/store/wd6lqkzpll686i5q9snd1c9c7glhcqqi-cairo-1.18.4-dev/include/cairo;/nix/store/ss8rcralsb3b192371ma7kn9wvl3kdx4-freetype-2.13.3-dev/include/freetype2;/nix/store/ss8rcralsb3b192371ma7kn9wvl3kdx4-freetype-2.13.3-dev/include;/nix/store/pp2fbp19cabbdb2dhslf3qnxbsyyvnxm-fontconfig-2.17.1-dev/include;/nix/store/ss8rcralsb3b192371ma7kn9wvl3kdx4-freetype-2.13.3-dev/include/freetype2 (found version "1.18.4")
-- Checking for module 'libuv'
--   Found libuv, version 1.51.0
-- Found LibUV: /nix/store/2073d0wz3jy20vrrhfp2mxck7qjb3lil-libuv-1.51.0-dev/include (found suitable version "1.51.0", minimum required is "1.3.0")
-- Checking for module 'alsa'
--   Found alsa, version 1.2.14
-- Found ALSA: /nix/store/7s5yml5zzmcs11brgbrjj47npr0nw8mw-alsa-lib-1.2.14-dev/include (found version "1.2.14")
-- Checking for module 'libnl-genl-3.0'
--   Found libnl-genl-3.0, version 3.11.0
-- Found LibNlGenl3: /nix/store/69jbmvg3fmb30wpd8g4h7j8kyw9566sx-libnl-3.11.0-dev/include/libnl3 (found version "3.11.0")
-- Checking for module 'xcb-randr'
--   Found xcb-randr, version 1.17.0
-- Found Xcb_RANDR: /nix/store/g3xkwyfnh4lifwyx6kmhnpz9bw2540hm-libxcb-1.17.0-dev/include (found suitable version "1.17.0", minimum required is "1.12")
-- Checking for module 'xcb-composite'
--   Found xcb-composite, version 1.17.0
-- Found Xcb_COMPOSITE: /nix/store/g3xkwyfnh4lifwyx6kmhnpz9bw2540hm-libxcb-1.17.0-dev/include (found version "1.17.0")
-- Checking for module 'xcb-xkb'
--   Found xcb-xkb, version 1.17.0
-- Found Xcb_XKB: /nix/store/g3xkwyfnh4lifwyx6kmhnpz9bw2540hm-libxcb-1.17.0-dev/include (found version "1.17.0")
-- Checking for module 'xcb-cursor'
--   Found xcb-cursor, version 0.1.6
-- Found Xcb_CURSOR: /nix/store/rbfqwrj5flmy5a86i5mmvjpaw7v3694d-libxcb-cursor-0.1.6-dev/include (found version "0.1.6")
-- Checking for module 'xcb-xrm'
--   Found xcb-xrm, version 1.3
-- Found Xcb_XRM: /nix/store/kkidb0xdi0g8fkpl597pra41fd68wmjy-xcb-util-xrm-1.3/include (found version "1.3")
CMake Deprecation Warning at lib/xpp/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.


-- The C compiler identification is GNU 15.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Checking for module 'xcb-proto'
--   Found xcb-proto, version 1.17.0
-- Found Python3: /nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3.13 (found version "3.13.11") found components: Interpreter
-- XCB[XCB]: Found component XCB
-- Found XCB_XCB: /nix/store/m0jzvlr5gl7zvdn0fr7c09mjwx65fx58-libxcb-1.17.0/lib/libxcb.so
-- XCB[ICCCM]: Found component ICCCM
-- Found XCB_ICCCM: /nix/store/jy79h71094g365709rax5pqg6cvd3nlw-libxcb-wm-0.4.2/lib/libxcb-icccm.so
-- XCB[EWMH]: Found component EWMH
-- Found XCB_EWMH: /nix/store/jy79h71094g365709rax5pqg6cvd3nlw-libxcb-wm-0.4.2/lib/libxcb-ewmh.so
-- XCB[UTIL]: Found component UTIL
-- Found XCB_UTIL: /nix/store/mv65pf91fw0lxks7m1dsazjzhmc9590i-libxcb-util-0.4.1/lib/libxcb-util.so
-- XCB[IMAGE]: Found component IMAGE
-- Found XCB_IMAGE: /nix/store/f0zx5nrhdyik0gjz7vjaggzqkb5smw20-libxcb-image-0.4.1/lib/libxcb-image.so
-- Found XCB: /nix/store/m0jzvlr5gl7zvdn0fr7c09mjwx65fx58-libxcb-1.17.0/lib/libxcb.so;/nix/store/jy79h71094g365709rax5pqg6cvd3nlw-libxcb-wm-0.4.2/lib/libxcb-icccm.so;/nix/store/jy79h71094g365709rax5pqg6cvd3nlw-libxcb-wm-0.4.2/lib/libxcb-ewmh.so;/nix/store/mv65pf91fw0lxks7m1dsazjzhmc9590i-libxcb-util-0.4.1/lib/libxcb-util.so;/nix/store/f0zx5nrhdyik0gjz7vjaggzqkb5smw20-libxcb-image-0.4.1/lib/libxcb-image.so
-- Searching for xcbgen with /nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3.13
-- Found xcbgen in /nix/store/rh002f2dwfkz963n4rk5xwcm26mrydv9-xcb-proto-1.17.0/lib/python3.13/site-packages
-- XCB[RANDR]: Found component RANDR
-- Found XCB_RANDR: /nix/store/m0jzvlr5gl7zvdn0fr7c09mjwx65fx58-libxcb-1.17.0/lib/libxcb-randr.so
-- Found XCB: /nix/store/m0jzvlr5gl7zvdn0fr7c09mjwx65fx58-libxcb-1.17.0/lib/libxcb.so;/nix/store/jy79h71094g365709rax5pqg6cvd3nlw-libxcb-wm-0.4.2/lib/libxcb-icccm.so;/nix/store/jy79h71094g365709rax5pqg6cvd3nlw-libxcb-wm-0.4.2/lib/libxcb-ewmh.so;/nix/store/mv65pf91fw0lxks7m1dsazjzhmc9590i-libxcb-util-0.4.1/lib/libxcb-util.so;/nix/store/f0zx5nrhdyik0gjz7vjaggzqkb5smw20-libxcb-image-0.4.1/lib/libxcb-image.so;/nix/store/m0jzvlr5gl7zvdn0fr7c09mjwx65fx58-libxcb-1.17.0/lib/libxcb-randr.so
-- XCB[COMPOSITE]: Found component COMPOSITE
-- Found XCB_COMPOSITE: /nix/store/m0jzvlr5gl7zvdn0fr7c09mjwx65fx58-libxcb-1.17.0/lib/libxcb-composite.so
-- Found XCB: /nix/store/m0jzvlr5gl7zvdn0fr7c09mjwx65fx58-libxcb-1.17.0/lib/libxcb.so;/nix/store/jy79h71094g365709rax5pqg6cvd3nlw-libxcb-wm-0.4.2/lib/libxcb-icccm.so;/nix/store/jy79h71094g365709rax5pqg6cvd3nlw-libxcb-wm-0.4.2/lib/libxcb-ewmh.so;/nix/store/mv65pf91fw0lxks7m1dsazjzhmc9590i-libxcb-util-0.4.1/lib/libxcb-util.so;/nix/store/f0zx5nrhdyik0gjz7vjaggzqkb5smw20-libxcb-image-0.4.1/lib/libxcb-image.so;/nix/store/m0jzvlr5gl7zvdn0fr7c09mjwx65fx58-libxcb-1.17.0/lib/libxcb-randr.so;/nix/store/m0jzvlr5gl7zvdn0fr7c09mjwx65fx58-libxcb-1.17.0/lib/libxcb-composite.so
-- XCB[XKB]: Found component XKB
-- Found XCB_XKB: /nix/store/m0jzvlr5gl7zvdn0fr7c09mjwx65fx58-libxcb-1.17.0/lib/libxcb-xkb.so
-- Found XCB: /nix/store/m0jzvlr5gl7zvdn0fr7c09mjwx65fx58-libxcb-1.17.0/lib/libxcb.so;/nix/store/jy79h71094g365709rax5pqg6cvd3nlw-libxcb-wm-0.4.2/lib/libxcb-icccm.so;/nix/store/jy79h71094g365709rax5pqg6cvd3nlw-libxcb-wm-0.4.2/lib/libxcb-ewmh.so;/nix/store/mv65pf91fw0lxks7m1dsazjzhmc9590i-libxcb-util-0.4.1/lib/libxcb-util.so;/nix/store/f0zx5nrhdyik0gjz7vjaggzqkb5smw20-libxcb-image-0.4.1/lib/libxcb-image.so;/nix/store/m0jzvlr5gl7zvdn0fr7c09mjwx65fx58-libxcb-1.17.0/lib/libxcb-randr.so;/nix/store/m0jzvlr5gl7zvdn0fr7c09mjwx65fx58-libxcb-1.17.0/lib/libxcb-composite.so;/nix/store/m0jzvlr5gl7zvdn0fr7c09mjwx65fx58-libxcb-1.17.0/lib/libxcb-xkb.so
-- xpp: including xcb proto composite.xml
-- xpp: including xcb proto randr.xml
-- xpp: including xcb proto xkb.xml
-- xpp: including xcb proto xproto.xml
--  Build:
--    Version: 3.7.2
--    Type: Release
--    CXX: /nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/g++  -O3 -DNDEBUG -Wall -Wextra -Wpedantic -Wdeprecated-copy-dtor -Wsuggest-override
--    LD: /nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/ld  -Wall -Wextra -Wpedantic -Wdeprecated-copy-dtor -Wsuggest-override  -Wall -Wextra -Wpedantic -Wdeprecated-copy-dtor -Wsuggest-override
--    sphinx-build: /nix/store/jy298xzin67mndq6xf1lgbd9sl268a08-python3.13-sphinx-8.2.3/bin/sphinx-build
--  Install Paths:
--    PREFIX:     /nix/store/wgz50yhvyn10kp68g3ffa0h1khzb55rf-polybar-3.7.2
--    BINDIR:     /nix/store/wgz50yhvyn10kp68g3ffa0h1khzb55rf-polybar-3.7.2/bin
--    DATADIR:    /nix/store/wgz50yhvyn10kp68g3ffa0h1khzb55rf-polybar-3.7.2/share
--    DOCDIR:     /nix/store/wgz50yhvyn10kp68g3ffa0h1khzb55rf-polybar-3.7.2/share/doc/polybar
--    MANDIR:     /nix/store/wgz50yhvyn10kp68g3ffa0h1khzb55rf-polybar-3.7.2/share/man
--    SYSCONFDIR: /nix/store/wgz50yhvyn10kp68g3ffa0h1khzb55rf-polybar-3.7.2/etc
--  Targets:
-- [X]   polybar
-- [X]   polybar-msg
-- [ ]   testsuite
-- [X]   documentation
-- [X]      html
-- [X]      man
-- [X]   default config
-- [X]   shell files
--  Module support:
-- [X]   alsa (1.2.14)
-- [ ]   curl
-- [ ]   i3
-- [ ]   mpd
-- [X]   network (libnl) (3.11.0)
-- [ ]   pulseaudio
-- [X]   xkeyboard (1.17.0)
--  X extensions:
-- [X]   xcb-randr (1.17.0)
-- [X]   xcb-randr (monitor support) (1.17.0)
-- [X]   xcb-composite (1.17.0)
-- [X]   xcb-xkb (1.17.0)
-- [X]   xcb-xrm (1.3)
-- [X]   xcb-cursor (0.1.6)
--  Log options:
-- [X]   Trace logging
-- Configuring done (7.7s)
-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j8 SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash
[  2%] Generating generated-sources/include/xpp/proto/xkb.hpp
[  2%] Generating generated-sources/include/xpp/proto/composite.hpp
[  3%] Generating generated-sources/include/xpp/proto/x.hpp
[  4%] Generating generated-sources/include/xpp/proto/randr.hpp
[  5%] sphinx-build html: see doc/builder-html.log
[  6%] sphinx-build man: see doc/builder-man.log
list: size, ['red', 'green', 'blue']
list: size, ['red', 'green', 'blue']
[  6%] Built target doc_man
[  6%] Built target doc_html
[  6%] Built target doc
[  7%] Linking CXX static library libxpp.a
[  7%] Built target xpp
[  8%] Building CXX object bin/CMakeFiles/poly.dir/__/generated-sources/settings.cpp.o
[  9%] Building CXX object bin/CMakeFiles/poly.dir/components/bar.cpp.o
[ 11%] Building CXX object bin/CMakeFiles/poly.dir/cairo/utils.cpp.o
[ 11%] Building CXX object bin/CMakeFiles/poly.dir/components/config.cpp.o
[ 13%] Building CXX object bin/CMakeFiles/poly.dir/components/command_line.cpp.o
[ 13%] Building CXX object bin/CMakeFiles/poly.dir/components/config_parser.cpp.o
[ 14%] Building CXX object bin/CMakeFiles/poly.dir/adapters/script_runner.cpp.o
[ 15%] Building CXX object bin/CMakeFiles/poly.dir/components/builder.cpp.o
[ 16%] Building CXX object bin/CMakeFiles/poly.dir/components/controller.cpp.o
[ 17%] Building CXX object bin/CMakeFiles/poly.dir/components/logger.cpp.o
[ 18%] Building CXX object bin/CMakeFiles/poly.dir/components/renderer.cpp.o
[ 19%] Building CXX object bin/CMakeFiles/poly.dir/components/screen.cpp.o
[ 20%] Building CXX object bin/CMakeFiles/poly.dir/components/eventloop.cpp.o
[ 21%] Building CXX object bin/CMakeFiles/poly.dir/drawtypes/animation.cpp.o
[ 22%] Building CXX object bin/CMakeFiles/poly.dir/drawtypes/iconset.cpp.o
[ 23%] Building CXX object bin/CMakeFiles/poly.dir/drawtypes/layouticonset.cpp.o
[ 24%] Building CXX object bin/CMakeFiles/poly.dir/drawtypes/label.cpp.o
[ 25%] Building CXX object bin/CMakeFiles/poly.dir/drawtypes/progressbar.cpp.o
[ 26%] Building CXX object bin/CMakeFiles/poly.dir/drawtypes/ramp.cpp.o
[ 27%] Building CXX object bin/CMakeFiles/poly.dir/events/signal_emitter.cpp.o
[ 28%] Building CXX object bin/CMakeFiles/poly.dir/events/signal_receiver.cpp.o
[ 29%] Building CXX object bin/CMakeFiles/poly.dir/ipc/ipc.cpp.o
[ 30%] Building CXX object bin/CMakeFiles/poly.dir/ipc/decoder.cpp.o
[ 31%] Building CXX object bin/CMakeFiles/poly.dir/ipc/encoder.cpp.o
[ 32%] Building CXX object bin/CMakeFiles/poly.dir/ipc/util.cpp.o
In file included from /build/source/include/ipc/encoder.hpp:5,
                 from /build/source/src/ipc/encoder.cpp:1:
/build/source/include/ipc/msg.hpp:20:31: error: 'uint8_t' was not declared in this scope
   20 |   static constexpr std::array<uint8_t, 7> MAGIC = {'p', 'o', 'l', 'y', 'i', 'p', 'c'};
      |                               ^~~~~~~
/build/source/include/ipc/msg.hpp:1:1: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
  +++ |+#include <cstdint>
    1 | #pragma once
/build/source/include/ipc/msg.hpp:20:41: error: template argument 1 is invalid
   20 |   static constexpr std::array<uint8_t, 7> MAGIC = {'p', 'o', 'l', 'y', 'i', 'p', 'c'};
      |                                         ^
/build/source/include/ipc/msg.hpp:20:43: error: scalar object 'polybar::ipc::MAGIC' requires one element in initializer
   20 |   static constexpr std::array<uint8_t, 7> MAGIC = {'p', 'o', 'l', 'y', 'i', 'p', 'c'};
      |                                           ^~~~~
/build/source/include/ipc/msg.hpp:23:20: error: 'uint8_t' does not name a type
   23 |   static constexpr uint8_t VERSION = 0;
      |                    ^~~~~~~
/build/source/include/ipc/msg.hpp:23:20: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/source/include/ipc/msg.hpp:25:18: error: 'uint8_t' does not name a type
   25 |   using type_t = uint8_t;
      |                  ^~~~~~~
/build/source/include/ipc/msg.hpp:25:18: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/source/include/ipc/msg.hpp:30:20: error: 'type_t' does not name a type; did you mean 'time_t'?
   30 |   static constexpr type_t TYPE_OK = 0;
      |                    ^~~~~~
      |                    time_t
/build/source/include/ipc/msg.hpp:31:20: error: 'type_t' does not name a type; did you mean 'time_t'?
   31 |   static constexpr type_t TYPE_ERR = 255;
      |                    ^~~~~~
      |                    time_t
/build/source/include/ipc/msg.hpp:35:7: error: 'uint8_t' does not name a type
   35 |       uint8_t magic[MAGIC.size()];
      |       ^~~~~~~
/build/source/include/ipc/msg.hpp:35:7: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/source/include/ipc/msg.hpp:39:7: error: 'uint8_t' does not name a type
   39 |       uint8_t version;
      |       ^~~~~~~
/build/source/include/ipc/msg.hpp:39:7: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/source/include/ipc/msg.hpp:43:7: error: 'uint32_t' does not name a type
   43 |       uint32_t size;
      |       ^~~~~~~~
/build/source/include/ipc/msg.hpp:43:7: note: 'uint32_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/source/include/ipc/msg.hpp:51:7: error: 'type_t' does not name a type; did you mean 'time_t'?
   51 |       type_t type;
      |       ^~~~~~
      |       time_t
/build/source/include/ipc/msg.hpp:53:5: error: 'uint8_t' does not name a type
   53 |     uint8_t d[sizeof(header_data)];
      |     ^~~~~~~
/build/source/include/ipc/msg.hpp:53:5: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/source/include/ipc/msg.hpp:62:32: error: static assertion failed
   62 |   static_assert(sizeof(header) == HEADER_SIZE, "");
      |                 ~~~~~~~~~~~~~~~^~~~~~~~~~~~~~
/build/source/include/ipc/msg.hpp:62:32: note: the comparison reduces to '(1 == 13)'
/build/source/include/ipc/msg.hpp:63:45: error: static assertion failed
   63 |   static_assert(sizeof(header::header_data) == HEADER_SIZE, "");
      |                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~
/build/source/include/ipc/msg.hpp:63:45: note: the comparison reduces to '(1 == 13)'
/build/source/include/ipc/msg.hpp:72:10: warning: elaborated-type-specifier for a scoped enum must not use the 'class' keyword
   72 |     enum class ipc_type : type_t {
      |     ~~~~ ^~~~~
      |          -----
/build/source/include/ipc/msg.hpp:72:25: error: found ':' in nested-name-specifier, expected '::'
   72 |     enum class ipc_type : type_t {
      |                         ^
      |                         ::
/build/source/include/ipc/msg.hpp:72:16: error: 'ipc_type' has not been declared
   72 |     enum class ipc_type : type_t {
      |                ^~~~~~~~
/build/source/include/ipc/msg.hpp:72:34: error: expected unqualified-id before '{' token
   72 |     enum class ipc_type : type_t {
      |                                  ^
/build/source/include/ipc/encoder.hpp:10:10: error: 'uint8_t' was not declared in this scope
   10 |   vector<uint8_t> encode(const type_t type, const vector<uint8_t>& data = {});
      |          ^~~~~~~
/build/source/include/ipc/encoder.hpp:6:1: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
    5 | #include "ipc/msg.hpp"
  +++ |+#include <cstdint>
    6 |
/build/source/include/ipc/encoder.hpp:10:17: error: template argument 1 is invalid
   10 |   vector<uint8_t> encode(const type_t type, const vector<uint8_t>& data = {});
      |                 ^
/build/source/include/ipc/encoder.hpp:10:17: error: template argument 2 is invalid
/build/source/include/ipc/encoder.hpp:10:32: error: 'type_t' does not name a type; did you mean 'time_t'?
   10 |   vector<uint8_t> encode(const type_t type, const vector<uint8_t>& data = {});
      |                                ^~~~~~
      |                                time_t
/build/source/include/ipc/encoder.hpp:10:58: error: 'uint8_t' was not declared in this scope
   10 |   vector<uint8_t> encode(const type_t type, const vector<uint8_t>& data = {});
      |                                                          ^~~~~~~
/build/source/include/ipc/encoder.hpp:10:58: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/source/include/ipc/encoder.hpp:10:65: error: template argument 1 is invalid
   10 |   vector<uint8_t> encode(const type_t type, const vector<uint8_t>& data = {});
      |                                                                 ^
/build/source/include/ipc/encoder.hpp:10:65: error: template argument 2 is invalid
/build/source/include/ipc/encoder.hpp:11:10: error: 'uint8_t' was not declared in this scope
   11 |   vector<uint8_t> encode(const type_t type, const string& data);
      |          ^~~~~~~
/build/source/include/ipc/encoder.hpp:11:10: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/source/include/ipc/encoder.hpp:11:17: error: template argument 1 is invalid
   11 |   vector<uint8_t> encode(const type_t type, const string& data);
      |                 ^
/build/source/include/ipc/encoder.hpp:11:17: error: template argument 2 is invalid
/build/source/include/ipc/encoder.hpp:11:32: error: 'type_t' does not name a type; did you mean 'time_t'?
   11 |   vector<uint8_t> encode(const type_t type, const string& data);
      |                                ^~~~~~
      |                                time_t
/build/source/src/ipc/encoder.cpp:10:10: error: 'uint8_t' was not declared in this scope
   10 |   vector<uint8_t> encode(const type_t type, const V& payload) {
      |          ^~~~~~~
/build/source/src/ipc/encoder.cpp:4:1: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
    3 | #include <cassert>
  +++ |+#include <cstdint>
    4 | #include <cstring>
/build/source/src/ipc/encoder.cpp:10:17: error: template argument 1 is invalid
   10 |   vector<uint8_t> encode(const type_t type, const V& payload) {
      |                 ^
/build/source/src/ipc/encoder.cpp:10:17: error: template argument 2 is invalid
/build/source/src/ipc/encoder.cpp:10:32: error: 'type_t' does not name a type; did you mean 'time_t'?
   10 |   vector<uint8_t> encode(const type_t type, const V& payload) {
      |                                ^~~~~~
      |                                time_t
/build/source/src/ipc/encoder.cpp: In function 'int polybar::ipc::encode(int, const V&)':
/build/source/src/ipc/encoder.cpp:12:17: error: 'uint8_t' was not declared in this scope [-Wtemplate-body]
   12 |     std::vector<uint8_t> data(total_size);
      |                 ^~~~~~~
/build/source/src/ipc/encoder.cpp:12:17: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/source/src/ipc/encoder.cpp:12:24: error: template argument 1 is invalid [-Wtemplate-body]
   12 |     std::vector<uint8_t> data(total_size);
      |                        ^
/build/source/src/ipc/encoder.cpp:12:24: error: template argument 2 is invalid [-Wtemplate-body]
/build/source/src/ipc/encoder.cpp:14:55: error: request for member 'data' in 'data', which is of non-class type 'int' [-Wtemplate-body]
   14 |     auto* msg_header = reinterpret_cast<header*>(data.data());
      |                                                       ^~~~
[ 33%] Building CXX object bin/CMakeFiles/poly.dir/modules/backlight.cpp.o
/build/source/src/ipc/encoder.cpp:16:29: error: 'VERSION' was not declared in this scope; did you mean 'APP_VERSION'? [-Wtemplate-body]
   16 |     msg_header->s.version = VERSION;
      |                             ^~~~~~~
      |                             APP_VERSION
/build/source/src/ipc/encoder.cpp:20:52: error: request for member 'begin' in 'data', which is of non-class type 'int' [-Wtemplate-body]
   20 |     std::copy(payload.begin(), payload.end(), data.begin() + HEADER_SIZE);
      |                                                    ^~~~~
/build/source/src/ipc/encoder.cpp: At global scope:
/build/source/src/ipc/encoder.cpp:24:10: error: 'uint8_t' was not declared in this scope
   24 |   vector<uint8_t> encode(const type_t type, const vector<uint8_t>& payload) {
      |          ^~~~~~~
/build/source/src/ipc/encoder.cpp:24:10: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/source/src/ipc/encoder.cpp:24:17: error: template argument 1 is invalid
   24 |   vector<uint8_t> encode(const type_t type, const vector<uint8_t>& payload) {
      |                 ^
/build/source/src/ipc/encoder.cpp:24:17: error: template argument 2 is invalid
/build/source/src/ipc/encoder.cpp:24:32: error: 'type_t' does not name a type; did you mean 'time_t'?
   24 |   vector<uint8_t> encode(const type_t type, const vector<uint8_t>& payload) {
      |                                ^~~~~~
      |                                time_t
/build/source/src/ipc/encoder.cpp:24:58: error: 'uint8_t' was not declared in this scope
   24 |   vector<uint8_t> encode(const type_t type, const vector<uint8_t>& payload) {
      |                                                          ^~~~~~~
/build/source/src/ipc/encoder.cpp:24:58: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/source/src/ipc/encoder.cpp:24:65: error: template argument 1 is invalid
   24 |   vector<uint8_t> encode(const type_t type, const vector<uint8_t>& payload) {
      |                                                                 ^
/build/source/src/ipc/encoder.cpp:24:65: error: template argument 2 is invalid
/build/source/src/ipc/encoder.cpp: In function 'int polybar::ipc::encode(int, const int&)':
/build/source/src/ipc/encoder.cpp:25:26: error: 'uint8_t' was not declared in this scope
   25 |     return encode<vector<uint8_t>>(type, payload);
      |                          ^~~~~~~
/build/source/src/ipc/encoder.cpp:25:26: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/source/src/ipc/encoder.cpp:25:26: error: template argument 1 is invalid
/build/source/src/ipc/encoder.cpp:25:26: error: template argument 2 is invalid
/build/source/src/ipc/encoder.cpp:25:35: error: no matching function for call to 'encode<<expression error> >(const int&, const int&)'
   25 |     return encode<vector<uint8_t>>(type, payload);
      |            ~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~
/build/source/src/ipc/encoder.cpp:25:35: note: there are 3 candidates
/build/source/src/ipc/encoder.cpp:10:19: note: candidate 1: 'template<class V> int polybar::ipc::encode(int, const V&)'
   10 |   vector<uint8_t> encode(const type_t type, const V& payload) {
      |                   ^~~~~~
/build/source/src/ipc/encoder.cpp:10:19: note: template argument deduction/substitution failed:
/build/source/src/ipc/encoder.cpp:25:35: error: template argument 1 is invalid
   25 |     return encode<vector<uint8_t>>(type, payload);
      |            ~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~
/build/source/src/ipc/encoder.cpp:25:35: note: some candidates omitted; use '-fdiagnostics-all-candidates' to display them
/build/source/src/ipc/encoder.cpp: At global scope:
/build/source/src/ipc/encoder.cpp:28:10: error: 'uint8_t' was not declared in this scope
   28 |   vector<uint8_t> encode(const type_t type, const string& payload) {
      |          ^~~~~~~
/build/source/src/ipc/encoder.cpp:28:10: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/source/src/ipc/encoder.cpp:28:17: error: template argument 1 is invalid
   28 |   vector<uint8_t> encode(const type_t type, const string& payload) {
      |                 ^
/build/source/src/ipc/encoder.cpp:28:17: error: template argument 2 is invalid
/build/source/src/ipc/encoder.cpp:28:32: error: 'type_t' does not name a type; did you mean 'time_t'?
   28 |   vector<uint8_t> encode(const type_t type, const string& payload) {
      |                                ^~~~~~
      |                                time_t
make[2]: *** [bin/CMakeFiles/poly.dir/build.make:401: bin/CMakeFiles/poly.dir/ipc/encoder.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /build/source/src/ipc/util.cpp:9:
/build/source/include/utils/string.hpp:48:3: error: 'uint32_t' does not name a type
   48 |   uint32_t codepoint{0};
      |   ^~~~~~~~
/build/source/include/utils/string.hpp:4:1: note: 'uint32_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
    3 | #include <sstream>
  +++ |+#include <cstdint>
    4 |
make[2]: *** [bin/CMakeFiles/poly.dir/build.make:415: bin/CMakeFiles/poly.dir/ipc/util.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:607: bin/CMakeFiles/poly.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
error: Cannot build '/nix/store/gb99cwmakrs4vvdppfzcak3xrymml306-polybar-3.7.2.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/wgz50yhvyn10kp68g3ffa0h1khzb55rf-polybar-3.7.2
       Last 25 log lines:
       > /build/source/src/ipc/encoder.cpp:28:10: error: 'uint8_t' was not declared in this scope
       >    28 |   vector<uint8_t> encode(const type_t type, const string& payload) {
       >       |          ^~~~~~~
       > /build/source/src/ipc/encoder.cpp:28:10: note: 'uint8_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
       > /build/source/src/ipc/encoder.cpp:28:17: error: template argument 1 is invalid
       >    28 |   vector<uint8_t> encode(const type_t type, const string& payload) {
       >       |                 ^
       > /build/source/src/ipc/encoder.cpp:28:17: error: template argument 2 is invalid
       > /build/source/src/ipc/encoder.cpp:28:32: error: 'type_t' does not name a type; did you mean 'time_t'?
       >    28 |   vector<uint8_t> encode(const type_t type, const string& payload) {
       >       |                                ^~~~~~
       >       |                                time_t
       > make[2]: *** [bin/CMakeFiles/poly.dir/build.make:401: bin/CMakeFiles/poly.dir/ipc/encoder.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > In file included from /build/source/src/ipc/util.cpp:9:
       > /build/source/include/utils/string.hpp:48:3: error: 'uint32_t' does not name a type
       >    48 |   uint32_t codepoint{0};
       >       |   ^~~~~~~~
       > /build/source/include/utils/string.hpp:4:1: note: 'uint32_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
       >     3 | #include <sstream>
       >   +++ |+#include <cstdint>
       >     4 |
       > make[2]: *** [bin/CMakeFiles/poly.dir/build.make:415: bin/CMakeFiles/poly.dir/ipc/util.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:607: bin/CMakeFiles/poly.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run:
         nix log /nix/store/gb99cwmakrs4vvdppfzcak3xrymml306-polybar-3.7.2.drv
```
### Additional context

Building my system failed with this in my home manager configuration:
```
      services.polybar = {
        enable = true;
        package = pkgs.polybar.override {pulseSupport = true;};
      };
```
I think this is relevant to #475479 .

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20251230.cad22e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/lv4kcr2y4b9k4ynhkga157507zxf372b-source`

### Notify maintainers

@afldcr @moni-dz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476620
