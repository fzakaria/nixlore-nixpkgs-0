From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/seerr: add PostgreSQL database support
Date: Tue, 02 Jun 2026 14:33:54 +0000
Message-ID: <527158.patch.25aa055faf49@nixpkgs.nixlore.dev>
In-Reply-To: <527158@nixpkgs.nixlore.dev>
References: <527158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527158/commits/25aa055faf49fb84891be81e5e4d78b2b49f99c8
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seerr (like the Overseerr/Jellyseerr lineage it forks) can store its data
in PostgreSQL instead of the default SQLite, selected at runtime through the
DB_TYPE/DB_* environment variables read by server/datasource.ts. The module
previously exposed no way to configure this, so users had to inject raw
systemd environment overrides.

Add a `services.seerr.database` submodule (type, host, port, socketPath,
name, user) that wires those environment variables, plus a
`services.seerr.environmentFile` option for the database password (or other
secrets) so it stays out of the world-readable Nix store. `socketPath` maps
to DB_SOCKET_PATH, enabling passwordless peer authentication against a local
PostgreSQL server. The default remains SQLite, so existing deployments are
unaffected.

Extend the NixOS test with a second node that runs Seerr against a local
PostgreSQL over a Unix socket and asserts the schema is created there.

Assisted-by: Claude Opus 4.8
---
 nixos/modules/services/misc/seerr.nix | 100 +++++++++++++++++++++++++-
 nixos/tests/seerr.nix                 |  62 +++++++++++++---
 2 files changed, 152 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/misc/seerr.nix b/nixos/modules/services/misc/seerr.nix
index e194216e1fc7..4efc75c6ed9d 100644
--- a/nixos/modules/services/misc/seerr.nix
+++ b/nixos/modules/services/misc/seerr.nix
@@ -10,6 +10,7 @@ let
   # 26.05 introduced a breaking change which is guarded behind stateRevision to
   # avoid breaking users.
   useNewConfigLocation = cfg.stateRevision >= 1;
+  usePostgresql = cfg.database.type == "postgres";
 in
 {
   imports = [
@@ -57,9 +58,89 @@ in
         '';
       };
     };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/seerr.env";
+      description = ''
+        Path to an environment file (see {manpage}`systemd.exec(5)`) loaded by the
+        service. Use it to pass secrets such as `DB_PASS` (the PostgreSQL password
+        for TCP authentication) without writing them to the world-readable Nix
+        store. Not needed when {option}`services.seerr.database.socketPath` is used
+        with peer authentication.
+      '';
+    };
+
+    database = {
+      type = lib.mkOption {
+        type = lib.types.enum [
+          "sqlite"
+          "postgres"
+        ];
+        default = "sqlite";
+        description = ''
+          Database engine Seerr should use. With `sqlite` (the default) Seerr keeps
+          its data in a file under {option}`services.seerr.configDir`. With
+          `postgres` it connects to an external PostgreSQL server, which must be
+          provisioned separately (for example via {option}`services.postgresql`).
+        '';
+      };
+
+      host = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        example = "127.0.0.1";
+        description = ''
+          PostgreSQL host to connect to over TCP. Ignored when
+          {option}`services.seerr.database.socketPath` is set.
+        '';
+      };
+
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 5432;
+        description = "PostgreSQL TCP port. Ignored when {option}`services.seerr.database.socketPath` is set.";
+      };
+
+      socketPath = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        example = "/run/postgresql";
+        description = ''
+          Directory of the PostgreSQL Unix-domain socket to connect through. When
+          set it takes precedence over {option}`services.seerr.database.host` and
+          enables passwordless peer authentication for a local PostgreSQL server.
+        '';
+      };
+
+      name = lib.mkOption {
+        type = lib.types.str;
+        default = "seerr";
+        description = "PostgreSQL database name.";
+      };
+
+      user = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        example = "seerr";
+        description = "PostgreSQL user name. Required when {option}`services.seerr.database.type` is `postgres`.";
+      };
+    };
   };
 
   config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = usePostgresql -> cfg.database.user != null;
+        message = "services.seerr.database.user must be set when services.seerr.database.type is \"postgres\".";
+      }
+      {
+        assertion = usePostgresql -> (cfg.database.socketPath != null || cfg.database.host != null);
+        message = "services.seerr.database: set either socketPath (peer authentication) or host when type is \"postgres\".";
+      }
+    ];
+
     systemd.services.seerr = {
       description = "Seerr, a requests manager for Jellyfin";
       after = [ "network.target" ];
@@ -67,9 +148,26 @@ in
       environment = {
         PORT = toString cfg.port;
         CONFIG_DIRECTORY = cfg.configDir;
-      };
+      }
+      // lib.optionalAttrs usePostgresql (
+        {
+          DB_TYPE = "postgres";
+          DB_NAME = cfg.database.name;
+          DB_USER = cfg.database.user;
+        }
+        // (
+          if cfg.database.socketPath != null then
+            { DB_SOCKET_PATH = cfg.database.socketPath; }
+          else
+            {
+              DB_HOST = cfg.database.host;
+              DB_PORT = toString cfg.database.port;
+            }
+        )
+      );
       serviceConfig = {
         Type = "exec";
+        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
         # Note: this should be a parent of configDir.
         StateDirectory = if useNewConfigLocation then "seerr" else "jellyseerr";
         DynamicUser = true;
diff --git a/nixos/tests/seerr.nix b/nixos/tests/seerr.nix
index 9fb951489e2d..d44feafc478c 100644
--- a/nixos/tests/seerr.nix
+++ b/nixos/tests/seerr.nix
@@ -6,16 +6,60 @@
     fallenbagel
   ];
 
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      services.seerr.enable = true;
-    };
+  nodes = {
+    machine =
+      { ... }:
+      {
+        services.seerr.enable = true;
+      };
+
+    postgres =
+      { ... }:
+      {
+        services.postgresql = {
+          enable = true;
+          ensureDatabases = [ "seerr" ];
+          ensureUsers = [
+            {
+              name = "seerr";
+              ensureDBOwnership = true;
+            }
+          ];
+        };
+
+        services.seerr = {
+          enable = true;
+          database = {
+            type = "postgres";
+            socketPath = "/run/postgresql";
+            user = "seerr";
+            name = "seerr";
+          };
+        };
+
+        systemd.services.seerr.after = [ "postgresql.service" ];
+      };
+  };
 
   testScript = ''
-    machine.start()
-    machine.wait_for_unit("seerr.service")
-    machine.wait_for_open_port(5055)
-    machine.succeed("curl --fail http://localhost:5055/")
+    start_all()
+
+    with subtest("default sqlite backend serves the web UI"):
+        machine.wait_for_unit("seerr.service")
+        machine.wait_for_open_port(5055)
+        machine.succeed("curl --fail http://localhost:5055/")
+
+    with subtest("postgres backend serves the web UI and creates its schema"):
+        postgres.wait_for_unit("postgresql.service")
+        # Seerr runs its TypeORM migrations against PostgreSQL on startup; the
+        # unit only reaches "started" and opens its port once that succeeds.
+        postgres.wait_for_unit("seerr.service")
+        postgres.wait_for_open_port(5055)
+        postgres.succeed("curl --fail http://localhost:5055/")
+        # Prove the data really landed in PostgreSQL rather than a sqlite file.
+        postgres.succeed(
+            "test \"$(sudo -u postgres psql -tAc "
+            "\"select count(*) from information_schema.tables where table_schema = 'public'\" seerr)\" -gt 0"
+        )
   '';
 }
