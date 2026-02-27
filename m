From: "cl0vrfi3ld" <cl0vrfi3ld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dwarfs
Date: Fri, 27 Feb 2026 16:09:56 +0000
Message-ID: <494561.c3973768831@nixpkgs.nixlore.dev>
In-Reply-To: <494561@nixpkgs.nixlore.dev>
References: <494561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494561#issuecomment-3973768831
X-GitHub-Login: cl0vrfi3ld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also experiencing this same issue with `gearlever` and `dwarfs` on my machine (Unstable 26.05) when building against `2fc6539`. My system builds fine on revision `0182a36`.

`lager`, which is a dependency of `khal`, also experiences a similar build error.
`nix log /nix/store/7b051sm9qj1jc3ppz8ijv69fzzvm7543-lager-0.1.0.drv` returns:
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/bk9ygri9h8wxqxks4gzh6hxpbkrw81fi-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/i8hnkka6lkkhrg2p8bii5iy4dgcpaava-lager-0.1.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/i8hnkka6lkkhrg2p8bii5iy4dgcpaava-lager-0.1.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/i8hnkka6lkkhrg2p8bii5iy4dgcpaava-lager-0.1.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/i8hnkka6lkkhrg2p8bii5iy4dgcpaava-lager-0.1.0/share/doc/lager -DCMAKE_INSTALL_INFODIR=/nix/store/i8hnkka6lkkhrg2p8bii5iy4dgcpaava-lager-0.1.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/i8hnkka6lkkhrg2p8bii5iy4dgcpaava-lager-0.1.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/i8hnkka6lkkhrg2p8bii5iy4dgcpaava-lager-0.1.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/i8hnkka6lkkhrg2p8bii5iy4dgcpaava-lager-0.1.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/i8hnkka6lkkhrg2p8bii5iy4dgcpaava-lager-0.1.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/i8hnkka6lkkhrg2p8bii5iy4dgcpaava-lager-0.1.0/lib -DCMAKE_STRIP=/nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin/ranlib -DCMAKE_AR=/nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/i8hnkka6lkkhrg2p8bii5iy4dgcpaava-lager-0.1.0 -Dlager_BUILD_EXAMPLES=OFF
[0mCMake Deprecation Warning at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

[0m
-- The C compiler identification is GNU 15.2.0
-- The CXX compiler identification is GNU 15.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
[33mCMake Warning at CMakeLists.txt:40 (message):
  examples using the web-based debugger are disabled when examples are
  disabled

[0m
-- Could not find ccache
[33mCMake Warning (dev) at CMakeLists.txt:72 (find_package):
  Policy CMP0167 is not set: The FindBoost module is removed.  Run "cmake
  --help-policy CMP0167" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

This warning is for project developers.  Use -Wno-dev to suppress it.
[0m
[31mCMake Error at /nix/store/adv73gqmglkg48w5ql70s778ba6wpbs4-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:141 (find_package):
  Could not find a package configuration file provided by "boost_system"
  (requested version 1.89.0) with any of the following names:

    boost_systemConfig.cmake
    boost_system-config.cmake

  Add the installation prefix of "boost_system" to CMAKE_PREFIX_PATH or set
  "boost_system_DIR" to a directory containing one of the above files.  If
  "boost_system" provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  /nix/store/adv73gqmglkg48w5ql70s778ba6wpbs4-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:262 (boost_find_component)
  /nix/store/1m0z4ixir10fg7ba7g131js04bxgv265-cmake-4.1.2/share/cmake-4.1/Modules/FindBoost.cmake:609 (find_package)
  CMakeLists.txt:72 (find_package)

[0m
-- Configuring incomplete, errors occurred!
```
Seems like `boost` has been messed up somehow with the latest revisions?
