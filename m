From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netdata: 2.10.3 -> 2.11.0
Date: Sat, 25 Jul 2026 11:58:51 +0000
Message-ID: <545582.patch.2669b351053f@nixpkgs.nixlore.dev>
In-Reply-To: <545582@nixpkgs.nixlore.dev>
References: <545582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545582/commits/2669b351053f74add70e36a0495cbadaa6f7a17d
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/netdata.nix | 28 ++++++++-
 .../python-modules/netdata-pandas/default.nix |  7 +++
 pkgs/tools/system/netdata/default.nix         | 58 +++++++++++--------
 .../system/netdata/ndsudo-fix-path.patch      | 32 ++++++----
 .../system/netdata/use-local-corrosion.patch  | 14 ++---
 .../netdata/use-local-libbacktrace.patch      | 40 ++++++-------
 .../system/netdata/use-local-sqlite.patch     | 28 +++++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 8 files changed, 141 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/tools/system/netdata/use-local-sqlite.patch

diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index 6c53a3bb8315..6fe889674ccc 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -13,6 +13,7 @@ let
     ln -s /run/wrappers/bin/cgroup-network $out/libexec/netdata/plugins.d/cgroup-network
     ln -s /run/wrappers/bin/debugfs.plugin $out/libexec/netdata/plugins.d/debugfs.plugin
     ln -s /run/wrappers/bin/freeipmi.plugin $out/libexec/netdata/plugins.d/freeipmi.plugin
+    ln -s /run/wrappers/bin/go.d.plugin $out/libexec/netdata/plugins.d/go.d.plugin
     ln -s /run/wrappers/bin/logs-management.plugin $out/libexec/netdata/plugins.d/logs-management.plugin
     ln -s /run/wrappers/bin/network-viewer.plugin $out/libexec/netdata/plugins.d/network-viewer.plugin
     ln -s /run/wrappers/bin/otel-plugin $out/libexec/netdata/plugins.d/otel-plugin
@@ -369,8 +370,10 @@ in
         # Capabilities
         CapabilityBoundingSet = [
           "CAP_DAC_OVERRIDE" # is required for freeipmi and slabinfo plugins
-          "CAP_DAC_READ_SEARCH" # is required for apps and systemd-journal plugin
-          "CAP_NET_RAW" # is required for fping app
+          "CAP_DAC_READ_SEARCH" # is required for apps, systemd-journal and go.d/filecheck collector
+          "CAP_NET_ADMIN" # is required for the go.d/wireguard collector
+          "CAP_NET_BIND_SERVICE" # is required for the go.d/snmp_traps collector
+          "CAP_NET_RAW" # is required for the go.d/ping collector
           "CAP_PERFMON" # is required for perf plugin
           "CAP_SETPCAP" # is required for apps, perf and slabinfo plugins
           "CAP_SETUID" # is required for cgroups and cgroups-network plugins
@@ -384,7 +387,10 @@ in
           "CAP_FOWNER"
           "CAP_SYS_RAWIO"
         ]
-        ++ lib.optional isThereAnyWireGuardTunnels "CAP_NET_ADMIN";
+        ++ lib.optionals cfg.package.withNdsudo [
+          "CAP_SETGID" # is required for ndsudo to fully acquire root privileges (setgid/setegid, alongside CAP_SETUID above)
+          "CAP_SYS_RAWIO" # is required for ndsudo to run S.M.A.R.T./NVMe raw-IO commands (e.g. smartctl, nvme-cli)
+        ];
         # Sandboxing
         ProtectSystem = "full";
         ProtectHome = "read-only";
@@ -430,6 +436,22 @@ in
         permissions = "u+rx,g+x,o-rwx";
       };
 
+      "go.d.plugin" = {
+        source = "${cfg.package}/libexec/netdata/plugins.d/godplugin";
+        # https://github.com/netdata/netdata/blob/master/src/go/plugin/go.d/README.md#required-linux-capabilities
+        capabilities =
+          lib.concatStringsSep "," [
+            "cap_dac_read_search" # is required for the go.d/filecheck collector
+            "cap_net_admin" # is required for the go.d/wireguard collector
+            "cap_net_bind_service" # is required for the go.d/snmp_traps collector
+            "cap_net_raw" # is required for the go.d/ping collector
+          ]
+          + "+eip";
+        owner = cfg.user;
+        group = cfg.group;
+        permissions = "u+rx,g+x,o-rwx";
+      };
+
       "cgroup-network" = {
         source = "${cfg.package}/libexec/netdata/plugins.d/cgroup-network.org";
         capabilities = "cap_setuid+ep";
diff --git a/pkgs/development/python-modules/netdata-pandas/default.nix b/pkgs/development/python-modules/netdata-pandas/default.nix
index 3c44e4e3693d..14dab915f6d5 100644
--- a/pkgs/development/python-modules/netdata-pandas/default.nix
+++ b/pkgs/development/python-modules/netdata-pandas/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  packaging,
   setuptools,
   pandas,
   requests,
@@ -21,7 +22,13 @@ buildPythonPackage rec {
     hash = "sha256-AXt8BKWyM3glm5hrRryb+vBzs3z2x61HhbR6DDZkh9o=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "from pkg_resources import parse_version" "from packaging.version import parse as parse_version"
+  '';
+
   nativeBuildInputs = [
+    packaging
     setuptools
   ];
 
diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index 9fbfe0938c61..5cc8a44cd4b7 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -13,8 +13,6 @@
   flex,
   freeipmi,
   go,
-  google-cloud-cpp,
-  grpc,
   jemalloc,
   json_c,
   lib,
@@ -28,7 +26,6 @@
   libuuid,
   libuv,
   libyaml,
-  lm_sensors,
   lz4,
   makeWrapper,
   ninja,
@@ -40,6 +37,7 @@
   rustc,
   rustPlatform,
   snappy,
+  sqlite,
   stdenv,
   symlinkJoin,
   systemd,
@@ -47,7 +45,6 @@
 
   withCloudUi ? false,
   withConnPrometheus ? false,
-  withConnPubSub ? false,
   withCups ? false,
   withDBengine ? true,
   withDebug ? false,
@@ -55,10 +52,12 @@
   withIpmi ? stdenv.hostPlatform.isLinux,
   withLibbacktrace ? true,
   withML ? true,
+  withNdMcp ? true,
   withNdsudo ? false,
   withNetfilter ? stdenv.hostPlatform.isLinux,
-  withNetworkViewer ? stdenv.hostPlatform.isLinux,
-  withOtel ? true,
+  withNetflow ? stdenv.hostPlatform.isLinux,
+  withNetworkViewer ? true,
+  withOtel ? stdenv.hostPlatform.isLinux,
   withSsl ? true,
   withSystemdJournal ? stdenv.hostPlatform.isLinux,
   withSystemdUnits ? stdenv.hostPlatform.isLinux,
@@ -67,13 +66,13 @@ stdenv.mkDerivation (
   finalAttrs:
   {
     pname = "netdata";
-    version = "2.10.3";
+    version = "2.11.0";
 
     src = fetchFromGitHub {
       owner = "netdata";
       repo = "netdata";
       rev = "v${finalAttrs.version}";
-      hash = "sha256-ryX+C3zuY7vONPeB4ocXDPttU5aSYbj1ThTosCSxmys=";
+      hash = "sha256-ANXncPtAo3qkhqmOWEQ4wY8oAT5tWvIRS7QVxoT/cMs=";
       fetchSubmodules = true;
     };
 
@@ -89,7 +88,7 @@ stdenv.mkDerivation (
       pkg-config
     ]
     ++ lib.optionals withCups [ cups.dev ]
-    ++ lib.optionals (withOtel || withSystemdJournal) [
+    ++ lib.optionals (withNetflow || withOtel || withSystemdJournal) [
       cargo
       corrosion
       rustc
@@ -114,13 +113,8 @@ stdenv.mkDerivation (
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       libcap
       libuuid
-      lm_sensors
     ]
     ++ lib.optionals withConnPrometheus [ snappy ]
-    ++ lib.optionals withConnPubSub [
-      google-cloud-cpp
-      grpc
-    ]
     ++ lib.optionals withCups [ cups ]
     ++ lib.optionals withEbpf [
       libbpf
@@ -145,6 +139,7 @@ stdenv.mkDerivation (
 
       ./use-local-corrosion.patch
       ./use-local-libbacktrace.patch
+      ./use-local-sqlite.patch
     ]
     ++ lib.optional withCloudUi (
       replaceVars ./dashboard-v3-add.patch {
@@ -184,6 +179,14 @@ stdenv.mkDerivation (
         $out/libexec/netdata/plugins.d/slabinfo.plugin.org
       mv $out/libexec/netdata/plugins.d/debugfs.plugin \
         $out/libexec/netdata/plugins.d/debugfs.plugin.org
+      # go.d.plugin derives its own module-config subdirectory name from its
+      # own executable basename (trimming a trailing ".plugin", or mapping
+      # the literal name "godplugin" to "go.d"), so it must keep one of
+      # those two forms rather than the ".org" suffix used for other
+      # wrapped plugins, or it will silently fail to find any module config.
+      # https://github.com/netdata/netdata/blob/master/src/go/pkg/executable/executable.go
+      mv $out/libexec/netdata/plugins.d/go.d.plugin \
+        $out/libexec/netdata/plugins.d/godplugin
       ${lib.optionalString withIpmi ''
         mv $out/libexec/netdata/plugins.d/freeipmi.plugin \
           $out/libexec/netdata/plugins.d/freeipmi.plugin.org
@@ -213,7 +216,7 @@ stdenv.mkDerivation (
     '';
 
     preConfigure = ''
-      ${lib.optionalString (withOtel || withSystemdJournal) ''
+      ${lib.optionalString (withNetflow || withOtel || withSystemdJournal) ''
         export CMAKE_PREFIX_PATH="${corrosion}:$CMAKE_PREFIX_PATH"
       ''}
 
@@ -224,7 +227,12 @@ stdenv.mkDerivation (
       substituteInPlace packaging/cmake/Modules/NetdataGoTools.cmake \
         --replace-fail \
           'GOPROXY=https://proxy.golang.org' \
-          'GOPROXY=file://${finalAttrs.passthru.netdata-go-modules},file://${finalAttrs.passthru.nd-mcp}'
+          'GOPROXY=${
+            lib.concatStringsSep "," (
+              [ "file://${finalAttrs.passthru.netdata-go-modules}" ]
+              ++ lib.optional withNdMcp "file://${finalAttrs.passthru.nd-mcp}"
+            )
+          }'
 
       # Prevent the path to be caught into the Nix store path.
       substituteInPlace CMakeLists.txt \
@@ -233,6 +241,7 @@ stdenv.mkDerivation (
         --replace-fail 'set(LIBCONFIG_DIR "''${NETDATA_RUNTIME_PREFIX}/usr/lib/netdata/conf.d")' 'set(LIBCONFIG_DIR "${placeholder "out"}/share/netdata/conf.d")' \
         --replace-fail 'set(LOG_DIR "''${NETDATA_RUNTIME_PREFIX}/var/log/netdata")' 'set(LOG_DIR "/var/log/netdata")' \
         --replace-fail 'set(PLUGINS_DIR "''${NETDATA_RUNTIME_PREFIX}/usr/libexec/netdata/plugins.d")' 'set(PLUGINS_DIR "${placeholder "out"}/libexec/netdata/plugins.d")' \
+        --replace-fail 'set(STOCK_DATA_DIR "''${NETDATA_RUNTIME_PREFIX}/''${STOCK_DATA_DEST}")' 'set(STOCK_DATA_DIR "${placeholder "out"}/share/netdata")' \
         --replace-fail 'set(VARLIB_DIR "''${NETDATA_RUNTIME_PREFIX}/var/lib/netdata")' 'set(VARLIB_DIR "/var/lib/netdata")' \
         --replace-fail 'set(pkglibexecdir_POST "''${NETDATA_RUNTIME_PREFIX}/usr/libexec/netdata")' 'set(pkglibexecdir_POST "${placeholder "out"}/libexec/netdata")' \
         --replace-fail 'set(localstatedir_POST "''${NETDATA_RUNTIME_PREFIX}/var")' 'set(localstatedir_POST "/var")' \
@@ -248,18 +257,22 @@ stdenv.mkDerivation (
       (lib.cmakeBool "ENABLE_JEMALLOC" true)
       (lib.cmakeBool "ENABLE_LIBBACKTRACE" withLibbacktrace)
       (lib.cmakeBool "ENABLE_ML" withML)
+      (lib.cmakeBool "ENABLE_ND_MCP" withNdMcp)
       (lib.cmakeBool "ENABLE_NETDATA_JOURNAL_FILE_READER" withSystemdJournal)
       (lib.cmakeBool "ENABLE_PLUGIN_CUPS" withCups)
       (lib.cmakeBool "ENABLE_PLUGIN_EBPF" withEbpf)
       (lib.cmakeBool "ENABLE_PLUGIN_FREEIPMI" withIpmi)
+      (lib.cmakeBool "ENABLE_PLUGIN_NETFLOW" withNetflow)
       (lib.cmakeBool "ENABLE_PLUGIN_NETWORK_VIEWER" withNetworkViewer)
-      (lib.cmakeBool "ENABLE_PLUGIN_OTEL_SIGNAL_VIEWER" withOtel)
+      (lib.cmakeBool "ENABLE_PLUGIN_NFACCT" withNetfilter)
       (lib.cmakeBool "ENABLE_PLUGIN_OTEL" withOtel)
       (lib.cmakeBool "ENABLE_PLUGIN_SYSTEMD_JOURNAL" withSystemdJournal)
       (lib.cmakeBool "ENABLE_PLUGIN_SYSTEMD_UNITS" withSystemdUnits)
       (lib.cmakeBool "ENABLE_PLUGIN_XENSTAT" false)
       # Suggested by upstream.
       "-G Ninja"
+
+      "-DNETDATA_SQLITE_SOURCE_PATH=${sqlite.src}"
     ]
     ++ lib.optional withML "-DNETDATA_DLIB_SOURCE_PATH=${dlib.src}";
 
@@ -267,9 +280,6 @@ stdenv.mkDerivation (
       wrapProgram $out/bin/netdata-claim.sh --prefix PATH : ${lib.makeBinPath [ openssl ]}
       wrapProgram $out/libexec/netdata/plugins.d/cgroup-network-helper.sh --prefix PATH : ${lib.makeBinPath [ bash ]}
       wrapProgram $out/bin/netdatacli --set NETDATA_PIPENAME /run/netdata/ipc
-      ${lib.optionalString stdenv.hostPlatform.isLinux ''
-        substituteInPlace $out/lib/netdata/conf.d/go.d/sensors.conf --replace-fail '/usr/bin/sensors' '${lm_sensors}/bin/sensors'
-      ''}
 
       # Time to cleanup the output directory.
       cp $out/etc/netdata/edit-config $out/bin/netdata-edit-config
@@ -311,7 +321,7 @@ stdenv.mkDerivation (
 
           sourceRoot = "${finalAttrs.src.name}/src/go/plugin/go.d";
 
-          vendorHash = "sha256-HRe1bcVIQVzwPZnGlAK5A8AO1VTcjFajkPwBVdl4UIA=";
+          vendorHash = "sha256-hjq91syiZYhVT8udA2LTrBSr0IoYs1WolwAKhO+yTj4=";
           proxyVendor = true;
           doCheck = false;
 
@@ -353,7 +363,7 @@ stdenv.mkDerivation (
       ];
     };
   }
-  // lib.optionalAttrs (withOtel || withSystemdJournal) {
+  // lib.optionalAttrs (withNetflow || withOtel || withSystemdJournal) {
     cargoDeps = symlinkJoin {
       name = "cargo-vendor-dir";
       paths = [
@@ -364,13 +374,13 @@ stdenv.mkDerivation (
             src
             cargoRoot
             ;
-          hash = "sha256-mxFpT95e+NMqjJOIRqM+yKHGQHfpWmIFHqFNiiiqXOY=";
+          hash = "sha256-u8x2vYIStJQvHokHmgL0fl6kCamM2dpl81re1BxSi0Y=";
         })
         (rustPlatform.fetchCargoVendor {
           pname = "${finalAttrs.pname}-nd-jf";
           inherit (finalAttrs) version src;
           cargoRoot = "${finalAttrs.cargoRoot}/jf";
-          hash = "sha256-6spr8WRt2G6tzaUQACxIcVMoDNKOFTg6rSPEOihMgLE=";
+          hash = "sha256-yiznIyoTfLhfXl6wctvCULj9T+eHqjAL67NX2D1VUH4=";
         })
       ];
     };
diff --git a/pkgs/tools/system/netdata/ndsudo-fix-path.patch b/pkgs/tools/system/netdata/ndsudo-fix-path.patch
index a85a7369fefd..dc2937c903f0 100644
--- a/pkgs/tools/system/netdata/ndsudo-fix-path.patch
+++ b/pkgs/tools/system/netdata/ndsudo-fix-path.patch
@@ -1,18 +1,30 @@
-# See https://github.com/netdata/netdata/pull/17377#issuecomment-2183017868
-#     https://github.com/netdata/netdata/security/advisories/GHSA-pmhq-4cxq-wj93
-
 diff --git a/src/collectors/utils/ndsudo.c b/src/collectors/utils/ndsudo.c
-index d53ca9f28..b42a121bf 100644
+index 5462a87c3..98359e2bf 100644
 --- a/src/collectors/utils/ndsudo.c
 +++ b/src/collectors/utils/ndsudo.c
-@@ -357,9 +357,9 @@ int main(int argc, char *argv[]) {
-         return 3;
+@@ -664,12 +664,7 @@ int main(int argc, char *argv[]) {
+         return 2;
      }
 
--    char new_path[] = "PATH=/bin:/sbin:/usr/bin:/usr/sbin:/usr/local/bin:/usr/local/sbin";
+-    char new_path[] =
+-#ifdef __APPLE__
+-        "PATH=/bin:/sbin:/usr/bin:/usr/sbin:/usr/local/bin:/usr/local/sbin:/opt/homebrew/bin:/opt/homebrew/sbin";
+-#else
+-        "PATH=/bin:/sbin:/usr/bin:/usr/sbin:/usr/local/bin:/usr/local/sbin";
+-#endif
 +    char new_path[] = "PATH=/var/lib/netdata/ndsudo/runtime-dependencies";
      putenv(new_path);
 
-     setuid(0);
-     setgid(0);
-     setegid(0);
+     // Escalate to root before searching PATH and running the whitelisted
+@@ -724,11 +719,6 @@ int main(int argc, char *argv[]) {
+
+         fprintf(stderr, "\n");
+
+-        if(!privileges_ok)
+-            fprintf(stderr,
+-                    "WARNING: a real run would FAIL before executing this: could not acquire root "
+-                    "privileges (is the binary setuid-root?): %s\n", strerror(privileges_errno));
+-
+         exit(0);
+     }
+     else {
diff --git a/pkgs/tools/system/netdata/use-local-corrosion.patch b/pkgs/tools/system/netdata/use-local-corrosion.patch
index f9e8fea075db..df9240487f29 100644
--- a/pkgs/tools/system/netdata/use-local-corrosion.patch
+++ b/pkgs/tools/system/netdata/use-local-corrosion.patch
@@ -1,11 +1,11 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 3fa051e07..7dffb90aa 100644
+index 34b1f55ad..3960ffea0 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -195,13 +195,7 @@ cmake_dependent_option(ENABLE_NETDATA_JOURNAL_FILE_READER "Enable netdata's jour
-
+@@ -287,13 +287,7 @@ cmake_dependent_option(ENABLE_NETDATA_JOURNAL_FILE_READER "Enable netdata's jour
+ 
  # Setup Rust/Corrosion for plugins that need it
- if(ENABLE_NETDATA_JOURNAL_FILE_READER OR ENABLE_PLUGIN_OTEL OR ENABLE_PLUGIN_OTEL_SIGNAL_VIEWER)
+ if(ENABLE_NETDATA_JOURNAL_FILE_READER OR ENABLE_PLUGIN_OTEL OR ENABLE_PLUGIN_NETFLOW)
 -    include(FetchContent)
 -    FetchContent_Declare(
 -        Corrosion
@@ -14,6 +14,6 @@ index 3fa051e07..7dffb90aa 100644
 -    )
 -    FetchContent_MakeAvailable(Corrosion)
 +    find_package(Corrosion REQUIRED)
-
-     if(ENABLE_NETDATA_JOURNAL_FILE_READER)
-         corrosion_import_crate(MANIFEST_PATH src/crates/jf/Cargo.toml
+ 
+     # Corrosion places cargo build artifacts under ${CMAKE_BINARY_DIR}/cargo/
+     # (see Corrosion.cmake cargo_target_dir). Register it for cleanup so that
diff --git a/pkgs/tools/system/netdata/use-local-libbacktrace.patch b/pkgs/tools/system/netdata/use-local-libbacktrace.patch
index 77d4facd92ad..5d5b3a39c1b4 100644
--- a/pkgs/tools/system/netdata/use-local-libbacktrace.patch
+++ b/pkgs/tools/system/netdata/use-local-libbacktrace.patch
@@ -1,34 +1,28 @@
---- a/CMakeLists.txt	2025-03-29 00:48:23.397111607 +0100
-+++ b/CMakeLists.txt	2025-03-29 00:45:42.296199537 +0100
-@@ -501,10 +501,6 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 34b1f55ad..fd91d6e1c 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -692,10 +692,6 @@ if(CMAKE_C_COMPILER_ID MATCHES "GNU|Clang")
      message(STATUS "Added compiler and linker flags for better stack trace support")
  endif()
-
+ 
 -if(ENABLE_LIBBACKTRACE)
 -    netdata_bundle_libbacktrace()
 -endif()
 -
+ netdata_bundle_sqlite3()
+ 
  #
- # check source compilation
- #
-@@ -2183,8 +2179,10 @@
-         "$<$<BOOL:${LINK_LIBM}>:m>"
-         "${SYSTEMD_LDFLAGS}")
-
+@@ -2584,8 +2580,10 @@ if(OS_LINUX OR OS_WINDOWS)
+     target_link_libraries(libnetdata PUBLIC netipc)
+ endif()
+ 
 -if(HAVE_LIBBACKTRACE)
 -    netdata_add_libbacktrace_to_target(libnetdata)
 +if(ENABLE_LIBBACKTRACE AND HAVE_LIBBACKTRACE)
-+    target_link_libraries(libnetdata ${LIBBACKTRACE_LIBRARIES})
-+    target_include_directories(libnetdata PUBLIC ${LIBBACKTRACE_INCLUDE_DIRS})
-+    target_compile_options(libnetdata PUBLIC ${LIBBACKTRACE_CFLAGS_OTHER})
++  target_link_libraries(libnetdata ${LIBBACKTRACE_LIBRARIES})
++  target_include_directories(libnetdata PUBLIC ${LIBBACKTRACE_INCLUDE_DIRS})
++  target_compile_options(libnetdata PUBLIC ${LIBBACKTRACE_CFLAGS_OTHER})
  endif()
-
- if(OS_WINDOWS)
---- /dev/null
-+++ b/pkgs/tools/system/netdata/use-local-libbacktrace.patch
-@@ -0,0 +1,5 @@
-+FIND_PATH(LIBBACKTRACE_INCLUDE_DIR NAMES backtrace.h)
-+FIND_LIBRARY(LIBBACKTRACE_LIBRARIES NAMES libbacktrace)
-+
-+INCLUDE(FindPackageHandleStandardArgs)
-+FIND_PACKAGE_HANDLE_STANDARD_ARGS(LIBBACKTRACE DEFAULT_MSG LIBBACKTRACE_LIBRARIES LIBBACKTRACE_INCLUDE_DIR)
+ 
+ netdata_add_sqlite3_to_target(libnetdata)
diff --git a/pkgs/tools/system/netdata/use-local-sqlite.patch b/pkgs/tools/system/netdata/use-local-sqlite.patch
new file mode 100644
index 000000000000..8853bd23dda8
--- /dev/null
+++ b/pkgs/tools/system/netdata/use-local-sqlite.patch
@@ -0,0 +1,28 @@
+diff --git a/packaging/cmake/Modules/NetdataSQLite.cmake b/packaging/cmake/Modules/NetdataSQLite.cmake
+index de3e0c0..b691e8a 100644
+--- a/packaging/cmake/Modules/NetdataSQLite.cmake
++++ b/packaging/cmake/Modules/NetdataSQLite.cmake
+@@ -19,6 +19,8 @@ set(SQLITE_GIT_SHA "92a6c5c3636faa021ecc3be5403a00f50f65eda7") # tag is: version
+ 
+ option(SQLITE_USE_GIT "Fetch SQLite sources via git clone instead of tarball" OFF)
+ 
++set(NETDATA_SQLITE_SOURCE_PATH "" CACHE FILEPATH "")
++
+ function(netdata_bundle_sqlite3)
+         message(STATUS "Preparing SQLite ${SQLITE_VERSION}")
+ 
+@@ -28,7 +30,13 @@ function(netdata_bundle_sqlite3)
+ 
+         file(MAKE_DIRECTORY "${sqlite_OUTPUT_DIR}")
+ 
+-        if(SQLITE_USE_GIT)
++        if(NETDATA_SQLITE_SOURCE_PATH)
++                message(STATUS "Using local SQLite source archive: ${NETDATA_SQLITE_SOURCE_PATH}")
++                set(SQLITE_FETCH_ARGS
++                        URL "${NETDATA_SQLITE_SOURCE_PATH}"
++                        URL_HASH "SHA256=${SQLITE_TARBALL_SHA256}"
++                )
++        elseif(SQLITE_USE_GIT)
+                 message(STATUS "Fetching SQLite via git clone")
+                 set(SQLITE_FETCH_ARGS
+                         GIT_REPOSITORY https://github.com/sqlite/sqlite.git
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17754b9aa31d..f1dc0cca31b7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2367,9 +2367,7 @@ with pkgs;
     )
   );
 
-  netdata = callPackage ../tools/system/netdata {
-    protobuf = protobuf_21;
-  };
+  netdata = callPackage ../tools/system/netdata { };
   netdataCloud = netdata.override {
     withCloudUi = true;
   };
