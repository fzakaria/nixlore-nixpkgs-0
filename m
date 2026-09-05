From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos.prefect: module fixes
Date: Sat, 05 Sep 2026 10:44:59 +0000
Message-ID: <560155.patch.03e16a86c573@nixpkgs.nixlore.dev>
In-Reply-To: <560155@nixpkgs.nixlore.dev>
References: <560155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560155/commits/03e16a86c57300a354fa51c8a7004ac6c43e37a1
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/scheduling/prefect.nix | 144 ++++++++++--------
 nixos/tests/prefect.nix                       |  67 +++++++-
 2 files changed, 142 insertions(+), 69 deletions(-)

diff --git a/nixos/modules/services/scheduling/prefect.nix b/nixos/modules/services/scheduling/prefect.nix
index 42089dd56dcb..c68d5bed3cc0 100644
--- a/nixos/modules/services/scheduling/prefect.nix
+++ b/nixos/modules/services/scheduling/prefect.nix
@@ -18,6 +18,47 @@ let
     port
     ;
 
+  # `host` is a bind address, and 0.0.0.0 means "every interface" to bind(2)
+  # but nothing at all to connect(2). Workers run beside the server, so they
+  # dial it directly rather than going back out through `baseUrl` - a reverse
+  # proxy that may terminate TLS, require auth, or simply not be up yet.
+  localHost = if cfg.host == "0.0.0.0" then "127.0.0.1" else cfg.host;
+
+  # Prefect builds the SQLAlchemy URL itself from these discrete settings, so
+  # the password never has to be interpolated into a string that would land in
+  # the store. It arrives separately as PREFECT_SERVER_DATABASE_PASSWORD, from
+  # `databasePasswordFile`.
+  postgresEnvironment = [
+    "PREFECT_SERVER_DATABASE_DRIVER=postgresql+asyncpg"
+    "PREFECT_SERVER_DATABASE_HOST=${cfg.databaseHost}"
+    "PREFECT_SERVER_DATABASE_PORT=${cfg.databasePort}"
+    "PREFECT_SERVER_DATABASE_NAME=${cfg.databaseName}"
+    "PREFECT_SERVER_DATABASE_USER=${cfg.databaseUser}"
+  ];
+
+  # Identical for the server and every worker, so it is written once.
+  hardening = {
+    DynamicUser = true;
+    ProtectSystem = "strict";
+    ProtectHome = true;
+    PrivateTmp = true;
+    NoNewPrivileges = true;
+    MemoryDenyWriteExecute = true;
+    LockPersonality = true;
+    CapabilityBoundingSet = [ ];
+    AmbientCapabilities = [ ];
+    RestrictSUIDSGID = true;
+    RestrictAddressFamilies = [
+      "AF_INET"
+      "AF_INET6"
+      "AF_UNIX"
+    ];
+    ProtectKernelTunables = true;
+    ProtectKernelModules = true;
+    ProtectKernelLogs = true;
+    ProtectControlGroups = true;
+    MemoryAccounting = true;
+  };
 in
 {
   options.services.prefect = {
@@ -46,7 +87,9 @@ in
       type = path;
       default = "/var/lib/prefect-server";
       description = ''
-        Specify the directory for Prefect.
+        Working directory for the server. Note that Prefect's own state -
+        including the SQLite database - lives in the unit's `StateDirectory`
+        rather than here, since the service runs as a `DynamicUser`.
       '';
     };
 
@@ -86,11 +129,19 @@ in
     databasePasswordFile = lib.mkOption {
       type = nullOr str;
       default = null;
+      example = "/run/secrets/prefect-database-password";
       description = ''
-        path to a file containing e.g.:
-          DBPASSWORD=supersecret
+        Path to a file containing the postgres password as an environment
+        variable assignment:
+
+        ```
+        PREFECT_SERVER_DATABASE_PASSWORD=supersecret
+        ```
 
-        stored outside the nix store, read by systemd as EnvironmentFile.
+        Stored outside the nix store, read by systemd as an `EnvironmentFile`.
+
+        Leave `null` when postgres authenticates the server some other way,
+        such as peer authentication over a unix socket.
       '';
     };
 
@@ -121,9 +172,15 @@ in
     };
 
     baseUrl = lib.mkOption {
-      type = nullOr str;
-      default = null;
-      description = "external url when served by a reverse proxy, e.g. `https://example.com/prefect`";
+      type = str;
+      default = "http://${localHost}:${toString cfg.port}";
+      defaultText = lib.literalExpression ''"http://''${host}:''${toString port}"'';
+      example = "https://example.com/prefect";
+      description = ''
+        External url the UI is reached at, when served by a reverse proxy.
+        Defaults to the address the server itself binds, which is what you
+        want when there is no proxy in front of it.
+      '';
     };
   };
 
@@ -135,44 +192,20 @@ in
         wantedBy = [ "multi-user.target" ];
         after = [ "network.target" ];
 
-        serviceConfig = {
-          DynamicUser = true;
+        serviceConfig = hardening // {
           StateDirectory = "prefect-server";
-          # TODO all my efforts to setup the database url
-          # have failed with some unable to open file
           Environment = [
             "PREFECT_HOME=%S/prefect-server"
             "PREFECT_UI_STATIC_DIRECTORY=%S/prefect-server"
             "PREFECT_SERVER_ANALYTICS_ENABLED=off"
             "PREFECT_UI_API_URL=${cfg.baseUrl}/api"
             "PREFECT_UI_URL=${cfg.baseUrl}"
-          ];
-          EnvironmentFile =
-            if cfg.database == "postgres" && cfg.databasePasswordFile != null then
-              [ cfg.databasePasswordFile ]
-            else
-              [ ];
-
-          # ReadWritePaths = [ cfg.dataDir ];
-          ProtectSystem = "strict";
-          ProtectHome = true;
-          PrivateTmp = true;
-          NoNewPrivileges = true;
-          MemoryDenyWriteExecute = true;
-          LockPersonality = true;
-          CapabilityBoundingSet = [ ];
-          AmbientCapabilities = [ ];
-          RestrictSUIDSGID = true;
-          RestrictAddressFamilies = [
-            "AF_INET"
-            "AF_INET6"
-            "AF_UNIX"
-          ];
-          ProtectKernelTunables = true;
-          ProtectKernelModules = true;
-          ProtectKernelLogs = true;
-          ProtectControlGroups = true;
-          MemoryAccounting = true;
+          ]
+          ++ lib.optionals (cfg.database == "postgres") postgresEnvironment;
+
+          EnvironmentFile = lib.optional (
+            cfg.database == "postgres" && cfg.databasePasswordFile != null
+          ) cfg.databasePasswordFile;
 
           ExecStart = "${lib.getExe cfg.package} server start --host ${cfg.host} --port ${toString cfg.port}";
           Restart = "always";
@@ -185,36 +218,21 @@ in
       "prefect-worker-${poolName}" = {
         description = "prefect worker for pool '${poolName}'";
         wantedBy = [ "multi-user.target" ];
-        after = [ "network.target" ];
+        after = [
+          "network.target"
+          "prefect-server.service"
+        ];
 
-        environment.systemPackages = cfg.package;
+        # A process worker shells out to prefect for every flow run it picks
+        # up, so the package has to be on its PATH and not merely in ExecStart.
+        path = [ cfg.package ];
 
-        serviceConfig = {
-          DynamicUser = true;
+        serviceConfig = hardening // {
           StateDirectory = "prefect-worker-${poolName}";
           Environment = [
             "PREFECT_HOME=%S/prefect-worker-${poolName}"
-            "PREFECT_API_URL=${cfg.baseUrl}/api"
-          ];
-          ProtectSystem = "strict";
-          ProtectHome = true;
-          PrivateTmp = true;
-          NoNewPrivileges = true;
-          MemoryDenyWriteExecute = true;
-          LockPersonality = true;
-          CapabilityBoundingSet = [ ];
-          AmbientCapabilities = [ ];
-          RestrictSUIDSGID = true;
-          RestrictAddressFamilies = [
-            "AF_INET"
-            "AF_INET6"
-            "AF_UNIX"
+            "PREFECT_API_URL=http://${localHost}:${toString cfg.port}/api"
           ];
-          ProtectKernelTunables = true;
-          ProtectKernelModules = true;
-          ProtectKernelLogs = true;
-          ProtectControlGroups = true;
-          MemoryAccounting = true;
           ExecStart = ''
             ${lib.getExe cfg.package} worker start \
               --pool ${poolName} \
@@ -226,4 +244,6 @@ in
       };
     }) cfg.workerPools;
   };
+
+  meta.maintainers = with lib.maintainers; [ happysalada ];
 }
diff --git a/nixos/tests/prefect.nix b/nixos/tests/prefect.nix
index c54a69f89e43..119692cb76ed 100644
--- a/nixos/tests/prefect.nix
+++ b/nixos/tests/prefect.nix
@@ -1,28 +1,81 @@
 { lib, ... }:
 let
-  mainPort = "4200";
+  mainPort = 4200;
 in
 {
   name = "prefect";
 
   nodes = {
+    # No `baseUrl`: the module has to stand up on its defaults alone. It used
+    # to interpolate a null one into PREFECT_UI_API_URL and fail to evaluate.
     machine =
       { ... }:
       {
         services.prefect = {
           enable = true;
-          baseUrl = "http://127.0.0.1";
+          workerPools.default.installPolicy = "never";
         };
       };
+
+    postgres =
+      { pkgs, ... }:
+      {
+        services.prefect = {
+          enable = true;
+          database = "postgres";
+          databaseUser = "prefect";
+          databasePasswordFile = "/etc/prefect-db-password";
+        };
+
+        environment.etc."prefect-db-password".text = ''
+          PREFECT_SERVER_DATABASE_PASSWORD=hunter2
+        '';
+
+        services.postgresql = {
+          enable = true;
+          # Prefect owns the database, which since PostgreSQL 15 is also what
+          # gets it CREATE on the public schema - `ensureDatabases` would leave
+          # the database owned by postgres and prefect unable to migrate.
+          initialScript = pkgs.writeText "prefect-init.sql" ''
+            CREATE ROLE prefect LOGIN PASSWORD 'hunter2';
+            CREATE DATABASE prefect OWNER prefect;
+          '';
+        };
+
+        systemd.services.prefect-server.after = [ "postgresql.service" ];
+      };
   };
 
   testScript = ''
-    machine.start()
-    machine.wait_for_unit("prefect-server.service")
-    machine.wait_for_open_port(${mainPort})
+    import datetime as dt
+
+    start_all()
+
+    with subtest("server comes up on its default settings"):
+        machine.wait_for_unit("prefect-server.service")
+        machine.wait_for_open_port(${toString mainPort})
+        machine.succeed("curl -sSf http://127.0.0.1:${toString mainPort}/api/health")
+
+    with subtest("worker registers its pool against the local api"):
+        machine.wait_for_unit("prefect-worker-default.service")
+        machine.wait_until_succeeds(
+            "curl -sSf http://127.0.0.1:${toString mainPort}/api/work_pools/default",
+            timeout=dt.timedelta(seconds=60),
+        )
+
+    with subtest("server talks to postgres rather than falling back to sqlite"):
+        postgres.wait_for_unit("postgresql.service")
+        postgres.wait_for_unit("prefect-server.service")
+        postgres.wait_for_open_port(${toString mainPort})
+        postgres.succeed("curl -sSf http://127.0.0.1:${toString mainPort}/api/health")
+        # the sqlite database would live here if the postgres settings were ignored
+        postgres.fail("test -e /var/lib/prefect-server/prefect.db")
+        postgres.succeed(
+            "sudo -u postgres psql -d prefect -c '\\dt' | grep -q flow_run"
+        )
   '';
 
-  meta = with lib.maintainers; {
-    maintainers = [ happysalada ];
+  meta = {
+    maintainers = with lib.maintainers; [ happysalada ];
   };
 }
