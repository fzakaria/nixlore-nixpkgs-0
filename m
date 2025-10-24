From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.kdb: mark as broken
Date: Fri, 24 Oct 2025 20:11:57 +0000
Message-ID: <455230.rc2461866628@nixpkgs.nixlore.dev>
In-Reply-To: <455230.rc2460503219@nixpkgs.nixlore.dev>
References: <455230@nixpkgs.nixlore.dev> <455230.rc2460503219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455230#discussion_r2461866628
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kdb/default.nix b/pkgs/development/libraries/kdb/default.nix
> @@ -55,6 +55,7 @@ mkDerivation rec {
>      mainProgram = "kdb3_sqlite3_dump";
>      license = licenses.lgpl2;
>      platforms = platforms.linux;
> +    broken = true;

@SuperSandro2000 you may have missed my PR description above:

> currently this PR fails to build with an error message that suggests it broke in the CMake 4 upgrade, but it was already broken before that. According to `git bisect`, this package was broken by #380680.

For completeness, here is the `x86_64-linux` build log I get from `nix-build -A libsForQt5.kdb` on commit `e493a16` <https://github.com/NixOS/nixpkgs/commit/e493a167e1e3b7c1de669ce78dad0bd93295a83f>.
```
this derivation will be built:
  /nix/store/bvsz9ysw9sihii4smc6a94xczn4vxbn5-kdb-3.2.0.drv
building '/nix/store/bvsz9ysw9sihii4smc6a94xczn4vxbn5-kdb-3.2.0.drv'...
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/zgpfpg8h97v4xyv91d1l1lkh69b8rva4-kdb-3.2.0.tar.xz
source root is kdb-3.2.0
setting SOURCE_DATE_EPOCH to timestamp 1553625925 of file "kdb-3.2.0/po/zh_TW/kdb_sqlitedriver_qt.po"
Running phase: patchPhase
applying patch /nix/store/dsvvr2vrhzpddha62hm0a67hdnw0ybgq-b36d74f13a1421437a725fb74502c993c359392a.patch
patching file src/KDb.cpp
applying patch /nix/store/326yi0414jy58z58s69r5plg24ihib90-40cdaea4d7824cc1b0d26e6ad2dcb61fa2077911.patch
patching file src/drivers/postgresql/PostgresqlTypes.cpp
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share/doc/KDb -DCMAKE_INSTALL_INFODIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/ii75mhh7sxl11167m1b86p0qrjsjyjmd-gcc-wrapper-14-20241116/bin/strip -DCMAKE_RANLIB=/nix/store/ii75mhh7sxl11167m1b86p0qrjsjyjmd-gcc-wrapper-14-20241116/bin/ranlib -DCMAKE_AR=/nix/store/ii75mhh7sxl11167m1b86p0qrjsjyjmd-gcc-wrapper-14-20241116/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0 -DKDE_INSTALL_EXECROOTDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0 -DKDE_INSTALL_BINDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/bin -DKDE_INSTALL_SBINDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/sbin -DKDE_INSTALL_LIBDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/lib/cmake -DKDE_INSTALL_INCLUDEDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_DATAROOTDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share -DKDE_INSTALL_DATADIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share/kconf_update -DKDE_INSTALL_KSERVICES5DIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share/kservices5 -DKDE_INSTALL_KSERVICETYPES5DIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share/kservicetypes5 -DKDE_INSTALL_KXMLGUI5DIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share/kxmlgui5 -DKDE_INSTALL_KNOTIFY5RCDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share/knotifications5 -DKDE_INSTALL_ICONDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share/appdata -DKDE_INSTALL_MANDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share/man -DKDE_INSTALL_INFODIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/etc -DKDE_INSTALL_CONFDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/etc/xdg/autostart -DKDE_INSTALL_QTPLUGINDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/lib/qt-5.15.16/plugins -DKDE_INSTALL_PLUGINDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/lib/qt-5.15.16/plugins -DKDE_INSTALL_QMLDIR=/nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0/lib/qt-5.15.16/qml -DECM_DIR=/nix/store/m2wx0bqadcylgpbqbqphjwh05cv7y2lf-extra-cmake-modules-5.116.0/share/ECM/cmake
CMake Deprecation Warning at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.


CMake Deprecation Warning at cmake/modules/SetKDbCMakePolicies.cmake:12 (cmake_policy):
  The OLD behavior for policy CMP0059 will be removed from a future version
  of CMake.

  The cmake-policies(7) manual explains that the OLD behaviors of all
  policies are deprecated and that a policy should be set to OLD only under
  specific short-term circumstances.  Projects should be ported to the NEW
  behavior and not rely on setting a policy to OLD.
Call Stack (most recent call first):
  CMakeLists.txt:4 (include)


-- The C compiler identification is GNU 14.2.1
-- The CXX compiler identification is GNU 14.2.1
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/ii75mhh7sxl11167m1b86p0qrjsjyjmd-gcc-wrapper-14-20241116/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/ii75mhh7sxl11167m1b86p0qrjsjyjmd-gcc-wrapper-14-20241116/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Warning (dev) at cmake/modules/KDbAddSimpleOption.cmake:29 (option):
  Policy CMP0077 is not set: option() honors normal variables.  Run "cmake
  --help-policy CMP0077" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

  For compatibility with older versions of CMake, option is clearing the
  normal variable 'BUILD_COVERAGE'.
Call Stack (most recent call first):
  cmake/modules/KDbAddTests.cmake:35 (simple_option)
  CMakeLists.txt:10 (kdb_add_tests)
This warning is for project developers.  Use -Wno-dev to suppress it.

Installing in /nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0. Run /build/kdb-3.2.0/build/prefix.sh to set the environment for KDb.
-- Looking for __GLIBC__
-- Looking for __GLIBC__ - found
-- Performing Test _OFFT_IS_64BIT
-- Performing Test _OFFT_IS_64BIT - Success
-- Performing Test HAVE_DATE_TIME
-- Performing Test HAVE_DATE_TIME - Success
Installing in /nix/store/s9ykgjyabhbcl9zkmb59c6vz9xc7xam4-kdb-3.2.0. Run /build/kdb-3.2.0/build/prefix.sh to set the environment for KDb.
CMake Warning (dev) at /nix/store/m2wx0bqadcylgpbqbqphjwh05cv7y2lf-extra-cmake-modules-5.116.0/share/ECM/modules/ECMFindModuleHelpers.cmake:111 (message):
  Your project should require at least CMake 3.16.0 to use FindKF5.cmake
Call Stack (most recent call first):
  /nix/store/m2wx0bqadcylgpbqbqphjwh05cv7y2lf-extra-cmake-modules-5.116.0/share/ECM/find-modules/FindKF5.cmake:30 (ecm_find_package_version_check)
  CMakeLists.txt:38 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found KF5CoreAddons: /nix/store/6p6sjb43v051jbhdgyabn0ap2d1q71b9-kcoreaddons-5.116.0-dev/lib/cmake/KF5CoreAddons/KF5CoreAddonsConfig.cmake (found version "5.116.0")
-- Found KF5: success (found suitable version "5.116.0", minimum required is "5.16.0") found components: CoreAddons
-- Found the following ICU libraries:
--   i18n (required)
--   uc (required)
-- Found ICU: /nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include (found version "76.1")
-- Looking for unistd.h
-- Looking for unistd.h - found
CMake Warning (dev) at src/CMakeLists.txt:30 (add_custom_command):
  The following keywords are not supported when using
  add_custom_command(TARGET): DEPENDS, OUTPUT.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at src/CMakeLists.txt:30 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at cmake/modules/KDbCreateSharedDataClasses.cmake:26 (find_package):
  Policy CMP0148 is not set: The FindPythonInterp and FindPythonLibs modules
  are removed.  Run "cmake --help-policy CMP0148" for policy details.  Use
  the cmake_policy command to set the policy and suppress this warning.

Call Stack (most recent call first):
  src/CMakeLists.txt:175 (kdb_create_shared_data_classes)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found PythonInterp: /nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/bin/python (found suitable version "3.12.9", minimum required is "2.6")
-- Creating shared data class in KDbConnectionData.h from KDbConnectionData.shared.h
-- Creating shared data class in KDbObject.h from KDbObject.shared.h
-- Creating shared data class in KDbQuerySchemaParameter.h from KDbQuerySchemaParameter.shared.h
-- Creating shared data class in KDbResult.h from KDbResult.shared.h
-- Creating shared data class in KDbSelectStatementOptions.h from KDbSelectStatementOptions.shared.h
-- Creating shared data class in KDbVersionInfo.h from KDbVersionInfo.shared.h
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY - Success
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY - Success
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR - Success
-- Found PkgConfig: /nix/store/601zbsyxn1zqx22yrif9yxa1x450qfc8-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Found SQLite version 3.48.0
-- Found support for extensions loading in SQLite.
-- Found Sqlite: /nix/store/zybr5ppzzqcr77ib9dkwdri5jj43jwx7-sqlite-3.48.0-dev/include (Required is at least version "3.6.16")
-- Found MySQL: /nix/store/kz3i0p161b4h72gh043w2978ilwv26r8-mariadb-connector-c-3.3.5/lib/mysql/libmysqlclient.so
-- Found PostgreSQL: /nix/store/c5ai93kdbqp79xvz90jyjjd0j69p320b-libpq-17.4/lib/libpq.so (found version "17.4")
CMake Warning (dev) at tools/CMakeLists.txt:3 (add_custom_command):
  Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
  POST_BUILD to preserve backward compatibility.

  Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
  Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.

-- The following features have been enabled:

 * BUILD_SQLITE_DB_DRIVER, SQLite database driver
 * KDB_SQLITE_VACUUM, Support for SQLite VACUUM (compacting) (default value)
 * BUILD_MYSQL_DB_DRIVER, MySQL database driver
 * BUILD_POSTGRESQL_DB_DRIVER, PostgreSQL database driver

-- The following OPTIONAL packages have been found:

 * PkgConfig

-- The following RECOMMENDED packages have been found:

 * Sqlite (required version >= 3.6.16), SQLite3 client library, <https://www.sqlite.org>
   Required by SQLite database driver
 * MySQL, MySQL Client Library (libmysqlclient), <https://www.mysql.com>
   Required by MySQL database driver
 * PostgreSQL, C API to PostgreSQL (libpq), <https://www.postgresql.org>
   Required by PostgreSQL database driver

-- The following REQUIRED packages have been found:

 * ECM (required version >= 1.8.0)
 * Qt5Gui (required version >= 5.15.16)
 * Qt5Widgets
 * Qt5Xml
 * Qt5Core (required version >= 5.15.2)
 * KF5CoreAddons (required version >= 5.16.0)
 * KF5 (required version >= 5.16.0)
 * ICU
   Required by KDb for unicode-aware string comparisons
 * PythonInterp (required version >= 2.6), Python language interpreter, <https://www.python.org>
   Required by the Shared Data Classes (SDC) tool
 * Qt5Network
 * Qt5 (required version >= 5.4.0)
 * Qt5LinguistTools

-- The following features have been disabled:

 * BUILD_TESTING, Build tests (default value)
 * BUILD_COVERAGE, Build test coverage (disabled because BUILD_TESTING is OFF) (default value)
 * BUILD_EXAMPLES, Build example applications (default value)
 * BUILD_QCH, Build API documentation in QCH format (default value)
 * KDB_UNFINISHED, Include unfinished features (useful for testing but may confuse end-user) (default value)
 * KDB_EXPRESSION_DEBUG, Debugging of Expression classes (default value)
 * KDB_DRIVERMANAGER_DEBUG, Debugging of the Driver Manager class (default value)
 * KDB_TRANSACTIONS_DEBUG, Debugging of the Transaction class (default value)
 * KDB_TABLESCHEMACHANGELISTENER_DEBUG, Debugging of the KDbTableSchemaChangeListener class (default value)
 * KDB_QUERYSCHEMA_DEBUG, Debugging of the QuerySchema class (default value)
 * KDB_SQLPARSER_DEBUG, Debugging of the SQL parser (default value)
 * KDB_DEBUG_GUI, GUI for debugging (default value)

-- Configuring done (3.2s)
-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_DOCDIR
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /build/kdb-3.2.0/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j12 SHELL=/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/bash
[  1%] Generating ECMPoQm/ast/kdb_postgresqldriver_qt.qm
[  1%] Generating ECMPoQm/ast/kdb_sqlitedriver_qt.qm
[  3%] Generating ECMPoQm/ast/kdb_qt.qm
[  3%] Generating ECMPoQm/ca/kdb_postgresqldriver_qt.qm
[  3%] Generating ECMPoQm/ca/kdb_mysqldriver_qt.qm
[  4%] Generating ECMPoQm/ca/kdb_qt.qm
[  4%] Generating ECMPoQm/ca@valencia/kdb_mysqldriver_qt.qm
[  4%] Generating ECMPoQm/ca/kdb_sqlitedriver_qt.qm
[  5%] Generating ECMPoQm/ast/kdb_mysqldriver_qt.qm
[  5%] Generating ECMPoQm/ca@valencia/kdb_postgresqldriver_qt.qm
[  5%] Generating ECMPoQm/ca@valencia/kdb_qt.qm
[  5%] Generating ECMPoQm/ca@valencia/kdb_sqlitedriver_qt.qm
Removed plural forms as the target language has less forms.
If this sounds wrong, possibly the target language is not set or recognized.
[  5%] Built target translations_6
[  5%] Built target translations_2
[  5%] Built target translations_4
[  5%] Built target translations_8
[  5%] Built target translations_5
[  5%] Built target translations_9
[  5%] Built target translations_10
[  5%] Built target translations_1
[  5%] Built target translations_12
[  5%] Built target translations_3
[  5%] Built target translations_7
[  5%] Built target translations_11
[  7%] Generating ECMPoQm/cs/kdb_mysqldriver_qt.qm
[  7%] Generating ECMPoQm/cs/kdb_qt.qm
[  7%] Generating ECMPoQm/cs/kdb_sqlitedriver_qt.qm
[  7%] Generating ECMPoQm/cs/kdb_postgresqldriver_qt.qm
[  8%] Generating ECMPoQm/de/kdb_qt.qm
[  8%] Generating ECMPoQm/de/kdb_mysqldriver_qt.qm
[  9%] Generating ECMPoQm/en/kdb_qt.qm
[  9%] Generating ECMPoQm/de/kdb_postgresqldriver_qt.qm
[  9%] Generating ECMPoQm/en_GB/kdb_mysqldriver_qt.qm
[  9%] Generating ECMPoQm/en_GB/kdb_qt.qm
[ 10%] Generating ECMPoQm/en_GB/kdb_postgresqldriver_qt.qm
[ 10%] Generating ECMPoQm/de/kdb_sqlitedriver_qt.qm
[ 10%] Built target translations_13
[ 10%] Built target translations_17
[ 10%] Built target translations_19
[ 10%] Built target translations_15
[ 10%] Built target translations_16
[ 10%] Built target translations_14
[ 10%] Built target translations_22
[ 10%] Built target translations_18
[ 10%] Built target translations_20
[ 10%] Built target translations_21
[ 10%] Built target translations_23
[ 10%] Built target translations_24
[ 10%] Generating ECMPoQm/en_GB/kdb_sqlitedriver_qt.qm
[ 11%] Generating ECMPoQm/es/kdb_mysqldriver_qt.qm
[ 12%] Generating ECMPoQm/es/kdb_qt.qm
[ 12%] Generating ECMPoQm/fi/kdb_mysqldriver_qt.qm
[ 12%] Generating ECMPoQm/fi/kdb_postgresqldriver_qt.qm
[ 12%] Generating ECMPoQm/es/kdb_sqlitedriver_qt.qm
[ 12%] Generating ECMPoQm/fi/kdb_sqlitedriver_qt.qm
[ 12%] Generating ECMPoQm/es/kdb_postgresqldriver_qt.qm
[ 13%] Generating ECMPoQm/fi/kdb_qt.qm
[ 13%] Generating ECMPoQm/fr/kdb_postgresqldriver_qt.qm
[ 14%] Generating ECMPoQm/fr/kdb_qt.qm
[ 14%] Built target translations_25
[ 14%] Built target translations_26
[ 15%] Generating ECMPoQm/fr/kdb_mysqldriver_qt.qm
[ 15%] Built target translations_30
[ 15%] Built target translations_31
[ 15%] Built target translations_29
[ 15%] Built target translations_33
[ 15%] Built target translations_27
[ 15%] Built target translations_28
[ 15%] Built target translations_35
[ 15%] Built target translations_32
[ 15%] Built target translations_34
[ 15%] Generating ECMPoQm/fr/kdb_sqlitedriver_qt.qm
[ 15%] Built target translations_36
[ 16%] Generating ECMPoQm/gl/kdb_postgresqldriver_qt.qm
[ 16%] Generating ECMPoQm/gl/kdb_mysqldriver_qt.qm
[ 17%] Generating ECMPoQm/hu/kdb_mysqldriver_qt.qm
[ 18%] Generating ECMPoQm/gl/kdb_qt.qm
[ 18%] Generating ECMPoQm/gl/kdb_sqlitedriver_qt.qm
[ 19%] Generating ECMPoQm/ia/kdb_mysqldriver_qt.qm
[ 19%] Generating ECMPoQm/ia/kdb_qt.qm
[ 19%] Generating ECMPoQm/ia/kdb_sqlitedriver_qt.qm
[ 19%] Generating ECMPoQm/it/kdb_mysqldriver_qt.qm
[ 19%] Built target translations_37
[ 19%] Built target translations_38
[ 19%] Built target translations_39
[ 20%] Generating ECMPoQm/it/kdb_postgresqldriver_qt.qm
[ 19%] Built target translations_42
[ 20%] Built target translations_41
[ 20%] Generating ECMPoQm/it/kdb_qt.qm
[ 20%] Built target translations_40
[ 20%] Built target translations_45
[ 20%] Built target translations_43
[ 20%] Built target translations_44
[ 20%] Built target translations_46
[ 21%] Generating ECMPoQm/it/kdb_sqlitedriver_qt.qm
[ 21%] Built target translations_47
[ 21%] Generating ECMPoQm/ja/kdb_qt.qm
[ 21%] Generating ECMPoQm/ja/kdb_postgresqldriver_qt.qm
[ 22%] Generating ECMPoQm/ja/kdb_sqlitedriver_qt.qm
[ 23%] Built target translations_48
[ 23%] Generating ECMPoQm/ja/kdb_mysqldriver_qt.qm
[ 24%] Generating ECMPoQm/ko/kdb_postgresqldriver_qt.qm
Removed plural forms as the target language has less forms.
If this sounds wrong, possibly the target language is not set or recognized.
[ 24%] Generating ECMPoQm/ko/kdb_mysqldriver_qt.qm
[ 24%] Generating ECMPoQm/ko/kdb_qt.qm
[ 25%] Generating ECMPoQm/ko/kdb_sqlitedriver_qt.qm
[ 25%] Generating ECMPoQm/lt/kdb_mysqldriver_qt.qm
[ 25%] Built target translations_49
[ 25%] Built target translations_51
[ 25%] Generating ECMPoQm/lt/kdb_postgresqldriver_qt.qm
[ 25%] Built target translations_52
[ 25%] Built target translations_55
[ 25%] Built target translations_53
[ 25%] Built target translations_50
[ 25%] Built target translations_54
[ 25%] Generating ECMPoQm/lt/kdb_qt.qm
[ 25%] Built target translations_58
[ 25%] Built target translations_56
[ 25%] Built target translations_57
[ 26%] Generating ECMPoQm/lt/kdb_sqlitedriver_qt.qm
Removed plural forms as the target language has less forms.
If this sounds wrong, possibly the target language is not set or recognized.
[ 26%] Built target translations_59
[ 26%] Generating ECMPoQm/nl/kdb_mysqldriver_qt.qm
[ 26%] Generating ECMPoQm/nl/kdb_qt.qm
[ 27%] Generating ECMPoQm/nl/kdb_postgresqldriver_qt.qm
[ 28%] Generating ECMPoQm/nn/kdb_mysqldriver_qt.qm
[ 28%] Generating ECMPoQm/nl/kdb_sqlitedriver_qt.qm
[ 28%] Generating ECMPoQm/nn/kdb_postgresqldriver_qt.qm
[ 29%] Generating ECMPoQm/nn/kdb_qt.qm
[ 29%] Built target translations_60
[ 29%] Generating ECMPoQm/nn/kdb_sqlitedriver_qt.qm
[ 29%] Generating ECMPoQm/pl/kdb_mysqldriver_qt.qm
[ 29%] Built target translations_61
[ 29%] Built target translations_62
[ 29%] Built target translations_66
[ 29%] Built target translations_63
[ 30%] Built target translations_64
[ 30%] Generating ECMPoQm/pl/kdb_postgresqldriver_qt.qm
[ 30%] Built target translations_67
[ 30%] Built target translations_65
[ 30%] Built target translations_69
[ 30%] Generating ECMPoQm/pl/kdb_qt.qm
[ 30%] Built target translations_68
[ 30%] Built target translations_70
[ 30%] Generating ECMPoQm/pl/kdb_sqlitedriver_qt.qm
[ 30%] Generating ECMPoQm/pt/kdb_postgresqldriver_qt.qm
[ 31%] Generating ECMPoQm/pt/kdb_qt.qm
[ 32%] Generating ECMPoQm/pt/kdb_mysqldriver_qt.qm
[ 32%] Generating ECMPoQm/pt/kdb_sqlitedriver_qt.qm
[ 33%] Generating ECMPoQm/pt_BR/kdb_mysqldriver_qt.qm
[ 33%] Generating ECMPoQm/pt_BR/kdb_postgresqldriver_qt.qm
[ 33%] Generating ECMPoQm/pt_BR/kdb_sqlitedriver_qt.qm
[ 33%] Built target translations_71
[ 34%] Generating ECMPoQm/pt_BR/kdb_qt.qm
[ 35%] Built target translations_72
[ 35%] Generating ECMPoQm/ru/kdb_mysqldriver_qt.qm
[ 35%] Built target translations_73
[ 35%] Built target translations_75
[ 35%] Built target translations_76
[ 35%] Built target translations_77
[ 35%] Built target translations_74
[ 35%] Built target translations_78
[ 35%] Built target translations_79
[ 35%] Built target translations_81
[ 35%] Built target translations_82
[ 35%] Generating ECMPoQm/ru/kdb_postgresqldriver_qt.qm
[ 36%] Generating ECMPoQm/ru/kdb_qt.qm
[ 36%] Generating ECMPoQm/ru/kdb_sqlitedriver_qt.qm
[ 36%] Built target translations_80
[ 36%] Generating ECMPoQm/sk/kdb_mysqldriver_qt.qm
[ 37%] Generating ECMPoQm/sk/kdb_postgresqldriver_qt.qm
[ 37%] Generating ECMPoQm/sk/kdb_qt.qm
[ 38%] Generating ECMPoQm/sv/kdb_mysqldriver_qt.qm
[ 38%] Generating ECMPoQm/sv/kdb_qt.qm
[ 38%] Built target translations_83
[ 39%] Generating ECMPoQm/sv/kdb_sqlitedriver_qt.qm
[ 39%] Built target translations_84
[ 39%] Built target translations_85
[ 39%] Generating ECMPoQm/sv/kdb_postgresqldriver_qt.qm
[ 40%] Generating ECMPoQm/sk/kdb_sqlitedriver_qt.qm
[ 40%] Built target translations_87
[ 40%] Generating ECMPoQm/tr/kdb_mysqldriver_qt.qm
[ 40%] Built target translations_86
[ 40%] Built target translations_88
[ 40%] Built target translations_92
[ 40%] Built target translations_90
[ 40%] Built target translations_91
[ 40%] Built target translations_93
[ 41%] Generating ECMPoQm/tr/kdb_sqlitedriver_qt.qm
[ 42%] Generating ECMPoQm/tr/kdb_postgresqldriver_qt.qm
[ 42%] Generating ECMPoQm/tr/kdb_qt.qm
[ 42%] Built target translations_89
[ 42%] Built target translations_94
Removed plural forms as the target language has less forms.
If this sounds wrong, possibly the target language is not set or recognized.
[ 43%] Generating ECMPoQm/uk/kdb_postgresqldriver_qt.qm
[ 43%] Generating ECMPoQm/uk/kdb_mysqldriver_qt.qm
[ 43%] Generating ECMPoQm/uk/kdb_sqlitedriver_qt.qm
[ 44%] Generating ECMPoQm/uk/kdb_qt.qm
[ 44%] Generating ECMPoQm/zh_CN/kdb_mysqldriver_qt.qm
[ 44%] Built target translations_97
Removed plural forms as the target language has less forms.
If this sounds wrong, possibly the target language is not set or recognized.
[ 45%] Generating ECMPoQm/zh_CN/kdb_postgresqldriver_qt.qm
[ 45%] Built target translations_95
[ 46%] Generating ECMPoQm/zh_CN/kdb_sqlitedriver_qt.qm
[ 46%] Generating ECMPoQm/zh_CN/kdb_qt.qm
[ 46%] Built target translations_99
[ 46%] Built target translations_98
[ 46%] Built target translations_96
[ 47%] Generating ECMPoQm/zh_TW/kdb_postgresqldriver_qt.qm
[ 47%] Built target translations_102
[ 47%] Built target translations_101
[ 47%] Built target translations_100
[ 47%] Generating ECMPoQm/zh_TW/kdb_mysqldriver_qt.qm
[ 47%] Built target translations_103
[ 47%] Generating ECMPoQm/zh_TW/kdb_qt.qm
[ 47%] Built target translations_105
[ 48%] Generating ECMPoQm/zh_TW/kdb_sqlitedriver_qt.qm
Removed plural forms as the target language has less forms.
If this sounds wrong, possibly the target language is not set or recognized.
[ 48%] Built target translations_104
[ 48%] Built target translations_107
[ 48%] Built target KDb_autogen_timestamp_deps
[ 48%] Built target kdb_sqlite_icu_autogen_timestamp_deps
[ 48%] Built target translations_106
[ 48%] Built target translations_108
[ 48%] Built target translations_109
[ 50%] Automatic MOC for target KDb
[ 50%] Automatic MOC for target kdb_sqlite_icu
[ 50%] Built target kdb_sqlite_icu_autogen
[ 51%] Building CXX object src/drivers/sqlite/icu/CMakeFiles/kdb_sqlite_icu.dir/kdb_sqlite_icu_autogen/mocs_compilation.cpp.o
[ 51%] Building CXX object src/drivers/sqlite/icu/CMakeFiles/kdb_sqlite_icu.dir/icu.cpp.o
In file included from /nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/utext.h:143,
                 from /nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/uregex.h:28,
                 from /build/kdb-3.2.0/src/drivers/sqlite/icu/icu.cpp:37:
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/localpointer.h:561:26: error: parameter declared 'auto'
  561 | template <typename Type, auto closeFunction>
      |                          ^~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/localpointer.h:573:76: error: template argument 2 is invalid
  573 |     explicit LocalOpenPointer(std::unique_ptr<Type, decltype(closeFunction)> &&p)
      |                                                                            ^
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/localpointer.h:583:78: error: template argument 2 is invalid
  583 |     LocalOpenPointer &operator=(std::unique_ptr<Type, decltype(closeFunction)> &&p) {
      |                                                                              ^
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/localpointer.h:599:59: error: template argument 2 is invalid
  599 |     operator std::unique_ptr<Type, decltype(closeFunction)> () && {
      |                                                           ^
In file included from /nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:37,
                 from /nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/utext.h:145:
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/char16ptr.h:317:10: error: 'is_convertible_v' is not a member of 'std'; did you mean 'is_convertible'?
  317 |     std::is_convertible_v<T, std::u16string_view>
      |          ^~~~~~~~~~~~~~~~
      |          is_convertible
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/char16ptr.h:317:28: error: expected primary-expression before ',' token
  317 |     std::is_convertible_v<T, std::u16string_view>
      |                            ^
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/char16ptr.h:331:13: error: 'u16string_view' in namespace 'std' does not name a type; did you mean 'u16string'?
  331 | inline std::u16string_view toU16StringView(std::u16string_view sv) { return sv; }
      |             ^~~~~~~~~~~~~~
      |             u16string
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/char16ptr.h:339:13: error: 'u16string_view' in namespace 'std' does not name a type; did you mean 'u16string'?
  339 | inline std::u16string_view toU16StringView(std::basic_string_view<uint16_t> sv) {
      |             ^~~~~~~~~~~~~~
      |             u16string
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/char16ptr.h:360:36: error: 'enable_if_t' in namespace 'std' does not name a template type
  360 |           typename = typename std::enable_if_t<!std::is_pointer_v<std::remove_reference_t<T>>>>
      |                                    ^~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/char16ptr.h:360:36: note: 'std::enable_if_t' is only available from C++14 onwards
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/char16ptr.h:360:47: error: expected '>' before '<' token
  360 |           typename = typename std::enable_if_t<!std::is_pointer_v<std::remove_reference_t<T>>>>
      |                                               ^
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/char16ptr.h:361:13: error: 'u16string_view' in namespace 'std' does not name a type; did you mean 'u16string'?
  361 | inline std::u16string_view toU16StringViewNullable(const T& text) {
      |             ^~~~~~~~~~~~~~
      |             u16string
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/char16ptr.h:370:36: error: 'enable_if_t' in namespace 'std' does not name a template type
  370 |           typename = typename std::enable_if_t<std::is_pointer_v<std::remove_reference_t<T>>>,
      |                                    ^~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/char16ptr.h:370:36: note: 'std::enable_if_t' is only available from C++14 onwards
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/char16ptr.h:370:47: error: expected '>' before '<' token
  370 |           typename = typename std::enable_if_t<std::is_pointer_v<std::remove_reference_t<T>>>,
      |                                               ^
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/char16ptr.h:372:13: error: 'u16string_view' in namespace 'std' does not name a type; did you mean 'u16string'?
  372 | inline std::u16string_view toU16StringViewNullable(const T& text) {
      |             ^~~~~~~~~~~~~~
      |             u16string
In file included from /nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:40:
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/stringpiece.h:134:29: error: 'enable_if_t' in namespace 'std' does not name a template type
  134 |             typename = std::enable_if_t<
      |                             ^~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/stringpiece.h:134:24: note: 'std::enable_if_t' is only available from C++14 onwards
  134 |             typename = std::enable_if_t<
      |                        ^~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/stringpiece.h:134:40: error: expected '>' before '<' token
  134 |             typename = std::enable_if_t<
      |                                        ^
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/stringpiece.h:185:19: error: expected type-specifier
  185 |   inline operator std::string_view() const {
      |                   ^~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:346:40: error: 'enable_if_t' in namespace 'std' does not name a template type
  346 |   template<typename S, typename = std::enable_if_t<ConvertibleToU16StringView<S>>>
      |                                        ^~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:346:35: note: 'std::enable_if_t' is only available from C++14 onwards
  346 |   template<typename S, typename = std::enable_if_t<ConvertibleToU16StringView<S>>>
      |                                   ^~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:346:51: error: expected '>' before '<' token
  346 |   template<typename S, typename = std::enable_if_t<ConvertibleToU16StringView<S>>>
      |                                                   ^
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:381:40: error: 'enable_if_t' in namespace 'std' does not name a template type
  381 |   template<typename S, typename = std::enable_if_t<ConvertibleToU16StringView<S>>>
      |                                        ^~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:381:35: note: 'std::enable_if_t' is only available from C++14 onwards
  381 |   template<typename S, typename = std::enable_if_t<ConvertibleToU16StringView<S>>>
      |                                   ^~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:381:51: error: expected '>' before '<' token
  381 |   template<typename S, typename = std::enable_if_t<ConvertibleToU16StringView<S>>>
      |                                                   ^
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:1959:40: error: 'enable_if_t' in namespace 'std' does not name a template type
 1959 |   template<typename S, typename = std::enable_if_t<ConvertibleToU16StringView<S>>>
      |                                        ^~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:1959:35: note: 'std::enable_if_t' is only available from C++14 onwards
 1959 |   template<typename S, typename = std::enable_if_t<ConvertibleToU16StringView<S>>>
      |                                   ^~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:1959:51: error: expected '>' before '<' token
 1959 |   template<typename S, typename = std::enable_if_t<ConvertibleToU16StringView<S>>>
      |                                                   ^
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:2226:40: error: 'enable_if_t' in namespace 'std' does not name a template type
 2226 |   template<typename S, typename = std::enable_if_t<ConvertibleToU16StringView<S>>>
      |                                        ^~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:2226:35: note: 'std::enable_if_t' is only available from C++14 onwards
 2226 |   template<typename S, typename = std::enable_if_t<ConvertibleToU16StringView<S>>>
      |                                   ^~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:2226:51: error: expected '>' before '<' token
 2226 |   template<typename S, typename = std::enable_if_t<ConvertibleToU16StringView<S>>>
      |                                                   ^
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:2299:40: error: 'enable_if_t' in namespace 'std' does not name a template type
 2299 |   template<typename S, typename = std::enable_if_t<ConvertibleToU16StringView<S>>>
      |                                        ^~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:2299:35: note: 'std::enable_if_t' is only available from C++14 onwards
 2299 |   template<typename S, typename = std::enable_if_t<ConvertibleToU16StringView<S>>>
      |                                   ^~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:2299:51: error: expected '>' before '<' token
 2299 |   template<typename S, typename = std::enable_if_t<ConvertibleToU16StringView<S>>>
      |                                                   ^
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:3035:19: error: expected type-specifier
 3035 |   inline operator std::u16string_view() const {
      |                   ^~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:3273:40: error: 'enable_if_t' in namespace 'std' does not name a template type
 3273 |   template<typename S, typename = std::enable_if_t<ConvertibleToU16StringView<S>>>
      |                                        ^~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:3273:35: note: 'std::enable_if_t' is only available from C++14 onwards
 3273 |   template<typename S, typename = std::enable_if_t<ConvertibleToU16StringView<S>>>
      |                                   ^~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:3273:51: error: expected '>' before '<' token
 3273 |   template<typename S, typename = std::enable_if_t<ConvertibleToU16StringView<S>>>
      |                                                   ^
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:3599:40: error: 'enable_if_t' in namespace 'std' does not name a template type
 3599 |   template<typename S, typename = std::enable_if_t<ConvertibleToU16StringView<S>>>
      |                                        ^~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:3599:35: note: 'std::enable_if_t' is only available from C++14 onwards
 3599 |   template<typename S, typename = std::enable_if_t<ConvertibleToU16StringView<S>>>
      |                                   ^~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:3599:51: error: expected '>' before '<' token
 3599 |   template<typename S, typename = std::enable_if_t<ConvertibleToU16StringView<S>>>
      |                                                   ^
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:3755:60: error: 'std::u16string_view' has not been declared
 3755 |   static UnicodeString readOnlyAliasFromU16StringView(std::u16string_view text);
      |                                                            ^~~~~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:3871:64: error: 'std::u16string_view' has not been declared
 3871 |   UnicodeString& doReplace(int32_t start, int32_t length, std::u16string_view src);
      |                                                                ^~~~~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:3875:32: error: 'std::u16string_view' has not been declared
 3875 |   UnicodeString& doAppend(std::u16string_view src);
      |                                ^~~~~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h: In member function 'bool icu_76::UnicodeString::operator==(const S&) const':
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:348:10: error: 'u16string_view' is not a member of 'std'; did you mean 'u16string'?
  348 |     std::u16string_view sv(internal::toU16StringView(text));
      |          ^~~~~~~~~~~~~~
      |          u16string
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:350:46: error: 'sv' was not declared in this scope
  350 |     return !isBogus() && (len = length()) == sv.length() && doEquals(sv.data(), len);
      |                                              ^~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h: In member function 'icu_76::UnicodeString& icu_76::UnicodeString::operator=(const S&)':
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:1962:45: error: 'toU16StringView' is not a member of 'icu_76::internal'
 1962 |     return doReplace(0, length(), internal::toU16StringView(src));
      |                                             ^~~~~~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h: In member function 'icu_76::UnicodeString& icu_76::UnicodeString::operator+=(const S&)':
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:2228:31: error: 'toU16StringView' is not a member of 'icu_76::internal'
 2228 |     return doAppend(internal::toU16StringView(src));
      |                               ^~~~~~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h: In member function 'icu_76::UnicodeString& icu_76::UnicodeString::append(const S&)':
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:2301:31: error: 'toU16StringView' is not a member of 'icu_76::internal'
 2301 |     return doAppend(internal::toU16StringView(src));
      |                               ^~~~~~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h: In constructor 'icu_76::UnicodeString::UnicodeString(const S&)':
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:3276:24: error: 'toU16StringViewNullable' is not a member of 'icu_76::internal'
 3276 |     doAppend(internal::toU16StringViewNullable(text));
      |                        ^~~~~~~~~~~~~~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h: In static member function 'static icu_76::UnicodeString icu_76::UnicodeString::readOnlyAlias(const S&)':
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:3601:53: error: 'toU16StringView' is not a member of 'icu_76::internal'
 3601 |     return readOnlyAliasFromU16StringView(internal::toU16StringView(text));
      |                                                     ^~~~~~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h: At global scope:
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:4116:38: error: 'enable_if_t' in namespace 'std' does not name a template type
 4116 | template<typename S, typename = std::enable_if_t<ConvertibleToU16StringView<S>>>
      |                                      ^~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:4116:33: note: 'std::enable_if_t' is only available from C++14 onwards
 4116 | template<typename S, typename = std::enable_if_t<ConvertibleToU16StringView<S>>>
      |                                 ^~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:4116:49: error: expected '>' before '<' token
 4116 | template<typename S, typename = std::enable_if_t<ConvertibleToU16StringView<S>>>
      |                                                 ^
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h: In function 'icu_76::UnicodeString icu_76::operator+(const UnicodeString&, const S&)':
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:4118:46: error: 'toU16StringView' is not a member of 'icu_76::internal'
 4118 |   return unistr_internalConcat(s1, internal::toU16StringView(s2));
      |                                              ^~~~~~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:4118:10: error: there are no arguments to 'unistr_internalConcat' that depend on a template parameter, so a declaration of 'unistr_internalConcat' must be available [-fpermissive]
 4118 |   return unistr_internalConcat(s1, internal::toU16StringView(s2));
      |          ^~~~~~~~~~~~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:4118:10: note: (if you use '-fpermissive', G++ will accept your code, but allowing the use of an undeclared name is deprecated)
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h: At global scope:
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unistr.h:4125:53: error: 'std::u16string_view' has not been declared
 4125 | unistr_internalConcat(const UnicodeString &s1, std::u16string_view s2);
      |                                                     ^~~~~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/utext.h:1596:1: note: invalid template non-type parameter
 1596 | U_DEFINE_LOCAL_OPEN_POINTER(LocalUTextPointer, UText, utext_close);
      | ^~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/uregex.h:229:1: note: invalid template non-type parameter
  229 | U_DEFINE_LOCAL_OPEN_POINTER(LocalURegularExpressionPointer, URegularExpression, uregex_close);
      | ^~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/uset.h:361:1: note: invalid template non-type parameter
  361 | U_DEFINE_LOCAL_OPEN_POINTER(LocalUSetPointer, USet, uset_close);
      | ^~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unorm2.h:35,
                 from /nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unorm.h:25,
                 from /nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:17,
                 from /build/kdb-3.2.0/src/drivers/sqlite/icu/icu.cpp:39:
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/uset.h:1655:10: error: 'u16string_view' in namespace 'std' does not name a type; did you mean 'u16string'?
 1655 |     std::u16string_view operator*() const {
      |          ^~~~~~~~~~~~~~
      |          u16string
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/unorm2.h:284:1: note: invalid template non-type parameter
  284 | U_DEFINE_LOCAL_OPEN_POINTER(LocalUNormalizer2Pointer, UNormalizer2, unorm2_close);
      | ^~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/uenum.h:69:1: note: invalid template non-type parameter
   69 | U_DEFINE_LOCAL_OPEN_POINTER(LocalUEnumerationPointer, UEnumeration, uenum_close);
      | ^~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:553:1: note: invalid template non-type parameter
  553 | U_DEFINE_LOCAL_OPEN_POINTER(LocalUCollatorPointer, UCollator, ucol_close);
      | ^~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1553:25: error: 'enable_if_t' in namespace 'std' does not name a template type
 1553 |         typename = std::enable_if_t<ConvertibleToU16StringView<T> && ConvertibleToU16StringView<U>>>
      |                         ^~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1553:20: note: 'std::enable_if_t' is only available from C++14 onwards
 1553 |         typename = std::enable_if_t<ConvertibleToU16StringView<T> && ConvertibleToU16StringView<U>>>
      |                    ^~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1553:36: error: expected '>' before '<' token
 1553 |         typename = std::enable_if_t<ConvertibleToU16StringView<T> && ConvertibleToU16StringView<U>>>
      |                                    ^
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1559:26: error: 'std::string_view' has not been declared
 1559 |     bool operator()(std::string_view lhs, std::string_view rhs) const {
      |                          ^~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1559:48: error: 'std::string_view' has not been declared
 1559 |     bool operator()(std::string_view lhs, std::string_view rhs) const {
      |                                                ^~~~~~~~~~~
/build/kdb-3.2.0/src/drivers/sqlite/icu/icu.cpp:49:3: warning: zero as null pointer constant [-Wzero-as-null-pointer-constant]
   49 |   SQLITE_EXTENSION_INIT1
      |   ^~~~~~~~~~~~~~~~~~~~~~
/build/kdb-3.2.0/src/drivers/sqlite/icu/icu.cpp: In function 'void icuLoadCollation(sqlite3_context*, int, sqlite3_value**)':
/build/kdb-3.2.0/src/drivers/sqlite/icu/icu.cpp:420:7: warning: unused parameter 'nArg' [-Wunused-parameter]
  420 |   int nArg,
      |   ~~~~^~~~
make[2]: *** [src/drivers/sqlite/icu/CMakeFiles/kdb_sqlite_icu.dir/build.make:99: src/drivers/sqlite/icu/CMakeFiles/kdb_sqlite_icu.dir/icu.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:4632: src/drivers/sqlite/icu/CMakeFiles/kdb_sqlite_icu.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 51%] Built target KDb_autogen
make: *** [Makefile:136: all] Error 2
error: builder for '/nix/store/bvsz9ysw9sihii4smc6a94xczn4vxbn5-kdb-3.2.0.drv' failed with exit code 2;
       last 25 log lines:
       >       |                         ^~~~~~~~~~~
       > /nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1553:20: note: 'std::enable_if_t' is only available from C++14 onwards
       >  1553 |         typename = std::enable_if_t<ConvertibleToU16StringView<T> && ConvertibleToU16StringView<U>>>
       >       |                    ^~~
       > /nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1553:36: error: expected '>' before '<' token
       >  1553 |         typename = std::enable_if_t<ConvertibleToU16StringView<T> && ConvertibleToU16StringView<U>>>
       >       |                                    ^
       > /nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1559:26: error: 'std::string_view' has not been declared
       >  1559 |     bool operator()(std::string_view lhs, std::string_view rhs) const {
       >       |                          ^~~~~~~~~~~
       > /nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1559:48: error: 'std::string_view' has not been declared
       >  1559 |     bool operator()(std::string_view lhs, std::string_view rhs) const {
       >       |                                                ^~~~~~~~~~~
       > /build/kdb-3.2.0/src/drivers/sqlite/icu/icu.cpp:49:3: warning: zero as null pointer constant [-Wzero-as-null-pointer-constant]
       >    49 |   SQLITE_EXTENSION_INIT1
       >       |   ^~~~~~~~~~~~~~~~~~~~~~
       > /build/kdb-3.2.0/src/drivers/sqlite/icu/icu.cpp: In function 'void icuLoadCollation(sqlite3_context*, int, sqlite3_value**)':
       > /build/kdb-3.2.0/src/drivers/sqlite/icu/icu.cpp:420:7: warning: unused parameter 'nArg' [-Wunused-parameter]
       >   420 |   int nArg,
       >       |   ~~~~^~~~
       > make[2]: *** [src/drivers/sqlite/icu/CMakeFiles/kdb_sqlite_icu.dir/build.make:99: src/drivers/sqlite/icu/CMakeFiles/kdb_sqlite_icu.dir/icu.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:4632: src/drivers/sqlite/icu/CMakeFiles/kdb_sqlite_icu.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > [ 51%] Built target KDb_autogen
       > make: *** [Makefile:136: all] Error 2
       For full logs, run:
         nix log /nix/store/bvsz9ysw9sihii4smc6a94xczn4vxbn5-kdb-3.2.0.drv
```
If the build failure were only caused by the CMake 4 update, then I would have left #455111 open instead of opening this PR.
