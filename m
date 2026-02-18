From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] icinga2{,-agent}: refactor & move to pkgs/by-name
Date: Wed, 18 Feb 2026 23:03:43 +0000
Message-ID: <491903.patch.ed82dd614128@nixpkgs.nixlore.dev>
In-Reply-To: <491903@nixpkgs.nixlore.dev>
References: <491903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491903/commits/ed82dd61412891fa853a86ef92a91271ba478426
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icinga2-agent/package.nix     |   8 ++
 pkgs/by-name/ic/icinga2/etc-icinga2.patch     |  13 ++
 .../ic/icinga2/no-systemd-service.patch       |  15 ++
 .../ic/icinga2/no-var-directories.patch       |  70 +++++++++
 pkgs/by-name/ic/icinga2/package.nix           | 136 ++++++++++++++++++
 pkgs/servers/monitoring/icinga2/default.nix   | 136 ------------------
 .../monitoring/icinga2/etc-icinga2.patch      |  13 --
 .../icinga2/no-systemd-service.patch          |  15 --
 .../icinga2/no-var-directories.patch          |  70 ---------
 pkgs/top-level/all-packages.nix               |  10 --
 10 files changed, 242 insertions(+), 244 deletions(-)
 create mode 100644 pkgs/by-name/ic/icinga2-agent/package.nix
 create mode 100644 pkgs/by-name/ic/icinga2/etc-icinga2.patch
 create mode 100644 pkgs/by-name/ic/icinga2/no-systemd-service.patch
 create mode 100644 pkgs/by-name/ic/icinga2/no-var-directories.patch
 create mode 100644 pkgs/by-name/ic/icinga2/package.nix
 delete mode 100644 pkgs/servers/monitoring/icinga2/default.nix
 delete mode 100644 pkgs/servers/monitoring/icinga2/etc-icinga2.patch
 delete mode 100644 pkgs/servers/monitoring/icinga2/no-systemd-service.patch
 delete mode 100644 pkgs/servers/monitoring/icinga2/no-var-directories.patch

diff --git a/pkgs/by-name/ic/icinga2-agent/package.nix b/pkgs/by-name/ic/icinga2-agent/package.nix
new file mode 100644
index 000000000000..02e9371dae26
--- /dev/null
+++ b/pkgs/by-name/ic/icinga2-agent/package.nix
@@ -0,0 +1,8 @@
+{ icinga2 }:
+icinga2.override {
+  nameSuffix = "-agent";
+  withMysql = false;
+  withNotification = false;
+  withIcingadb = false;
+  withPerfdata = false;
+}
diff --git a/pkgs/by-name/ic/icinga2/etc-icinga2.patch b/pkgs/by-name/ic/icinga2/etc-icinga2.patch
new file mode 100644
index 000000000000..a08f7ba979c5
--- /dev/null
+++ b/pkgs/by-name/ic/icinga2/etc-icinga2.patch
@@ -0,0 +1,13 @@
+diff --git a/config.h.cmake b/config.h.cmake
+index 16fa190..152bf43 100644
+--- a/config.h.cmake
++++ b/config.h.cmake
+@@ -13,7 +13,7 @@
+ 
+ #cmakedefine ICINGA2_UNITY_BUILD
+ 
+-#define ICINGA_CONFIGDIR "${ICINGA2_FULL_CONFIGDIR}"
++#define ICINGA_CONFIGDIR "/etc/icinga2"
+ #define ICINGA_DATADIR "${ICINGA2_FULL_DATADIR}"
+ #define ICINGA_LOGDIR "${ICINGA2_FULL_LOGDIR}"
+ #define ICINGA_CACHEDIR "${ICINGA2_FULL_CACHEDIR}"
diff --git a/pkgs/by-name/ic/icinga2/no-systemd-service.patch b/pkgs/by-name/ic/icinga2/no-systemd-service.patch
new file mode 100644
index 000000000000..a032a90647d7
--- /dev/null
+++ b/pkgs/by-name/ic/icinga2/no-systemd-service.patch
@@ -0,0 +1,15 @@
+diff --git a/etc/initsystem/CMakeLists.txt b/etc/initsystem/CMakeLists.txt
+index e702c83..c23cabb 100644
+--- a/etc/initsystem/CMakeLists.txt
++++ b/etc/initsystem/CMakeLists.txt
+@@ -50,10 +50,5 @@ if(NOT WIN32)
+ 
+   if (USE_SYSTEMD OR INSTALL_SYSTEMD_SERVICE_AND_INITSCRIPT)
+     configure_file(icinga2.service.cmake ${CMAKE_CURRENT_BINARY_DIR}/initsystem/icinga2.service @ONLY)
+-    install(
+-      FILES ${CMAKE_CURRENT_BINARY_DIR}/initsystem/icinga2.service
+-      DESTINATION ${DESTDIR}/usr/lib/systemd/system
+-      PERMISSIONS OWNER_READ OWNER_WRITE GROUP_READ WORLD_READ
+-    )
+   endif()
+ endif()
diff --git a/pkgs/by-name/ic/icinga2/no-var-directories.patch b/pkgs/by-name/ic/icinga2/no-var-directories.patch
new file mode 100644
index 000000000000..108493a7f831
--- /dev/null
+++ b/pkgs/by-name/ic/icinga2/no-var-directories.patch
@@ -0,0 +1,70 @@
+diff --git a/icinga-app/CMakeLists.txt b/icinga-app/CMakeLists.txt
+index 1c92d8331..e77199959 100644
+--- a/icinga-app/CMakeLists.txt
++++ b/icinga-app/CMakeLists.txt
+@@ -94,9 +94,3 @@ install(
+   TARGETS icinga-app
+   RUNTIME DESTINATION ${InstallPath}
+ )
+-
+-if(NOT WIN32)
+-  install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_LOGDIR}\")")
+-  install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_DATADIR}\")")
+-  install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_INITRUNDIR}\")")
+-endif()
+diff --git a/lib/base/CMakeLists.txt b/lib/base/CMakeLists.txt
+index 986050017..39711c79e 100644
+--- a/lib/base/CMakeLists.txt
++++ b/lib/base/CMakeLists.txt
+@@ -154,9 +154,4 @@ set_target_properties (
+   FOLDER Lib
+ )
+ 
+-if(NOT WIN32)
+-  install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_CACHEDIR}\")")
+-  install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_LOGDIR}/crash\")")
+-endif()
+-
+ set(CPACK_NSIS_EXTRA_INSTALL_COMMANDS "${CPACK_NSIS_EXTRA_INSTALL_COMMANDS}" PARENT_SCOPE)
+diff --git a/lib/perfdata/CMakeLists.txt b/lib/perfdata/CMakeLists.txt
+index ab963f7..3d9d506 100644
+--- a/lib/perfdata/CMakeLists.txt
++++ b/lib/perfdata/CMakeLists.txt
+@@ -74,7 +74,4 @@ install_if_not_exists(
+   ${ICINGA2_CONFIGDIR}/features-available
+ )
+ 
+-install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_SPOOLDIR}/perfdata\")")
+-install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_SPOOLDIR}/tmp\")")
+-
+ set(CPACK_NSIS_EXTRA_INSTALL_COMMANDS "${CPACK_NSIS_EXTRA_INSTALL_COMMANDS}" PARENT_SCOPE)
+diff --git a/lib/remote/CMakeLists.txt b/lib/remote/CMakeLists.txt
+index 2271abff6..fc03b5c6b 100644
+--- a/lib/remote/CMakeLists.txt
++++ b/lib/remote/CMakeLists.txt
+@@ -57,12 +57,3 @@ set_target_properties (
+   remote PROPERTIES
+   FOLDER Lib
+ )
+-
+-if(NOT WIN32)
+-  #install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_DATADIR}/api\")")
+-  install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_DATADIR}/api/log\")")
+-  install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_DATADIR}/api/zones\")")
+-  install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_DATADIR}/api/zones-stage\")")
+-  install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_DATADIR}/certs\")")
+-  install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_DATADIR}/certificate-requests\")")
+-endif()
+diff --git a/lib/compat/CMakeLists.txt b/lib/compat/CMakeLists.txt
+index 1438626..d882ae2 100644
+--- a/lib/compat/CMakeLists.txt
++++ b/lib/compat/CMakeLists.txt
+@@ -55,8 +55,4 @@ install_if_not_exists(
+   ${ICINGA2_CONFIGDIR}/features-available
+ )
+ 
+-install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_LOGDIR}/compat/archives\")")
+-install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_SPOOLDIR}\")")
+-install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_INITRUNDIR}/cmd\")")
+-
+ set(CPACK_NSIS_EXTRA_INSTALL_COMMANDS "${CPACK_NSIS_EXTRA_INSTALL_COMMANDS}" PARENT_SCOPE)
diff --git a/pkgs/by-name/ic/icinga2/package.nix b/pkgs/by-name/ic/icinga2/package.nix
new file mode 100644
index 000000000000..69aff4ef2cc5
--- /dev/null
+++ b/pkgs/by-name/ic/icinga2/package.nix
@@ -0,0 +1,136 @@
+{
+  stdenv,
+  runCommand,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  flex,
+  bison,
+  systemd,
+  boost186,
+  libedit,
+  openssl,
+  patchelf,
+  mariadb-connector-c,
+  libpq,
+  zlib,
+  tzdata,
+  # Databases
+  withMysql ? true,
+  withPostgresql ? false,
+  # Features
+  withChecker ? true,
+  withCompat ? false,
+  withLivestatus ? false,
+  withNotification ? true,
+  withPerfdata ? true,
+  withIcingadb ? true,
+  nameSuffix ? "",
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "icinga2${nameSuffix}";
+  version = "2.15.1";
+
+  src = fetchFromGitHub {
+    owner = "icinga";
+    repo = "icinga2";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-w/eD07yzBm3x4G74OuGwkmpBzj63UoklmcKxVi5lx8E=";
+  };
+
+  patches = [
+    ./etc-icinga2.patch # Makes /etc/icinga2 relative to / instead of the store path
+    ./no-systemd-service.patch # Prevent systemd service from being written to /usr
+    ./no-var-directories.patch # Prevent /var directories from being created
+  ];
+
+  cmakeFlags =
+    let
+      mkFeatureFlag = label: value: "-DICINGA2_WITH_${label}=${if value then "ON" else "OFF"}";
+    in
+    [
+      # Paths
+      "-DCMAKE_INSTALL_SYSCONFDIR=etc"
+      "-DCMAKE_INSTALL_LOCALSTATEDIR=/var"
+      "-DCMAKE_INSTALL_FULL_SBINDIR=bin"
+      "-DICINGA2_RUNDIR=/run"
+      "-DMYSQL_INCLUDE_DIR=${mariadb-connector-c.dev}/include/mariadb"
+      "-DMYSQL_LIB=${mariadb-connector-c.out}/lib/mariadb/libmysqlclient.a"
+      "-DICINGA2_PLUGINDIR=bin"
+      "-DICINGA2_LTO_BUILD=yes"
+      # Features
+      (mkFeatureFlag "MYSQL" withMysql)
+      (mkFeatureFlag "PGSQL" withPostgresql)
+      (mkFeatureFlag "CHECKER" withChecker)
+      (mkFeatureFlag "COMPAT" withCompat)
+      (mkFeatureFlag "LIVESTATUS" withLivestatus)
+      (mkFeatureFlag "NOTIFICATION" withNotification)
+      (mkFeatureFlag "PERFDATA" withPerfdata)
+      (mkFeatureFlag "ICINGADB" withIcingadb)
+      # Misc.
+      "-DICINGA2_USER=icinga2"
+      "-DICINGA2_GROUP=icinga2"
+      "-DICINGA2_GIT_VERSION_INFO=OFF"
+      "-DUSE_SYSTEMD=ON"
+    ];
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  buildInputs = [
+    boost186
+    libedit
+    openssl
+    systemd
+  ]
+  ++ lib.optional withPostgresql libpq;
+
+  nativeBuildInputs = [
+    cmake
+    flex
+    bison
+    patchelf
+  ];
+
+  doCheck = true;
+  nativeCheckInputs = [ tzdata ]; # legacytimeperiod/dst needs this
+
+  postFixup = ''
+    rm -r $out/etc/logrotate.d $out/etc/sysconfig $out/lib/icinga2/prepare-dirs
+
+    # Fix hardcoded paths
+    sed -i 's:/usr/bin/::g' $out/etc/icinga2/scripts/*
+
+    # Get rid of sbin
+    sed -i 's/sbin/bin/g' $out/lib/icinga2/safe-reload
+    rm $out/sbin
+
+    ${lib.optionalString withMysql ''
+      # Add dependencies of the MySQL shim to the shared library
+      patchelf --add-needed ${zlib.out}/lib/libz.so $(readlink -f $out/lib/icinga2/libmysql_shim.so)
+
+      # Make Icinga find the MySQL shim
+      icinga2Bin=$out/lib/icinga2/sbin/icinga2
+      patchelf --set-rpath $out/lib/icinga2:$(patchelf --print-rpath $icinga2Bin) $icinga2Bin
+    ''}
+  '';
+
+  vim = runCommand "vim-icinga2-${finalAttrs.version}" { pname = "vim-icinga2"; } ''
+    mkdir -p $out/share/vim-plugins
+    cp -r "${finalAttrs.src}/tools/syntax/vim" $out/share/vim-plugins/icinga2
+  '';
+
+  meta = {
+    description = "Open source monitoring system";
+    homepage = "https://www.icinga.com";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      das_j
+      helsinki-Jo
+    ];
+  };
+})
diff --git a/pkgs/servers/monitoring/icinga2/default.nix b/pkgs/servers/monitoring/icinga2/default.nix
deleted file mode 100644
index 21b39213e5ea..000000000000
--- a/pkgs/servers/monitoring/icinga2/default.nix
+++ /dev/null
@@ -1,136 +0,0 @@
-{
-  stdenv,
-  runCommand,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  flex,
-  bison,
-  systemd,
-  boost186,
-  libedit,
-  openssl,
-  patchelf,
-  mariadb-connector-c,
-  libpq,
-  zlib,
-  tzdata,
-  # Databases
-  withMysql ? true,
-  withPostgresql ? false,
-  # Features
-  withChecker ? true,
-  withCompat ? false,
-  withLivestatus ? false,
-  withNotification ? true,
-  withPerfdata ? true,
-  withIcingadb ? true,
-  nameSuffix ? "",
-}:
-
-stdenv.mkDerivation rec {
-  pname = "icinga2${nameSuffix}";
-  version = "2.15.1";
-
-  src = fetchFromGitHub {
-    owner = "icinga";
-    repo = "icinga2";
-    rev = "v${version}";
-    hash = "sha256-w/eD07yzBm3x4G74OuGwkmpBzj63UoklmcKxVi5lx8E=";
-  };
-
-  patches = [
-    ./etc-icinga2.patch # Makes /etc/icinga2 relative to / instead of the store path
-    ./no-systemd-service.patch # Prevent systemd service from being written to /usr
-    ./no-var-directories.patch # Prevent /var directories from being created
-  ];
-
-  cmakeFlags =
-    let
-      mkFeatureFlag = label: value: "-DICINGA2_WITH_${label}=${if value then "ON" else "OFF"}";
-    in
-    [
-      # Paths
-      "-DCMAKE_INSTALL_SYSCONFDIR=etc"
-      "-DCMAKE_INSTALL_LOCALSTATEDIR=/var"
-      "-DCMAKE_INSTALL_FULL_SBINDIR=bin"
-      "-DICINGA2_RUNDIR=/run"
-      "-DMYSQL_INCLUDE_DIR=${mariadb-connector-c.dev}/include/mariadb"
-      "-DMYSQL_LIB=${mariadb-connector-c.out}/lib/mariadb/libmysqlclient.a"
-      "-DICINGA2_PLUGINDIR=bin"
-      "-DICINGA2_LTO_BUILD=yes"
-      # Features
-      (mkFeatureFlag "MYSQL" withMysql)
-      (mkFeatureFlag "PGSQL" withPostgresql)
-      (mkFeatureFlag "CHECKER" withChecker)
-      (mkFeatureFlag "COMPAT" withCompat)
-      (mkFeatureFlag "LIVESTATUS" withLivestatus)
-      (mkFeatureFlag "NOTIFICATION" withNotification)
-      (mkFeatureFlag "PERFDATA" withPerfdata)
-      (mkFeatureFlag "ICINGADB" withIcingadb)
-      # Misc.
-      "-DICINGA2_USER=icinga2"
-      "-DICINGA2_GROUP=icinga2"
-      "-DICINGA2_GIT_VERSION_INFO=OFF"
-      "-DUSE_SYSTEMD=ON"
-    ];
-
-  outputs = [
-    "out"
-    "doc"
-  ];
-
-  buildInputs = [
-    boost186
-    libedit
-    openssl
-    systemd
-  ]
-  ++ lib.optional withPostgresql libpq;
-
-  nativeBuildInputs = [
-    cmake
-    flex
-    bison
-    patchelf
-  ];
-
-  doCheck = true;
-  nativeCheckInputs = [ tzdata ]; # legacytimeperiod/dst needs this
-
-  postFixup = ''
-    rm -r $out/etc/logrotate.d $out/etc/sysconfig $out/lib/icinga2/prepare-dirs
-
-    # Fix hardcoded paths
-    sed -i 's:/usr/bin/::g' $out/etc/icinga2/scripts/*
-
-    # Get rid of sbin
-    sed -i 's/sbin/bin/g' $out/lib/icinga2/safe-reload
-    rm $out/sbin
-
-    ${lib.optionalString withMysql ''
-      # Add dependencies of the MySQL shim to the shared library
-      patchelf --add-needed ${zlib.out}/lib/libz.so $(readlink -f $out/lib/icinga2/libmysql_shim.so)
-
-      # Make Icinga find the MySQL shim
-      icinga2Bin=$out/lib/icinga2/sbin/icinga2
-      patchelf --set-rpath $out/lib/icinga2:$(patchelf --print-rpath $icinga2Bin) $icinga2Bin
-    ''}
-  '';
-
-  vim = runCommand "vim-icinga2-${version}" { pname = "vim-icinga2"; } ''
-    mkdir -p $out/share/vim-plugins
-    cp -r "${src}/tools/syntax/vim" $out/share/vim-plugins/icinga2
-  '';
-
-  meta = {
-    description = "Open source monitoring system";
-    homepage = "https://www.icinga.com";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      das_j
-      helsinki-Jo
-    ];
-  };
-}
diff --git a/pkgs/servers/monitoring/icinga2/etc-icinga2.patch b/pkgs/servers/monitoring/icinga2/etc-icinga2.patch
deleted file mode 100644
index a08f7ba979c5..000000000000
--- a/pkgs/servers/monitoring/icinga2/etc-icinga2.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/config.h.cmake b/config.h.cmake
-index 16fa190..152bf43 100644
---- a/config.h.cmake
-+++ b/config.h.cmake
-@@ -13,7 +13,7 @@
- 
- #cmakedefine ICINGA2_UNITY_BUILD
- 
--#define ICINGA_CONFIGDIR "${ICINGA2_FULL_CONFIGDIR}"
-+#define ICINGA_CONFIGDIR "/etc/icinga2"
- #define ICINGA_DATADIR "${ICINGA2_FULL_DATADIR}"
- #define ICINGA_LOGDIR "${ICINGA2_FULL_LOGDIR}"
- #define ICINGA_CACHEDIR "${ICINGA2_FULL_CACHEDIR}"
diff --git a/pkgs/servers/monitoring/icinga2/no-systemd-service.patch b/pkgs/servers/monitoring/icinga2/no-systemd-service.patch
deleted file mode 100644
index a032a90647d7..000000000000
--- a/pkgs/servers/monitoring/icinga2/no-systemd-service.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/etc/initsystem/CMakeLists.txt b/etc/initsystem/CMakeLists.txt
-index e702c83..c23cabb 100644
---- a/etc/initsystem/CMakeLists.txt
-+++ b/etc/initsystem/CMakeLists.txt
-@@ -50,10 +50,5 @@ if(NOT WIN32)
- 
-   if (USE_SYSTEMD OR INSTALL_SYSTEMD_SERVICE_AND_INITSCRIPT)
-     configure_file(icinga2.service.cmake ${CMAKE_CURRENT_BINARY_DIR}/initsystem/icinga2.service @ONLY)
--    install(
--      FILES ${CMAKE_CURRENT_BINARY_DIR}/initsystem/icinga2.service
--      DESTINATION ${DESTDIR}/usr/lib/systemd/system
--      PERMISSIONS OWNER_READ OWNER_WRITE GROUP_READ WORLD_READ
--    )
-   endif()
- endif()
diff --git a/pkgs/servers/monitoring/icinga2/no-var-directories.patch b/pkgs/servers/monitoring/icinga2/no-var-directories.patch
deleted file mode 100644
index 108493a7f831..000000000000
--- a/pkgs/servers/monitoring/icinga2/no-var-directories.patch
+++ /dev/null
@@ -1,70 +0,0 @@
-diff --git a/icinga-app/CMakeLists.txt b/icinga-app/CMakeLists.txt
-index 1c92d8331..e77199959 100644
---- a/icinga-app/CMakeLists.txt
-+++ b/icinga-app/CMakeLists.txt
-@@ -94,9 +94,3 @@ install(
-   TARGETS icinga-app
-   RUNTIME DESTINATION ${InstallPath}
- )
--
--if(NOT WIN32)
--  install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_LOGDIR}\")")
--  install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_DATADIR}\")")
--  install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_INITRUNDIR}\")")
--endif()
-diff --git a/lib/base/CMakeLists.txt b/lib/base/CMakeLists.txt
-index 986050017..39711c79e 100644
---- a/lib/base/CMakeLists.txt
-+++ b/lib/base/CMakeLists.txt
-@@ -154,9 +154,4 @@ set_target_properties (
-   FOLDER Lib
- )
- 
--if(NOT WIN32)
--  install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_CACHEDIR}\")")
--  install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_LOGDIR}/crash\")")
--endif()
--
- set(CPACK_NSIS_EXTRA_INSTALL_COMMANDS "${CPACK_NSIS_EXTRA_INSTALL_COMMANDS}" PARENT_SCOPE)
-diff --git a/lib/perfdata/CMakeLists.txt b/lib/perfdata/CMakeLists.txt
-index ab963f7..3d9d506 100644
---- a/lib/perfdata/CMakeLists.txt
-+++ b/lib/perfdata/CMakeLists.txt
-@@ -74,7 +74,4 @@ install_if_not_exists(
-   ${ICINGA2_CONFIGDIR}/features-available
- )
- 
--install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_SPOOLDIR}/perfdata\")")
--install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_SPOOLDIR}/tmp\")")
--
- set(CPACK_NSIS_EXTRA_INSTALL_COMMANDS "${CPACK_NSIS_EXTRA_INSTALL_COMMANDS}" PARENT_SCOPE)
-diff --git a/lib/remote/CMakeLists.txt b/lib/remote/CMakeLists.txt
-index 2271abff6..fc03b5c6b 100644
---- a/lib/remote/CMakeLists.txt
-+++ b/lib/remote/CMakeLists.txt
-@@ -57,12 +57,3 @@ set_target_properties (
-   remote PROPERTIES
-   FOLDER Lib
- )
--
--if(NOT WIN32)
--  #install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_DATADIR}/api\")")
--  install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_DATADIR}/api/log\")")
--  install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_DATADIR}/api/zones\")")
--  install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_DATADIR}/api/zones-stage\")")
--  install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_DATADIR}/certs\")")
--  install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_DATADIR}/certificate-requests\")")
--endif()
-diff --git a/lib/compat/CMakeLists.txt b/lib/compat/CMakeLists.txt
-index 1438626..d882ae2 100644
---- a/lib/compat/CMakeLists.txt
-+++ b/lib/compat/CMakeLists.txt
-@@ -55,8 +55,4 @@ install_if_not_exists(
-   ${ICINGA2_CONFIGDIR}/features-available
- )
- 
--install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_LOGDIR}/compat/archives\")")
--install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_SPOOLDIR}\")")
--install(CODE "file(MAKE_DIRECTORY \"\$ENV{DESTDIR}${ICINGA2_FULL_INITRUNDIR}/cmd\")")
--
- set(CPACK_NSIS_EXTRA_INSTALL_COMMANDS "${CPACK_NSIS_EXTRA_INSTALL_COMMANDS}" PARENT_SCOPE)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 626f4a9110c2..637de22b5c8a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8408,16 +8408,6 @@ with pkgs;
     mir_2_15
     ;
 
-  icinga2 = callPackage ../servers/monitoring/icinga2 { };
-
-  icinga2-agent = callPackage ../servers/monitoring/icinga2 {
-    nameSuffix = "-agent";
-    withMysql = false;
-    withNotification = false;
-    withIcingadb = false;
-    withPerfdata = false;
-  };
-
   nagiosPlugins = recurseIntoAttrs (callPackages ../servers/monitoring/nagios-plugins { });
 
   qboot = pkgsi686Linux.callPackage ../applications/virtualization/qboot { };
