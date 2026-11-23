From: "Boosted-Bonobo" <Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtorrent-rasterbar-1_2_x: 1.2.19 -> 1.2.20, fix build on darwin
Date: Mon, 23 Nov 2026 18:52:36 +0000
Message-ID: <592180.c7110778003@nixpkgs.nixlore.dev>
In-Reply-To: <592180@nixpkgs.nixlore.dev>
References: <592180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592180#issuecomment-7110778003
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While libtorrent does build, places where it is used such as qbittorrent, don't want to build.

```
this derivation will be built:
  /nix/store/k798cf1pbdfgi3cmg8hlmglvvjl7invd-qbittorrent-5.3.0.drv
building '/nix/store/k798cf1pbdfgi3cmg8hlmglvvjl7invd-qbittorrent-5.3.0.drv'...
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/bnqa6k3bl7vhxn4w99kjbkzniigg6pxb-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/gdzwgb2vndncf5qivcqyk1q23v5rpgpv-qbittorrent-5.3.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/gdzwgb2vndncf5qivcqyk1q23v5rpgpv-qbittorrent-5.3.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/gdzwgb2vndncf5qivcqyk1q23v5rpgpv-qbittorrent-5.3.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/gdzwgb2vndncf5qivcqyk1q23v5rpgpv-qbittorrent-5.3.0/share/doc/qBittorrent -DCMAKE_INSTALL_INFODIR=/nix/store/gdzwgb2vndncf5qivcqyk1q23v5rpgpv-qbittorrent-5.3.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/gdzwgb2vndncf5qivcqyk1q23v5rpgpv-qbittorrent-5.3.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/gdzwgb2vndncf5qivcqyk1q23v5rpgpv-qbittorrent-5.3.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/gdzwgb2vndncf5qivcqyk1q23v5rpgpv-qbittorrent-5.3.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/gdzwgb2vndncf5qivcqyk1q23v5rpgpv-qbittorrent-5.3.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/gdzwgb2vndncf5qivcqyk1q23v5rpgpv-qbittorrent-5.3.0/lib -DCMAKE_STRIP=/nix/store/vca87x7l8ga68dl6zh8ig6y1s84hlgdq-clang-wrapper-21.1.8/bin/strip -DCMAKE_RANLIB=/nix/store/vca87x7l8ga68dl6zh8ig6y1s84hlgdq-clang-wrapper-21.1.8/bin/ranlib -DCMAKE_AR=/nix/store/vca87x7l8ga68dl6zh8ig6y1s84hlgdq-clang-wrapper-21.1.8/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/gdzwgb2vndncf5qivcqyk1q23v5rpgpv-qbittorrent-5.3.0 -DVERBOSE_CONFIGURE=ON -DQT_OPTIONAL_TOOLS_PATH=/nix/store/l51vbl96chc2z5c8aiggzp88pif6zf8h-qttools-6.12.0 -DQT_OPTIONAL_TOOLS_PATH=/nix/store/l51vbl96chc2z5c8aiggzp88pif6zf8h-qttools-6.12.0
-- The CXX compiler identification is Clang 21.1.8
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/vca87x7l8ga68dl6zh8ig6y1s84hlgdq-clang-wrapper-21.1.8/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- The following features have been enabled:

 * GUI, Build GUI application (default: ON)
 * WEBUI, Enable built-in HTTP server for remote control (default: ON)
 * PLUGINS, Enable built-in Lua plugins engine (default: ON)
 * STACKTRACE, Enable stacktrace support (default: ON)
 * VERBOSE_CONFIGURE, Show information about PACKAGES_FOUND and PACKAGES_NOT_FOUND in the configure output (only useful for debugging the CMake build scripts) (default: OFF)

-- The following features have been disabled:

 * TESTING, Build internal testing suite (default: OFF)

CMake Error at cmake/Modules/CheckPackages.cmake:35 (find_package):
  By not providing "FindLibtorrentRasterbar.cmake" in CMAKE_MODULE_PATH this
  project has asked CMake to find a package configuration file provided by
  "LibtorrentRasterbar", but CMake did not find one.

  Could not find a package configuration file provided by
  "LibtorrentRasterbar" (requested version 1.2.19) with any of the following
  names:

    LibtorrentRasterbar.cps
    libtorrentrasterbar.cps
    LibtorrentRasterbarConfig.cmake
    libtorrentrasterbar-config.cmake

  Add the installation prefix of "LibtorrentRasterbar" to CMAKE_PREFIX_PATH
  or set "LibtorrentRasterbar_DIR" to a directory containing one of the above
  files.  If "LibtorrentRasterbar" provides a separate development package or
  SDK, be sure it has been installed.
Call Stack (most recent call first):
  cmake/Modules/CheckPackages.cmake:39 (find_libtorrent)
  CMakeLists.txt:56 (include)


-- Configuring incomplete, errors occurred!

```

What I got is that it should be built with cmake instead of autoreconf(maybe), but I was not able to convince the llm to give something good.
The last error I got seems similar to what libtorrent-rasterbar-2_0_x was confronted with.
```
error: cycle detected in build of '/nix/store/719fkisvvxf2ba6m5bbk8baik6w2jhhp-libtorrent-rasterbar-1.2.20.drv' in the references of output 'dev' from output 'out'
```

If the llm you are using can make it work, I am here to test.
But more importantly if you still have time and interest to look into it.
Otherwise, libtorrent by itself does indeed build so thank you for the fix.
