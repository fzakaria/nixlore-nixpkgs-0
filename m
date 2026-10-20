From: "Berna-L" <Berna-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qbittorrent 5.2.4: 'error: macro 'Q_OS_MAC' has been marked as deprecated' when building on macOS/Darwin
Date: Tue, 20 Oct 2026 01:02:45 +0000
Message-ID: <576182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576182
X-GitHub-Login: Berna-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When building qbittorrent 5.2.4 on macOS, the process fails with the error " error: macro 'Q_OS_MAC' has been marked as deprecated".

### Steps to reproduce

```
nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz -p qbittorrent
```

on a macOS system.

### Expected behaviour

It should build.

### Screenshots

_No response_

### Relevant log output

```console
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/dh2wdlqxzlsb5riz6gzqcskkhj35i0ia-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/pg7zlvb2mnq30phimc36424bkfapq2hx-qbittorrent-5.2.4/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/pg7zlvb2mnq30phimc36424bkfapq2hx-qbittorrent-5.2.4/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/pg7zlvb2mnq30phimc36424bkfapq2hx-qbittorrent-5.2.4/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/pg7zlvb2mnq30phimc36424bkfapq2hx-qbittorrent-5.2.4/share/doc/qBittorrent -DCMAKE_INSTALL_INFODIR=/nix/store/pg7zlvb2mnq30phimc36424bkfapq2hx-qbittorrent-5.2.4/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/pg7zlvb2mnq30phimc36424bkfapq2hx-qbittorrent-5.2.4/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/pg7zlvb2mnq30phimc36424bkfapq2hx-qbittorrent-5.2.4/include -DCMAKE_INSTALL_SBINDIR=/nix/store/pg7zlvb2mnq30phimc36424bkfapq2hx-qbittorrent-5.2.4/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/pg7zlvb2mnq30phimc36424bkfapq2hx-qbittorrent-5.2.4/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/pg7zlvb2mnq30phimc36424bkfapq2hx-qbittorrent-5.2.4/lib -DCMAKE_STRIP=/nix/store/8z7gv889g2cxbvmwcibdzvmikllc51qv-clang-wrapper-21.1.8/bin/strip -DCMAKE_RANLIB=/nix/store/8z7gv889g2cxbvmwcibdzvmikllc51qv-clang-wrapper-21.1.8/bin/ranlib -DCMAKE_AR=/nix/store/8z7gv889g2cxbvmwcibdzvmikllc51qv-clang-wrapper-21.1.8/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/pg7zlvb2mnq30phimc36424bkfapq2hx-qbittorrent-5.2.4 -DVERBOSE_CONFIGURE=ON -DQT_OPTIONAL_TOOLS_PATH=/nix/store/3wx3cbs1ppxwc7q6kx47v8gmr99bkxnv-qttools-6.12.0 -DQT_OPTIONAL_TOOLS_PATH=/nix/store/3wx3cbs1ppxwc7q6kx47v8gmr99bkxnv-qttools-6.12.0
-- The CXX compiler identification is Clang 21.1.8
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/8z7gv889g2cxbvmwcibdzvmikllc51qv-clang-wrapper-21.1.8/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- The following features have been enabled:

 * GUI, Build GUI application (default: ON)
 * WEBUI, Enable built-in HTTP server for remote control (default: ON)
 * STACKTRACE, Enable stacktrace support (default: ON)
 * VERBOSE_CONFIGURE, Show information about PACKAGES_FOUND and PACKAGES_NOT_FOUND in the configure output (only useful for debugging the CMake build scripts) (default: OFF)

-- The following features have been disabled:

 * TESTING, Build internal testing suite (default: OFF)

-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found OpenSSL: /nix/store/pnfqc3xvk68sfni9n3j511h1syb26rmy-openssl-3.5.9/lib/libcrypto.dylib (found version "3.5.9")
-- Found OpenSSL: /nix/store/pnfqc3xvk68sfni9n3j511h1syb26rmy-openssl-3.5.9/lib/libcrypto.dylib (found suitable version "3.5.9", minimum required is "3.0.2")
-- Found ZLIB: /nix/store/arspcb0pa15f9f2b079k1kpqik297fxz-zlib-1.3.2/lib/libz.dylib (found suitable version "1.3.2", minimum required is "1.2.11")
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
[33mCMake Warning at /nix/store/m577z83p6w5l16q3rq8mnykwa02ii5lg-qtbase-6.12.0/lib/cmake/Qt6/QtPublicDependencyHelpers.cmake:338 (message):
  This project is using headers of the CorePrivate module and will therefore
  be tied to this specific Qt module build version.  Running this project
  against other versions of the Qt modules may crash at any arbitrary point.
  This is not a bug, but a result of using Qt internals.  You have been
  warned!

  You can disable this warning by setting QT_NO_PRIVATE_MODULE_WARNING to ON.
Call Stack (most recent call first):
  /nix/store/m577z83p6w5l16q3rq8mnykwa02ii5lg-qtbase-6.12.0/lib/cmake/Qt6CorePrivate/Qt6CorePrivateConfig.cmake:48 (_qt_internal_show_private_module_warning)
  /nix/store/m577z83p6w5l16q3rq8mnykwa02ii5lg-qtbase-6.12.0/lib/cmake/Qt6/Qt6Config.cmake:257 (find_package)
  cmake/Modules/CheckPackages.cmake:51 (find_package)
  CMakeLists.txt:55 (include)

[0m
-- Performing Test SNS_SUPPORT
-- Performing Test SNS_SUPPORT - Failed
Detected locale "C" with character encoding "US-ASCII", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[0mWarning: plug-in Qt::QSvgIconPlugin is not known to the current Qt installation.[0m
[0mWarning: plug-in Qt::QSvgPlugin is not known to the current Qt installation.[0m
-- Found OpenGL: /nix/store/svkkgla6ini4hg035ka7wb8idm301r1i-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenGL.framework
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/81lbnpaijmi3is7kln20dxalwkypanxs-vulkan-headers-1.4.363.0/include
-- Configuring done (6.4s)
-- Generating done (0.4s)
[33mCMake Warning (unused-cli):
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_C_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

[0m
-- Build files have been written to: /nix/var/nix/b/7jcfiadbg8kal109j3lisphsgr/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j10 SHELL=/nix/store/i1pdjlwb27ki88zssg5q2h696v1r1m15-bash-5.3p20/bin/bash
[  0%] Built target qbt_base_autogen_timestamp_deps
[  0%] [1m[34mAutomatic MOC for target qbt_base[0m
AutoMoc: /nix/var/nix/b/7jcfiadbg8kal109j3lisphsgr/source/src/base/interfaces/iapplication.h: note: No relevant classes found. No output generated.
[  0%] Built target qbt_base_autogen
[  0%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/addtorrentmanager.cpp.o[0m
[  0%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/applicationcomponent.cpp.o[0m
[  0%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/asyncfilestorage.cpp.o[0m
[  1%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/customstorage.cpp.o[0m
[  2%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/qbt_base_autogen/mocs_compilation.cpp.o[0m
[  2%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/categoryoptions.cpp.o[0m
[  2%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/addtorrentparams.cpp.o[0m
[  2%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/bandwidthscheduler.cpp.o[0m
[  2%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/bencoderesumedatastorage.cpp.o[0m
[  3%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/abstractfilestorage.cpp.o[0m
[  3%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/dbresumedatastorage.cpp.o[0m
[  3%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/downloadpathoption.cpp.o[0m
[  3%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/filesearcher.cpp.o[0m
[  4%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/downloadpriority.cpp.o[0m
[  4%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/filterparserthread.cpp.o[0m
[  4%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/infohash.cpp.o[0m
[  5%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/ltqbitarray.cpp.o[0m
[  5%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/nativesessionextension.cpp.o[0m
[  5%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/nativetorrentextension.cpp.o[0m
[  5%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/peeraddress.cpp.o[0m
[  6%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/peerinfo.cpp.o[0m
[  6%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/portforwarderimpl.cpp.o[0m
[  6%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/resumedatastorage.cpp.o[0m
[  6%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/sessionimpl.cpp.o[0m
[  7%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/speedmonitor.cpp.o[0m
[  7%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/sslparameters.cpp.o[0m
[  7%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/torrent.cpp.o[0m
[  7%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/torrentcontenthandler.cpp.o[0m
[  7%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/torrentcontentremover.cpp.o[0m
[  8%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/torrentcreationmanager.cpp.o[0m
[  8%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/torrentcreationtask.cpp.o[0m
[  8%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/torrentcreator.cpp.o[0m
[  8%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/torrentdescriptor.cpp.o[0m
[  9%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/torrentimpl.cpp.o[0m
[  9%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/torrentinfo.cpp.o[0m
[  9%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/tracker.cpp.o[0m
[  9%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/trackerentry.cpp.o[0m
[ 10%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/bittorrent/trackerentrystatus.cpp.o[0m
[ 10%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/exceptions.cpp.o[0m
[ 10%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/freediskspacechecker.cpp.o[0m
[ 10%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/http/connection.cpp.o[0m
[ 11%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/http/httperror.cpp.o[0m
[ 11%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/http/requestparser.cpp.o[0m
[ 11%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/http/responsebuilder.cpp.o[0m
[ 11%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/http/responsegenerator.cpp.o[0m
[ 12%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/http/server.cpp.o[0m
[ 12%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/logger.cpp.o[0m
[ 12%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/net/dnsupdater.cpp.o[0m
[ 12%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/net/downloadhandlerimpl.cpp.o[0m
[ 13%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/net/downloadmanager.cpp.o[0m
[ 13%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/net/geoipdatabase.cpp.o[0m
[ 13%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/net/geoipmanager.cpp.o[0m
[ 13%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/net/portforwarder.cpp.o[0m
[ 14%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/net/proxyconfigurationmanager.cpp.o[0m
[ 14%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/net/reverseresolution.cpp.o[0m
[ 14%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/net/smtp.cpp.o[0m
[ 14%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/path.cpp.o[0m
[ 15%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/preferences.cpp.o[0m
[ 15%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/profile.cpp.o[0m
[ 15%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/profile_p.cpp.o[0m
[ 15%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/rss/feed_serializer.cpp.o[0m
[ 15%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/rss/rss_article.cpp.o[0m
[ 16%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/rss/rss_autodownloader.cpp.o[0m
[ 16%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/rss/rss_autodownloadrule.cpp.o[0m
[ 16%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/rss/rss_feed.cpp.o[0m
[ 16%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/rss/rss_folder.cpp.o[0m
[ 17%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/rss/rss_item.cpp.o[0m
[ 17%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/rss/rss_parser.cpp.o[0m
[ 17%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/rss/rss_session.cpp.o[0m
[ 17%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/search/searchdownloadhandler.cpp.o[0m
[ 18%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/search/searchhandler.cpp.o[0m
[ 18%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/search/searchpluginmanager.cpp.o[0m
[ 18%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/settingsstorage.cpp.o[0m
[ 18%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/tag.cpp.o[0m
[ 19%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/tagset.cpp.o[0m
[ 19%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/torrentfileguard.cpp.o[0m
[ 19%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/torrentfileswatcher.cpp.o[0m
[ 20%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/utils/apikey.cpp.o[0m
[ 20%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/torrentfilter.cpp.o[0m
[ 20%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/utils/bytearray.cpp.o[0m
[ 20%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/utils/compare.cpp.o[0m
[ 20%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/utils/datetime.cpp.o[0m
[ 21%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/utils/foreignapps.cpp.o[0m
[ 21%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/utils/fs.cpp.o[0m
[ 21%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/utils/gzip.cpp.o[0m
[ 21%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/utils/io.cpp.o[0m
[ 22%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/utils/misc.cpp.o[0m
[ 22%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/utils/net.cpp.o[0m
[ 22%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/utils/number.cpp.o[0m
[ 22%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/utils/os.cpp.o[0m
[ 22%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/utils/password.cpp.o[0m
[ 23%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/utils/random.cpp.o[0m
[ 23%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/utils/sslkey.cpp.o[0m
[ 23%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/utils/string.cpp.o[0m
[ 23%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/utils/thread.cpp.o[0m
[ 24%] [32mBuilding CXX object src/base/CMakeFiles/qbt_base.dir/utils/version.cpp.o[0m
[ 24%] [1m[32mLinking CXX static library libqbt_base.a[0m
[ 24%] Built target qbt_base
[ 24%] Built target qbt_gui_autogen_timestamp_deps
[ 24%] Built target qbt_webui_autogen_timestamp_deps
[ 26%] [1m[34mAutomatic MOC for target qbt_gui[0m
[ 26%] [1m[34mAutomatic MOC for target qbt_webui[0m
[ 26%] Built target qbt_webui_autogen
[ 26%] [32mBuilding CXX object src/webui/CMakeFiles/qbt_webui.dir/qbt_webui_autogen/mocs_compilation.cpp.o[0m
[ 27%] [32mBuilding CXX object src/webui/CMakeFiles/qbt_webui.dir/api/apierror.cpp.o[0m
[ 27%] [32mBuilding CXX object src/webui/CMakeFiles/qbt_webui.dir/api/rsscontroller.cpp.o[0m
[ 27%] [32mBuilding CXX object src/webui/CMakeFiles/qbt_webui.dir/api/authcontroller.cpp.o[0m
[ 28%] [32mBuilding CXX object src/webui/CMakeFiles/qbt_webui.dir/api/logcontroller.cpp.o[0m
[ 28%] [32mBuilding CXX object src/webui/CMakeFiles/qbt_webui.dir/api/searchcontroller.cpp.o[0m
[ 28%] [32mBuilding CXX object src/webui/CMakeFiles/qbt_webui.dir/api/apicontroller.cpp.o[0m
[ 28%] [32mBuilding CXX object src/webui/CMakeFiles/qbt_webui.dir/api/clientdatacontroller.cpp.o[0m
[ 28%] [32mBuilding CXX object src/webui/CMakeFiles/qbt_webui.dir/api/appcontroller.cpp.o[0m
[ 28%] [32mBuilding CXX object src/webui/CMakeFiles/qbt_webui.dir/api/synccontroller.cpp.o[0m
[ 29%] [32mBuilding CXX object src/webui/CMakeFiles/qbt_webui.dir/api/torrentcreatorcontroller.cpp.o[0m
[ 29%] [32mBuilding CXX object src/webui/CMakeFiles/qbt_webui.dir/api/torrentscontroller.cpp.o[0m
[ 29%] [32mBuilding CXX object src/webui/CMakeFiles/qbt_webui.dir/api/transfercontroller.cpp.o[0m
[ 29%] [32mBuilding CXX object src/webui/CMakeFiles/qbt_webui.dir/api/serialize/serialize_torrent.cpp.o[0m
[ 30%] [32mBuilding CXX object src/webui/CMakeFiles/qbt_webui.dir/clientdatastorage.cpp.o[0m
[ 30%] [32mBuilding CXX object src/webui/CMakeFiles/qbt_webui.dir/webapplication.cpp.o[0m
[ 30%] [32mBuilding CXX object src/webui/CMakeFiles/qbt_webui.dir/webui.cpp.o[0m
[ 30%] Built target qbt_gui_autogen
[ 30%] [1m[34mGenerating ui_aboutdialog.h[0m
[ 30%] [1m[34mGenerating ui_watchedfolderoptionsdialog.h[0m
[ 31%] [1m[34mGenerating ui_addnewtorrentdialog.h[0m
[ 31%] [1m[34mGenerating ui_addtorrentparamswidget.h[0m
[ 31%] [1m[34mGenerating ui_autoexpandabledialog.h[0m
[ 31%] [1m[34mGenerating ui_automatedrssdownloader.h[0m
[ 32%] [1m[34mGenerating ui_cookiesdialog.h[0m
[ 32%] [1m[34mGenerating ui_banlistoptionsdialog.h[0m
[ 32%] [1m[34mGenerating ui_downloadfromurldialog.h[0m
[ 32%] [1m[34mGenerating ui_deletionconfirmationdialog.h[0m
[ 32%] [1m[34mGenerating ui_executionlogwidget.h[0m
[ 33%] [1m[34mGenerating ui_ipsubnetwhitelistoptionsdialog.h[0m
[ 33%] [1m[34mGenerating ui_mainwindow.h[0m
[ 33%] [1m[34mGenerating ui_optionsdialog.h[0m
[ 33%] [1m[34mGenerating ui_pluginselectdialog.h[0m
[ 34%] [1m[34mGenerating ui_peersadditiondialog.h[0m
[ 34%] [1m[34mGenerating ui_pluginsourcedialog.h[0m
[ 34%] [1m[34mGenerating ui_previewselectdialog.h[0m
[ 34%] [1m[34mGenerating ui_propertieswidget.h[0m
[ 34%] [1m[34mGenerating ui_rssfeeddialog.h[0m
[ 35%] [1m[34mGenerating ui_rsswidget.h[0m
[ 35%] [1m[34mGenerating ui_searchjobwidget.h[0m
[ 35%] [1m[34mGenerating ui_searchwidget.h[0m
[ 36%] [1m[34mGenerating ui_shutdownconfirmdialog.h[0m
[ 36%] [1m[34mGenerating ui_speedlimitdialog.h[0m
[ 37%] [1m[34mGenerating ui_stacktracedialog.h[0m
[ 37%] [1m[34mGenerating ui_statsdialog.h[0m
[ 37%] [1m[34mGenerating ui_torrentcategorydialog.h[0m
[ 38%] [1m[34mGenerating ui_torrentcreatordialog.h[0m
[ 38%] [1m[34mGenerating ui_torrentoptionsdialog.h[0m
[ 38%] [1m[34mGenerating ui_torrenttagsdialog.h[0m
[ 38%] [1m[34mGenerating ui_torrentsharelimitswidget.h[0m
[ 39%] [1m[34mGenerating ui_trackerentriesdialog.h[0m
[ 39%] [1m[34mGenerating ui_trackersadditiondialog.h[0m
[ 39%] [1m[34mGenerating ui_uithemedialog.h[0m
[ 39%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/addtorrentparamswidget.cpp.o[0m
[ 39%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/qbt_gui_autogen/mocs_compilation.cpp.o[0m
[ 39%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/advancedsettings.cpp.o[0m
[ 39%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/aboutdialog.cpp.o[0m
[ 39%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/autoexpandabledialog.cpp.o[0m
[ 40%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/addnewtorrentdialog.cpp.o[0m
[ 41%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/banlistoptionsdialog.cpp.o[0m
[ 41%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/cookiesdialog.cpp.o[0m
[ 41%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/cookiesmodel.cpp.o[0m
[ 41%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/deletionconfirmationdialog.cpp.o[0m
[ 42%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/desktopintegration.cpp.o[0m
[ 42%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/downloadfromurldialog.cpp.o[0m
[ 42%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/executionlogwidget.cpp.o[0m
[ 42%] [1m[32mLinking CXX static library libqbt_webui.a[0m
[ 42%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/filterpatternformatmenu.cpp.o[0m
[ 42%] Built target qbt_webui
[ 42%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/flowlayout.cpp.o[0m
[ 43%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/fspathedit.cpp.o[0m
[ 43%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/fspathedit_p.cpp.o[0m
[ 43%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/hidabletabwidget.cpp.o[0m
[ 43%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/guiaddtorrentmanager.cpp.o[0m
[ 44%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/ipsubnetwhitelistoptionsdialog.cpp.o[0m
[ 44%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/lineedit.cpp.o[0m
[ 44%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/log/logfiltermodel.cpp.o[0m
[ 44%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/log/loglistview.cpp.o[0m
[ 45%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/log/logmodel.cpp.o[0m
[ 45%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/mainwindow.cpp.o[0m
[ 45%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/optionsdialog.cpp.o[0m
[ 45%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/powermanagement/inhibitor.cpp.o[0m
[ 46%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/powermanagement/powermanagement.cpp.o[0m
[ 46%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/previewlistdelegate.cpp.o[0m
[ 46%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/previewselectdialog.cpp.o[0m
[ 46%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/progressbarpainter.cpp.o[0m
[1m/nix/var/nix/b/7jcfiadbg8kal109j3lisphsgr/source/src/gui/log/loglistview.cpp:143:8: [0m[0;1;31merror: [0m[1mmacro 'Q_OS_MAC' has been marked as deprecated: use Q_OS_MACOS for macOS or Q_OS_APPLE for all Apple platforms instead [-Werror,-Wdeprecated-pragma][0m
  143 | #ifdef Q_OS_MAC[0m
      | [0;1;32m       ^
[0m[1m/nix/store/m577z83p6w5l16q3rq8mnykwa02ii5lg-qtbase-6.12.0/lib/QtCore.framework/Headers/qsystemdetection.h:161:110: [0m[0;1;36mnote: [0mmacro marked 'deprecated' here[0m
  161 | #  pragma clang deprecated(Q_OS_MAC, [0;32m"use Q_OS_MACOS for macOS or Q_OS_APPLE for all Apple platforms instead"[0m)[0m
      | [0;1;32m                                                                                                             ^
[0m1 error generated.
make[2]: *** [src/gui/CMakeFiles/qbt_gui.dir/build.make:568: src/gui/CMakeFiles/qbt_gui.dir/log/loglistview.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 47%] [32mBuilding CXX object src/gui/CMakeFiles/qbt_gui.dir/properties/downloadedpiecesbar.cpp.o[0m
[1m/nix/var/nix/b/7jcfiadbg8kal109j3lisphsgr/source/src/gui/optionsdialog.cpp:448:8: [0m[0;1;31merror: [0m[1mmacro 'Q_OS_MAC' has been marked as deprecated: use Q_OS_MACOS for macOS or Q_OS_APPLE for all Apple platforms instead [-Werror,-Wdeprecated-pragma][0m
  448 | #ifdef Q_OS_MAC[0m
      | [0;1;32m       ^
[0m[1m/nix/store/m577z83p6w5l16q3rq8mnykwa02ii5lg-qtbase-6.12.0/lib/QtCore.framework/Headers/qsystemdetection.h:161:110: [0m[0;1;36mnote: [0mmacro marked 'deprecated' here[0m
  161 | #  pragma clang deprecated(Q_OS_MAC, [0;32m"use Q_OS_MACOS for macOS or Q_OS_APPLE for all Apple platforms instead"[0m)[0m
      | [0;1;32m                                                                                                             ^
[0m1 error generated.
make[2]: *** [src/gui/CMakeFiles/qbt_gui.dir/build.make:610: src/gui/CMakeFiles/qbt_gui.dir/optionsdialog.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:478: src/gui/CMakeFiles/qbt_gui.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.0.0, macOS 27.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.3
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/bernardo/.config/nix/nix.conf:/Users/bernardo/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/bernardo/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/p0fp464hfdkk5qaawj88mlji1a7p4xfi-lix-2.95.3/share`
 - nixpkgs: `/nix/store/2010s04mqpq7q1kch0ddc9b429s2vh9v-source`


### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@Anton-Latukha @kashw2

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576182
