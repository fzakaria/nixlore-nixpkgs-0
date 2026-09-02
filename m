From: =?utf-8?q?Stefan_N=C3=BCrnberger?= <stefan.nuernberger@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netdata: fix SNMP build using public GOPROXY
Date: Wed, 02 Sep 2026 18:00:23 +0000
Message-ID: <559221.patch.a7d1fbd5183d@nixpkgs.nixlore.dev>
In-Reply-To: <559221@nixpkgs.nixlore.dev>
References: <559221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559221/commits/a7d1fbd5183d6219009e5af11059112d729ed094
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/netdata/default.nix | 67 ++++++++++++++-------------
 1 file changed, 34 insertions(+), 33 deletions(-)

diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index 5cc8a44cd4b7..892cc036ebed 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -215,39 +215,40 @@ stdenv.mkDerivation (
       ''}
     '';
 
-    preConfigure = ''
-      ${lib.optionalString (withNetflow || withOtel || withSystemdJournal) ''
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
-          'GOPROXY=${
-            lib.concatStringsSep "," (
-              [ "file://${finalAttrs.passthru.netdata-go-modules}" ]
-              ++ lib.optional withNdMcp "file://${finalAttrs.passthru.nd-mcp}"
-            )
-          }'
-
-      # Prevent the path to be caught into the Nix store path.
-      substituteInPlace CMakeLists.txt \
-        --replace-fail 'set(CACHE_DIR "''${NETDATA_RUNTIME_PREFIX}/var/cache/netdata")' 'set(CACHE_DIR "/var/cache/netdata")' \
-        --replace-fail 'set(CONFIG_DIR "''${NETDATA_RUNTIME_PREFIX}/etc/netdata")' 'set(CONFIG_DIR "/etc/netdata")' \
-        --replace-fail 'set(LIBCONFIG_DIR "''${NETDATA_RUNTIME_PREFIX}/usr/lib/netdata/conf.d")' 'set(LIBCONFIG_DIR "${placeholder "out"}/share/netdata/conf.d")' \
-        --replace-fail 'set(LOG_DIR "''${NETDATA_RUNTIME_PREFIX}/var/log/netdata")' 'set(LOG_DIR "/var/log/netdata")' \
-        --replace-fail 'set(PLUGINS_DIR "''${NETDATA_RUNTIME_PREFIX}/usr/libexec/netdata/plugins.d")' 'set(PLUGINS_DIR "${placeholder "out"}/libexec/netdata/plugins.d")' \
-        --replace-fail 'set(STOCK_DATA_DIR "''${NETDATA_RUNTIME_PREFIX}/''${STOCK_DATA_DEST}")' 'set(STOCK_DATA_DIR "${placeholder "out"}/share/netdata")' \
-        --replace-fail 'set(VARLIB_DIR "''${NETDATA_RUNTIME_PREFIX}/var/lib/netdata")' 'set(VARLIB_DIR "/var/lib/netdata")' \
-        --replace-fail 'set(pkglibexecdir_POST "''${NETDATA_RUNTIME_PREFIX}/usr/libexec/netdata")' 'set(pkglibexecdir_POST "${placeholder "out"}/libexec/netdata")' \
-        --replace-fail 'set(localstatedir_POST "''${NETDATA_RUNTIME_PREFIX}/var")' 'set(localstatedir_POST "/var")' \
-        --replace-fail 'set(BINDIR usr/sbin)' 'set(BINDIR "bin")' \
-        --replace-fail 'set(BUILD_INFO_CMAKE_CACHE_ARCHIVE_PATH "usr/share/netdata")' 'set(BUILD_INFO_CMAKE_CACHE_ARCHIVE_PATH "${placeholder "out"}/share/netdata")'
-    '';
+    preConfigure =
+      let
+        LOCAL_GOPROXY = lib.concatStringsSep "," (
+          [ "file://${finalAttrs.passthru.netdata-go-modules}" ]
+          ++ lib.optional withNdMcp "file://${finalAttrs.passthru.nd-mcp}"
+        );
+      in
+      ''
+        ${lib.optionalString (withNetflow || withOtel || withSystemdJournal) ''
+          export CMAKE_PREFIX_PATH="${corrosion}:$CMAKE_PREFIX_PATH"
+        ''}
+
+        export GOCACHE=$TMPDIR/go-cache
+        export GOPATH=$TMPDIR/go
+        export GOSUMDB=off
+
+        substituteInPlace packaging/cmake/Modules/NetdataGoTools.cmake \
+          --replace-fail 'GOPROXY=https://proxy.golang.org' 'GOPROXY=${LOCAL_GOPROXY}'
+
+        # Prevent the path to be caught into the Nix store path.
+        substituteInPlace CMakeLists.txt \
+          --replace-fail 'GOPROXY=https://proxy.golang.org' 'GOPROXY=${LOCAL_GOPROXY}' \
+          --replace-fail 'set(CACHE_DIR "''${NETDATA_RUNTIME_PREFIX}/var/cache/netdata")' 'set(CACHE_DIR "/var/cache/netdata")' \
+          --replace-fail 'set(CONFIG_DIR "''${NETDATA_RUNTIME_PREFIX}/etc/netdata")' 'set(CONFIG_DIR "/etc/netdata")' \
+          --replace-fail 'set(LIBCONFIG_DIR "''${NETDATA_RUNTIME_PREFIX}/usr/lib/netdata/conf.d")' 'set(LIBCONFIG_DIR "${placeholder "out"}/share/netdata/conf.d")' \
+          --replace-fail 'set(LOG_DIR "''${NETDATA_RUNTIME_PREFIX}/var/log/netdata")' 'set(LOG_DIR "/var/log/netdata")' \
+          --replace-fail 'set(PLUGINS_DIR "''${NETDATA_RUNTIME_PREFIX}/usr/libexec/netdata/plugins.d")' 'set(PLUGINS_DIR "${placeholder "out"}/libexec/netdata/plugins.d")' \
+          --replace-fail 'set(STOCK_DATA_DIR "''${NETDATA_RUNTIME_PREFIX}/''${STOCK_DATA_DEST}")' 'set(STOCK_DATA_DIR "${placeholder "out"}/share/netdata")' \
+          --replace-fail 'set(VARLIB_DIR "''${NETDATA_RUNTIME_PREFIX}/var/lib/netdata")' 'set(VARLIB_DIR "/var/lib/netdata")' \
+          --replace-fail 'set(pkglibexecdir_POST "''${NETDATA_RUNTIME_PREFIX}/usr/libexec/netdata")' 'set(pkglibexecdir_POST "${placeholder "out"}/libexec/netdata")' \
+          --replace-fail 'set(localstatedir_POST "''${NETDATA_RUNTIME_PREFIX}/var")' 'set(localstatedir_POST "/var")' \
+          --replace-fail 'set(BINDIR usr/sbin)' 'set(BINDIR "bin")' \
+          --replace-fail 'set(BUILD_INFO_CMAKE_CACHE_ARCHIVE_PATH "usr/share/netdata")' 'set(BUILD_INFO_CMAKE_CACHE_ARCHIVE_PATH "${placeholder "out"}/share/netdata")'
+      '';
 
     cmakeFlags = [
       "-DWEB_DIR=share/netdata/web"
