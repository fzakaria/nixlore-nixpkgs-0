From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] windscribe: init at 2.24.13
Date: Mon, 07 Sep 2026 01:09:17 +0000
Message-ID: <560735.patch.0d1eda764b28@nixpkgs.nixlore.dev>
In-Reply-To: <560735@nixpkgs.nixlore.dev>
References: <560735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560735/commits/0d1eda764b28541e8496f8d9df1db623ae3b6ae1
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/windscribe.nix        |  65 +++
 pkgs/by-name/wi/windscribe/install-update.sh  |   2 +
 pkgs/by-name/wi/windscribe/nixos.patch        | 421 +++++++++++++++++
 pkgs/by-name/wi/windscribe/package.nix        | 445 ++++++++++++++++++
 .../wi/windscribe/update-network-manager.sh   | 127 +++++
 6 files changed, 1061 insertions(+)
 create mode 100644 nixos/modules/services/networking/windscribe.nix
 create mode 100644 pkgs/by-name/wi/windscribe/install-update.sh
 create mode 100644 pkgs/by-name/wi/windscribe/nixos.patch
 create mode 100644 pkgs/by-name/wi/windscribe/package.nix
 create mode 100644 pkgs/by-name/wi/windscribe/update-network-manager.sh

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e9931a91a6b2..a76b913a9a6f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1504,6 +1504,7 @@
   ./services/networking/wg-quick.nix
   ./services/networking/wgautomesh.nix
   ./services/networking/whoogle-search.nix
+  ./services/networking/windscribe.nix
   ./services/networking/wireguard-networkd.nix
   ./services/networking/wireguard.nix
   ./services/networking/wpa_supplicant.nix
diff --git a/nixos/modules/services/networking/windscribe.nix b/nixos/modules/services/networking/windscribe.nix
new file mode 100644
index 000000000000..8fd75245d487
--- /dev/null
+++ b/nixos/modules/services/networking/windscribe.nix
@@ -0,0 +1,65 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.windscribe;
+in
+{
+  options.services.windscribe = {
+    enable = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to enable the Windscribe VPN client daemon and system integration.
+
+        ::: {.note}
+        Users must be in the "windscribe" group to communicate with the helper socket:
+        `users.users.<name>.extraGroups = [ "windscribe" ];`
+        :::
+      '';
+    };
+
+    package = lib.mkPackageOption pkgs "windscribe" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    users.groups.windscribe = { };
+
+    users.users.windscribe = {
+      isSystemUser = true;
+      group = "windscribe";
+      description = "Windscribe daemon user";
+      home = "/var/lib/windscribe";
+    };
+
+    systemd.services.windscribe-helper = {
+      description = "Windscribe helper service";
+      before = [ "network-pre.target" ];
+      wants = [ "network-pre.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "${lib.getExe' cfg.package "windscribe-helper"}";
+        ExecStopPost = "-${lib.getExe' cfg.package "windscribe-helper"} --reset-mac-addresses";
+        Restart = "on-failure";
+        RestartSec = 2;
+        Group = "windscribe";
+        RuntimeDirectory = "windscribe amneziawg";
+        RuntimeDirectoryMode = "0775";
+        LogsDirectory = "windscribe";
+        LogsDirectoryMode = "0775";
+        StateDirectory = "windscribe";
+        StateDirectoryMode = "0770";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ aliheidary1381 ];
+}
diff --git a/pkgs/by-name/wi/windscribe/install-update.sh b/pkgs/by-name/wi/windscribe/install-update.sh
new file mode 100644
index 000000000000..b51c3a47ed0e
--- /dev/null
+++ b/pkgs/by-name/wi/windscribe/install-update.sh
@@ -0,0 +1,2 @@
+#!/usr/bin/env bash
+exit 3
diff --git a/pkgs/by-name/wi/windscribe/nixos.patch b/pkgs/by-name/wi/windscribe/nixos.patch
new file mode 100644
index 000000000000..099d335a4833
--- /dev/null
+++ b/pkgs/by-name/wi/windscribe/nixos.patch
@@ -0,0 +1,421 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index db7cd90..6f2b8b4 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -122,9 +122,7 @@ endif()
+ # ------------------------------------------------------------------------------
+ 
+ # vcpkg integration (only needed for build operations, must be before project())
+-if(BUILD_APP OR BUILD_INSTALLER OR BUILD_BOOTSTRAP)
+-    include(cmake/vcpkg.cmake)
+-endif()
++# vcpkg disabled for Nix
+ 
+ project(WS LANGUAGES CXX C)
+ 
+@@ -135,9 +133,7 @@ project(WS LANGUAGES CXX C)
+ # wsnet ahead of the install only fails on CI.  The macro depends solely on state established before
+ # project() (VCPKG_ROOT, VCPKG_TARGET_TRIPLET, CMAKE_BUILD_TYPE, the manifest root), so hoisting it
+ # here is safe.
+-if(BUILD_APP OR BUILD_INSTALLER OR BUILD_BOOTSTRAP)
+-    install_vcpkg_dependencies()
+-endif()
++# vcpkg install disabled for Nix
+ 
+ # Fetch wsnet here, in a pristine directory scope, BEFORE any project-wide compile/link options
+ # exist: the Objective-C ARC option and the Windows hardening flags below, the AUTOMOC/AUTOUIC/
+@@ -213,13 +209,13 @@ endif()
+ # leaving VCPKG_ROOT unset. Defined only here so an unguarded use fails to compile rather than
+ # silently getting "".
+ if(BUILD_APP)
+-    ws_resolve_openvpn_version(WS_OPENVPN_VERSION)
++    set(WS_OPENVPN_VERSION "@OPENVPN_VERSION@")
+     add_compile_definitions(WS_OPENVPN_VERSION="${WS_OPENVPN_VERSION}")
+ 
+     # Resolved here rather than next to ws_resolve_shared_libs() below, because the names are needed
+     # by the branding definitions that follow and by the subdirectories those definitions reach.
+     if(NOT WIN32)
+-        ws_resolve_openssl_libs()
++        # ws_resolve_openssl_libs skipped
+         if(APPLE)
+             # Not in the branding block below: the value is platform-specific, so a WS_MAC_ name must
+             # not be defined anywhere it would hold something other than the macOS one.
+@@ -342,8 +338,10 @@ if(NOT EXISTS "${WINDSCRIBE_BUILD_LIBS_PATH}")
+ endif()
+ 
+ # ------------------------------------------------------------------------------
+-ws_resolve_bundled_helpers()
+-ws_resolve_shared_libs()
++if(BUILD_INSTALLER)
++    ws_resolve_bundled_helpers()
++    ws_resolve_shared_libs()
++endif()
+ 
+ # ------------------------------------------------------------------------------
+ # Code Signing Configuration
+diff --git a/cmake/fetch_wsnet.cmake b/cmake/fetch_wsnet.cmake
+index 11afc32..d04e584 100644
+--- a/cmake/fetch_wsnet.cmake
++++ b/cmake/fetch_wsnet.cmake
+@@ -1,9 +1,8 @@
+ if(NOT TARGET wsnet::wsnet)
+-    include(FetchContent)
+-    FetchContent_Declare(wsnet
+-        GIT_REPOSITORY https://github.com/Windscribe/wsnet.git
+-        GIT_TAG        1.5.32
++    add_library(wsnet SHARED IMPORTED GLOBAL)
++    set_target_properties(wsnet PROPERTIES
++        IMPORTED_LOCATION "${WSNET_DIR}/lib/libwsnet.so"
++        INTERFACE_INCLUDE_DIRECTORIES "${WSNET_DIR}/include;${WSNET_DIR}/include/wsnet_internal"
+     )
+-    set(IS_BUILD_TESTS OFF)
+-    FetchContent_MakeAvailable(wsnet)
++    add_library(wsnet::wsnet ALIAS wsnet)
+ endif()
+diff --git a/src/client/CMakeLists.txt b/src/client/CMakeLists.txt
+index cada3aa..e21d1ee 100644
+--- a/src/client/CMakeLists.txt
++++ b/src/client/CMakeLists.txt
+@@ -183,7 +183,7 @@ if (WIN32)
+     target_link_options(${WS_APP_TARGET} PRIVATE "/IGNORE:4099")
+ endif()
+ 
+-target_link_libraries(${WS_APP_TARGET} PRIVATE ${FRONTEND_TYPE} frontend-common ${WS_CLIENT_EXTRA_LIBS} engine client-common wsnet::wsnet spdlog::spdlog Qt6::Network ${OS_SPECIFIC_LIBRARIES})
++target_link_libraries(${WS_APP_TARGET} PRIVATE ${FRONTEND_TYPE} frontend-common ${WS_CLIENT_EXTRA_LIBS} engine client-common wsnet::wsnet cares spdlog::spdlog Qt6::Network ${OS_SPECIFIC_LIBRARIES})
+ 
+ if (UNIX AND (NOT APPLE))
+     qt_import_plugins(${WS_APP_TARGET} INCLUDE Qt6::QWaylandIntegrationPlugin Qt6::QXcbIntegrationPlugin)
+diff --git a/src/client/client-common/types/proxysettings.cpp b/src/client/client-common/types/proxysettings.cpp
+index d51c3d9..f97a0bc 100644
+--- a/src/client/client-common/types/proxysettings.cpp
++++ b/src/client/client-common/types/proxysettings.cpp
+@@ -94,7 +94,7 @@ QString ProxySettings::curlAddress() const
+     if (option_ == PROXY_OPTION_HTTP)
+         return "http://" + address_ + ":" + QString::number(port_);
+     else if (option_ == PROXY_OPTION_SOCKS)
+-        return "socks5://" + address_ + ":" + QString::number(port_);
++        return "socks5h://" + address_ + ":" + QString::number(port_);
+     else
+         return "";
+ }
+@@ -185,14 +185,14 @@ bool ProxySettings::isProxyEnabled() const
+ void ProxySettings::validate()
+ {
+     option_ = enumFromInt<PROXY_OPTION>(static_cast<int>(option_));
+-    if (option_ == PROXY_OPTION_AUTODETECT || option_ == PROXY_OPTION_SOCKS) {
++    if (option_ == PROXY_OPTION_AUTODETECT) {
+         qCWarning(LOG_BASIC) << "ProxySettings: unsupported proxy option, resetting";
+         option_ = PROXY_OPTION_NONE;
+     }
+ 
+     bool needsReset = false;
+-    if (option_ == PROXY_OPTION_HTTP) {
+-        if (!NetworkingValidation::isIp(address_)) {
++    if (option_ == PROXY_OPTION_HTTP || option_ == PROXY_OPTION_SOCKS) {
++        if (!NetworkingValidation::isIpOrDomain(address_)) {
+             qCWarning(LOG_BASIC) << "ProxySettings: invalid address, disabling proxy";
+             needsReset = true;
+         } else if (!NetworkingValidation::isValidPort(static_cast<int>(port_))) {
+diff --git a/src/client/client-common/utils/linuxutils.cpp b/src/client/client-common/utils/linuxutils.cpp
+index cfeb2ef..784c17c 100644
+--- a/src/client/client-common/utils/linuxutils.cpp
++++ b/src/client/client-common/utils/linuxutils.cpp
+@@ -131,7 +131,7 @@ QMap<QString, QString> enumerateInstalledPrograms()
+     // On Linux, we are looking for desktop entries. These are located under the applications dir at ~/.local/share, and each dir in $XDG_DATA_DIRS
+     QByteArray xdgDataDirs = qgetenv("XDG_DATA_DIRS");
+     if (xdgDataDirs.isEmpty()) {
+-        xdgDataDirs = "/usr/local/share/:/usr/share/";
++        xdgDataDirs = "/run/current-system/sw/share:/usr/share/";
+     }
+     QStringList dirs = QString::fromLocal8Bit(xdgDataDirs).split(":");
+     QByteArray xdgDataHome = qgetenv("XDG_DATA_HOME");
+@@ -275,7 +275,7 @@ static QHash<QString, QString> enumerateFlatpakCommandMap()
+ 
+     QByteArray xdgDataDirs = qgetenv("XDG_DATA_DIRS");
+     if (xdgDataDirs.isEmpty()) {
+-        xdgDataDirs = "/usr/local/share/:/usr/share/";
++        xdgDataDirs = "/run/current-system/sw/share:/usr/share/";
+     }
+     QStringList dirs = QString::fromLocal8Bit(xdgDataDirs).split(":");
+     QByteArray xdgDataHome = qgetenv("XDG_DATA_HOME");
+diff --git a/src/client/frontend/cli/main.cpp b/src/client/frontend/cli/main.cpp
+index e60f3af..55f14d9 100644
+--- a/src/client/frontend/cli/main.cpp
++++ b/src/client/frontend/cli/main.cpp
+@@ -58,7 +58,7 @@ int main(int argc, char *argv[])
+     }
+     QStringList pluginsPath;
+     pluginsPath << QString::fromStdString(path) + "/plugins";
+-    QCoreApplication::setLibraryPaths(pluginsPath);
++    // QCoreApplication::setLibraryPaths disabled for Nix
+ #endif
+ 
+     qSetMessagePattern("[{gmt_time} %{time process}] [%{category}]\t %{message}");
+diff --git a/src/client/frontend/gui/main.cpp b/src/client/frontend/gui/main.cpp
+index b32ddf7..b8291f1 100644
+--- a/src/client/frontend/gui/main.cpp
++++ b/src/client/frontend/gui/main.cpp
+@@ -170,7 +170,7 @@ int main(int argc, char *argv[])
+         }
+         QStringList pluginsPath;
+         pluginsPath << QString::fromStdString(path) + "/plugins";
+-        QCoreApplication::setLibraryPaths(pluginsPath);
++        QCoreApplication::addLibraryPath(QString::fromStdString(path) + "/plugins");
+     #endif
+ #endif
+ 
+@@ -180,7 +180,7 @@ int main(int argc, char *argv[])
+     // Must precede the gid drop: some loaders (e.g. Mesa) re-honor these once egid == gid.
+     // GL is disabled (pure Widgets, no GL context); QT_QPA_PLATFORM_PLUGIN_PATH is read separately
+     // from setLibraryPaths above, so unset it to keep the platform plugin in the bundled dir.
+-    if (!qputenv("QT_XCB_GL_INTEGRATION", "none") || !qunsetenv("QT_QPA_PLATFORM_PLUGIN_PATH")) {
++    if (!qputenv("QT_XCB_GL_INTEGRATION", "none")) {
+         qCCritical(LOG_BASIC) << "Could not neutralize environment";
+         return -1;
+     }
+diff --git a/src/client/frontend/gui/preferenceswindow/proxysettingswindow/proxysettingsgroup.cpp b/src/client/frontend/gui/preferenceswindow/proxysettingswindow/proxysettingsgroup.cpp
+index 589b038..21f853d 100644
+--- a/src/client/frontend/gui/preferenceswindow/proxysettingswindow/proxysettingsgroup.cpp
++++ b/src/client/frontend/gui/preferenceswindow/proxysettingswindow/proxysettingsgroup.cpp
+@@ -11,8 +11,7 @@ namespace PreferencesWindow {
+ 
+ static bool IsProxyOptionAllowed(int option_number) {
+     // Temporarily hide Auto-detect and SOCKS proxy options in the GUI.
+-    return option_number != PROXY_OPTION_AUTODETECT &&
+-           option_number != PROXY_OPTION_SOCKS;
++    return option_number != PROXY_OPTION_AUTODETECT;
+ }
+ 
+ ProxySettingsGroup::ProxySettingsGroup(ScalableGraphicsObject *parent, const QString &desc, const QString &descUrl)
+diff --git a/src/helper/linux/installer_verifier.cpp b/src/helper/linux/installer_verifier.cpp
+index 5cba132..b50ba7f 100644
+--- a/src/helper/linux/installer_verifier.cpp
++++ b/src/helper/linux/installer_verifier.cpp
+@@ -24,7 +24,7 @@
+ namespace {
+ 
+ constexpr const char *kStagingDir = "/var/lib/windscribe/update";
+-constexpr const char *kGpgvPath = "/usr/bin/gpgv";
++constexpr const char *kGpgvPath = "gpgv";
+ 
+ constexpr off_t kMaxPubBytes = 64 * 1024;
+ constexpr off_t kMaxSigBytes = 8 * 1024;
+diff --git a/src/helper/linux/split_tunneling/hostnames_manager/dns_resolver.h b/src/helper/linux/split_tunneling/hostnames_manager/dns_resolver.h
+index 7df7fa0..891c208 100644
+--- a/src/helper/linux/split_tunneling/hostnames_manager/dns_resolver.h
++++ b/src/helper/linux/split_tunneling/hostnames_manager/dns_resolver.h
+@@ -5,6 +5,7 @@
+ #include <optional>
+ #include <wsnet/WSNet.h>
+ #include <boost/asio.hpp>
++#include <boost/asio/deadline_timer.hpp>
+ 
+ // measuring time in ms helper
+ template <
+diff --git a/src/helper/linux/utils.cpp b/src/helper/linux/utils.cpp
+index f9c6ac2..4ecdd90 100644
+--- a/src/helper/linux/utils.cpp
++++ b/src/helper/linux/utils.cpp
+@@ -102,9 +102,13 @@ bool resolveExePath(const std::string &exePath, const std::string &executable, s
+ 
+ // check only for non-dev builds
+ #ifndef WINDSCRIBE_DEV_MODE
+-    if (strcmp(canonicalPath, WS_LINUX_INSTALL_DIR) != 0 && strcmp(canonicalPath, "/usr/lib" WS_LINUX_INSTALL_DIR) != 0) {
+-        // Don't execute arbitrary commands, only executables that are in our application directory
+-        spdlog::warn("Executable not in correct path, ignoring.");
++    char *expectedCanonical = realpath(WS_LINUX_INSTALL_DIR, NULL);
++    bool valid = (strcmp(canonicalPath, WS_LINUX_INSTALL_DIR) == 0) ||
++                 (strcmp(canonicalPath, "/usr/lib" WS_LINUX_INSTALL_DIR) == 0) ||
++                 (expectedCanonical && strcmp(canonicalPath, expectedCanonical) == 0);
++    if (expectedCanonical) free(expectedCanonical);
++    if (!valid) {
++        spdlog::warn("Executable not in correct path, ignoring: {}", canonicalPath);
+         free(canonicalPath);
+         return false;
+     }
+diff --git a/src/installer/windscribe/linux/opt/windscribe/scripts/update-systemd-resolved b/src/installer/windscribe/linux/opt/windscribe/scripts/update-systemd-resolved
+index d4aacc3..7f1ce43 100755
+--- a/src/installer/windscribe/linux/opt/windscribe/scripts/update-systemd-resolved
++++ b/src/installer/windscribe/linux/opt/windscribe/scripts/update-systemd-resolved
+@@ -28,7 +28,7 @@
+ # Define what needs to be called via DBus
+ DBUS_DEST="org.freedesktop.resolve1"
+ DBUS_NODE="/org/freedesktop/resolve1"
+-WINDSCRIBE_SYSTEMD_CONFIG_DIR="/usr/local/lib/systemd/resolved.conf.d"
++WINDSCRIBE_SYSTEMD_CONFIG_DIR="/run/systemd/resolved.conf.d"
+ WINDSCRIBE_SYSTEMD_CONFIG_FILE="$WINDSCRIBE_SYSTEMD_CONFIG_DIR/windscribe.conf"
+ 
+ SCRIPT_NAME="${BASH_SOURCE[0]##*/}"
+
+diff --git a/src/installer/windscribe/linux/opt/windscribe/scripts/cgroups-down b/src/installer/windscribe/linux/opt/windscribe/scripts/cgroups-down
+index 85c060d..a17be2a 100755
+--- a/src/installer/windscribe/linux/opt/windscribe/scripts/cgroups-down
++++ b/src/installer/windscribe/linux/opt/windscribe/scripts/cgroups-down
+@@ -2,18 +2,18 @@
+ 
+ # Delete our routing table
+ ip rule del priority 16383 table main suppress_prefixlength 1 2>/dev/null
+-ip rule flush table windscribe 2>/dev/null
+-ip route flush table windscribe 2>/dev/null
+-ip rule flush table windscribe_include 2>/dev/null
+-ip route flush table windscribe_include 2>/dev/null
++ip rule flush table 69 2>/dev/null
++ip route flush table 69 2>/dev/null
++ip rule flush table 70 2>/dev/null
++ip route flush table 70 2>/dev/null
+ 
+ # IPv6 sibling — always attempted (the script takes no args, and missing v6
+ # rules are a no-op once stderr is swallowed). Matches the v4 block above.
+ ip -6 rule del priority 16383 table main suppress_prefixlength 1 2>/dev/null
+-ip -6 rule flush table windscribe 2>/dev/null
+-ip -6 route flush table windscribe 2>/dev/null
+-ip -6 rule flush table windscribe_include 2>/dev/null
+-ip -6 route flush table windscribe_include 2>/dev/null
++ip -6 rule flush table 69 2>/dev/null
++ip -6 route flush table 69 2>/dev/null
++ip -6 rule flush table 70 2>/dev/null
++ip -6 route flush table 70 2>/dev/null
+ 
+ # Clear net_cls id. Below the routing cleanup, which needs no cgroup: an absent hierarchy
+ # just means there is nothing left to tear down.
+diff --git a/src/installer/windscribe/linux/opt/windscribe/scripts/cgroups-up b/src/installer/windscribe/linux/opt/windscribe/scripts/cgroups-up
+index c18a9c8..138ccb4 100755
+--- a/src/installer/windscribe/linux/opt/windscribe/scripts/cgroups-up
++++ b/src/installer/windscribe/linux/opt/windscribe/scripts/cgroups-up
+@@ -52,25 +52,25 @@ if [ ! -f "$net_cls_root/windscribe/net_cls.classid" ]; then
+         fi
+     fi
+ 
+-    mkdir -p /etc/iproute2 # create dir if it doesn't exist
+-    touch /etc/iproute2/rt_tables # create file if it doesn't exist
++    true # create dir if it doesn't exist
++    touch /dev/null # create file if it doesn't exist
+ 
+     # Add "windscribe" table definition if it doesn't exist
+-    if [ "`grep -c "69 windscribe" /etc/iproute2/rt_tables`" -eq 0 ]; then
+-        echo "69 windscribe" >> /etc/iproute2/rt_tables
++    if [ "`grep -c "69 windscribe" /dev/null`" -eq 0 ]; then
++        echo "69 windscribe" >> /dev/null
+     fi
+-    if [ "`grep -c "70 windscribe_include" /etc/iproute2/rt_tables`" -eq 0 ]; then
+-        echo "70 windscribe_include" >> /etc/iproute2/rt_tables
++    if [ "`grep -c "70 windscribe_include" /dev/null`" -eq 0 ]; then
++        echo "70 windscribe_include" >> /dev/null
+     fi
+ 
+     # Create separate routing table for packets with our mark
+-    ip rule add fwmark "$mark" priority 16384 table windscribe
+-    ip route add default via "$def_gateway" dev "$def_interface" table windscribe
+-    ip route add 10.255.255.0/24 dev "$vpn_interface" table windscribe
++    ip rule add fwmark "$mark" priority 16384 table 69
++    ip route add default via "$def_gateway" dev "$def_interface" table 69
++    ip route add 10.255.255.0/24 dev "$vpn_interface" table 69
+ 
+     # Create separate routing table for packets that should always go into tunnel
+-    ip route add default via "$vpn_gateway" dev "$vpn_interface" table windscribe_include
+-    ip route add "$remote_ip" dev "$def_interface" table windscribe_include
++    ip route add default via "$vpn_gateway" dev "$vpn_interface" table 70
++    ip route add "$remote_ip" dev "$def_interface" table 70
+ 
+     # IPv6 sibling of the rules above. 10.255.255.0/24 and $remote_ip are v4-only
+     # and have no v6 counterpart. Use the v6 default interface for the physical route;
+@@ -78,23 +78,23 @@ if [ ! -f "$net_cls_root/windscribe/net_cls.classid" ]; then
+     # interface exists, so it is non-empty whenever a v6 default was found.
+     v6_iface="$def_interface_v6"
+     if [ -n "$def_gateway_v6" ] || [ -n "$def_ip_v6" ] || [ -n "$vpn_gateway_v6" ]; then
+-        ip -6 rule add fwmark "$mark" priority 16384 table windscribe
++        ip -6 rule add fwmark "$mark" priority 16384 table 69
+     fi
+     if [ -n "$def_gateway_v6" ]; then
+-        ip -6 route add default via "$def_gateway_v6" dev "$v6_iface" table windscribe
++        ip -6 route add default via "$def_gateway_v6" dev "$v6_iface" table 69
+     elif [ -n "$def_ip_v6" ]; then
+         # Dual-stack host whose v6 default route is on-link / point-to-point (no nexthop):
+         # route marked v6 out the physical v6 interface directly. Gated on a real physical
+         # v6 address, not the interface name (which falls back to the v4 NIC), so a v4-only
+         # host or a ::/0 reject route does not install a bogus default here.
+-        ip -6 route add default dev "$v6_iface" table windscribe
++        ip -6 route add default dev "$v6_iface" table 69
+     elif [ -n "$vpn_gateway_v6" ]; then
+         # Genuinely v4-only host with a dual-stack VPN: terminate marked v6 packets here so
+         # they don't fall through to the WG 'not fwmark' rule and leak into the tunnel.
+-        ip -6 route add unreachable default table windscribe
++        ip -6 route add unreachable default table 69
+     fi
+     if [ -n "$vpn_gateway_v6" ]; then
+-        ip -6 route add default via "$vpn_gateway_v6" dev "$vpn_interface" table windscribe_include
++        ip -6 route add default via "$vpn_gateway_v6" dev "$vpn_interface" table 70
+     fi
+ 
+     # Create net_cls id
+@@ -112,7 +112,7 @@ if [ -n "$priority" ]; then
+     ip rule add priority $((priority - 1)) table main suppress_prefixlength 0
+ else
+     # For non-WG protocols, remove rule forcing other traffic into the tunnel
+-    ip rule del priority 16385 table windscribe_include
++    ip rule del priority 16385 table 70
+ fi
+ 
+ # IPv6 sibling of the priority adjust above. Same gate as the windscribe-table v6 rule above.
+@@ -122,7 +122,7 @@ if [ -n "$def_gateway_v6" ] || [ -n "$def_ip_v6" ] || [ -n "$vpn_gateway_v6" ];
+     if [ -n "$priority_v6" ]; then
+         ip -6 rule add priority $((priority_v6 - 1)) table main suppress_prefixlength 0
+     else
+-        ip -6 rule del priority 16385 table windscribe_include
++        ip -6 rule del priority 16385 table 70
+     fi
+ fi
+ 
+@@ -131,10 +131,10 @@ fi
+ # the VPN. Terminate it before main; marked bypass traffic already escaped at 16384, LAN at 16383.
+ # Must stay below the block above, whose non-WG branch deletes the 16385 rule.
+ if [ "$mode" = "inclusive" ] && [ -z "$vpn_gateway_v6" ] && { [ -n "$def_gateway_v6" ] || [ -n "$def_ip_v6" ]; }; then
+-    ip -6 route add unreachable default table windscribe_include
+-    ip -6 rule add priority 16385 table windscribe_include
++    ip -6 route add unreachable default table 70
++    ip -6 rule add priority 16385 table 70
+ else
+-    ip -6 rule del priority 16385 table windscribe_include
++    ip -6 rule del priority 16385 table 70
+ fi
+ 
+ # make sure to exit with code 0 since an above command may fail if we are adding a duplicate rule or
+diff --git a/src/installer/windscribe/linux/opt/windscribe/scripts/gai-ipv4-priority b/src/installer/windscribe/linux/opt/windscribe/scripts/gai-ipv4-priority
+index f33ee3d..ceb8852 100755
+--- a/src/installer/windscribe/linux/opt/windscribe/scripts/gai-ipv4-priority
++++ b/src/installer/windscribe/linux/opt/windscribe/scripts/gai-ipv4-priority
+@@ -4,7 +4,7 @@
+ # Manages /etc/gai.conf to prioritize IPv4 when VPN blocks IPv6
+ # Usage: gai-ipv4-priority up|down
+ 
+-GAI_CONF="/etc/gai.conf"
++GAI_CONF="/etc/gai.conf"; [ -L "$GAI_CONF" ] && exit 0
+ WINDSCRIBE_MARKER="# Added by Windscribe to prioritize IPv4 when IPv6 is blocked"
+ 
+ # Enable IPv4 priority by modifying gai.conf
+diff --git a/src/windscribe-cli/main.cpp b/src/windscribe-cli/main.cpp
+index 563f6b5..4163692 100644
+--- a/src/windscribe-cli/main.cpp
++++ b/src/windscribe-cli/main.cpp
+@@ -43,7 +43,7 @@ int main(int argc, char *argv[])
+ 
+     // clear Qt plugin library paths for release build
+ #ifndef QT_DEBUG
+-    QCoreApplication::setLibraryPaths(QStringList());
++    // QCoreApplication::setLibraryPaths disabled for Nix
+ #endif
+ 
+     QCoreApplication::setApplicationName(WS_SETTINGS_APP);
+diff --git a/src/helper/linux/main.cpp b/src/helper/linux/main.cpp
+index 8873e7d..004e1fb 100644
+--- a/src/helper/linux/main.cpp
++++ b/src/helper/linux/main.cpp
+@@ -21,7 +21,7 @@ int main(int argc, const char *argv[])
+     // Pin before anything can spawn a child: every command we run as root goes through a shell,
+     // and the packages invoke us outside systemd (--reset-mac-addresses from prerm/preun), where
+     // the unit's Environment=PATH does not apply and dpkg hands us /usr/local/{sbin,bin} first.
+-    setenv("PATH", "/usr/sbin:/usr/bin:/sbin:/bin", 1);
++    setenv("PATH", "/usr/sbin:/usr/bin:/sbin:/bin", 0);
+
+     // Initialize logger
+     std::string path = WS_LINUX_LOG_DIR;
diff --git a/pkgs/by-name/wi/windscribe/package.nix b/pkgs/by-name/wi/windscribe/package.nix
new file mode 100644
index 000000000000..2b249fac9f77
--- /dev/null
+++ b/pkgs/by-name/wi/windscribe/package.nix
@@ -0,0 +1,445 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ctrld,
+  windscribe-wstunnel,
+  fetchurl,
+  cmake,
+  ninja,
+  pkg-config,
+  makeBinaryWrapper,
+  patchelf,
+  qt6,
+  boost188,
+  miniaudio,
+  libnl,
+  libcap_ng,
+  nftables,
+  iptables,
+  iproute2,
+  networkmanager,
+  openresolv,
+  procps,
+  spdlog,
+  fmt,
+  c-ares,
+  openssl_4_0,
+  curl,
+  amneziawg-go,
+  tl-expected,
+  range-v3,
+  nlohmann_json,
+  acl,
+  autoreconfHook,
+  lzo,
+  lz4,
+  python3Packages,
+  cmakerc,
+  gtest,
+  rapidjson,
+  e2fsprogs,
+  util-linux,
+  kmod,
+  iw,
+  systemd,
+  bash,
+  coreutils,
+  gnused,
+  gnugrep,
+  gawk,
+  gnupg,
+  ethtool,
+  usePrebuiltWsnet ? false, # Override to true if you want full censorship-circumvention support
+}:
+
+let
+  # Upstream Windscribe vcpkg port registry (contains custom crypto/tunnel patches)
+  ws-vcpkg-registry = fetchFromGitHub {
+    owner = "Windscribe";
+    repo = "ws-vcpkg-registry";
+    rev = "ef9b1277cc637891ca2b17638e21aa5d71f8f379";
+    hash = "sha256-ZjXPjt1Hv8lXB39v6c50OAfnosKUdpHuzgnbt7d0SUE=";
+  };
+
+  # 1. Skyr URL
+  skyr-url = stdenv.mkDerivation {
+    pname = "skyr-url";
+    version = "1.13.0";
+    src = fetchFromGitHub {
+      owner = "cpp-netlib";
+      repo = "url";
+      rev = "v1.13.0"; # matches https://github.com/Windscribe/ws-vcpkg-registry/blob/main/ports/skyr-url/portfile.cmake
+      hash = "sha256-f+WcXdvsIGfXUIIK039DP3GS/BzOMbx9lH0G2ZM9NOg=";
+    };
+    nativeBuildInputs = [ cmake ];
+    propagatedBuildInputs = [
+      nlohmann_json
+      range-v3
+      tl-expected
+    ];
+    cmakeFlags = [
+      "-Dskyr_BUILD_TESTS=OFF"
+      "-Dskyr_BUILD_DOCS=OFF"
+      "-Dskyr_BUILD_EXAMPLES=OFF"
+      "-Dskyr_WARNINGS_AS_ERRORS=OFF"
+      "-Dskyr_ENABLE_FILESYSTEM_FUNCTIONS=OFF"
+    ];
+  };
+
+  # 2. OpenSSL with TLS Padding Support
+  openssl-custom = openssl_4_0.overrideAttrs (old: {
+    patches = (old.patches or [ ]) ++ [
+      "${ws-vcpkg-registry}/ports/openssl/tls-padding.patch"
+    ];
+  });
+
+  # 3. cURL with Super-Large Padding & Legacy EC Point Formats
+  curl-custom = (curl.override { openssl = openssl-custom; }).overrideAttrs (old: {
+    patches = (old.patches or [ ]) ++ [
+      "${ws-vcpkg-registry}/ports/curl/super-large-padding-extension.patch"
+      "${ws-vcpkg-registry}/ports/curl/Export-SSL_OP_LEGACY_EC_POINT_FORMATS-OpenSSL-option.patch"
+    ];
+  });
+
+  # 4. Inlined Header Dependencies for wsnet-source
+  cpp-base64 = stdenv.mkDerivation {
+    pname = "cpp-base64";
+    version = "V2.rc.08";
+
+    src = fetchFromGitHub {
+      owner = "ReneNyffenegger";
+      repo = "cpp-base64";
+      rev = "V2.rc.08";
+      hash = "sha256-6O0nmrC4pnzN4R3TOLCd+8cyje/n8mpCXX4lDYlXnHE=";
+    };
+
+    dontBuild = true;
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/include/cpp-base64
+      cp base64.* $out/include/cpp-base64/
+      runHook postInstall
+    '';
+  };
+
+  advobfuscatorSrc = fetchFromGitHub {
+    owner = "andrivet";
+    repo = "ADVobfuscator";
+    rev = "1852a0eb75b03ab3139af7f938dfb617c292c600"; # legacy branch
+    hash = "sha256-qleFYWPmCYHHtBO3Op3e8T6fxmC/3KwpatcQ8keiiz8=";
+  };
+
+  # 5A. wsnet compiled from source. Works perfectly fine on unrestricted networks
+  wsnet-source = stdenv.mkDerivation (finalAttrs: {
+    pname = "wsnet";
+    version = "1.5.32";
+
+    src = fetchFromGitHub {
+      owner = "Windscribe";
+      repo = "wsnet";
+      rev = finalAttrs.version;
+      hash = "sha256-W4qArEGc5Vk9HXoZlZxD8JEl9NRadJzZsKBYf5zZyOI=";
+    };
+
+    nativeBuildInputs = [
+      cmake
+      pkg-config
+    ];
+
+    buildInputs = [
+      c-ares
+      curl-custom
+      openssl-custom
+      spdlog
+      rapidjson
+      skyr-url
+      boost188
+      cmakerc
+      gtest
+    ];
+
+    postPatch = ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail "find_package(CURL CONFIG REQUIRED)" "find_package(CURL REQUIRED)" \
+        --replace-fail 'set(WSNET_VERSION_FALLBACK "0.0.0")' 'set(WSNET_VERSION_FALLBACK "${finalAttrs.version}")' \
+        --replace-fail 'set(WSNET_GIT_DESCRIBE "unknown")' 'set(WSNET_GIT_DESCRIBE "v${finalAttrs.version}")'
+    '';
+
+    cmakeFlags = [
+      "-DCPP_BASE64_INCLUDE_DIRS=${cpp-base64}/include"
+      "-DADVOBFUSCATOR_INCLUDE_DIRS=${advobfuscatorSrc}"
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/lib $out/include $out/include/wsnet_internal
+      install -m 755 libwsnet.so $out/lib/
+      cp -r $src/include/* $out/include/
+
+      cp wsnet_version.h $out/include/
+      cp wsnet_version.h $out/include/wsnet_internal/
+
+      cp -r $src/src/* $out/include/wsnet_internal/
+
+      runHook postInstall
+    '';
+  });
+
+  # 5B. wsnet prebuilt (Uses obfuscated censorship-circumvention stuff)
+  wsnet-prebuilt = wsnet-source.overrideAttrs (old: {
+    pname = "wsnet-prebuilt";
+
+    srcDeb = fetchurl {
+      url = "https://github.com/Windscribe/Desktop-App/releases/download/v2.24.13/windscribe_2.24.13_amd64.deb";
+      hash = "sha256-eanxf898hY6NKzHM2umrfabjhA+8kKl0AQTLCsvOGZE=";
+    };
+
+    nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ patchelf ];
+
+    postInstall = (old.postInstall or "") + ''
+      ar x $srcDeb data.tar.xz
+      tar -xf data.tar.xz ./opt/windscribe/lib/libwsnet.so
+      install -m 755 opt/windscribe/lib/libwsnet.so $out/lib/libwsnet.so
+      rm -rf data.tar.xz opt
+
+      patchelf \
+        --set-rpath "${
+          lib.makeLibraryPath [
+            openssl-custom
+            stdenv.cc.cc.lib
+          ]
+        }" \
+        $out/lib/libwsnet.so
+    '';
+  });
+
+  # Active wsnet dependency selection
+  wsnet = if usePrebuiltWsnet then wsnet-prebuilt else wsnet-source;
+
+  # 6. OpenVPN 2.7.5 with DCO & Anti-Censorship Patches
+  windscribeopenvpn = stdenv.mkDerivation {
+    pname = "windscribeopenvpn";
+    version = "2.7.5";
+    src = fetchFromGitHub {
+      owner = "OpenVPN";
+      repo = "openvpn";
+      rev = "b25bb2a8bda814edab39b4246d4e296330a7a29e";
+      hash = "sha256-oyKidDw+3PRmHezyftfYXqe8pIwF0Bnr4ue1Alq5zKc=";
+    };
+    nativeBuildInputs = [
+      autoreconfHook
+      pkg-config
+    ];
+    buildInputs = [
+      openssl-custom
+      lzo
+      lz4
+      libcap_ng
+      libnl
+    ];
+    patches = [
+      "${ws-vcpkg-registry}/ports/openvpn/anti-censorship.patch"
+      "${ws-vcpkg-registry}/ports/openvpn/0002-Anti-censorship-add-support-for-Amnezia-s-Jc-Jmin-Jm.patch"
+      "${ws-vcpkg-registry}/ports/openvpn/0003-Anti-censorship-introduce-junk-first-option-Jc-befor.patch"
+    ];
+    configureFlags = [
+      "--with-crypto-library=openssl"
+      "--disable-plugin-auth-pam"
+      "--disable-plugin-down-root"
+      "--enable-dco"
+    ];
+    installTargets = [ "install-exec" ];
+    postInstall = ''
+      mkdir -p $out/bin
+      mv $out/sbin/openvpn $out/bin/openvpn
+    '';
+  };
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "windscribe";
+  version = "2.24.13";
+
+  src = fetchFromGitHub {
+    owner = "Windscribe";
+    repo = "Desktop-App";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-zpaEOrgFnxoZ/d6bAF0SlbB0q/+pGIxhWU8t0F16F/Q=";
+  };
+
+  patches = [
+    ./nixos.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail '@OPENVPN_VERSION@' "${windscribeopenvpn.version}"
+    substituteInPlace cmake/integrations/windscribe.cmake \
+      --replace-fail 'set(WS_POSIX_CONFIG_DIR "/etc/windscribe")' 'set(WS_POSIX_CONFIG_DIR "'"$out"'/etc/windscribe")' \
+      --replace-fail 'set(WS_LINUX_INSTALL_DIR "/opt/windscribe")' 'set(WS_LINUX_INSTALL_DIR "'"$out"'/opt/windscribe")' \
+      --replace-fail 'set(WS_LINUX_RUN_DIR "/var/run/windscribe")' 'set(WS_LINUX_RUN_DIR "/run/windscribe")'
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    qt6.wrapQtAppsHook
+    makeBinaryWrapper
+    bash
+    python3Packages.python
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtsvg
+    qt6.qtwayland
+    qt6.qttools
+    boost188
+    miniaudio.dev
+    libnl
+    libcap_ng
+    nftables
+    spdlog
+    fmt
+    c-ares
+    openssl-custom
+    tl-expected
+    range-v3
+    nlohmann_json
+    acl
+    skyr-url
+    wsnet
+  ];
+
+  NIX_CFLAGS_COMPILE = "-isystem ${miniaudio.dev}/include/miniaudio";
+
+  cmakeFlags = [
+    "-DBUILD_INSTALLER=OFF"
+    "-DBUILD_DEB=OFF"
+    "-DWSNET_DIR=${wsnet}"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/opt/windscribe/lib $out/bin $out/share/applications $out/share/icons/hicolor $out/etc/windscribe/autostart
+
+    # 1. Main Binaries & Shared Libraries
+    install -m 755 src/client/Windscribe $out/opt/windscribe/Windscribe
+    install -m 755 src/windscribe-cli/windscribe-cli $out/opt/windscribe/windscribe-cli
+    install -m 755 src/helper/linux/helper $out/opt/windscribe/helper
+    ln -s helper $out/opt/windscribe/windscribe-helper
+    install -m 755 ${wsnet}/lib/libwsnet.so $out/opt/windscribe/lib/libwsnet.so
+
+    # 2. Bundled Helper Executables
+    install -m 755 ${ctrld}/bin/ctrld $out/opt/windscribe/windscribectrld
+    ln -s ${amneziawg-go}/bin/amneziawg-go $out/opt/windscribe/windscribeamneziawg
+    install -m 755 ${windscribe-wstunnel}/bin/windscribe-wstunnel $out/opt/windscribe/windscribewstunnel
+    install -m 755 ${windscribeopenvpn}/bin/openvpn $out/opt/windscribe/windscribeopenvpn
+
+    # 3. Scripts
+    mkdir -p $out/opt/windscribe/scripts
+    cp -r ../src/installer/windscribe/linux/opt/windscribe/scripts/* $out/opt/windscribe/scripts/
+
+    rm -f $out/opt/windscribe/scripts/install-update
+    install -m 755 ${./install-update.sh} $out/opt/windscribe/scripts/install-update
+
+    rm $out/opt/windscribe/scripts/update-network-manager
+    install -m 755 ${./update-network-manager.sh} $out/opt/windscribe/scripts/update-network-manager
+
+    chmod -R u+w $out/opt/windscribe/scripts
+    chmod -R +x $out/opt/windscribe/scripts
+
+    for script in $out/opt/windscribe/scripts/*; do
+      substituteInPlace "$script" \
+        --replace-quiet '#!/bin/bash' '#!${lib.getExe bash}' \
+        --replace-quiet '#!/usr/bin/env bash' '#!${lib.getExe bash}'
+    done
+
+    for script in $out/opt/windscribe/scripts/*; do
+      wrapProgram "$script" \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            bash
+            coreutils
+            iproute2
+            networkmanager
+            openresolv
+            systemd
+            util-linux
+            kmod
+            gnused
+            gnugrep
+            gawk
+            e2fsprogs
+          ]
+        }
+    done
+
+    # 4. Desktop Entries & Icons
+    install -m 644 ../src/installer/gui/linux/overlay/usr/share/applications/windscribe.desktop $out/share/applications/windscribe.desktop
+    substituteInPlace $out/share/applications/windscribe.desktop \
+      --replace-fail "Exec=/opt/windscribe/Windscribe" "Exec=windscribe"
+
+    install -m 644 ../src/installer/gui/linux/overlay/etc/windscribe/autostart/windscribe.desktop $out/etc/windscribe/autostart/windscribe.desktop
+    substituteInPlace $out/etc/windscribe/autostart/windscribe.desktop \
+      --replace-fail "Exec=/opt/windscribe/Windscribe" "Exec=windscribe"
+
+    for size in 16x16 24x24 32x32 48x48 64x64 128x128 256x256; do
+      iconDir="$out/share/icons/hicolor/$size/apps"
+      mkdir -p "$iconDir"
+      install -m 644 "../src/installer/gui/linux/png_icons/$size/windscribe.png" "$iconDir/Windscribe.png"
+      ln -sf Windscribe.png "$iconDir/windscribe.png"
+    done
+
+    # 5. CLI & GUI Wrappers
+    mkdir -p $out/bin
+    ln -sf ../opt/windscribe/windscribe-cli $out/bin/windscribe-cli
+    ln -sf ../opt/windscribe/helper $out/bin/windscribe-helper
+    ln -sf ../opt/windscribe/Windscribe $out/bin/windscribe
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapQtApp "$out/opt/windscribe/Windscribe"
+    wrapQtApp "$out/opt/windscribe/windscribe-cli"
+    wrapProgram "$out/opt/windscribe/helper" --prefix PATH : ${
+      lib.makeBinPath [
+        iproute2
+        iptables
+        nftables
+        procps
+        systemd
+        networkmanager
+        coreutils
+        util-linux
+        kmod
+        ethtool
+        iw
+        e2fsprogs
+        gnused
+        gnugrep
+        gnupg
+        gawk
+      ]
+    }
+  '';
+
+  meta = {
+    description = "Windscribe Desktop VPN Client and Helper Suite";
+    homepage = "https://windscribe.com";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ aliheidary1381 ];
+    platforms = with lib.platforms; linux ++ darwin;
+    broken = stdenv.hostPlatform.isDarwin;
+    mainProgram = "windscribe";
+  };
+})
diff --git a/pkgs/by-name/wi/windscribe/update-network-manager.sh b/pkgs/by-name/wi/windscribe/update-network-manager.sh
new file mode 100644
index 000000000000..aefe49a1fcc7
--- /dev/null
+++ b/pkgs/by-name/wi/windscribe/update-network-manager.sh
@@ -0,0 +1,127 @@
+#!/usr/bin/env bash
+
+# Helper script to dynamically update NetworkManager DNS via nmcli.
+# Replaces upstream's chattr /etc/resolv.conf hack with clean runtime overrides.
+
+set -eo pipefail
+
+SCRIPT_NAME="${BASH_SOURCE[0]##*/}"
+STATE_DIR="/var/lib/windscribe"
+DEV_NAME="${dev:-${DEV:-tun0}}"
+STATE_FILE="${STATE_DIR}/nm-dns-${DEV_NAME}.state"
+
+log() {
+  logger -t "$SCRIPT_NAME" "$@"
+}
+
+# Collect active, non-virtual devices currently managed by NetworkManager
+get_active_devices() {
+  nmcli -t -f DEVICE,TYPE,STATE device 2>/dev/null | awk -F: '
+    $3 == "connected" && $2 != "loopback" && $2 != "tun" && $2 != "tap" && $2 != "wireguard" {
+      print $1
+    }
+  '
+}
+
+up() {
+  local -a dns_v4=()
+  local -a dns_v6=()
+  local -a domains=()
+
+  # Parse OpenVPN foreign_option_* environment variables
+  for opt_var in "${!foreign_option_@}"; do
+    local opt="${!opt_var}"
+    case "$opt" in
+      "dhcp-option DNS "*)
+        local ip="${opt#dhcp-option DNS }"
+        if [[ "$ip" =~ ^[0-9]{1,3}(\.[0-9]{1,3}){3}$ ]]; then
+          dns_v4+=("$ip")
+        fi
+        ;;
+      "dhcp-option DNS6 "*)
+        local ip="${opt#dhcp-option DNS6 }"
+        dns_v6+=("$ip")
+        ;;
+      "dhcp-option DOMAIN "*|"dhcp-option DOMAIN-SEARCH "*)
+        local dom="${opt#* }"
+        dom="${dom#* }"
+        domains+=("$dom")
+        ;;
+    esac
+  done
+
+  # Exit cleanly if no DNS options were pushed
+  if (( ${#dns_v4[@]} == 0 && ${#dns_v6[@]} == 0 )); then
+    log "No DNS servers pushed; nothing to configure."
+    return 0
+  fi
+
+  local -a active_devs=()
+  mapfile -t active_devs < <(get_active_devices)
+
+  if (( ${#active_devs[@]} == 0 )); then
+    log "No active physical NetworkManager devices found."
+    return 0
+  fi
+
+  # Build nmcli runtime override parameters
+  local -a nmcli_args=()
+
+  if (( ${#dns_v4[@]} > 0 )); then
+    local v4_str="${dns_v4[*]}"
+    nmcli_args+=(ipv4.dns "${v4_str// /,}" ipv4.ignore-auto-dns yes ipv4.dns-priority -50)
+  fi
+
+  if (( ${#dns_v6[@]} > 0 )); then
+    local v6_str="${dns_v6[*]}"
+    nmcli_args+=(ipv6.dns "${v6_str// /,}" ipv6.ignore-auto-dns yes ipv6.dns-priority -50)
+  else
+    # Prevent IPv6 DNS leaks through local gateway while VPN is active
+    nmcli_args+=(ipv6.ignore-auto-dns yes)
+  fi
+
+  if (( ${#domains[@]} > 0 )); then
+    local dom_str="${domains[*]}"
+    nmcli_args+=(ipv4.dns-search "${dom_str// /,}")
+  fi
+
+  mkdir -p "$STATE_DIR" 2>/dev/null || true
+  : > "$STATE_FILE"
+
+  for target in "${active_devs[@]}"; do
+    log "Applying VPN DNS to '$target': ${dns_v4[*]} ${dns_v6[*]}"
+    if nmcli device modify "$target" "${nmcli_args[@]}"; then
+      echo "$target" >> "$STATE_FILE"
+    else
+      log "Failed to apply runtime DNS to '$target'"
+    fi
+  done
+}
+
+down() {
+  if [[ -f "$STATE_FILE" ]]; then
+    while read -r target; do
+      [[ -n "$target" ]] || continue
+      log "Restoring original NetworkManager DNS for '$target'"
+      # Reset runtime modifications back to the active connection profile
+      nmcli device reapply "$target" 2>/dev/null || {
+        # Fallback if reapply fails: clear manual DNS overrides explicitly
+        nmcli device modify "$target" ipv4.dns "" ipv4.ignore-auto-dns no ipv6.ignore-auto-dns no 2>/dev/null || true
+      }
+    done < "$STATE_FILE"
+    rm -f "$STATE_FILE"
+  else
+    # Fallback if state file was purged: reapply all active devices
+    for target in $(get_active_devices); do
+      nmcli device reapply "$target" 2>/dev/null || true
+    done
+  fi
+}
+
+action="${1:-${script_type:-down}}"
+
+case "$action" in
+  up)   up ;;
+  down) down ;;
+  *)    log "Unknown action: '$action'" ; exit 1 ;;
+esac
