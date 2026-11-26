From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cleanuparr: init
Date: Thu, 26 Nov 2026 11:57:54 +0000
Message-ID: <593588.patch.ebc7a519b5ab@nixpkgs.nixlore.dev>
In-Reply-To: <593588@nixpkgs.nixlore.dev>
References: <593588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593588/commits/ebc7a519b5abc2a3c75c16fc19a7fd437a1fe06d
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json               |  18 +
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/misc/cleanuparr.md     |  61 ++++
 nixos/modules/services/misc/cleanuparr.nix    | 308 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/cleanuparr.nix                    |  81 +++++
 pkgs/by-name/cl/cleanuparr/package.nix        |   2 +
 8 files changed, 474 insertions(+)
 create mode 100644 nixos/modules/services/misc/cleanuparr.md
 create mode 100644 nixos/modules/services/misc/cleanuparr.nix
 create mode 100644 nixos/tests/cleanuparr.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 0d3767a0d5c3..f1c0fd0ec863 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1,4 +1,22 @@
 {
+  "module-services-cleanuparr": [
+    "index.html#module-services-cleanuparr"
+  ],
+  "module-services-cleanuparr-basic-usage": [
+    "index.html#module-services-cleanuparr-basic-usage"
+  ],
+  "module-services-cleanuparr-environment": [
+    "index.html#module-services-cleanuparr-environment"
+  ],
+  "module-services-cleanuparr-network": [
+    "index.html#module-services-cleanuparr-network"
+  ],
+  "module-services-cleanuparr-postgresql": [
+    "index.html#module-services-cleanuparr-postgresql"
+  ],
+  "module-services-cleanuparr-storage": [
+    "index.html#module-services-cleanuparr-storage"
+  ],
   "module-services-jellystat": [
     "index.html#module-services-jellystat"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f5dfe90c7fbb..826d8cb170e4 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -12,6 +12,8 @@
 
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
 
+- [cleanuparr]([#opt-services.cleanuparr.enable](https://cleanuparr.github.io/)) Advanced download management for your Servarr applications and download clients. Keep your queues clean, protect against malware, and proactively search for missing content and quality upgrades.
+
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f94da27e010a..d39251e8ab14 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -892,6 +892,7 @@
   ./services/misc/castsponsorskip.nix
   ./services/misc/cfdyndns.nix
   ./services/misc/cgminer.nix
+  ./services/misc/cleanuparr.nix
   ./services/misc/clipcat.nix
   ./services/misc/clipmenu.nix
   ./services/misc/cliproxyapi.nix
diff --git a/nixos/modules/services/misc/cleanuparr.md b/nixos/modules/services/misc/cleanuparr.md
new file mode 100644
index 000000000000..cc51826e09c5
--- /dev/null
+++ b/nixos/modules/services/misc/cleanuparr.md
@@ -0,0 +1,61 @@
+# Cleanuparr {#module-services-cleanuparr}
+
+[Cleanuparr](https://github.com/Cleanuparr/Cleanuparr) is a download queue cleaner for the *arr ecosystem. The NixOS module runs it as a systemd service.
+
+## Basic usage {#module-services-cleanuparr-basic-usage}
+
+Enable the service with its default SQLite database:
+
+```nix
+{
+  services.cleanuparr.enable = true;
+}
+```
+
+By default, Cleanuparr listens on port `11011` on all interfaces. The module does not open the firewall automatically. Set {option}`services.cleanuparr.openFirewall` to `true` to allow inbound connections to the configured port.
+
+## Storage and service account {#module-services-cleanuparr-storage}
+
+The service stores its configuration, SQLite database (when enabled), and ASP.NET Data Protection keyring under {option}`services.cleanuparr.dataDir`. The module sets `CLEANUPARR_CONFIG_PATH` to this directory. The module creates the data directory and assigns it to the service account. When you configure {option}`services.cleanuparr.logsDir`, the module also creates that directory and assigns it to the service account.
+
+By default, the module creates a system user and group named `cleanuparr`. If you set {option}`services.cleanuparr.user` or {option}`services.cleanuparr.group` to a custom account or group, that account or group must already exist. Use a shared group to grant other *arr services access to files Cleanuparr manages.
+
+By default, the application writes logs under the data directory. Set {option}`services.cleanuparr.logsDir` to use a different location. The module sets `CLEANUPARR_LOGS_PATH` to that directory.
+
+## Network and reverse proxy {#module-services-cleanuparr-network}
+
+{option}`services.cleanuparr.settings.port` sets the TCP port used by the web UI and API. {option}`services.cleanuparr.settings.bindAddress` sets the listening address. Set it to `0.0.0.0` or `*` to listen on all interfaces, or provide a literal IP address.
+
+Set {option}`services.cleanuparr.settings.basePath` when serving Cleanuparr under a URL prefix, such as `/cleanuparr` behind a reverse proxy. The path must begin with `/`, cannot be `/` itself or end in `/`, and may contain only letters, numbers, hyphens, and underscores in each segment. The module rejects paths with dots or repeated slashes during Nix evaluation.
+
+## PostgreSQL {#module-services-cleanuparr-postgresql}
+
+SQLite is the default and requires no additional configuration. To use PostgreSQL, set {option}`services.cleanuparr.settings.database.provider` to `postgres`.
+
+By default, the module creates a local PostgreSQL database and role using {option}`services.cleanuparr.settings.database.database` and {option}`services.cleanuparr.settings.database.user`. The module enables `services.postgresql` with `mkDefault`. The service connects over the local Unix socket using peer authentication, so you do not need a password or an additional `pg_hba.conf` entry. Peer authentication requires the service account name to match the PostgreSQL role name. For a locally provisioned database, leave `host` and `passwordFile` unset; the service does not use `port`.
+
+To use an externally managed PostgreSQL instance, disable local provisioning and provide its host and password file:
+
+```nix
+{
+  services.cleanuparr = {
+    enable = true;
+    settings.database = {
+      provider = "postgres";
+      createLocally = false;
+      host = "db.example.com";
+      passwordFile = "/run/secrets/cleanuparr-postgres";
+    };
+  };
+}
+```
+
+For an external database, set `host` and `passwordFile`. The optional `port` defaults to Npgsql's default of `5432`. systemd loads the password file with `LoadCredential`. At service startup, the service script exports the credential contents to Cleanuparr as `POSTGRES_PASS`. The module keeps the password contents out of the Nix store and unit definition.
+
+Use {option}`services.cleanuparr.settings.database.extraParams` for additional Npgsql connection-string parameters. The module passes the parameters through without Nix-level validation.
+
+## Environment variables {#module-services-cleanuparr-environment}
+
+The module sets environment variables for the configured port, bind address, data directory, and database. It sets variables for the URL prefix and log directory only when you configure those options.
+
+Use {option}`services.cleanuparr.extraEnvironment` for additional non-secret variables. NixOS includes these values in the system configuration; do not put secrets in this option. Use {option}`services.cleanuparr.environmentFile` for secrets or other variables that module options do not represent. systemd reads the environment file at runtime, and Nix does not validate its contents.
diff --git a/nixos/modules/services/misc/cleanuparr.nix b/nixos/modules/services/misc/cleanuparr.nix
new file mode 100644
index 000000000000..4463c5bac9e9
--- /dev/null
+++ b/nixos/modules/services/misc/cleanuparr.nix
@@ -0,0 +1,308 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.cleanuparr;
+
+  # Mirrors Cleanuparr.Shared.Helpers.BasePathValidator: must start with '/', contain no dots or double slashes, no trailing slash, and only letters/numbers/hyphens/underscores per path segment.
+  basePathValid = p: p == null || builtins.match "/[a-zA-Z0-9_-]+(/[a-zA-Z0-9_-]+)*" p != null;
+in
+{
+  options.services.cleanuparr = {
+    enable = lib.mkEnableOption "Cleanuparr, an advanced download queue cleaner for the *arr ecosystem";
+
+    package = lib.mkOption {
+      type = lib.types.package;
+      default = pkgs.cleanuparr;
+      defaultText = lib.literalExpression "pkgs.cleanuparr";
+      description = "Package to use for Cleanuparr.";
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to open the firewall for the configured port.";
+    };
+
+    dataDir = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/lib/cleanuparr";
+      description = "Directory for Cleanuparr's persistent state.";
+    };
+
+    logsDir = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      example = "/var/log/cleanuparr";
+      description = "Directory for log files; `null` uses Cleanuparr's default.";
+    };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "cleanuparr";
+      description = "User account under which Cleanuparr runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "cleanuparr";
+      description = "Group under which Cleanuparr runs.";
+    };
+
+    settings = {
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 11011;
+        description = "TCP port used by Cleanuparr's web UI and API.";
+      };
+
+      bindAddress = lib.mkOption {
+        type = lib.types.str;
+        default = "0.0.0.0";
+        example = "127.0.0.1";
+        description = "IP address or wildcard address on which Cleanuparr listens.";
+      };
+
+      basePath = lib.mkOption {
+        type = lib.types.nullOr (lib.types.addCheck lib.types.str basePathValid);
+        default = null;
+        example = "/cleanuparr";
+        description = "URL path prefix under which Cleanuparr is served.";
+      };
+
+      database = {
+        provider = lib.mkOption {
+          type = lib.types.enum [
+            "sqlite"
+            "postgres"
+          ];
+          default = "sqlite";
+          description = "Database backend used by Cleanuparr.";
+        };
+
+        createLocally = lib.mkOption {
+          type = lib.types.bool;
+          default = true;
+          description = "Whether to provision a local PostgreSQL instance when using PostgreSQL.";
+        };
+
+        host = lib.mkOption {
+          type = lib.types.nullOr lib.types.str;
+          default = null;
+          example = "localhost";
+          description = "Host for an externally managed PostgreSQL instance.";
+        };
+
+        port = lib.mkOption {
+          type = lib.types.nullOr lib.types.port;
+          default = null;
+          example = 5432;
+          description = "Port for an externally managed PostgreSQL instance.";
+        };
+
+        user = lib.mkOption {
+          type = lib.types.str;
+          default = "cleanuparr";
+          description = "PostgreSQL username.";
+        };
+
+        database = lib.mkOption {
+          type = lib.types.str;
+          default = "cleanuparr";
+          example = "cleanuparr";
+          description = "PostgreSQL database name.";
+        };
+
+        passwordFile = lib.mkOption {
+          type = lib.types.nullOr lib.types.path;
+          default = null;
+          description = "File containing the password for an external PostgreSQL instance.";
+        };
+
+        extraParams = lib.mkOption {
+          type = lib.types.nullOr lib.types.str;
+          default = null;
+          example = "SSL Mode=Require;Trust Server Certificate=true";
+          description = "Additional PostgreSQL connection-string parameters.";
+        };
+      };
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = "Environment file for additional service variables.";
+    };
+
+    extraEnvironment = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
+      default = { };
+      example = lib.literalExpression ''
+        {
+          DOTNET_GCConserveMemory = "5";
+          TZ = "Australia/Melbourne";
+        }
+      '';
+      description = "Additional non-secret environment variables for Cleanuparr.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions =
+      let
+        pg = cfg.settings.database;
+        isPg = pg.provider == "postgres";
+      in
+      [
+        {
+          assertion = isPg && !pg.createLocally -> pg.host != null;
+          message = "services.cleanuparr.settings.database.host must be set when provider is \"postgres\" and createLocally is false.";
+        }
+        {
+          assertion = isPg && !pg.createLocally -> pg.passwordFile != null;
+          message = "services.cleanuparr.settings.database.passwordFile must be set when provider is \"postgres\" and createLocally is false.";
+        }
+        {
+          assertion = isPg && pg.createLocally -> pg.host == null;
+          message = "services.cleanuparr.settings.database.host is ignored (and must be unset) when createLocally is true.";
+        }
+        {
+          assertion = isPg && pg.createLocally -> pg.passwordFile == null;
+          message = "services.cleanuparr.settings.database.passwordFile is ignored (and must be unset) when createLocally is true — peer auth needs no password.";
+        }
+        {
+          assertion = isPg && pg.createLocally -> pg.user == cfg.user;
+          message = "services.cleanuparr.settings.database.user must match services.cleanuparr.user when createLocally is true, since peer authentication matches on OS username.";
+        }
+      ];
+
+    users.users = lib.mkIf (cfg.user == "cleanuparr") {
+      cleanuparr = {
+        isSystemUser = true;
+        group = cfg.group;
+        home = cfg.dataDir;
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "cleanuparr") {
+      cleanuparr = { };
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.settings.port ];
+
+    # Fully self-provisioned local Postgres: role + database matching
+    # `settings.database.user`/`.database`, connected to over the Unix
+    # socket via peer auth (NixOS's default `local all all peer` rule
+    # already covers this — no extra pg_hba entry needed).
+    services.postgresql =
+      lib.mkIf (cfg.settings.database.provider == "postgres" && cfg.settings.database.createLocally)
+        {
+          enable = lib.mkDefault true;
+          ensureDatabases = [ cfg.settings.database.database ];
+          ensureUsers = [
+            {
+              name = cfg.settings.database.user;
+              ensureDBOwnership = true;
+            }
+          ];
+        };
+
+    # Owns dataDir/logsDir regardless of whether they're left at their
+    # defaults or pointed somewhere custom by the user.
+    systemd.tmpfiles.rules = [
+      "d ${cfg.dataDir} 0750 ${cfg.user} ${cfg.group} - -"
+    ]
+    ++ lib.optional (cfg.logsDir != null) "d ${cfg.logsDir} 0750 ${cfg.user} ${cfg.group} - -";
+
+    systemd.services.cleanuparr =
+      let
+        pg = cfg.settings.database;
+        isPg = pg.provider == "postgres";
+        # Npgsql treats a Host starting with '/' as a Unix socket
+        # directory; NixOS's postgresql module defaults to /run/postgresql.
+        pgHost = if pg.createLocally then "/run/postgresql" else pg.host;
+      in
+      {
+        description = "Cleanuparr";
+        after = [ "network.target" ] ++ lib.optional (isPg && pg.createLocally) "postgresql.service";
+        wantedBy = [ "multi-user.target" ];
+
+        environment = {
+          PORT = toString cfg.settings.port;
+          BIND_ADDRESS = cfg.settings.bindAddress;
+          CLEANUPARR_CONFIG_PATH = cfg.dataDir;
+          DATABASE_PROVIDER = pg.provider;
+        }
+        // lib.optionalAttrs (cfg.settings.basePath != null) {
+          BASE_PATH = cfg.settings.basePath;
+        }
+        // lib.optionalAttrs (cfg.logsDir != null) {
+          CLEANUPARR_LOGS_PATH = cfg.logsDir;
+        }
+        // lib.optionalAttrs isPg (
+          {
+            POSTGRES_HOST = pgHost;
+            POSTGRES_USER = pg.user;
+            POSTGRES_DB = pg.database;
+          }
+          // lib.optionalAttrs pg.createLocally {
+            # Cleanuparr's connection-string builder requires this env
+            # var to be present regardless of auth method — it only
+            # checks for a non-empty value, never validates it. Under
+            # peer auth the Postgres server ignores the password
+            # entirely, so this placeholder is not a secret.
+            POSTGRES_PASS = "unused-peer-auth";
+          }
+          // lib.optionalAttrs (!pg.createLocally && pg.port != null) {
+            POSTGRES_PORT = toString pg.port;
+          }
+          // lib.optionalAttrs (pg.extraParams != null) {
+            POSTGRES_EXTRA_PARAMS = pg.extraParams;
+          }
+        )
+        // cfg.extraEnvironment;
+
+        # Cleanuparr only reads POSTGRES_PASS as a plain environment
+        # variable, not from a credentials-directory path, so the
+        # LoadCredential'd file has to be turned into an env var at start.
+        # Everything else is set declaratively via `environment` above.
+        script =
+          if cfg.settings.database.passwordFile != null then
+            ''
+              export POSTGRES_PASS="$(cat "$CREDENTIALS_DIRECTORY/postgres-pass")"
+              exec ${cfg.package}/bin/Cleanuparr
+            ''
+          else
+            ''
+              exec ${cfg.package}/bin/Cleanuparr
+            '';
+
+        serviceConfig = {
+          User = cfg.user;
+          Group = cfg.group;
+          WorkingDirectory = cfg.dataDir;
+          Restart = "on-failure";
+
+          # Hardening
+          NoNewPrivileges = true;
+          PrivateTmp = true;
+          ProtectSystem = "strict";
+          ProtectHome = true;
+          ReadWritePaths = [ cfg.dataDir ] ++ lib.optional (cfg.logsDir != null) cfg.logsDir;
+        }
+        // lib.optionalAttrs (cfg.environmentFile != null) {
+          EnvironmentFile = cfg.environmentFile;
+        }
+        // lib.optionalAttrs (cfg.settings.database.passwordFile != null) {
+          LoadCredential = [ "postgres-pass:${cfg.settings.database.passwordFile}" ];
+        };
+      };
+  };
+  meta = {
+    doc = ./cleanuparr.md;
+    maintainers = with lib.maintainers; [ mistyttm ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index bc3348b0be30..d55ae4b4844d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -433,6 +433,7 @@ in
   cjdns = runTest ./cjdns.nix;
   clamav = runTest ./clamav.nix;
   clatd = runTest ./clatd.nix;
+  cleanuparr = runTest ./cleanuparr.nix;
   clickhouse = import ./clickhouse {
     inherit runTest;
     package = pkgs.clickhouse;
diff --git a/nixos/tests/cleanuparr.nix b/nixos/tests/cleanuparr.nix
new file mode 100644
index 000000000000..5fb7f884b6d5
--- /dev/null
+++ b/nixos/tests/cleanuparr.nix
@@ -0,0 +1,81 @@
+{ lib, ... }:
+let
+  port = 11011;
+  basePath = "/cleanuparr";
+in
+{
+  name = "cleanuparr";
+  meta.maintainers = with lib.maintainers; [ mistyttm ];
+
+  nodes = {
+    # Default configuration: SQLite backend, reachable from other machines.
+    sqlite = {
+      services.cleanuparr = {
+        enable = true;
+        openFirewall = true;
+      };
+    };
+
+    # Locally provisioned PostgreSQL over a Unix socket (peer auth).
+    postgres = {
+      services.cleanuparr = {
+        enable = true;
+        settings.database.provider = "postgres";
+      };
+    };
+
+    # Custom base path, bind address and non-default state directories.
+    custom = {
+      services.cleanuparr = {
+        enable = true;
+        dataDir = "/var/lib/cleanuparr-custom";
+        logsDir = "/var/log/cleanuparr-custom";
+        settings = {
+          bindAddress = "127.0.0.1";
+          basePath = basePath;
+        };
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    with subtest("SQLite: service starts and responds"):
+        sqlite.wait_for_unit("cleanuparr.service")
+        sqlite.wait_for_open_port(${toString port})
+        sqlite.wait_until_succeeds("curl --fail --silent http://localhost:${toString port}/health")
+        sqlite.succeed("curl --fail --silent http://localhost:${toString port}/ | grep -i cleanuparr")
+
+    with subtest("SQLite: runs as the dedicated user with correct state dir"):
+        assert sqlite.succeed("systemctl show cleanuparr.service -p User --value").strip() == "cleanuparr"
+        assert sqlite.succeed("stat -c %U:%G:%a /var/lib/cleanuparr").strip() == "cleanuparr:cleanuparr:750"
+        # migrations ran and the database was written to the data dir
+        sqlite.wait_until_succeeds("find /var/lib/cleanuparr -name '*.db' | grep .")
+
+    with subtest("SQLite: openFirewall exposes the port to other machines"):
+        postgres.wait_until_succeeds("curl --fail --silent http://sqlite:${toString port}/health")
+
+    with subtest("PostgreSQL: local database is provisioned and used"):
+        postgres.wait_for_unit("postgresql.service")
+        postgres.wait_for_unit("cleanuparr.service")
+        postgres.wait_for_open_port(${toString port})
+        postgres.wait_until_succeeds("curl --fail --silent http://localhost:${toString port}/health")
+        # migrations created tables in the provisioned database
+        postgres.wait_until_succeeds(
+            "test \"$(sudo -u cleanuparr psql -d cleanuparr -tAc "
+            "\"select count(*) from information_schema.tables "
+            "where table_schema not in ('pg_catalog','information_schema')\")\" -gt 0"
+        )
+        # not exposed externally without openFirewall
+        sqlite.fail("curl --fail --silent --max-time 5 http://postgres:${toString port}/health")
+
+    with subtest("Custom: base path, bind address and directories"):
+        custom.wait_for_unit("cleanuparr.service")
+        custom.wait_for_open_port(${toString port}, "127.0.0.1")
+        custom.wait_until_succeeds("curl --fail --silent http://127.0.0.1:${toString port}${basePath}/health")
+        assert custom.succeed("stat -c %U:%G:%a /var/lib/cleanuparr-custom").strip() == "cleanuparr:cleanuparr:750"
+        assert custom.succeed("stat -c %U:%G:%a /var/log/cleanuparr-custom").strip() == "cleanuparr:cleanuparr:750"
+        custom.wait_until_succeeds("find /var/log/cleanuparr-custom -type f | grep .")
+  '';
+}
diff --git a/pkgs/by-name/cl/cleanuparr/package.nix b/pkgs/by-name/cl/cleanuparr/package.nix
index 1b911e93f415..b04e7cfc6b8d 100644
--- a/pkgs/by-name/cl/cleanuparr/package.nix
+++ b/pkgs/by-name/cl/cleanuparr/package.nix
@@ -10,6 +10,7 @@
   dart-sass,
   makeWrapper,
   gcc,
+  nixosTests,
 }:
 buildDotnetModule (finalAttrs: {
   pname = "cleanuparr";
@@ -71,6 +72,7 @@ buildDotnetModule (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
+    tests = { inherit (nixosTests) cleanuparr; };
   };
 
   meta = {
