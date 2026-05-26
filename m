From: "MarmaladeSky" <MarmaladeSky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: awesome: build fails - lgi load_enum crashes
Date: Tue, 26 May 2026 18:43:03 +0000
Message-ID: <524540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524540
X-GitHub-Login: MarmaladeSky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (26.05)

### Describe the bug

`awesome` build failed with:
```
/nix/store/7lgq0wlx5ignj512kzhjy0jr33qr9h66-lua-5.2.4/bin/lua: ...djfzfy7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/ffi.lua:87: bad argument #1 to >
stack traceback:
        [C]: in function 'fromarray'
        ...djfzfy7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/ffi.lua:87: in function 'load_enum'
        ...nnsbq-lua-5.2.4-env/share/lua/5.2/lgi/override/cairo.lua:45: in main chunk
        [C]: in function 'require'
        ...7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/namespace.lua:183: in function <...7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/namespace.lua:>
        (...tail calls...)
        /build/source/tests/examples/shims/awesome.lua:57: in main chunk
        [C]: in function 'require'
        /build/source/tests/examples/shims/_common_template.lua:11: in function </build/source/tests/examples/shims/_common_template.lua:6>
        /build/source/tests/examples/wibox/template.lua:2: in main chunk
        [C]: in ?
```
I believe 99% it is about this issue lgi-devs/lgi#352

### Steps to reproduce
```
nix build nixpkgs/nixos-unstable#awesome
```
### Expected behaviour

`awesome` is built without issues

### Screenshots

The screenshots aren't applicable here.

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/56s1xgxfflwj8yf6sldj0s34wgpl666x-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/rrkkn78y240c2wgs51iay7m13wrj3rgs-fno-common-prerequisite.patch
patching file ewmh.c
Hunk #1 succeeded at 460 (offset -2 lines).
patching file objects/tag.c
Hunk #1 succeeded at 190 with fuzz 1 (offset -13 lines).
applying patch /nix/store/5hs9n92rqfply9xbixiraynadzpdcn9g-fno-common.patch
patching file common/lualib.c
patching file common/lualib.h
patching file luaa.c
Hunk #1 succeeded at 77 with fuzz 2 (offset -14 lines).
patching file luaa.h
Hunk #1 succeeded at 311 (offset -6 lines).
patching file objects/button.c
patching file objects/button.h
patching file objects/client.c
Hunk #1 succeeded at 106 (offset -2 lines).
patching file objects/client.h
Hunk #1 succeeded at 192 (offset -8 lines).
patching file objects/drawin.c
patching file objects/drawin.h
patching file objects/key.c
patching file objects/key.h
patching file objects/tag.c
Hunk #1 succeeded at 190 (offset -13 lines).
patching file objects/tag.h
patching file objects/window.c
patching file objects/window.h
applying patch /nix/store/k4gzab1rbh81jyl032n7iz578brlz9j2-glib-2.86.0.patch
patching file awesomeConfig.cmake
Hunk #1 succeeded at 126 (offset -6 lines).
patching file lib/awful/spawn.lua
Hunk #2 succeeded at 412 (offset -7 lines).
patching file tests/_client.lua
patching file tests/test-spawn.lua
substituteStream() in derivation awesome-4.3: WARNING: pattern cmake_policy\(VERSION\ 2.6\) doesn't match anything in file 'tests/examples/CMakeLists.txt'
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/n6rgy7w30cld8pq0q0m0jszmqbvkzac1-awesome-4.3/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/n6rgy7w30cld8pq0q0m0jszmqbvkzac1-awesome-4.3/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/n6rgy7w30cld8pq0q0m0jszmqbvkzac1-awesome-4.3/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/7hly7mvjp72dys42kaixaa294648pgzd-awesome-4.3-doc/share/doc/awesome -DCMAKE_INSTALL_INFODIR=/nix/store/n6rgy7w30cld8pq0q0m0jszmqbvkzac1-awesome-4.3/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/n6rgy7w30cld8pq0q0m0jszmqbvkzac1-awesome-4.3/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/n6rgy7w30cld8pq0q0m0jszmqbvkzac1-awesome-4.3/include -DCMAKE_INSTALL_SBINDIR=/nix/store/n6rgy7w30cld8pq0q0m0jszmqbvkzac1-awesome-4.3/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/n6rgy7w30cld8pq0q0m0jszmqbvkzac1-awesome-4.3/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/n6rgy7w30cld8pq0q0m0jszmqbvkzac1-awesome-4.3/lib -DCMAKE_STRIP=/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/ranlib -DCMAKE_AR=/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/n6rgy7w30cld8pq0q0m0jszmqbvkzac1-awesome-4.3 -DOVERRIDE_VERSION=4.3
-- The C compiler identification is GNU 15.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- git not found.
-- asciidoctor -> /nix/store/iaznl5xfmyz6y8j0rh4wvyksk59jyp6p-asciidoctor-2.0.26/bin/asciidoctor
-- gzip -> /nix/store/ndpbjk6jhw0da5h272dqqnyxa35a9gmx-gzip-1.14/bin/gzip
-- ldoc -> /nix/store/xp0dasw191f7308xdjfzfy7lm5jnnsbq-lua-5.2.4-env/bin/ldoc
-- convert -> /nix/store/vwalk1kcnb5mr5c5c8100a96r9kgq4g2-imagemagick-7.1.2-23/bin/convert
-- Found PkgConfig: /nix/store/1m05k7xgfnw6jc21xxk5681ni3ar97wf-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Found Lua: /nix/store/xp0dasw191f7308xdjfzfy7lm5jnnsbq-lua-5.2.4-env/lib/liblua.so;/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libm.so (found version "5.2.4")
-- Using version from OVERRIDE_VERSION: 4.3
-- Checking for module 'xcb>=1.6'
--   Found xcb, version 1.17.0
-- Checking for modules 'glib-2.0;glib-2.0>=2.79.2;gdk-pixbuf-2.0;cairo;x11;xcb-cursor;xcb-randr;xcb-xtest;xcb-xinerama;xcb-shape;xcb-util;xcb-util>=0.3.8;xcb-keysyms;xcb-keysyms>=0.3.4;xcb-icccm;xcb-icccm>=0.3.8;xcb-xkb;xkbcommon;xkbcommon-x11;cairo-xcb;libstartup-notification-1.0;libstartup-notification-1.0>=0.10;xproto;xproto>=7.0.15;libxdg-basedir;libxdg-basedir>=1.0.0;xcb-xrm'
--   Found glib-2.0, version 2.88.1
--   Found glib-2.0, version 2.88.1
--   Found gdk-pixbuf-2.0, version 2.44.6
--   Found cairo, version 1.18.4
--   Found x11, version 1.8.13
--   Found xcb-cursor, version 0.1.6
--   Found xcb-randr, version 1.17.0
--   Found xcb-xtest, version 1.17.0
--   Found xcb-xinerama, version 1.17.0
--   Found xcb-shape, version 1.17.0
--   Found xcb-util, version 0.4.1
--   Found xcb-util, version 0.4.1
--   Found xcb-keysyms, version 0.4.1
--   Found xcb-keysyms, version 0.4.1
--   Found xcb-icccm, version 0.4.2
--   Found xcb-icccm, version 0.4.2
--   Found xcb-xkb, version 1.17.0
--   Found xkbcommon, version 1.13.1
--   Found xkbcommon-x11, version 1.13.1
--   Found cairo-xcb, version 1.18.4
--   Found libstartup-notification-1.0, version 0.12
--   Found libstartup-notification-1.0, version 0.12
--   Found xproto, version 7.0.34
--   Found xproto, version 7.0.34
--   Found libxdg-basedir, version 1.2.3
--   Found libxdg-basedir, version 1.2.3
--   Found xcb-xrm, version 1.3
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Looking for backtrace_symbols
-- Looking for backtrace_symbols - found
-- checking for execinfo -- found
-- Looking for round
-- Looking for round - not found
-- Looking for round
-- Looking for round - found
-- checking for round -- in libm
-- Checking for module 'dbus-1'
--   Found dbus-1, version 1.16.2
Package libsystemd was not found in the pkg-config search path.
Perhaps you should add the directory containing `libsystemd.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libsystemd', required by 'dbus-1', not found
Package libsystemd was not found in the pkg-config search path.
Perhaps you should add the directory containing `libsystemd.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libsystemd', required by 'dbus-1', not found
Package libsystemd was not found in the pkg-config search path.
Perhaps you should add the directory containing `libsystemd.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libsystemd', required by 'dbus-1', not found
Package libsystemd was not found in the pkg-config search path.
Perhaps you should add the directory containing `libsystemd.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libsystemd', required by 'dbus-1', not found
CMake Warning (dev) at awesomeConfig.cmake:359 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
Call Stack (most recent call first):
  CMakeLists.txt:33 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- busted not found.
-- luacheck not found.
-- Checking if 'package' target should be generated.
-- rpmbuild not found.
-- The 'package' target will not build a RPM.
-- dpkg not found.
-- The 'package' target will not build a DEB.
-- Skipping generation of 'package' target.
-- Configuring done (11.4s)
-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_CXX_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_FIND_USE_PACKAGE_REGISTRY
    CMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY
    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j12 SHELL=/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash
[  0%] Running tests/examples/text/awful/keygrabber/allowed_keys.lua (via tests/examples/text/template.lua)
[  0%] Running tests/examples/text/awful/keygrabber/release_key.lua (via tests/examples/text/template.lua)
[  0%] Running tests/examples/text/root/fake_string.lua (via tests/examples/text/template.lua)
[  0%] Running tests/examples/text/awful/keygrabber/timeout.lua (via tests/examples/text/template.lua)
[  1%] Running tests/examples/text/awful/keygrabber/autostart.lua (via tests/examples/text/template.lua)
[  1%] Running tests/examples/text/awful/keygrabber/vimode.lua (via tests/examples/text/template.lua)
[  1%] Running tests/examples/text/awful/keygrabber/alttab.lua (via tests/examples/text/template.lua)
[  1%] Running tests/examples/text/awful/keygrabber/release_keys.lua (via tests/examples/text/template.lua)
[  2%] Running tests/examples/text/gears/object/properties.lua (via tests/examples/text/template.lua)
[  2%] Running tests/examples/text/gears/sort/topological.lua (via tests/examples/text/template.lua)
[  3%] Running tests/examples/text/awful/keygrabber/root_keybindings.lua (via tests/examples/text/template.lua)
Result: 1
Error:
Result: 1
Error:
Result: 1
Error:
/nix/store/7lgq0wlx5ignj512kzhjy0jr33qr9h66-lua-5.2.4/bin/lua: ...djfzfy7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/ffi.lua:87: bad argument #1 to 'fromarray' (lgi.record expected, got table)
stack traceback:
	[C]: in function 'fromarray'
	...djfzfy7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/ffi.lua:87: in function 'load_enum'
	...nnsbq-lua-5.2.4-env/share/lua/5.2/lgi/override/cairo.lua:45: in main chunk
	[C]: in function 'require'
	...7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/namespace.lua:183: in function <...7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/namespace.lua:155>
	(...tail calls...)
	/build/source/tests/examples/shims/awesome.lua:57: in main chunk
	[C]: in function 'require'
	/build/source/tests/examples/shims/_common_template.lua:11: in function </build/source/tests/examples/shims/_common_template.lua:6>
	/build/source/tests/examples/text/template.lua:2: in main chunk
	[C]: in ?
/nix/store/7lgq0wlx5ignj512kzhjy0jr33qr9h66-lua-5.2.4/bin/lua: ...djfzfy7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/ffi.lua:87: bad argument #1 to 'fromarray' (lgi.record expected, got table)
stack traceback:
	[C]: in function 'fromarray'
	...djfzfy7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/ffi.lua:87: in function 'load_enum'
	...nnsbq-lua-5.2.4-env/share/lua/5.2/lgi/override/cairo.lua:45: in main chunk
	[C]: in function 'require'
	...7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/namespace.lua:183: in function <...7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/namespace.lua:155>
	(...tail calls...)
	/build/source/tests/examples/shims/awesome.lua:57: in main chunk
	[C]: in function 'require'
	/build/source/tests/examples/shims/_common_template.lua:11: in function </build/source/tests/examples/shims/_common_template.lua:6>
	/build/source/tests/examples/text/template.lua:2: in main chunk
	[C]: in ?
/nix/store/7lgq0wlx5ignj512kzhjy0jr33qr9h66-lua-5.2.4/bin/lua: ...djfzfy7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/ffi.lua:87: bad argument #1 to 'fromarray' (lgi.record expected, got table)
stack traceback:
	[C]: in function 'fromarray'
	...djfzfy7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/ffi.lua:87: in function 'load_enum'
	...nnsbq-lua-5.2.4-env/share/lua/5.2/lgi/override/cairo.lua:45: in main chunk
	[C]: in function 'require'
	...7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/namespace.lua:183: in function <...7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/namespace.lua:155>
	(...tail calls...)
	/build/source/tests/examples/shims/awesome.lua:57: in main chunk
	[C]: in function 'require'
	/build/source/tests/examples/shims/_common_template.lua:11: in function </build/source/tests/examples/shims/_common_template.lua:6>
	/build/source/tests/examples/text/template.lua:2: in main chunk
	[C]: in ?
Result: 1
Error:
Result: 1
Error:
/nix/store/7lgq0wlx5ignj512kzhjy0jr33qr9h66-lua-5.2.4/bin/lua: ...djfzfy7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/ffi.lua:87: bad argument #1 to 'fromarray' (lgi.record expected, got table)
stack traceback:
	[C]: in function 'fromarray'
	...djfzfy7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/ffi.lua:87: in function 'load_enum'
	...nnsbq-lua-5.2.4-env/share/lua/5.2/lgi/override/cairo.lua:45: in main chunk
	[C]: in function 'require'
	...7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/namespace.lua:183: in function <...7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/namespace.lua:155>
	(...tail calls...)
	/build/source/tests/examples/shims/awesome.lua:57: in main chunk
	[C]: in function 'require'
	/build/source/tests/examples/shims/_common_template.lua:11: in function </build/source/tests/examples/shims/_common_template.lua:6>
	/build/source/tests/examples/text/template.lua:2: in main chunk
	[C]: in ?
/nix/store/7lgq0wlx5ignj512kzhjy0jr33qr9h66-lua-5.2.4/bin/lua: ...djfzfy7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/ffi.lua:87: bad argument #1 to 'fromarray' (lgi.record expected, got table)
stack traceback:
	[C]: in function 'fromarray'
	...djfzfy7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/ffi.lua:87: in function 'load_enum'
	...nnsbq-lua-5.2.4-env/share/lua/5.2/lgi/override/cairo.lua:45: in main chunk
	[C]: in function 'require'
	...7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/namespace.lua:183: in function <...7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/namespace.lua:155>
	(...tail calls...)
	/build/source/tests/examples/shims/awesome.lua:57: in main chunk
	[C]: in function 'require'
	/build/source/tests/examples/shims/_common_template.lua:11: in function </build/source/tests/examples/shims/_common_template.lua:6>
	/build/source/tests/examples/text/template.lua:2: in main chunk
	[C]: in ?
Result: 1
Error:
Result: 1
Error:
[  3%] Running tests/examples/text/gears/object/signal.lua (via tests/examples/text/template.lua)
/nix/store/7lgq0wlx5ignj512kzhjy0jr33qr9h66-lua-5.2.4/bin/lua: ...djfzfy7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/ffi.lua:87: bad argument #1 to 'fromarray' (lgi.record expected, got table)
stack traceback:
	[C]: in function 'fromarray'
	...djfzfy7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/ffi.lua:87: in function 'load_enum'
	...nnsbq-lua-5.2.4-env/share/lua/5.2/lgi/override/cairo.lua:45: in main chunk
	[C]: in function 'require'
	...7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/namespace.lua:183: in function <...7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/namespace.lua:155>
	(...tail calls...)
	/build/source/tests/examples/shims/awesome.lua:57: in main chunk
	[C]: in function 'require'
	/build/source/tests/examples/shims/_common_template.lua:11: in function </build/source/tests/examples/shims/_common_template.lua:6>
	/build/source/tests/examples/text/template.lua:2: in main chunk
	[C]: in ?
/nix/store/7lgq0wlx5ignj512kzhjy0jr33qr9h66-lua-5.2.4/bin/lua: ...djfzfy7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/ffi.lua:87: bad argument #1 to 'fromarray' (lgi.record expected, got table)
stack traceback:
	[C]: in function 'fromarray'
	...djfzfy7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/ffi.lua:87: in function 'load_enum'
	...nnsbq-lua-5.2.4-env/share/lua/5.2/lgi/override/cairo.lua:45: in main chunk
	[C]: in function 'require'
	...7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/namespace.lua:183: in function <...7lm5jnnsbq-lua-5.2.4-env/share/lua/5.2/lgi/namespace.lua:155>
	(...tail calls...)
	/build/source/tests/examples/shims/awesome.lua:57: in main chunk
	[C]: in function 'require'
	/build/source/tests/examples/shims/_common_template.lua:11: in function </build/source/tests/examples/shims/_common_template.lua:6>
	/build/source/tests/examples/text/template.lua:2: in main chunk
	[C]: in ?
[  3%] Built target run-tests-examples-text-awful-keygrabber-release_key.lua
Result: 1
Error:
Result: 1
Error:
...
```
### Additional context

I got the same issue at my gentoo host and the simplest fix there was to mask glib 2.88:
```
>=dev-libs/glib-2.88.0
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.31, NixOS, 26.05 (Yarara), 26.05.20260515.d233902`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/77dbgds155bbz3vd3qywq1sii07i5ljs-source`

### Notify maintainers

Nobody to mention here :(
```
  meta = {
    description = "Highly configurable, dynamic window manager for X";
    homepage = "https://awesomewm.org/";
    license = lib.licenses.gpl2Plus;
    maintainers = [
    ];
    platforms = lib.platforms.linux;
  };

```
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/524540
