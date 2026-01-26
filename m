From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/influxdb: migrate to RFC42-style `settings` option
Date: Mon, 26 Jan 2026 21:23:27 +0000
Message-ID: <484156.patch.c48194bb3e5e@nixpkgs.nixlore.dev>
In-Reply-To: <484156@nixpkgs.nixlore.dev>
References: <484156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484156/commits/c48194bb3e5e8d02a575ae53243a016511092701
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/influxdb.nix | 227 +++++++++---------
 1 file changed, 120 insertions(+), 107 deletions(-)

diff --git a/nixos/modules/services/databases/influxdb.nix b/nixos/modules/services/databases/influxdb.nix
index 0161208d9af0..6af19beedf70 100644
--- a/nixos/modules/services/databases/influxdb.nix
+++ b/nixos/modules/services/databases/influxdb.nix
@@ -7,106 +7,7 @@
 let
   cfg = config.services.influxdb;
 
-  configOptions = lib.recursiveUpdate {
-    meta = {
-      bind-address = ":8088";
-      commit-timeout = "50ms";
-      dir = "${cfg.dataDir}/meta";
-      election-timeout = "1s";
-      heartbeat-timeout = "1s";
-      hostname = "localhost";
-      leader-lease-timeout = "500ms";
-      retention-autocreate = true;
-    };
-
-    data = {
-      dir = "${cfg.dataDir}/data";
-      wal-dir = "${cfg.dataDir}/wal";
-      max-wal-size = 104857600;
-      wal-enable-logging = true;
-      wal-flush-interval = "10m";
-      wal-partition-flush-delay = "2s";
-    };
-
-    cluster = {
-      shard-writer-timeout = "5s";
-      write-timeout = "5s";
-    };
-
-    retention = {
-      enabled = true;
-      check-interval = "30m";
-    };
-
-    http = {
-      enabled = true;
-      auth-enabled = false;
-      bind-address = ":8086";
-      https-enabled = false;
-      log-enabled = true;
-      pprof-enabled = false;
-      write-tracing = false;
-    };
-
-    monitor = {
-      store-enabled = false;
-      store-database = "_internal";
-      store-interval = "10s";
-    };
-
-    admin = {
-      enabled = true;
-      bind-address = ":8083";
-      https-enabled = false;
-    };
-
-    graphite = [
-      {
-        enabled = false;
-      }
-    ];
-
-    udp = [
-      {
-        enabled = false;
-      }
-    ];
-
-    collectd = [
-      {
-        enabled = false;
-        typesdb = "${pkgs.collectd-data}/share/collectd/types.db";
-        database = "collectd_db";
-        bind-address = ":25826";
-      }
-    ];
-
-    opentsdb = [
-      {
-        enabled = false;
-      }
-    ];
-
-    continuous_queries = {
-      enabled = true;
-      log-enabled = true;
-      recompute-previous-n = 2;
-      recompute-no-older-than = "10m";
-      compute-runs-per-interval = 10;
-      compute-no-more-than = "2m";
-    };
-
-    hinted-handoff = {
-      enabled = true;
-      dir = "${cfg.dataDir}/hh";
-      max-size = 1073741824;
-      max-age = "168h";
-      retry-rate-limit = 0;
-      retry-interval = "1s";
-    };
-  } cfg.extraConfig;
-
-  configFile = (pkgs.formats.toml { }).generate "config.toml" configOptions;
+  settingsFormat = pkgs.formats.toml { };
 in
 {
 
@@ -142,10 +43,116 @@ in
         type = lib.types.path;
       };
 
-      extraConfig = lib.mkOption {
+      settings = lib.mkOption {
         default = { };
         description = "Extra configuration options for influxdb";
-        type = lib.types.attrs;
+        type = lib.types.submodule {
+          freeformType = settingsFormat.type;
+          config =
+            let
+              mkAllOptionDefault = lib.mapAttrs (n: lib.mkOptionDefault);
+            in
+            {
+              meta = mkAllOptionDefault {
+                bind-address = ":8088";
+                commit-timeout = "50ms";
+                dir = "${cfg.dataDir}/meta";
+                election-timeout = "1s";
+                heartbeat-timeout = "1s";
+                hostname = "localhost";
+                leader-lease-timeout = "500ms";
+                retention-autocreate = true;
+              };
+
+              data = mkAllOptionDefault {
+                dir = "${cfg.dataDir}/data";
+                wal-dir = "${cfg.dataDir}/wal";
+                max-wal-size = 104857600;
+                wal-enable-logging = true;
+                wal-flush-interval = "10m";
+                wal-partition-flush-delay = "2s";
+              };
+
+              cluster = mkAllOptionDefault {
+                shard-writer-timeout = "5s";
+                write-timeout = "5s";
+              };
+
+              retention = mkAllOptionDefault {
+                enabled = true;
+                check-interval = "30m";
+              };
+
+              http = mkAllOptionDefault {
+                enabled = true;
+                auth-enabled = false;
+                bind-address = ":8086";
+                https-enabled = false;
+                log-enabled = true;
+                pprof-enabled = false;
+                write-tracing = false;
+              };
+
+              monitor = mkAllOptionDefault {
+                store-enabled = false;
+                store-database = "_internal";
+                store-interval = "10s";
+              };
+
+              admin = mkAllOptionDefault {
+                enabled = true;
+                bind-address = ":8083";
+                https-enabled = false;
+              };
+
+              # We can't make lists sensibly overrideable, so you have to override
+              # them whole
+              graphite = lib.mkOptionDefault [
+                {
+                  enabled = false;
+                }
+              ];
+
+              udp = lib.mkOptionDefault [
+                {
+                  enabled = false;
+                }
+              ];
+
+              collectd = lib.mkOptionDefault [
+                {
+                  enabled = false;
+                  typesdb = "${pkgs.collectd-data}/share/collectd/types.db";
+                  database = "collectd_db";
+                  bind-address = ":25826";
+                }
+              ];
+
+              opentsdb = lib.mkOptionDefault [
+                {
+                  enabled = false;
+                }
+              ];
+
+              continuous_queries = mkAllOptionDefault {
+                enabled = true;
+                log-enabled = true;
+                recompute-previous-n = 2;
+                recompute-no-older-than = "10m";
+                compute-runs-per-interval = 10;
+                compute-no-more-than = "2m";
+              };
+
+              hinted-handoff = mkAllOptionDefault {
+                enabled = true;
+                dir = "${cfg.dataDir}/hh";
+                max-size = 1073741824;
+                max-age = "168h";
+                retry-rate-limit = 0;
+                retry-interval = "1s";
+              };
+            };
+        };
       };
     };
   };
@@ -163,17 +170,16 @@ in
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
       serviceConfig = {
-        ExecStart = ''${cfg.package}/bin/influxd -config "${configFile}"'';
+        ExecStart = ''${cfg.package}/bin/influxd -config "${settingsFormat.generate "config.toml" cfg.settings}"'';
         User = cfg.user;
         Group = cfg.group;
         Restart = "on-failure";
       };
       postStart =
         let
-          scheme = if configOptions.http.https-enabled then "-k https" else "http";
-          bindAddr = (ba: if lib.hasPrefix ":" ba then "127.0.0.1${ba}" else "${ba}") (
-            toString configOptions.http.bind-address
-          );
+          scheme = if cfg.settings.http.https-enabled or false then "-k https" else "http";
+          inherit (cfg.settings.http) bind-address;
+          bindAddr = if lib.hasPrefix ":" bind-address then "127.0.0.1${bind-address}" else bind-address;
         in
         lib.mkBefore ''
           until ${pkgs.curl.bin}/bin/curl -s -o /dev/null ${scheme}://${bindAddr}/ping; do
@@ -195,4 +201,11 @@ in
     };
   };
 
+  imports = [
+    # FIXME remove after 26.11
+    (lib.mkRenamedOptionModule
+      [ "services" "influxdb" "extraConfig" ]
+      [ "services" "influxdb" "settings" ]
+    )
+  ];
 }
