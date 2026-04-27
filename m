From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/24] netdata: migrate to by-name
Date: Mon, 27 Apr 2026 13:46:05 +0000
Message-ID: <514031.patch.515bd7fbf045@nixpkgs.nixlore.dev>
In-Reply-To: <514031@nixpkgs.nixlore.dev>
References: <514031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514031/commits/515bd7fbf0456206a628a1caaed885e3defaf5c1
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ne/netdata/dashboard-v3-add.patch |  44 ++
 .../disable-binary-permission-check.patch     |  56 +++
 pkgs/by-name/ne/netdata/ndsudo-fix-path.patch |  18 +
 pkgs/by-name/ne/netdata/package.nix           | 380 ++++++++++++++++++
 .../ne/netdata/use-local-corrosion.patch      |  19 +
 .../ne/netdata/use-local-libbacktrace.patch   |  34 ++
 .../system/netdata/dashboard-v3-add.patch     |  44 --
 pkgs/tools/system/netdata/default.nix         | 379 -----------------
 .../disable-binary-permission-check.patch     |  56 ---
 .../system/netdata/ndsudo-fix-path.patch      |  18 -
 .../system/netdata/use-local-corrosion.patch  |  19 -
 .../netdata/use-local-libbacktrace.patch      |  34 --
 pkgs/top-level/all-packages.nix               |   3 -
 13 files changed, 551 insertions(+), 553 deletions(-)
 create mode 100644 pkgs/by-name/ne/netdata/dashboard-v3-add.patch
 create mode 100644 pkgs/by-name/ne/netdata/disable-binary-permission-check.patch
 create mode 100644 pkgs/by-name/ne/netdata/ndsudo-fix-path.patch
 create mode 100644 pkgs/by-name/ne/netdata/package.nix
 create mode 100644 pkgs/by-name/ne/netdata/use-local-corrosion.patch
 create mode 100644 pkgs/by-name/ne/netdata/use-local-libbacktrace.patch
 delete mode 100644 pkgs/tools/system/netdata/dashboard-v3-add.patch
 delete mode 100644 pkgs/tools/system/netdata/default.nix
 delete mode 100644 pkgs/tools/system/netdata/disable-binary-permission-check.patch
 delete mode 100644 pkgs/tools/system/netdata/ndsudo-fix-path.patch
 delete mode 100644 pkgs/tools/system/netdata/use-local-corrosion.patch
 delete mode 100644 pkgs/tools/system/netdata/use-local-libbacktrace.patch

diff --git a/pkgs/by-name/ne/netdata/dashboard-v3-add.patch b/pkgs/by-name/ne/netdata/dashboard-v3-add.patch
new file mode 100644
index 000000000000..2a80da941cdd
--- /dev/null
+++ b/pkgs/by-name/ne/netdata/dashboard-v3-add.patch
@@ -0,0 +1,44 @@
+diff --git a/packaging/cmake/Modules/NetdataDashboard.cmake b/packaging/cmake/Modules/NetdataDashboard.cmake
+index 098eaffcf..9f827d840 100644
+--- a/packaging/cmake/Modules/NetdataDashboard.cmake
++++ b/packaging/cmake/Modules/NetdataDashboard.cmake
+@@ -21,37 +21,11 @@ endfunction()
+ # This is unfortunately complicated due to how we need to handle the
+ # generation of the CMakeLists file for the dashboard code.
+ function(bundle_dashboard)
+-  include(ExternalProject)
+-
+   set(dashboard_src_dir "${CMAKE_BINARY_DIR}/dashboard-src")
+-  set(dashboard_src_prefix "${dashboard_src_dir}/dist/agent")
++  set(dashboard_src_prefix "${dashboard_src_dir}/agent")
+   set(dashboard_bin_dir "${CMAKE_BINARY_DIR}/dashboard-bin")
+-  set(DASHBOARD_URL "https://app.netdata.cloud/agent.tar.gz" CACHE STRING
+-      "URL used to fetch the local agent dashboard code")
+-
+-  message(STATUS "Preparing local agent dashboard code")
+-
+-  message(STATUS "  Fetching ${DASHBOARD_URL}")
+-  file(DOWNLOAD
+-       "${DASHBOARD_URL}"
+-       "${CMAKE_BINARY_DIR}/dashboard.tar.gz"
+-       TIMEOUT 180
+-       STATUS fetch_status)
+-
+-  list(GET fetch_status 0 result)
+-
+-  if(result)
+-    message(FATAL_ERROR "Failed to fetch dashboard code")
+-  else()
+-    message(STATUS "  Fetching ${DASHBOARD_URL} -- Done")
+-  endif()
+ 
+-  message(STATUS "  Extracting dashboard code")
+-  extract_gzipped_tarball(
+-    "${CMAKE_BINARY_DIR}/dashboard.tar.gz"
+-    "${dashboard_src_dir}"
+-  )
+-  message(STATUS "  Extracting dashboard code -- Done")
++  file(COPY "@dashboardPath@/" DESTINATION "${dashboard_src_dir}" NO_SOURCE_PERMISSIONS)
+ 
+   handle_braindead_versioning_insanity("${dashboard_src_prefix}")
+ 
diff --git a/pkgs/by-name/ne/netdata/disable-binary-permission-check.patch b/pkgs/by-name/ne/netdata/disable-binary-permission-check.patch
new file mode 100644
index 000000000000..d28185f0e644
--- /dev/null
+++ b/pkgs/by-name/ne/netdata/disable-binary-permission-check.patch
@@ -0,0 +1,56 @@
+diff --git a/src/go/plugin/go.d/pkg/pathvalidate/validate_unix.go b/src/go/plugin/go.d/pkg/pathvalidate/validate_unix.go
+index fae97e7be..153999fa3 100644
+--- a/src/go/plugin/go.d/pkg/pathvalidate/validate_unix.go
++++ b/src/go/plugin/go.d/pkg/pathvalidate/validate_unix.go
+@@ -8,6 +8,7 @@ import (
+ 	"fmt"
+ 	"os"
+ 	"path/filepath"
++	"strings"
+ 	"syscall"
+ )
+ 
+@@ -42,13 +43,15 @@ func ValidateBinaryPath(path string) (string, error) {
+ 	if !ok {
+ 		return "", fmt.Errorf("unable to get file stat information for %s", absPath)
+ 	}
+-	if fileStat.Uid != 0 {
+-		return "", fmt.Errorf("binary at %s must be owned by root (current uid: %d)", absPath, fileStat.Uid)
+-	}
++	if !strings.HasPrefix(absPath, "/nix/store/") {
++		if fileStat.Uid != 0 {
++			return "", fmt.Errorf("binary at %s must be owned by root (current uid: %d)", absPath, fileStat.Uid)
++		}
+ 
+-	if perm := fileInfo.Mode().Perm(); perm&0022 != 0 {
+-		return "", fmt.Errorf("binary at %s must not be writable by group/others (current permissions: %s / %04o)",
+-			absPath, fileInfo.Mode().String(), perm)
++		if perm := fileInfo.Mode().Perm(); perm&0022 != 0 {
++			return "", fmt.Errorf("binary at %s must not be writable by group/others (current permissions: %s / %04o)",
++				absPath, fileInfo.Mode().String(), perm)
++		}
+ 	}
+ 
+ 	// Step 6: Check executable bit
+@@ -67,13 +70,15 @@ func ValidateBinaryPath(path string) (string, error) {
+ 		if !ok {
+ 			return "", fmt.Errorf("unable to get directory stat information for %s", dir)
+ 		}
+-		if dirStat.Uid != 0 {
+-			return "", fmt.Errorf("directory %s must be owned by root (current uid: %d)", dir, dirStat.Uid)
+-		}
++		if !strings.HasPrefix(dir, "/nix/store") {
++			if dirStat.Uid != 0 {
++				return "", fmt.Errorf("directory %s must be owned by root (current uid: %d)", dir, dirStat.Uid)
++			}
+ 
+-		if perm := dirInfo.Mode().Perm(); perm&0022 != 0 {
+-			return "", fmt.Errorf("directory %s must not be writable by group/others (current permissions: %s / %04o)",
+-				dir, dirInfo.Mode().String(), perm)
++			if perm := dirInfo.Mode().Perm(); perm&0022 != 0 {
++				return "", fmt.Errorf("directory %s must not be writable by group/others (current permissions: %s / %04o)",
++					dir, dirInfo.Mode().String(), perm)
++			}
+ 		}
+ 
+ 		if dir == filepath.Dir(dir) {
diff --git a/pkgs/by-name/ne/netdata/ndsudo-fix-path.patch b/pkgs/by-name/ne/netdata/ndsudo-fix-path.patch
new file mode 100644
index 000000000000..a85a7369fefd
--- /dev/null
+++ b/pkgs/by-name/ne/netdata/ndsudo-fix-path.patch
@@ -0,0 +1,18 @@
+# See https://github.com/netdata/netdata/pull/17377#issuecomment-2183017868
+#     https://github.com/netdata/netdata/security/advisories/GHSA-pmhq-4cxq-wj93
+
+diff --git a/src/collectors/utils/ndsudo.c b/src/collectors/utils/ndsudo.c
+index d53ca9f28..b42a121bf 100644
+--- a/src/collectors/utils/ndsudo.c
++++ b/src/collectors/utils/ndsudo.c
+@@ -357,9 +357,9 @@ int main(int argc, char *argv[]) {
+         return 3;
+     }
+
+-    char new_path[] = "PATH=/bin:/sbin:/usr/bin:/usr/sbin:/usr/local/bin:/usr/local/sbin";
++    char new_path[] = "PATH=/var/lib/netdata/ndsudo/runtime-dependencies";
+     putenv(new_path);
+
+     setuid(0);
+     setgid(0);
+     setegid(0);
diff --git a/pkgs/by-name/ne/netdata/package.nix b/pkgs/by-name/ne/netdata/package.nix
new file mode 100644
index 000000000000..c24cae5becda
--- /dev/null
+++ b/pkgs/by-name/ne/netdata/package.nix
@@ -0,0 +1,380 @@
+{
+  bash,
+  bison,
+  buildGoModule,
+  cargo,
+  cmake,
+  corrosion,
+  cups,
+  curl,
+  dlib,
+  fetchFromGitHub,
+  fetchzip,
+  flex,
+  freeipmi,
+  go,
+  google-cloud-cpp,
+  grpc,
+  jemalloc,
+  json_c,
+  lib,
+  libbacktrace,
+  libbpf,
+  libcap,
+  libelf,
+  libmnl,
+  libnetfilter_acct,
+  libossp_uuid,
+  libuuid,
+  libuv,
+  libyaml,
+  lm_sensors,
+  lz4,
+  makeWrapper,
+  ninja,
+  nixosTests,
+  openssl,
+  pkg-config,
+  protobuf,
+  replaceVars,
+  rustc,
+  rustPlatform,
+  snappy,
+  stdenv,
+  symlinkJoin,
+  systemd,
+  zlib,
+
+  withCloudUi ? false,
+  withConnPrometheus ? false,
+  withConnPubSub ? false,
+  withCups ? false,
+  withDBengine ? true,
+  withDebug ? false,
+  withEbpf ? false,
+  withIpmi ? stdenv.hostPlatform.isLinux,
+  withLibbacktrace ? true,
+  withML ? true,
+  withNdsudo ? false,
+  withNetfilter ? stdenv.hostPlatform.isLinux,
+  withNetworkViewer ? stdenv.hostPlatform.isLinux,
+  withOtel ? true,
+  withSsl ? true,
+  withSystemdJournal ? stdenv.hostPlatform.isLinux,
+  withSystemdUnits ? stdenv.hostPlatform.isLinux,
+}:
+
+stdenv.mkDerivation (
+  finalAttrs:
+  {
+    pname = "netdata";
+    version = "2.10.3";
+
+    src = fetchFromGitHub {
+      owner = "netdata";
+      repo = "netdata";
+      rev = "v${finalAttrs.version}";
+      hash = "sha256-ryX+C3zuY7vONPeB4ocXDPttU5aSYbj1ThTosCSxmys=";
+      fetchSubmodules = true;
+    };
+
+    strictDeps = true;
+
+    nativeBuildInputs = [
+      bison
+      cmake
+      flex
+      go
+      makeWrapper
+      ninja
+      pkg-config
+    ]
+    ++ lib.optionals withCups [ cups.dev ]
+    ++ lib.optionals (withOtel || withSystemdJournal) [
+      cargo
+      corrosion
+      rustc
+      rustPlatform.cargoSetupHook
+    ];
+
+    # bash is only used to rewrite shebangs
+    buildInputs = [
+      bash
+      curl
+      jemalloc
+      json_c
+      libuv
+      libyaml
+      lz4
+      protobuf
+      zlib
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      libossp_uuid
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      libcap
+      libuuid
+      lm_sensors
+    ]
+    ++ lib.optionals withConnPrometheus [ snappy ]
+    ++ lib.optionals withConnPubSub [
+      google-cloud-cpp
+      grpc
+    ]
+    ++ lib.optionals withCups [ cups ]
+    ++ lib.optionals withEbpf [
+      libbpf
+      libelf
+    ]
+    ++ lib.optionals withIpmi [ freeipmi ]
+    ++ lib.optionals withLibbacktrace [ libbacktrace ]
+    ++ lib.optionals withNetfilter [
+      libmnl
+      libnetfilter_acct
+    ]
+    ++ lib.optionals withSsl [ openssl ]
+    ++ lib.optionals (withSystemdJournal || withSystemdUnits) [ systemd ];
+
+    patches = [
+      # Allow ndsudo to use non-hardcoded `PATH`
+      # See https://github.com/netdata/netdata/pull/17377#issuecomment-2183017868
+      #     https://github.com/netdata/netdata/security/advisories/GHSA-pmhq-4cxq-wj93
+      ./ndsudo-fix-path.patch
+
+      ./disable-binary-permission-check.patch
+
+      ./use-local-corrosion.patch
+      ./use-local-libbacktrace.patch
+    ]
+    ++ lib.optional withCloudUi (
+      replaceVars ./dashboard-v3-add.patch {
+        # FIXME web.archive.org link can be replace once https://github.com/netdata/netdata-cloud/issues/1081 resolved
+        # last update 12/10/2025 21:25:17
+        dashboardPath = fetchzip {
+          # The `if_` suffix is intentional, with out it the hash will vary depending on the region
+          url = "https://web.archive.org/web/20251210212517if_/https://app.netdata.cloud/agent.tar.gz";
+          hash = "sha256-8ovYkvt324l6f0YT6wTG+Y2u7VaVqotAdssnNTtHIEk=";
+        };
+      }
+    );
+
+    # Guard against unused build-time development inputs in closure. Without
+    # the ./skip-CONFIGURE_COMMAND.patch patch the closure retains inputs up
+    # to bootstrap tools:
+    #   https://github.com/NixOS/nixpkgs/pull/175719
+    # We pick zlib.dev as a simple canary package with pkg-config input.
+    disallowedReferences = lib.optional (!withDebug) zlib.dev;
+
+    donStrip = withDebug || withLibbacktrace;
+    env.NIX_CFLAGS_COMPILE = lib.optionalString withDebug "-O1 -ggdb -DNETDATA_INTERNAL_CHECKS=1";
+
+    postInstall = ''
+      # Relocate one folder above.
+      mv $out/usr/* $out/
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      # rename this plugin so netdata will look for setuid wrapper
+      mv $out/libexec/netdata/plugins.d/apps.plugin \
+        $out/libexec/netdata/plugins.d/apps.plugin.org
+      mv $out/libexec/netdata/plugins.d/cgroup-network \
+        $out/libexec/netdata/plugins.d/cgroup-network.org
+      mv $out/libexec/netdata/plugins.d/perf.plugin \
+        $out/libexec/netdata/plugins.d/perf.plugin.org
+      mv $out/libexec/netdata/plugins.d/slabinfo.plugin \
+        $out/libexec/netdata/plugins.d/slabinfo.plugin.org
+      mv $out/libexec/netdata/plugins.d/debugfs.plugin \
+        $out/libexec/netdata/plugins.d/debugfs.plugin.org
+      ${lib.optionalString withIpmi ''
+        mv $out/libexec/netdata/plugins.d/freeipmi.plugin \
+          $out/libexec/netdata/plugins.d/freeipmi.plugin.org
+      ''}
+      ${lib.optionalString withNdsudo ''
+        mv $out/libexec/netdata/plugins.d/ndsudo \
+          $out/libexec/netdata/plugins.d/ndsudo.org
+
+        ln -s /var/lib/netdata/ndsudo/ndsudo $out/libexec/netdata/plugins.d/ndsudo
+      ''}
+      ${lib.optionalString withNetworkViewer ''
+        mv $out/libexec/netdata/plugins.d/network-viewer.plugin \
+          $out/libexec/netdata/plugins.d/network-viewer.plugin.org
+      ''}
+      ${lib.optionalString withOtel ''
+        mv $out/libexec/netdata/plugins.d/otel-plugin \
+          $out/libexec/netdata/plugins.d/otel-plugin.org
+      ''}
+      ${lib.optionalString withSystemdJournal ''
+        mv $out/libexec/netdata/plugins.d/systemd-journal.plugin \
+          $out/libexec/netdata/plugins.d/systemd-journal.plugin.org
+      ''}
+      ${lib.optionalString withSystemdUnits ''
+        mv $out/libexec/netdata/plugins.d/systemd-units.plugin \
+          $out/libexec/netdata/plugins.d/systemd-units.plugin.org
+      ''}
+    '';
+
+    preConfigure = ''
+      ${lib.optionalString (withOtel || withSystemdJournal) ''
+        export CMAKE_PREFIX_PATH="${corrosion}:$CMAKE_PREFIX_PATH"
+      ''}
+
+      export GOCACHE=$TMPDIR/go-cache
+      export GOPATH=$TMPDIR/go
+      export GOSUMDB=off
+
+      substituteInPlace packaging/cmake/Modules/NetdataGoTools.cmake \
+        --replace-fail \
+          'GOPROXY=https://proxy.golang.org' \
+          'GOPROXY=file://${finalAttrs.passthru.netdata-go-modules},file://${finalAttrs.passthru.nd-mcp}'
+
+      # Prevent the path to be caught into the Nix store path.
+      substituteInPlace CMakeLists.txt \
+        --replace-fail 'set(CACHE_DIR "''${NETDATA_RUNTIME_PREFIX}/var/cache/netdata")' 'set(CACHE_DIR "/var/cache/netdata")' \
+        --replace-fail 'set(CONFIG_DIR "''${NETDATA_RUNTIME_PREFIX}/etc/netdata")' 'set(CONFIG_DIR "/etc/netdata")' \
+        --replace-fail 'set(LIBCONFIG_DIR "''${NETDATA_RUNTIME_PREFIX}/usr/lib/netdata/conf.d")' 'set(LIBCONFIG_DIR "${placeholder "out"}/share/netdata/conf.d")' \
+        --replace-fail 'set(LOG_DIR "''${NETDATA_RUNTIME_PREFIX}/var/log/netdata")' 'set(LOG_DIR "/var/log/netdata")' \
+        --replace-fail 'set(PLUGINS_DIR "''${NETDATA_RUNTIME_PREFIX}/usr/libexec/netdata/plugins.d")' 'set(PLUGINS_DIR "${placeholder "out"}/libexec/netdata/plugins.d")' \
+        --replace-fail 'set(VARLIB_DIR "''${NETDATA_RUNTIME_PREFIX}/var/lib/netdata")' 'set(VARLIB_DIR "/var/lib/netdata")' \
+        --replace-fail 'set(pkglibexecdir_POST "''${NETDATA_RUNTIME_PREFIX}/usr/libexec/netdata")' 'set(pkglibexecdir_POST "${placeholder "out"}/libexec/netdata")' \
+        --replace-fail 'set(localstatedir_POST "''${NETDATA_RUNTIME_PREFIX}/var")' 'set(localstatedir_POST "/var")' \
+        --replace-fail 'set(BINDIR usr/sbin)' 'set(BINDIR "bin")' \
+        --replace-fail 'set(BUILD_INFO_CMAKE_CACHE_ARCHIVE_PATH "usr/share/netdata")' 'set(BUILD_INFO_CMAKE_CACHE_ARCHIVE_PATH "${placeholder "out"}/share/netdata")'
+    '';
+
+    cmakeFlags = [
+      "-DWEB_DIR=share/netdata/web"
+      (lib.cmakeBool "ENABLE_DASHBOARD" withCloudUi)
+      (lib.cmakeBool "ENABLE_DBENGINE" withDBengine)
+      (lib.cmakeBool "ENABLE_EXPORTER_PROMETHEUS_REMOTE_WRITE" withConnPrometheus)
+      (lib.cmakeBool "ENABLE_JEMALLOC" true)
+      (lib.cmakeBool "ENABLE_LIBBACKTRACE" withLibbacktrace)
+      (lib.cmakeBool "ENABLE_ML" withML)
+      (lib.cmakeBool "ENABLE_NETDATA_JOURNAL_FILE_READER" withSystemdJournal)
+      (lib.cmakeBool "ENABLE_PLUGIN_CUPS" withCups)
+      (lib.cmakeBool "ENABLE_PLUGIN_EBPF" withEbpf)
+      (lib.cmakeBool "ENABLE_PLUGIN_FREEIPMI" withIpmi)
+      (lib.cmakeBool "ENABLE_PLUGIN_NETWORK_VIEWER" withNetworkViewer)
+      (lib.cmakeBool "ENABLE_PLUGIN_OTEL_SIGNAL_VIEWER" withOtel)
+      (lib.cmakeBool "ENABLE_PLUGIN_OTEL" withOtel)
+      (lib.cmakeBool "ENABLE_PLUGIN_SYSTEMD_JOURNAL" withSystemdJournal)
+      (lib.cmakeBool "ENABLE_PLUGIN_SYSTEMD_UNITS" withSystemdUnits)
+      (lib.cmakeBool "ENABLE_PLUGIN_XENSTAT" false)
+      # Suggested by upstream.
+      "-G Ninja"
+    ]
+    ++ lib.optional withML "-DNETDATA_DLIB_SOURCE_PATH=${dlib.src}";
+
+    postFixup = ''
+      wrapProgram $out/bin/netdata-claim.sh --prefix PATH : ${lib.makeBinPath [ openssl ]}
+      wrapProgram $out/libexec/netdata/plugins.d/cgroup-network-helper.sh --prefix PATH : ${lib.makeBinPath [ bash ]}
+      wrapProgram $out/bin/netdatacli --set NETDATA_PIPENAME /run/netdata/ipc
+      ${lib.optionalString stdenv.hostPlatform.isLinux ''
+        substituteInPlace $out/lib/netdata/conf.d/go.d/sensors.conf --replace-fail '/usr/bin/sensors' '${lm_sensors}/bin/sensors'
+      ''}
+
+      # Time to cleanup the output directory.
+      cp $out/etc/netdata/edit-config $out/bin/netdata-edit-config
+      mv $out/lib/netdata/conf.d $out/share/netdata/conf.d
+      rm -rf $out/{var,usr,etc}
+    '';
+
+    enableParallelBuilding = true;
+
+    passthru = {
+      nd-mcp =
+        (buildGoModule {
+          pname = "${finalAttrs.pname}-nd-mcp";
+          inherit (finalAttrs) version src;
+
+          sourceRoot = "${finalAttrs.src.name}/src/web/mcp/bridges/stdio-golang";
+
+          vendorHash = "sha256-jyCTp52Dc2IuRwzGT+sHFljO30oqAMfe3xVdEpV+R2c=";
+          proxyVendor = true;
+          doCheck = false;
+
+          subPackages = [ "." ];
+
+          ldflags = [
+            "-s"
+            "-w"
+          ];
+
+          meta = finalAttrs.meta // {
+            description = "Netdata Model Context Protocol (MCP) Integration";
+            license = lib.licenses.gpl3Only;
+          };
+        }).goModules;
+
+      netdata-go-modules =
+        (buildGoModule {
+          pname = "${finalAttrs.pname}-go-plugins";
+          inherit (finalAttrs) version src;
+
+          sourceRoot = "${finalAttrs.src.name}/src/go/plugin/go.d";
+
+          vendorHash = "sha256-HRe1bcVIQVzwPZnGlAK5A8AO1VTcjFajkPwBVdl4UIA=";
+          proxyVendor = true;
+          doCheck = false;
+
+          ldflags = [
+            "-s"
+            "-w"
+            "-X main.version=${finalAttrs.version}"
+          ];
+
+          meta = finalAttrs.meta // {
+            description = "Netdata orchestrator for data collection modules written in Go";
+            mainProgram = "godplugin";
+            license = lib.licenses.gpl3Only;
+          };
+        }).goModules;
+
+      inherit
+        withIpmi
+        withNdsudo
+        withNetworkViewer
+        withOtel
+        withSystemdJournal
+        ;
+
+      tests.netdata = nixosTests.netdata;
+    };
+
+    meta = {
+      broken = stdenv.buildPlatform != stdenv.hostPlatform || withEbpf;
+      description = "Real-time performance monitoring tool";
+      homepage = "https://www.netdata.cloud/";
+      changelog = "https://github.com/netdata/netdata/releases/tag/v${finalAttrs.version}";
+      license = [ lib.licenses.gpl3Plus ] ++ lib.optionals withCloudUi [ lib.licenses.ncul1 ];
+      mainProgram = "netdata";
+      platforms = lib.platforms.unix;
+      maintainers = with lib.maintainers; [
+        mkg20001
+        rhoriguchi
+      ];
+    };
+  }
+  // lib.optionalAttrs (withOtel || withSystemdJournal) {
+    cargoDeps = symlinkJoin {
+      name = "cargo-vendor-dir";
+      paths = [
+        (rustPlatform.fetchCargoVendor {
+          inherit (finalAttrs)
+            pname
+            version
+            src
+            cargoRoot
+            ;
+          hash = "sha256-mxFpT95e+NMqjJOIRqM+yKHGQHfpWmIFHqFNiiiqXOY=";
+        })
+        (rustPlatform.fetchCargoVendor {
+          pname = "${finalAttrs.pname}-nd-jf";
+          inherit (finalAttrs) version src;
+          cargoRoot = "${finalAttrs.cargoRoot}/jf";
+          hash = "sha256-6spr8WRt2G6tzaUQACxIcVMoDNKOFTg6rSPEOihMgLE=";
+        })
+      ];
+    };
+    cargoRoot = "src/crates";
+  }
+)
diff --git a/pkgs/by-name/ne/netdata/use-local-corrosion.patch b/pkgs/by-name/ne/netdata/use-local-corrosion.patch
new file mode 100644
index 000000000000..f9e8fea075db
--- /dev/null
+++ b/pkgs/by-name/ne/netdata/use-local-corrosion.patch
@@ -0,0 +1,19 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 3fa051e07..7dffb90aa 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -195,13 +195,7 @@ cmake_dependent_option(ENABLE_NETDATA_JOURNAL_FILE_READER "Enable netdata's jour
+
+ # Setup Rust/Corrosion for plugins that need it
+ if(ENABLE_NETDATA_JOURNAL_FILE_READER OR ENABLE_PLUGIN_OTEL OR ENABLE_PLUGIN_OTEL_SIGNAL_VIEWER)
+-    include(FetchContent)
+-    FetchContent_Declare(
+-        Corrosion
+-        GIT_REPOSITORY https://github.com/netdata/corrosion.git
+-        GIT_TAG f3b91559efca32c6b54837866ef35ba98ff5b2ca # stable/v0.5
+-    )
+-    FetchContent_MakeAvailable(Corrosion)
++    find_package(Corrosion REQUIRED)
+
+     if(ENABLE_NETDATA_JOURNAL_FILE_READER)
+         corrosion_import_crate(MANIFEST_PATH src/crates/jf/Cargo.toml
diff --git a/pkgs/by-name/ne/netdata/use-local-libbacktrace.patch b/pkgs/by-name/ne/netdata/use-local-libbacktrace.patch
new file mode 100644
index 000000000000..77d4facd92ad
--- /dev/null
+++ b/pkgs/by-name/ne/netdata/use-local-libbacktrace.patch
@@ -0,0 +1,34 @@
+--- a/CMakeLists.txt	2025-03-29 00:48:23.397111607 +0100
++++ b/CMakeLists.txt	2025-03-29 00:45:42.296199537 +0100
+@@ -501,10 +501,6 @@
+     message(STATUS "Added compiler and linker flags for better stack trace support")
+ endif()
+
+-if(ENABLE_LIBBACKTRACE)
+-    netdata_bundle_libbacktrace()
+-endif()
+-
+ #
+ # check source compilation
+ #
+@@ -2183,8 +2179,10 @@
+         "$<$<BOOL:${LINK_LIBM}>:m>"
+         "${SYSTEMD_LDFLAGS}")
+
+-if(HAVE_LIBBACKTRACE)
+-    netdata_add_libbacktrace_to_target(libnetdata)
++if(ENABLE_LIBBACKTRACE AND HAVE_LIBBACKTRACE)
++    target_link_libraries(libnetdata ${LIBBACKTRACE_LIBRARIES})
++    target_include_directories(libnetdata PUBLIC ${LIBBACKTRACE_INCLUDE_DIRS})
++    target_compile_options(libnetdata PUBLIC ${LIBBACKTRACE_CFLAGS_OTHER})
+ endif()
+
+ if(OS_WINDOWS)
+--- /dev/null
++++ b/pkgs/tools/system/netdata/use-local-libbacktrace.patch
+@@ -0,0 +1,5 @@
++FIND_PATH(LIBBACKTRACE_INCLUDE_DIR NAMES backtrace.h)
++FIND_LIBRARY(LIBBACKTRACE_LIBRARIES NAMES libbacktrace)
++
++INCLUDE(FindPackageHandleStandardArgs)
++FIND_PACKAGE_HANDLE_STANDARD_ARGS(LIBBACKTRACE DEFAULT_MSG LIBBACKTRACE_LIBRARIES LIBBACKTRACE_INCLUDE_DIR)
diff --git a/pkgs/tools/system/netdata/dashboard-v3-add.patch b/pkgs/tools/system/netdata/dashboard-v3-add.patch
deleted file mode 100644
index 2a80da941cdd..000000000000
--- a/pkgs/tools/system/netdata/dashboard-v3-add.patch
+++ /dev/null
@@ -1,44 +0,0 @@
-diff --git a/packaging/cmake/Modules/NetdataDashboard.cmake b/packaging/cmake/Modules/NetdataDashboard.cmake
-index 098eaffcf..9f827d840 100644
---- a/packaging/cmake/Modules/NetdataDashboard.cmake
-+++ b/packaging/cmake/Modules/NetdataDashboard.cmake
-@@ -21,37 +21,11 @@ endfunction()
- # This is unfortunately complicated due to how we need to handle the
- # generation of the CMakeLists file for the dashboard code.
- function(bundle_dashboard)
--  include(ExternalProject)
--
-   set(dashboard_src_dir "${CMAKE_BINARY_DIR}/dashboard-src")
--  set(dashboard_src_prefix "${dashboard_src_dir}/dist/agent")
-+  set(dashboard_src_prefix "${dashboard_src_dir}/agent")
-   set(dashboard_bin_dir "${CMAKE_BINARY_DIR}/dashboard-bin")
--  set(DASHBOARD_URL "https://app.netdata.cloud/agent.tar.gz" CACHE STRING
--      "URL used to fetch the local agent dashboard code")
--
--  message(STATUS "Preparing local agent dashboard code")
--
--  message(STATUS "  Fetching ${DASHBOARD_URL}")
--  file(DOWNLOAD
--       "${DASHBOARD_URL}"
--       "${CMAKE_BINARY_DIR}/dashboard.tar.gz"
--       TIMEOUT 180
--       STATUS fetch_status)
--
--  list(GET fetch_status 0 result)
--
--  if(result)
--    message(FATAL_ERROR "Failed to fetch dashboard code")
--  else()
--    message(STATUS "  Fetching ${DASHBOARD_URL} -- Done")
--  endif()
- 
--  message(STATUS "  Extracting dashboard code")
--  extract_gzipped_tarball(
--    "${CMAKE_BINARY_DIR}/dashboard.tar.gz"
--    "${dashboard_src_dir}"
--  )
--  message(STATUS "  Extracting dashboard code -- Done")
-+  file(COPY "@dashboardPath@/" DESTINATION "${dashboard_src_dir}" NO_SOURCE_PERMISSIONS)
- 
-   handle_braindead_versioning_insanity("${dashboard_src_prefix}")
- 
diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
deleted file mode 100644
index 1140ae4d7086..000000000000
--- a/pkgs/tools/system/netdata/default.nix
+++ /dev/null
@@ -1,379 +0,0 @@
-{
-  bash,
-  bison,
-  buildGoModule,
-  cargo,
-  cmake,
-  corrosion,
-  cups,
-  curl,
-  dlib,
-  fetchFromGitHub,
-  fetchzip,
-  flex,
-  freeipmi,
-  go,
-  google-cloud-cpp,
-  grpc,
-  jemalloc,
-  json_c,
-  lib,
-  libbacktrace,
-  libbpf,
-  libcap,
-  libelf,
-  libmnl,
-  libnetfilter_acct,
-  libossp_uuid,
-  libuuid,
-  libuv,
-  libyaml,
-  lm_sensors,
-  lz4,
-  makeWrapper,
-  ninja,
-  nixosTests,
-  openssl,
-  pkg-config,
-  protobuf,
-  replaceVars,
-  rustc,
-  rustPlatform,
-  snappy,
-  stdenv,
-  symlinkJoin,
-  systemd,
-  zlib,
-
-  withCloudUi ? false,
-  withConnPrometheus ? false,
-  withConnPubSub ? false,
-  withCups ? false,
-  withDBengine ? true,
-  withDebug ? false,
-  withEbpf ? false,
-  withIpmi ? stdenv.hostPlatform.isLinux,
-  withLibbacktrace ? true,
-  withML ? true,
-  withNdsudo ? false,
-  withNetfilter ? stdenv.hostPlatform.isLinux,
-  withNetworkViewer ? stdenv.hostPlatform.isLinux,
-  withOtel ? true,
-  withSsl ? true,
-  withSystemdJournal ? stdenv.hostPlatform.isLinux,
-  withSystemdUnits ? stdenv.hostPlatform.isLinux,
-}:
-stdenv.mkDerivation (
-  finalAttrs:
-  {
-    pname = "netdata";
-    version = "2.10.3";
-
-    src = fetchFromGitHub {
-      owner = "netdata";
-      repo = "netdata";
-      rev = "v${finalAttrs.version}";
-      hash = "sha256-ryX+C3zuY7vONPeB4ocXDPttU5aSYbj1ThTosCSxmys=";
-      fetchSubmodules = true;
-    };
-
-    strictDeps = true;
-
-    nativeBuildInputs = [
-      bison
-      cmake
-      flex
-      go
-      makeWrapper
-      ninja
-      pkg-config
-    ]
-    ++ lib.optionals withCups [ cups.dev ]
-    ++ lib.optionals (withOtel || withSystemdJournal) [
-      cargo
-      corrosion
-      rustc
-      rustPlatform.cargoSetupHook
-    ];
-
-    # bash is only used to rewrite shebangs
-    buildInputs = [
-      bash
-      curl
-      jemalloc
-      json_c
-      libuv
-      libyaml
-      lz4
-      protobuf
-      zlib
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      libossp_uuid
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      libcap
-      libuuid
-      lm_sensors
-    ]
-    ++ lib.optionals withConnPrometheus [ snappy ]
-    ++ lib.optionals withConnPubSub [
-      google-cloud-cpp
-      grpc
-    ]
-    ++ lib.optionals withCups [ cups ]
-    ++ lib.optionals withEbpf [
-      libbpf
-      libelf
-    ]
-    ++ lib.optionals withIpmi [ freeipmi ]
-    ++ lib.optionals withLibbacktrace [ libbacktrace ]
-    ++ lib.optionals withNetfilter [
-      libmnl
-      libnetfilter_acct
-    ]
-    ++ lib.optionals withSsl [ openssl ]
-    ++ lib.optionals (withSystemdJournal || withSystemdUnits) [ systemd ];
-
-    patches = [
-      # Allow ndsudo to use non-hardcoded `PATH`
-      # See https://github.com/netdata/netdata/pull/17377#issuecomment-2183017868
-      #     https://github.com/netdata/netdata/security/advisories/GHSA-pmhq-4cxq-wj93
-      ./ndsudo-fix-path.patch
-
-      ./disable-binary-permission-check.patch
-
-      ./use-local-corrosion.patch
-      ./use-local-libbacktrace.patch
-    ]
-    ++ lib.optional withCloudUi (
-      replaceVars ./dashboard-v3-add.patch {
-        # FIXME web.archive.org link can be replace once https://github.com/netdata/netdata-cloud/issues/1081 resolved
-        # last update 12/10/2025 21:25:17
-        dashboardPath = fetchzip {
-          # The `if_` suffix is intentional, with out it the hash will vary depending on the region
-          url = "https://web.archive.org/web/20251210212517if_/https://app.netdata.cloud/agent.tar.gz";
-          hash = "sha256-8ovYkvt324l6f0YT6wTG+Y2u7VaVqotAdssnNTtHIEk=";
-        };
-      }
-    );
-
-    # Guard against unused build-time development inputs in closure. Without
-    # the ./skip-CONFIGURE_COMMAND.patch patch the closure retains inputs up
-    # to bootstrap tools:
-    #   https://github.com/NixOS/nixpkgs/pull/175719
-    # We pick zlib.dev as a simple canary package with pkg-config input.
-    disallowedReferences = lib.optional (!withDebug) zlib.dev;
-
-    donStrip = withDebug || withLibbacktrace;
-    env.NIX_CFLAGS_COMPILE = lib.optionalString withDebug "-O1 -ggdb -DNETDATA_INTERNAL_CHECKS=1";
-
-    postInstall = ''
-      # Relocate one folder above.
-      mv $out/usr/* $out/
-    ''
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
-      # rename this plugin so netdata will look for setuid wrapper
-      mv $out/libexec/netdata/plugins.d/apps.plugin \
-        $out/libexec/netdata/plugins.d/apps.plugin.org
-      mv $out/libexec/netdata/plugins.d/cgroup-network \
-        $out/libexec/netdata/plugins.d/cgroup-network.org
-      mv $out/libexec/netdata/plugins.d/perf.plugin \
-        $out/libexec/netdata/plugins.d/perf.plugin.org
-      mv $out/libexec/netdata/plugins.d/slabinfo.plugin \
-        $out/libexec/netdata/plugins.d/slabinfo.plugin.org
-      mv $out/libexec/netdata/plugins.d/debugfs.plugin \
-        $out/libexec/netdata/plugins.d/debugfs.plugin.org
-      ${lib.optionalString withIpmi ''
-        mv $out/libexec/netdata/plugins.d/freeipmi.plugin \
-          $out/libexec/netdata/plugins.d/freeipmi.plugin.org
-      ''}
-      ${lib.optionalString withNdsudo ''
-        mv $out/libexec/netdata/plugins.d/ndsudo \
-          $out/libexec/netdata/plugins.d/ndsudo.org
-
-        ln -s /var/lib/netdata/ndsudo/ndsudo $out/libexec/netdata/plugins.d/ndsudo
-      ''}
-      ${lib.optionalString withNetworkViewer ''
-        mv $out/libexec/netdata/plugins.d/network-viewer.plugin \
-          $out/libexec/netdata/plugins.d/network-viewer.plugin.org
-      ''}
-      ${lib.optionalString withOtel ''
-        mv $out/libexec/netdata/plugins.d/otel-plugin \
-          $out/libexec/netdata/plugins.d/otel-plugin.org
-      ''}
-      ${lib.optionalString withSystemdJournal ''
-        mv $out/libexec/netdata/plugins.d/systemd-journal.plugin \
-          $out/libexec/netdata/plugins.d/systemd-journal.plugin.org
-      ''}
-      ${lib.optionalString withSystemdUnits ''
-        mv $out/libexec/netdata/plugins.d/systemd-units.plugin \
-          $out/libexec/netdata/plugins.d/systemd-units.plugin.org
-      ''}
-    '';
-
-    preConfigure = ''
-      ${lib.optionalString (withOtel || withSystemdJournal) ''
-        export CMAKE_PREFIX_PATH="${corrosion}:$CMAKE_PREFIX_PATH"
-      ''}
-
-      export GOCACHE=$TMPDIR/go-cache
-      export GOPATH=$TMPDIR/go
-      export GOSUMDB=off
-
-      substituteInPlace packaging/cmake/Modules/NetdataGoTools.cmake \
-        --replace-fail \
-          'GOPROXY=https://proxy.golang.org' \
-          'GOPROXY=file://${finalAttrs.passthru.netdata-go-modules},file://${finalAttrs.passthru.nd-mcp}'
-
-      # Prevent the path to be caught into the Nix store path.
-      substituteInPlace CMakeLists.txt \
-        --replace-fail 'set(CACHE_DIR "''${NETDATA_RUNTIME_PREFIX}/var/cache/netdata")' 'set(CACHE_DIR "/var/cache/netdata")' \
-        --replace-fail 'set(CONFIG_DIR "''${NETDATA_RUNTIME_PREFIX}/etc/netdata")' 'set(CONFIG_DIR "/etc/netdata")' \
-        --replace-fail 'set(LIBCONFIG_DIR "''${NETDATA_RUNTIME_PREFIX}/usr/lib/netdata/conf.d")' 'set(LIBCONFIG_DIR "${placeholder "out"}/share/netdata/conf.d")' \
-        --replace-fail 'set(LOG_DIR "''${NETDATA_RUNTIME_PREFIX}/var/log/netdata")' 'set(LOG_DIR "/var/log/netdata")' \
-        --replace-fail 'set(PLUGINS_DIR "''${NETDATA_RUNTIME_PREFIX}/usr/libexec/netdata/plugins.d")' 'set(PLUGINS_DIR "${placeholder "out"}/libexec/netdata/plugins.d")' \
-        --replace-fail 'set(VARLIB_DIR "''${NETDATA_RUNTIME_PREFIX}/var/lib/netdata")' 'set(VARLIB_DIR "/var/lib/netdata")' \
-        --replace-fail 'set(pkglibexecdir_POST "''${NETDATA_RUNTIME_PREFIX}/usr/libexec/netdata")' 'set(pkglibexecdir_POST "${placeholder "out"}/libexec/netdata")' \
-        --replace-fail 'set(localstatedir_POST "''${NETDATA_RUNTIME_PREFIX}/var")' 'set(localstatedir_POST "/var")' \
-        --replace-fail 'set(BINDIR usr/sbin)' 'set(BINDIR "bin")' \
-        --replace-fail 'set(BUILD_INFO_CMAKE_CACHE_ARCHIVE_PATH "usr/share/netdata")' 'set(BUILD_INFO_CMAKE_CACHE_ARCHIVE_PATH "${placeholder "out"}/share/netdata")'
-    '';
-
-    cmakeFlags = [
-      "-DWEB_DIR=share/netdata/web"
-      (lib.cmakeBool "ENABLE_DASHBOARD" withCloudUi)
-      (lib.cmakeBool "ENABLE_DBENGINE" withDBengine)
-      (lib.cmakeBool "ENABLE_EXPORTER_PROMETHEUS_REMOTE_WRITE" withConnPrometheus)
-      (lib.cmakeBool "ENABLE_JEMALLOC" true)
-      (lib.cmakeBool "ENABLE_LIBBACKTRACE" withLibbacktrace)
-      (lib.cmakeBool "ENABLE_ML" withML)
-      (lib.cmakeBool "ENABLE_NETDATA_JOURNAL_FILE_READER" withSystemdJournal)
-      (lib.cmakeBool "ENABLE_PLUGIN_CUPS" withCups)
-      (lib.cmakeBool "ENABLE_PLUGIN_EBPF" withEbpf)
-      (lib.cmakeBool "ENABLE_PLUGIN_FREEIPMI" withIpmi)
-      (lib.cmakeBool "ENABLE_PLUGIN_NETWORK_VIEWER" withNetworkViewer)
-      (lib.cmakeBool "ENABLE_PLUGIN_OTEL_SIGNAL_VIEWER" withOtel)
-      (lib.cmakeBool "ENABLE_PLUGIN_OTEL" withOtel)
-      (lib.cmakeBool "ENABLE_PLUGIN_SYSTEMD_JOURNAL" withSystemdJournal)
-      (lib.cmakeBool "ENABLE_PLUGIN_SYSTEMD_UNITS" withSystemdUnits)
-      (lib.cmakeBool "ENABLE_PLUGIN_XENSTAT" false)
-      # Suggested by upstream.
-      "-G Ninja"
-    ]
-    ++ lib.optional withML "-DNETDATA_DLIB_SOURCE_PATH=${dlib.src}";
-
-    postFixup = ''
-      wrapProgram $out/bin/netdata-claim.sh --prefix PATH : ${lib.makeBinPath [ openssl ]}
-      wrapProgram $out/libexec/netdata/plugins.d/cgroup-network-helper.sh --prefix PATH : ${lib.makeBinPath [ bash ]}
-      wrapProgram $out/bin/netdatacli --set NETDATA_PIPENAME /run/netdata/ipc
-      ${lib.optionalString stdenv.hostPlatform.isLinux ''
-        substituteInPlace $out/lib/netdata/conf.d/go.d/sensors.conf --replace-fail '/usr/bin/sensors' '${lm_sensors}/bin/sensors'
-      ''}
-
-      # Time to cleanup the output directory.
-      cp $out/etc/netdata/edit-config $out/bin/netdata-edit-config
-      mv $out/lib/netdata/conf.d $out/share/netdata/conf.d
-      rm -rf $out/{var,usr,etc}
-    '';
-
-    enableParallelBuilding = true;
-
-    passthru = {
-      nd-mcp =
-        (buildGoModule {
-          pname = "${finalAttrs.pname}-nd-mcp";
-          inherit (finalAttrs) version src;
-
-          sourceRoot = "${finalAttrs.src.name}/src/web/mcp/bridges/stdio-golang";
-
-          vendorHash = "sha256-jyCTp52Dc2IuRwzGT+sHFljO30oqAMfe3xVdEpV+R2c=";
-          proxyVendor = true;
-          doCheck = false;
-
-          subPackages = [ "." ];
-
-          ldflags = [
-            "-s"
-            "-w"
-          ];
-
-          meta = finalAttrs.meta // {
-            description = "Netdata Model Context Protocol (MCP) Integration";
-            license = lib.licenses.gpl3Only;
-          };
-        }).goModules;
-
-      netdata-go-modules =
-        (buildGoModule {
-          pname = "${finalAttrs.pname}-go-plugins";
-          inherit (finalAttrs) version src;
-
-          sourceRoot = "${finalAttrs.src.name}/src/go/plugin/go.d";
-
-          vendorHash = "sha256-HRe1bcVIQVzwPZnGlAK5A8AO1VTcjFajkPwBVdl4UIA=";
-          proxyVendor = true;
-          doCheck = false;
-
-          ldflags = [
-            "-s"
-            "-w"
-            "-X main.version=${finalAttrs.version}"
-          ];
-
-          meta = finalAttrs.meta // {
-            description = "Netdata orchestrator for data collection modules written in Go";
-            mainProgram = "godplugin";
-            license = lib.licenses.gpl3Only;
-          };
-        }).goModules;
-
-      inherit
-        withIpmi
-        withNdsudo
-        withNetworkViewer
-        withOtel
-        withSystemdJournal
-        ;
-
-      tests.netdata = nixosTests.netdata;
-    };
-
-    meta = {
-      broken = stdenv.buildPlatform != stdenv.hostPlatform || withEbpf;
-      description = "Real-time performance monitoring tool";
-      homepage = "https://www.netdata.cloud/";
-      changelog = "https://github.com/netdata/netdata/releases/tag/v${finalAttrs.version}";
-      license = [ lib.licenses.gpl3Plus ] ++ lib.optionals withCloudUi [ lib.licenses.ncul1 ];
-      mainProgram = "netdata";
-      platforms = lib.platforms.unix;
-      maintainers = with lib.maintainers; [
-        mkg20001
-        rhoriguchi
-      ];
-    };
-  }
-  // lib.optionalAttrs (withOtel || withSystemdJournal) {
-    cargoDeps = symlinkJoin {
-      name = "cargo-vendor-dir";
-      paths = [
-        (rustPlatform.fetchCargoVendor {
-          inherit (finalAttrs)
-            pname
-            version
-            src
-            cargoRoot
-            ;
-          hash = "sha256-mxFpT95e+NMqjJOIRqM+yKHGQHfpWmIFHqFNiiiqXOY=";
-        })
-        (rustPlatform.fetchCargoVendor {
-          pname = "${finalAttrs.pname}-nd-jf";
-          inherit (finalAttrs) version src;
-          cargoRoot = "${finalAttrs.cargoRoot}/jf";
-          hash = "sha256-6spr8WRt2G6tzaUQACxIcVMoDNKOFTg6rSPEOihMgLE=";
-        })
-      ];
-    };
-    cargoRoot = "src/crates";
-  }
-)
diff --git a/pkgs/tools/system/netdata/disable-binary-permission-check.patch b/pkgs/tools/system/netdata/disable-binary-permission-check.patch
deleted file mode 100644
index d28185f0e644..000000000000
--- a/pkgs/tools/system/netdata/disable-binary-permission-check.patch
+++ /dev/null
@@ -1,56 +0,0 @@
-diff --git a/src/go/plugin/go.d/pkg/pathvalidate/validate_unix.go b/src/go/plugin/go.d/pkg/pathvalidate/validate_unix.go
-index fae97e7be..153999fa3 100644
---- a/src/go/plugin/go.d/pkg/pathvalidate/validate_unix.go
-+++ b/src/go/plugin/go.d/pkg/pathvalidate/validate_unix.go
-@@ -8,6 +8,7 @@ import (
- 	"fmt"
- 	"os"
- 	"path/filepath"
-+	"strings"
- 	"syscall"
- )
- 
-@@ -42,13 +43,15 @@ func ValidateBinaryPath(path string) (string, error) {
- 	if !ok {
- 		return "", fmt.Errorf("unable to get file stat information for %s", absPath)
- 	}
--	if fileStat.Uid != 0 {
--		return "", fmt.Errorf("binary at %s must be owned by root (current uid: %d)", absPath, fileStat.Uid)
--	}
-+	if !strings.HasPrefix(absPath, "/nix/store/") {
-+		if fileStat.Uid != 0 {
-+			return "", fmt.Errorf("binary at %s must be owned by root (current uid: %d)", absPath, fileStat.Uid)
-+		}
- 
--	if perm := fileInfo.Mode().Perm(); perm&0022 != 0 {
--		return "", fmt.Errorf("binary at %s must not be writable by group/others (current permissions: %s / %04o)",
--			absPath, fileInfo.Mode().String(), perm)
-+		if perm := fileInfo.Mode().Perm(); perm&0022 != 0 {
-+			return "", fmt.Errorf("binary at %s must not be writable by group/others (current permissions: %s / %04o)",
-+				absPath, fileInfo.Mode().String(), perm)
-+		}
- 	}
- 
- 	// Step 6: Check executable bit
-@@ -67,13 +70,15 @@ func ValidateBinaryPath(path string) (string, error) {
- 		if !ok {
- 			return "", fmt.Errorf("unable to get directory stat information for %s", dir)
- 		}
--		if dirStat.Uid != 0 {
--			return "", fmt.Errorf("directory %s must be owned by root (current uid: %d)", dir, dirStat.Uid)
--		}
-+		if !strings.HasPrefix(dir, "/nix/store") {
-+			if dirStat.Uid != 0 {
-+				return "", fmt.Errorf("directory %s must be owned by root (current uid: %d)", dir, dirStat.Uid)
-+			}
- 
--		if perm := dirInfo.Mode().Perm(); perm&0022 != 0 {
--			return "", fmt.Errorf("directory %s must not be writable by group/others (current permissions: %s / %04o)",
--				dir, dirInfo.Mode().String(), perm)
-+			if perm := dirInfo.Mode().Perm(); perm&0022 != 0 {
-+				return "", fmt.Errorf("directory %s must not be writable by group/others (current permissions: %s / %04o)",
-+					dir, dirInfo.Mode().String(), perm)
-+			}
- 		}
- 
- 		if dir == filepath.Dir(dir) {
diff --git a/pkgs/tools/system/netdata/ndsudo-fix-path.patch b/pkgs/tools/system/netdata/ndsudo-fix-path.patch
deleted file mode 100644
index a85a7369fefd..000000000000
--- a/pkgs/tools/system/netdata/ndsudo-fix-path.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-# See https://github.com/netdata/netdata/pull/17377#issuecomment-2183017868
-#     https://github.com/netdata/netdata/security/advisories/GHSA-pmhq-4cxq-wj93
-
-diff --git a/src/collectors/utils/ndsudo.c b/src/collectors/utils/ndsudo.c
-index d53ca9f28..b42a121bf 100644
---- a/src/collectors/utils/ndsudo.c
-+++ b/src/collectors/utils/ndsudo.c
-@@ -357,9 +357,9 @@ int main(int argc, char *argv[]) {
-         return 3;
-     }
-
--    char new_path[] = "PATH=/bin:/sbin:/usr/bin:/usr/sbin:/usr/local/bin:/usr/local/sbin";
-+    char new_path[] = "PATH=/var/lib/netdata/ndsudo/runtime-dependencies";
-     putenv(new_path);
-
-     setuid(0);
-     setgid(0);
-     setegid(0);
diff --git a/pkgs/tools/system/netdata/use-local-corrosion.patch b/pkgs/tools/system/netdata/use-local-corrosion.patch
deleted file mode 100644
index f9e8fea075db..000000000000
--- a/pkgs/tools/system/netdata/use-local-corrosion.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 3fa051e07..7dffb90aa 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -195,13 +195,7 @@ cmake_dependent_option(ENABLE_NETDATA_JOURNAL_FILE_READER "Enable netdata's jour
-
- # Setup Rust/Corrosion for plugins that need it
- if(ENABLE_NETDATA_JOURNAL_FILE_READER OR ENABLE_PLUGIN_OTEL OR ENABLE_PLUGIN_OTEL_SIGNAL_VIEWER)
--    include(FetchContent)
--    FetchContent_Declare(
--        Corrosion
--        GIT_REPOSITORY https://github.com/netdata/corrosion.git
--        GIT_TAG f3b91559efca32c6b54837866ef35ba98ff5b2ca # stable/v0.5
--    )
--    FetchContent_MakeAvailable(Corrosion)
-+    find_package(Corrosion REQUIRED)
-
-     if(ENABLE_NETDATA_JOURNAL_FILE_READER)
-         corrosion_import_crate(MANIFEST_PATH src/crates/jf/Cargo.toml
diff --git a/pkgs/tools/system/netdata/use-local-libbacktrace.patch b/pkgs/tools/system/netdata/use-local-libbacktrace.patch
deleted file mode 100644
index 77d4facd92ad..000000000000
--- a/pkgs/tools/system/netdata/use-local-libbacktrace.patch
+++ /dev/null
@@ -1,34 +0,0 @@
---- a/CMakeLists.txt	2025-03-29 00:48:23.397111607 +0100
-+++ b/CMakeLists.txt	2025-03-29 00:45:42.296199537 +0100
-@@ -501,10 +501,6 @@
-     message(STATUS "Added compiler and linker flags for better stack trace support")
- endif()
-
--if(ENABLE_LIBBACKTRACE)
--    netdata_bundle_libbacktrace()
--endif()
--
- #
- # check source compilation
- #
-@@ -2183,8 +2179,10 @@
-         "$<$<BOOL:${LINK_LIBM}>:m>"
-         "${SYSTEMD_LDFLAGS}")
-
--if(HAVE_LIBBACKTRACE)
--    netdata_add_libbacktrace_to_target(libnetdata)
-+if(ENABLE_LIBBACKTRACE AND HAVE_LIBBACKTRACE)
-+    target_link_libraries(libnetdata ${LIBBACKTRACE_LIBRARIES})
-+    target_include_directories(libnetdata PUBLIC ${LIBBACKTRACE_INCLUDE_DIRS})
-+    target_compile_options(libnetdata PUBLIC ${LIBBACKTRACE_CFLAGS_OTHER})
- endif()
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 87568fc9e2e2..36e4f451ece3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2580,9 +2580,6 @@ with pkgs;
     )
   );
 
-  netdata = callPackage ../tools/system/netdata {
-    protobuf = protobuf_21;
-  };
   netdataCloud = netdata.override {
     withCloudUi = true;
   };
