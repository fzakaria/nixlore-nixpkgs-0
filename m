From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/51] paperclip: init at 0.3.1, nixos/paperclip: init
Date: Sat, 26 Sep 2026 21:00:28 +0000
Message-ID: <567242.patch.5eaf21a33fce@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/5eaf21a33fceba060928db2445058d6274212423
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the native control plane, its locked Rust runner, and the deployment entry point. Add independent NixOS instances with runtime credentials, embedded or locally provisioned PostgreSQL, and a split-node trusted-worker acceptance test.

Draft source is an immutable fork commit; replace it with an upstream release before merge.

Assisted-by: OpenCode (OpenAI gpt-6-sol)
---
 nixos/modules/module-list.nix                 |   1 +
 .../services/misc/paperclip-shared.nix        | 351 ++++++++++++++++++
 nixos/modules/services/misc/paperclip.nix     | 223 +++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/paperclip.nix                     | 269 ++++++++++++++
 pkgs/by-name/pa/paperclip/package.nix         | 236 ++++++++++++
 6 files changed, 1081 insertions(+)
 create mode 100644 nixos/modules/services/misc/paperclip-shared.nix
 create mode 100644 nixos/modules/services/misc/paperclip.nix
 create mode 100644 nixos/tests/paperclip.nix
 create mode 100644 pkgs/by-name/pa/paperclip/package.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index aa64e6e20686..4c9d55c3dad7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -966,6 +966,7 @@
   ./services/misc/owncast.nix
   ./services/misc/packagekit.nix
   ./services/misc/paisa.nix
+  ./services/misc/paperclip.nix
   ./services/misc/paperless.nix
   ./services/misc/persistent-evdev.nix
   ./services/misc/pinchflat.nix
diff --git a/nixos/modules/services/misc/paperclip-shared.nix b/nixos/modules/services/misc/paperclip-shared.nix
new file mode 100644
index 000000000000..b06ef775cbbd
--- /dev/null
+++ b/nixos/modules/services/misc/paperclip-shared.nix
@@ -0,0 +1,351 @@
+{ lib, pkgs }:
+let
+  inherit (lib) mkOption types;
+  json = pkgs.formats.json { };
+  runtimePath = types.strMatching "^/[^[:space:]]+$";
+  file =
+    description:
+    mkOption {
+      type = types.nullOr runtimePath;
+      default = null;
+      inherit description;
+    };
+in
+rec {
+  instanceOptions = { name, ... }: {
+    options = {
+      enable = lib.mkEnableOption "Paperclip instance";
+      package = mkOption {
+        type = types.package;
+        default = pkgs.paperclip;
+        description = "Native Paperclip package.";
+      };
+      port = mkOption {
+        type = types.port;
+        default = 3100;
+        description = "Exclusive listening port.";
+      };
+      host = mkOption {
+        type = types.str;
+        default = "127.0.0.1";
+        description = "Listen address.";
+      };
+      stateDir = mkOption {
+        type = runtimePath;
+        description = "Persistent home root; never moved automatically.";
+      };
+      extraPackages = mkOption {
+        type = types.listOf types.package;
+        default = [ ];
+        description = "Prebuilt helper executables available to trusted local adapters.";
+      };
+      executionProfile = mkOption {
+        type = types.enum [
+          "trusted-local"
+          "remote-only"
+        ];
+        default = "trusted-local";
+        description = "Deployment-owned execution profile, independent of human authentication. trusted-local preserves compatibility. remote-only currently refuses startup: the shared workspace, tools and plugin paths are not yet qualified for controller isolation.";
+      };
+      publicExposure = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Internet exposure, including a public proxy forwarding to loopback.";
+      };
+      allowedHostnames = mkOption {
+        type = types.listOf types.str;
+        default = [ ];
+        description = "Allowed hostnames.";
+      };
+      auth = {
+        enable = mkOption {
+          type = types.bool;
+          default = true;
+          description = "Require human authentication.";
+        };
+        publicBaseUrl = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = "Canonical browser URL.";
+        };
+        secretFile = file "Runtime Better Auth signing secret.";
+      };
+      database = {
+        mode = mkOption {
+          type = types.enum [
+            "embedded-postgres"
+            "postgres"
+          ];
+          default = "embedded-postgres";
+          description = "Database provider.";
+        };
+        embeddedPort = mkOption {
+          type = types.port;
+          default = 54329;
+          description = "Exclusive embedded PostgreSQL port.";
+        };
+        embeddedUser = mkOption {
+          type = types.str;
+          default = "paperclip_${name}";
+          description = "Embedded cluster role; preserve the old role during explicit migration.";
+        };
+        embeddedDatabase = mkOption {
+          type = types.str;
+          default = "paperclip_${name}";
+          description = "Embedded database name.";
+        };
+        embeddedPasswordFile = file "Persistent runtime password for the embedded cluster.";
+        dataDir = file "Existing embedded data directory for explicit in-place migration; never copied or reset.";
+        urlFile = file "Runtime PostgreSQL URL; not a Nix path value.";
+        migrationUrlFile = file "Separate migration connection credential.";
+      };
+      encryptionKeyFile = file "Persistent encryption key; back up with the database. Omit to generate once in stateDir.";
+      telemetry = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Allow first-party telemetry.";
+      };
+      manifest = mkOption {
+        type = types.nullOr json.type;
+        default = null;
+        description = "Versioned native deployment manifest, validated before dispatch.";
+      };
+      credentialFiles = mkOption {
+        type = types.attrsOf runtimePath;
+        default = { };
+        description = "Worker credential names mapped to runtime files; contents are never evaluated by Nix.";
+      };
+      bootstrap = mkOption {
+        type = types.nullOr (
+          types.submodule {
+            options = {
+              email = mkOption {
+                type = types.str;
+                description = "Initial operator email.";
+              };
+              name = mkOption {
+                type = types.str;
+                description = "Initial operator name.";
+              };
+              passwordFile = mkOption {
+                type = runtimePath;
+                description = "Runtime initial password; existing accounts are never reset.";
+              };
+            };
+          }
+        );
+        default = null;
+        description = "Protected process-local initial administrator bootstrap.";
+      };
+      settings = mkOption {
+        type = json.type;
+        default = { };
+        description = "Additional upstream config; validated against upstream schema. Cannot override module-owned fields.";
+      };
+    };
+  };
+  render =
+    name: cfg:
+    let
+      root = "${cfg.stateDir}/instances/${name}";
+      owned = {
+        "$meta" = {
+          version = 1;
+          updatedAt = "1970-01-01T00:00:00.000Z";
+          source = "nixos-module";
+        };
+        server = {
+          deploymentMode = if cfg.auth.enable then "authenticated" else "local_trusted";
+          exposure = if cfg.publicExposure then "public" else "private";
+          inherit (cfg) host port allowedHostnames;
+          serveUi = true;
+        };
+        auth = {
+          baseUrlMode = if cfg.auth.publicBaseUrl == null then "auto" else "explicit";
+          disableSignUp = true;
+        }
+        // lib.optionalAttrs (cfg.auth.publicBaseUrl != null) { publicBaseUrl = cfg.auth.publicBaseUrl; };
+        database = {
+          inherit (cfg.database) mode;
+          embeddedPostgresDataDir =
+            if cfg.database.dataDir == null then "${root}/db" else cfg.database.dataDir;
+          embeddedPostgresPort = cfg.database.embeddedPort;
+          backup = {
+            enabled = true;
+            intervalMinutes = 60;
+            retentionDays = 7;
+            dir = "${root}/data/backups";
+          };
+        };
+        storage = {
+          provider = "local_disk";
+          localDisk.baseDir = "${root}/data/storage";
+        };
+        logging = {
+          mode = "file";
+          logDir = "${root}/logs";
+        };
+        secrets = {
+          provider = "local_encrypted";
+          strictMode = true;
+          localEncrypted.keyFilePath = "${root}/secrets/master.key";
+        };
+        telemetry.enabled = cfg.telemetry;
+      };
+      overlap =
+        a: b:
+        lib.any (
+          k:
+          builtins.hasAttr k b
+          && (!(builtins.isAttrs a.${k} && builtins.isAttrs b.${k}) || overlap a.${k} b.${k})
+        ) (builtins.attrNames a);
+      configFile = json.generate "paperclip-${name}-config.json" (
+        assert lib.assertMsg (
+          !(overlap owned cfg.settings)
+        ) "Paperclip settings cannot override module-owned fields";
+        lib.recursiveUpdate cfg.settings owned
+      );
+      descriptor = {
+        version = 1;
+        home = cfg.stateDir;
+        instance = name;
+        inherit configFile;
+        inherit (cfg) credentialFiles executionProfile;
+        serverCredentials = lib.filterAttrs (_: v: v != null) {
+          auth = cfg.auth.secretFile;
+          database = cfg.database.urlFile;
+          migration = cfg.database.migrationUrlFile;
+          encryption = cfg.encryptionKeyFile;
+        };
+      }
+      // lib.optionalAttrs (cfg.manifest != null) {
+        manifestFile = json.generate "paperclip-${name}-manifest.json" cfg.manifest;
+      }
+      // lib.optionalAttrs (cfg.database.mode == "embedded-postgres") {
+        embedded = {
+          user = cfg.database.embeddedUser;
+          database = cfg.database.embeddedDatabase;
+          passwordFile = cfg.database.embeddedPasswordFile;
+        };
+      }
+      // lib.optionalAttrs (cfg.bootstrap != null) { inherit (cfg) bootstrap; };
+    in
+    {
+      inherit configFile;
+      descriptorFile = json.generate "paperclip-${name}-deployment.json" descriptor;
+    };
+  assertions =
+    instances:
+    let
+      names = builtins.attrNames instances;
+      all = builtins.attrValues instances;
+      paths = map (c: c.stateDir) all;
+      ports = lib.concatMap (
+        c: [ c.port ] ++ lib.optional (c.database.mode == "embedded-postgres") c.database.embeddedPort
+      ) all;
+      credentials = lib.concatMap (
+        c:
+        lib.filter (p: p != null) [
+          c.auth.secretFile
+          c.database.embeddedPasswordFile
+          c.encryptionKeyFile
+        ]
+      ) all;
+      databaseDir = name: instances.${name}.database.dataDir or null;
+      overlaps = a: b: a == b || lib.hasPrefix "${a}/" b || lib.hasPrefix "${b}/" a;
+      validPath =
+        p:
+        lib.hasPrefix "/" p
+        && p != "/"
+        && !(lib.hasPrefix "/nix/store" p)
+        && !(lib.hasSuffix "/" p)
+        && !(lib.hasInfix "//" p)
+        && lib.all (s: s != "." && s != "..") (lib.splitString "/" p);
+    in
+    [
+      {
+        assertion = lib.all (n: builtins.match "[a-z][a-z0-9_-]{0,30}" n != null) names;
+        message = "Paperclip instance names must be lowercase safe identifiers (max 31 characters).";
+      }
+      {
+        assertion = builtins.length ports == builtins.length (lib.unique ports);
+        message = "Paperclip listening and embedded database ports must be distinct.";
+      }
+      {
+        assertion = builtins.length credentials == builtins.length (lib.unique credentials);
+        message = "Paperclip instances require distinct authentication, encryption and embedded database credential files.";
+      }
+      {
+        assertion = lib.all (
+          p:
+          validPath p
+          &&
+            builtins.length (lib.filter (q: p == q || lib.hasPrefix "${p}/" q || lib.hasPrefix "${q}/" p) paths)
+            == 1
+        ) paths;
+        message = "Paperclip state directories must be normalized, non-store and non-overlapping.";
+      }
+      {
+        assertion = lib.all (
+          name:
+          databaseDir name == null
+          || lib.all (
+            other:
+            name == other
+            || (
+              !(overlaps (databaseDir name) instances.${other}.stateDir)
+              && (databaseDir other == null || !(overlaps (databaseDir name) (databaseDir other)))
+            )
+          ) names
+        ) names;
+        message = "Paperclip explicit database directories must not overlap another instance's database or state root.";
+      }
+    ]
+    ++ lib.concatLists (
+      lib.mapAttrsToList (name: c: [
+        {
+          assertion =
+            c.auth.enable
+            || lib.elem c.host [
+              "127.0.0.1"
+              "::1"
+              "localhost"
+            ];
+          message = "Paperclip ${name}: untrusted network binding requires authentication.";
+        }
+        {
+          assertion = c.auth.secretFile != null;
+          message = "Paperclip ${name}: scoped agent tokens require auth.secretFile, including local-trusted mode.";
+        }
+        {
+          assertion =
+            !c.publicExposure
+            || (c.auth.enable && c.auth.publicBaseUrl != null && c.database.mode == "postgres");
+          message = "Paperclip ${name}: public exposure requires authentication, a canonical URL and PostgreSQL.";
+        }
+        {
+          assertion = c.database.mode != "postgres" || c.database.urlFile != null;
+          message = "Paperclip ${name}: external PostgreSQL requires database.urlFile.";
+        }
+        {
+          assertion = c.database.mode != "embedded-postgres" || c.database.embeddedPasswordFile != null;
+          message = "Paperclip ${name}: embedded PostgreSQL requires database.embeddedPasswordFile.";
+        }
+        {
+          assertion = lib.all validPath (
+            builtins.attrValues c.credentialFiles
+            ++ lib.filter (p: p != null) [
+              c.auth.secretFile
+              c.database.urlFile
+              c.database.migrationUrlFile
+              c.database.embeddedPasswordFile
+              c.database.dataDir
+              c.encryptionKeyFile
+            ]
+            ++ lib.optional (c.bootstrap != null) c.bootstrap.passwordFile
+          );
+          message = "Paperclip ${name}: credential sources must be runtime paths outside the Nix store.";
+        }
+      ]) instances
+    );
+}
diff --git a/nixos/modules/services/misc/paperclip.nix b/nixos/modules/services/misc/paperclip.nix
new file mode 100644
index 000000000000..078101811046
--- /dev/null
+++ b/nixos/modules/services/misc/paperclip.nix
@@ -0,0 +1,223 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  shared = import ./paperclip-shared.nix { inherit lib pkgs; };
+  instances = lib.filterAttrs (_: c: c.enable) config.services.paperclip.instances;
+  render = name: c: shared.render name c;
+  localDatabases = lib.filterAttrs (_: c: c.database.local.enable) instances;
+  databaseName = name: "paperclip_${lib.replaceStrings [ "-" ] [ "_" ] name}";
+  migrationRole = c: "${c.user}-migration";
+in
+{
+  options.services.paperclip.instances = lib.mkOption {
+    default = { };
+    description = "Independent native Paperclip system services.";
+    type = lib.types.attrsOf (
+      lib.types.submodule [
+        shared.instanceOptions
+        ({ name, config, ... }: {
+          options = {
+            user = lib.mkOption {
+              type = lib.types.str;
+              default = "paperclip-${name}";
+              description = "Dedicated Unix identity.";
+            };
+            openFirewall = lib.mkOption {
+              type = lib.types.bool;
+              default = false;
+              description = "Open the listening TCP port.";
+            };
+            memoryMax = lib.mkOption {
+              type = lib.types.str;
+              default = "4G";
+              description = "systemd memory limit.";
+            };
+            tasksMax = lib.mkOption {
+              type = lib.types.ints.positive;
+              default = 512;
+              description = "systemd task limit.";
+            };
+            inaccessiblePaths = lib.mkOption {
+              type = lib.types.listOf (lib.types.strMatching "^/[^[:space:]]+$");
+              default = [ ];
+              example = [
+                "/srv/operator-workspaces"
+                "/data/private"
+              ];
+              description = "Existing paths hidden from the service mount namespace, including readable operator workspaces outside /home. Missing paths fail startup. This is stronger than read-only access.";
+            };
+            database.local.enable = lib.mkEnableOption "a local PostgreSQL database with separate runtime and migration roles, authenticated over a Unix socket";
+          };
+          config.stateDir = lib.mkDefault "/var/lib/paperclip-${name}";
+          config.database = lib.mkIf config.database.local.enable {
+            mode = lib.mkDefault "postgres";
+            urlFile = lib.mkDefault "/run/paperclip-${name}/database-url";
+            migrationUrlFile = lib.mkDefault "/run/paperclip-${name}/migration-url";
+          };
+        })
+      ]
+    );
+  };
+  config = {
+    assertions = shared.assertions instances ++ [
+      {
+        assertion =
+          builtins.length (lib.unique (map (c: c.user) (builtins.attrValues instances)))
+          == builtins.length (builtins.attrNames instances);
+        message = "Paperclip system instances require distinct service users.";
+      }
+      {
+        assertion = lib.all (c: builtins.match "[a-z][a-z0-9_-]{0,46}" c.user != null) (
+          builtins.attrValues instances
+        );
+        message = "Paperclip service users must be safe SQL/system identifiers of at most 47 characters.";
+      }
+      {
+        assertion =
+          builtins.length (lib.unique (map databaseName (builtins.attrNames localDatabases)))
+          == builtins.length (builtins.attrNames localDatabases);
+        message = "Paperclip local PostgreSQL database names must be distinct after identifier normalization.";
+      }
+      {
+        assertion = lib.all (c: c.database.mode == "postgres") (builtins.attrValues localDatabases);
+        message = "Paperclip local PostgreSQL provisioning requires database.mode = postgres.";
+      }
+    ];
+    services.postgresql = lib.mkIf (localDatabases != { }) {
+      enable = true;
+      ensureDatabases = map databaseName (builtins.attrNames localDatabases);
+      ensureUsers = lib.concatMap (c: [
+        { name = c.user; }
+        { name = migrationRole c; }
+      ]) (builtins.attrValues localDatabases);
+      authentication = lib.mkBefore (
+        lib.concatStringsSep "\n" (
+          lib.mapAttrsToList (
+            name: c: "local ${databaseName name} ${c.user},${migrationRole c} peer map=paperclip-${name}"
+          ) localDatabases
+        )
+      );
+      identMap = lib.concatStringsSep "\n" (
+        lib.mapAttrsToList (name: c: ''
+          paperclip-${name} ${c.user} ${c.user}
+          paperclip-${name} ${c.user} ${migrationRole c}
+        '') localDatabases
+      );
+    };
+    users.users = lib.mapAttrs' (
+      name: c:
+      lib.nameValuePair c.user {
+        isSystemUser = true;
+        group = c.user;
+        home = c.stateDir;
+      }
+    ) instances;
+    users.groups = lib.mapAttrs' (_: c: lib.nameValuePair c.user { }) instances;
+    systemd.tmpfiles.rules = lib.mapAttrsToList (
+      _: c: "d ${c.stateDir} 0700 ${c.user} ${c.user} -"
+    ) instances;
+    systemd.services =
+      (lib.mapAttrs' (
+        name: c:
+        lib.nameValuePair "paperclip-${name}" {
+          description = "Paperclip (${name})";
+          wantedBy = [ "multi-user.target" ];
+          after = [
+            "network-online.target"
+          ]
+          ++ lib.optional c.database.local.enable "paperclip-${name}-database.service";
+          wants = [ "network-online.target" ];
+          requires = lib.optional c.database.local.enable "paperclip-${name}-database.service";
+          preStart = lib.optionalString c.database.local.enable ''
+            printf '%s\n' 'postgresql://${c.user}@localhost:${toString config.services.postgresql.settings.port}/${databaseName name}?host=/run/postgresql' > /run/paperclip-${name}/database-url
+            printf '%s\n' 'postgresql://${migrationRole c}@localhost:${toString config.services.postgresql.settings.port}/${databaseName name}?host=/run/postgresql' > /run/paperclip-${name}/migration-url
+          '';
+          path = c.extraPackages;
+          restartTriggers = [
+            (render name c).configFile
+            (render name c).descriptorFile
+          ];
+          serviceConfig = {
+            Type = "simple";
+            User = c.user;
+            Group = c.user;
+            ExecStart = "${c.package}/bin/paperclip-deployment ${(render name c).descriptorFile}";
+            WorkingDirectory = c.stateDir;
+            RuntimeDirectory = "paperclip-${name}";
+            RuntimeDirectoryMode = "0700";
+            # Keep nonsecret peer-connection files available to offline apply after
+            # an explicit stop. They are recreated at the next boot/start.
+            RuntimeDirectoryPreserve = if c.database.local.enable then "yes" else "no";
+            Environment = [
+              "XDG_RUNTIME_DIR=/run/paperclip-${name}"
+              "HOME=${c.stateDir}"
+            ];
+            UMask = "0077";
+            Restart = "on-failure";
+            RestartSec = 5;
+            KillMode = "mixed";
+            TimeoutStopSec = 120;
+            ProtectSystem = "strict";
+            ProtectHome = true;
+            # Read-only mounts do not prevent reading workspaces or connecting
+            # to privileged Unix sockets. These paths are hidden, not read-only.
+            InaccessiblePaths =
+              (map (p: "-${p}") [
+                "/run/docker.sock"
+                "/run/containerd"
+                "/run/podman"
+                "/run/libvirt"
+                "/nix/var/nix/daemon-socket"
+              ])
+              ++ c.inaccessiblePaths;
+            PrivateTmp = true;
+            ReadWritePaths = [ c.stateDir ] ++ lib.optional (c.database.dataDir != null) c.database.dataDir;
+            NoNewPrivileges = true;
+            ProtectKernelTunables = true;
+            ProtectKernelModules = true;
+            ProtectControlGroups = true;
+            RestrictSUIDSGID = true;
+            LockPersonality = true;
+            CapabilityBoundingSet = "";
+            MemoryMax = c.memoryMax;
+            TasksMax = c.tasksMax;
+          };
+        }
+      ) instances)
+      // (lib.mapAttrs' (
+        name: c:
+        lib.nameValuePair "paperclip-${name}-database" {
+          description = "Paperclip (${name}) PostgreSQL role grants";
+          after = [ "postgresql-setup.service" ];
+          requires = [ "postgresql-setup.service" ];
+          environment.PGPORT = toString config.services.postgresql.settings.port;
+          serviceConfig = {
+            Type = "oneshot";
+            User = "postgres";
+            RemainAfterExit = true;
+          };
+          script = ''
+            ${config.services.postgresql.package}/bin/psql -v ON_ERROR_STOP=1 -d postgres <<'SQL'
+            ALTER DATABASE "${databaseName name}" OWNER TO "${migrationRole c}";
+            REVOKE ALL ON DATABASE "${databaseName name}" FROM PUBLIC;
+            GRANT CONNECT ON DATABASE "${databaseName name}" TO "${c.user}";
+            SQL
+            ${config.services.postgresql.package}/bin/psql -v ON_ERROR_STOP=1 -d '${databaseName name}' <<'SQL'
+            REVOKE CREATE ON SCHEMA public FROM PUBLIC;
+            GRANT USAGE ON SCHEMA public TO "${c.user}";
+            ALTER DEFAULT PRIVILEGES FOR ROLE "${migrationRole c}" GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO "${c.user}";
+            ALTER DEFAULT PRIVILEGES FOR ROLE "${migrationRole c}" GRANT USAGE, SELECT ON SEQUENCES TO "${c.user}";
+            ALTER DEFAULT PRIVILEGES FOR ROLE "${migrationRole c}" GRANT USAGE ON SCHEMAS TO "${c.user}";
+            SQL
+          '';
+        }
+      ) localDatabases);
+    networking.firewall.allowedTCPPorts = map (c: c.port) (
+      builtins.attrValues (lib.filterAttrs (_: c: c.openFirewall) instances)
+    );
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 538af4363980..5037173bad24 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1450,6 +1450,7 @@ in
   pangolin = runTest ./pangolin.nix;
   pantalaimon = runTest ./matrix/pantalaimon.nix;
   pantheon = runTest ./pantheon.nix;
+  paperclip = handleTestOn [ "x86_64-linux" ] ./paperclip.nix { };
   paperless = runTest ./paperless.nix;
   papra = runTest ./papra.nix;
   paretosecurity = runTest ./paretosecurity.nix;
diff --git a/nixos/tests/paperclip.nix b/nixos/tests/paperclip.nix
new file mode 100644
index 000000000000..e1a67279db82
--- /dev/null
+++ b/nixos/tests/paperclip.nix
@@ -0,0 +1,269 @@
+{ lib, pkgs, ... }:
+let
+  package = pkgs.paperclip;
+  fakeGateway = pkgs.writeText "paperclip-fake-hermes.py" ''
+    import json
+    import re
+    import urllib.error
+    import urllib.request
+    from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
+    from pathlib import Path
+
+    root = Path("/var/lib/hermes-fixture")
+    runs = {}
+
+    def call_controller(base, company_id, token):
+        callback = urllib.request.Request(
+            base + "/api/companies/" + company_id + "/issues?limit=1",
+            headers={"Authorization": "Bearer " + token},
+        )
+        try:
+            with urllib.request.urlopen(callback, timeout=10) as response:
+                return response.status
+        except urllib.error.HTTPError as error:
+            return error.code
+
+    class Gateway(BaseHTTPRequestHandler):
+        def log_message(self, *args):
+            pass
+
+        def send_json(self, status, payload):
+            body = json.dumps(payload).encode()
+            self.send_response(status)
+            self.send_header("Content-Type", "application/json")
+            self.send_header("Content-Length", str(len(body)))
+            self.end_headers()
+            self.wfile.write(body)
+
+        def authorized(self):
+            if self.headers.get("Authorization") == "Bearer " + (root / "gateway-key").read_text().strip():
+                return True
+            self.send_json(401, {"error": "unauthorized"})
+            return False
+
+        def do_POST(self):
+            if not self.authorized():
+                return
+            if self.path == "/v1/runs":
+                request = json.loads(self.rfile.read(int(self.headers["Content-Length"])))
+                text = request.get("input", "")
+                company = re.search(r"^- Company ID: ([0-9a-f-]+)$", text, re.M)
+                base = re.search(r"^- Paperclip API URL: (http://[^\s]+)$", text, re.M)
+                callback_status = None
+                cross_company_status = None
+                if company and base and (root / "callback-key").exists():
+                    token = (root / "callback-key").read_text().strip()
+                    callback_status = call_controller(base.group(1), company.group(1), token)
+                    if (root / "other-company").exists():
+                        cross_company_status = call_controller(base.group(1), (root / "other-company").read_text().strip(), token)
+                run_id = "fixture-" + str(len(runs) + 1)
+                held = root / "hold-next"
+                status = "running" if held.exists() else "completed"
+                held.unlink(missing_ok=True)
+                runs[run_id] = {"status": status, "stops": 0, "callbackStatus": callback_status, "crossCompanyStatus": cross_company_status}
+                self.send_json(200, {"run_id": run_id, "status": "started"})
+            elif self.path.endswith("/stop"):
+                run_id = self.path.split("/")[3]
+                if run_id not in runs:
+                    self.send_json(404, {"error": "missing"})
+                    return
+                runs[run_id]["status"] = "cancelled"
+                runs[run_id]["stops"] += 1
+                self.send_json(200, {"status": "cancelled"})
+            else:
+                self.send_json(404, {"error": "missing"})
+
+        def do_GET(self):
+            if self.path == "/__fixture/status":
+                self.send_json(200, {"runs": runs})
+                return
+            if not self.authorized():
+                return
+            run_id = self.path.split("/")[3] if self.path.startswith("/v1/runs/") else ""
+            run = runs.get(run_id)
+            if run is None:
+                self.send_json(404, {"error": "missing"})
+            elif self.path.endswith("/events"):
+                if run["status"] == "running":
+                    self.send_response(204)
+                    self.end_headers()
+                    return
+                body = ("event: run." + run["status"] + "\ndata: " + json.dumps({"status": run["status"], "output": "fixture completed"}) + "\n\n").encode()
+                self.send_response(200)
+                self.send_header("Content-Type", "text/event-stream")
+                self.send_header("Content-Length", str(len(body)))
+                self.end_headers()
+                self.wfile.write(body)
+            else:
+                self.send_json(200, {"status": run["status"], "output": "fixture completed"})
+
+    ThreadingHTTPServer(("0.0.0.0", 8642), Gateway).serve_forever()
+  '';
+in
+{
+  name = "paperclip";
+  meta.maintainers = [ lib.maintainers.caniko ];
+  nodes = {
+    worker = { ... }: {
+      virtualisation.memorySize = 1024;
+      networking.firewall.allowedTCPPorts = [ 8642 ];
+      users.groups.hermes-fixture = { };
+      users.users.hermes-fixture = {
+        isSystemUser = true;
+        group = "hermes-fixture";
+      };
+      systemd.services.hermes-fixture-credentials = {
+        requiredBy = [ "hermes-fixture.service" ];
+        before = [ "hermes-fixture.service" ];
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+        };
+        script = ''
+          umask 0077
+          install -d -m 0700 -o hermes-fixture -g hermes-fixture /var/lib/hermes-fixture
+          test -f /var/lib/hermes-fixture/gateway-key || ${pkgs.openssl}/bin/openssl rand -hex 32 > /var/lib/hermes-fixture/gateway-key
+          chown hermes-fixture:hermes-fixture /var/lib/hermes-fixture/gateway-key
+        '';
+      };
+      systemd.services.hermes-fixture = {
+        wantedBy = [ "multi-user.target" ];
+        after = [ "hermes-fixture-credentials.service" ];
+        serviceConfig = {
+          User = "hermes-fixture";
+          Group = "hermes-fixture";
+          ExecStart = "${pkgs.python3}/bin/python3 ${fakeGateway}";
+          ProtectSystem = "strict";
+          ProtectHome = true;
+          ReadWritePaths = [ "/var/lib/hermes-fixture" ];
+          NoNewPrivileges = true;
+        };
+      };
+      environment.systemPackages = [
+        pkgs.curl
+        pkgs.jq
+      ];
+    };
+    controller = { lib, ... }: {
+      virtualisation = {
+        memorySize = 8192;
+        cores = 4;
+        diskSize = 24576;
+      };
+      services.paperclip.instances.control = {
+        enable = true;
+        executionProfile = "trusted-local";
+        host = "0.0.0.0";
+        port = 3115;
+        openFirewall = true;
+        allowedHostnames = [ "controller" ];
+        auth = {
+          secretFile = "/var/lib/paperclip-control/credentials/auth";
+          publicBaseUrl = "http://controller:3115";
+        };
+        database.local.enable = true;
+        bootstrap = {
+          email = "operator@example.test";
+          name = "Fixture operator";
+          passwordFile = "/var/lib/paperclip-control/credentials/password";
+        };
+        credentialFiles.gateway = "/var/lib/paperclip-control/credentials/gateway";
+        manifest = {
+          version = 1;
+          owner = "split-network-fixture";
+          companies.example.fields.name = "Split fixture";
+          companies.other.fields.name = "Other company";
+          agents.worker = {
+            company = "example";
+            fields = {
+              name = "Remote worker";
+              adapterType = "hermes_gateway";
+              adapterConfig = {
+                apiBaseUrl = "http://worker:8642";
+                paperclipApiUrl = "http://controller:3115";
+                dangerouslyAllowInsecureRemoteHttp = true;
+              };
+            };
+            credentials.apiKey = "gateway";
+          };
+        };
+      };
+      systemd.services.paperclip-control.serviceConfig.Restart = lib.mkForce "no";
+      systemd.services.paperclip-fixture-credentials = {
+        requiredBy = [ "paperclip-control.service" ];
+        before = [ "paperclip-control.service" ];
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+        };
+        script = ''
+          umask 0077
+          root=/var/lib/paperclip-control/credentials
+          install -d -m 0700 -o paperclip-control -g paperclip-control "$root"
+          for key in auth password; do
+            test -f "$root/$key" || ${pkgs.openssl}/bin/openssl rand -hex 32 > "$root/$key"
+            chown paperclip-control:paperclip-control "$root/$key"
+          done
+          install -m 0600 -o paperclip-control -g paperclip-control /tmp/shared/gateway-key "$root/gateway"
+        '';
+      };
+      environment.systemPackages = [
+        package
+        pkgs.curl
+        pkgs.jq
+        pkgs.python3
+      ];
+    };
+  };
+  testScript = ''
+    import json
+    worker.start()
+    worker.wait_for_open_port(8642)
+    worker.fail("curl -fsS http://localhost:8642/v1/runs/unknown")
+    worker.succeed("install -m 0600 /var/lib/hermes-fixture/gateway-key /tmp/shared/gateway-key")
+
+    controller.start()
+    controller.wait_until_succeeds("curl -fsS http://controller:3115/api/health | jq -e '.status == \"ok\"'", timeout=180)
+    controller.fail("curl -fsS http://controller:3115/api/companies")
+    worker.fail("test -e /var/lib/paperclip-control/credentials/auth")
+    worker.fail("test -e /run/postgresql/.s.PGSQL.5432")
+    controller.succeed("jq -n --rawfile password /var/lib/paperclip-control/credentials/password '{email: \"operator@example.test\", password: ($password | rtrimstr(\"\\n\"))}' > /run/login.json")
+    controller.succeed("curl -fsS -c /run/board-cookies -H 'Content-Type: application/json' -H 'Origin: http://controller:3115' --data-binary @/run/login.json http://controller:3115/api/auth/sign-in/email > /run/login-response.json")
+    controller.succeed("jq -e '.user.email == \"operator@example.test\"' /run/login-response.json")
+    bindings = json.loads(controller.succeed("cat /var/lib/paperclip-control/instances/control/deployment-bindings.json"))["bindings"]
+    agent_id = bindings["agent/worker"]
+    controller.succeed(f"printf '%s\\n' {bindings['company/other']} > /tmp/shared/other-company")
+    worker.succeed("install -m 0644 -o hermes-fixture -g hermes-fixture /tmp/shared/other-company /var/lib/hermes-fixture/other-company")
+    controller.succeed("rm /tmp/shared/other-company")
+    controller.succeed(f"curl -fsS -b /run/board-cookies -H 'Content-Type: application/json' -H 'Origin: http://controller:3115' --data '{{\"name\":\"callback\"}}' http://controller:3115/api/agents/{agent_id}/keys > /run/callback-key.json")
+    key_id = json.loads(controller.succeed("cat /run/callback-key.json"))["id"]
+    controller.succeed("jq -r .token /run/callback-key.json > /tmp/shared/callback-key && chmod 0600 /tmp/shared/callback-key")
+    worker.succeed("install -m 0600 -o hermes-fixture -g hermes-fixture /tmp/shared/callback-key /var/lib/hermes-fixture/callback-key")
+    controller.succeed("rm /tmp/shared/gateway-key /tmp/shared/callback-key")
+
+    def invoke():
+        controller.succeed(f"curl -fsS -b /run/board-cookies -H 'Content-Type: application/json' -H 'Origin: http://controller:3115' --data '{{}}' http://controller:3115/api/agents/{agent_id}/heartbeat/invoke > /run/invoked.json")
+        run_id = json.loads(controller.succeed("cat /run/invoked.json"))["id"]
+        controller.wait_until_succeeds(f"curl -fsS -b /run/board-cookies http://controller:3115/api/heartbeat-runs/{run_id} | jq -e '.status == \"succeeded\"'", timeout=120)
+        return run_id
+
+    invoke()
+    worker.succeed("curl -fsS http://localhost:8642/__fixture/status | jq -e '.runs[\"fixture-1\"].callbackStatus == 200 and .runs[\"fixture-1\"].crossCompanyStatus == 403'")
+    controller.succeed("systemctl restart paperclip-control.service")
+    controller.wait_until_succeeds("curl -fsS http://controller:3115/api/health | jq -e '.status == \"ok\"'", timeout=120)
+    assert json.loads(controller.succeed("cat /var/lib/paperclip-control/instances/control/deployment-bindings.json"))["bindings"] == bindings
+    invoke()
+    worker.succeed("curl -fsS http://localhost:8642/__fixture/status | jq -e '.runs[\"fixture-2\"].callbackStatus == 200 and .runs[\"fixture-2\"].crossCompanyStatus == 403'")
+    controller.succeed(f"curl -fsS -X DELETE -b /run/board-cookies -H 'Origin: http://controller:3115' http://controller:3115/api/agents/{agent_id}/keys/{key_id} > /run/revoked.json")
+    invoke()
+    worker.succeed("curl -fsS http://localhost:8642/__fixture/status | jq -e '.runs[\"fixture-3\"].callbackStatus == 401'")
+    worker.succeed("install -m 0600 -o hermes-fixture -g hermes-fixture /dev/null /var/lib/hermes-fixture/hold-next")
+    controller.succeed(f"curl -fsS -b /run/board-cookies -H 'Content-Type: application/json' -H 'Origin: http://controller:3115' --data '{{}}' http://controller:3115/api/agents/{agent_id}/heartbeat/invoke > /run/active.json")
+    active_id = json.loads(controller.succeed("cat /run/active.json"))["id"]
+    worker.wait_until_succeeds("curl -fsS http://localhost:8642/__fixture/status | jq -e '.runs[\"fixture-4\"].status == \"running\"'", timeout=120)
+    controller.succeed(f"curl -fsS -b /run/board-cookies -H 'Content-Type: application/json' -H 'Origin: http://controller:3115' --data '{{}}' http://controller:3115/api/heartbeat-runs/{active_id}/cancel > /run/cancelled.json")
+    controller.wait_until_succeeds(f"curl -fsS -b /run/board-cookies http://controller:3115/api/heartbeat-runs/{active_id} | jq -e '.status == \"cancelled\" and .resultJson.executionCancellation.state == \"acknowledged\"'", timeout=120)
+    worker.succeed("curl -fsS http://localhost:8642/__fixture/status | jq -e '.runs[\"fixture-4\"].status == \"cancelled\" and .runs[\"fixture-4\"].stops == 1'")
+    controller.succeed("pid=$(systemctl show paperclip-control -p MainPID --value); ! tr '\\0' '\\n' < /proc/$pid/environ | grep -E '^(BETTER_AUTH_SECRET|DATABASE_URL|DATABASE_MIGRATION_URL)='")
+  '';
+}
diff --git a/pkgs/by-name/pa/paperclip/package.nix b/pkgs/by-name/pa/paperclip/package.nix
new file mode 100644
index 000000000000..9bc17d2b9c3c
--- /dev/null
+++ b/pkgs/by-name/pa/paperclip/package.nix
@@ -0,0 +1,236 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  rustPlatform,
+  runCommand,
+  nodejs,
+  pnpm_10,
+  pnpmConfigHook,
+  makeWrapper,
+  python3,
+  pkg-config,
+  cmake,
+  coreutils,
+  postgresql,
+  vips,
+  openssh,
+  patchelf,
+  procps,
+  which,
+  curl,
+  gh,
+  git,
+  jq,
+  lsof,
+  ripgrep,
+  wget,
+}:
+let
+  version = "0.3.1-unstable-2026-09-26";
+  # Draft packaging source. Replace with a paperclipai release before merging.
+  src = fetchFromGitHub {
+    owner = "caniko";
+    repo = "paperclip";
+    rev = "7d4855648ae08dbf8265322969fcf707a9b9090a";
+    hash = "sha256-s0v1FvyQ0sFZ9Ua/1qFr3CGGS6EQLKuSa+z7kAh5aco=";
+  };
+  runtimePath = lib.makeBinPath [
+    curl
+    gh
+    git
+    jq
+    lsof
+    openssh
+    postgresql
+    procps
+    ripgrep
+    wget
+  ];
+  runner = rustPlatform.buildRustPackage {
+    pname = "paperclip-runnerd";
+    inherit version;
+    src = "${src}/packages/paperclip-runner";
+    cargoRoot = "runner";
+    buildAndTestSubdir = "runner";
+    cargoLock.lockFile = "${src}/packages/paperclip-runner/runner/Cargo.lock";
+    cargoBuildFlags = [ "--bin=paperclip-runnerd" ];
+    nativeBuildInputs = [
+      cmake
+      pkg-config
+    ];
+    nativeCheckInputs = [
+      procps
+      which
+    ];
+    postPatch = ''
+      substituteInPlace runner/crates/runner-core/src/codex_provider.rs \
+        --replace-fail '"/bin/cat"' '"${coreutils}/bin/cat"'
+      substituteInPlace runner/crates/runner-core/tests/codex_provider.rs \
+        --replace-fail '"/bin/kill"' '"${procps}/bin/kill"'
+      substituteInPlace runner/crates/runner-core/tests/process_supervisor.rs \
+        --replace-fail '"/usr/bin/which"' '"${which}/bin/which"'
+      substituteInPlace runner/crates/runner-core/src/process_supervisor.rs \
+        --replace-fail 'Command::new("kill")' 'Command::new("${procps}/bin/kill")'
+    '';
+  };
+  unwrapped = stdenv.mkDerivation (finalAttrs: {
+    pname = "paperclip";
+    inherit version src;
+    strictDeps = true;
+    nativeBuildInputs = [
+      nodejs
+      pnpm_10
+      pnpmConfigHook
+      makeWrapper
+      python3
+      pkg-config
+    ];
+    buildInputs = [
+      postgresql
+      vips
+    ];
+    postPatch = ''
+      substituteInPlace server/src/services/railway-ssh.ts \
+        --replace-fail '"/usr/bin/ssh-keygen"' '"${openssh}/bin/ssh-keygen"' \
+        --replace-fail '"/usr/bin/ssh"' '"${openssh}/bin/ssh"'
+    '';
+    pnpmInstallFlags = [ "--shamefully-hoist" ];
+    pnpmWorkspaces = [
+      "paperclipai..."
+      "@paperclipai/ui..."
+    ];
+    prePnpmInstall = ''
+      pnpm config set network-concurrency 4
+      pnpm config set fetch-retries 5
+      pnpm config set fetch-retry-mintimeout 20000
+      pnpm config set fetch-retry-maxtimeout 120000
+      pnpm config set fetch-timeout 600000
+      ${nodejs}/bin/node scripts/nix-pnpm-patch-hashes.mjs
+    '';
+    pnpmDeps = fetchPnpmDeps {
+      inherit (finalAttrs)
+        pname
+        version
+        src
+        pnpmWorkspaces
+        prePnpmInstall
+        ;
+      pnpm = pnpm_10;
+      fetcherVersion = 4;
+      hash = "sha256-e2PGbttFzg89GKuJOdO0F+VcVu6wYFevs1UI/E8M+2g=";
+    };
+    buildPhase = ''
+      runHook preBuild
+      pnpm --filter @paperclipai/paperclip-runner build:typescript
+      mkdir -p packages/paperclip-runner/dist/bin
+      cp ${runner}/bin/paperclip-runnerd packages/paperclip-runner/dist/bin/
+      ${nodejs}/bin/node --input-type=module -e '
+        import fs from "node:fs";
+        const file = "server/package.json";
+        const manifest = JSON.parse(fs.readFileSync(file));
+        manifest.scripts["prepare:runner-vendor"] = "pnpm --filter @paperclipai/paperclip-runner build:typescript";
+        fs.writeFileSync(file, JSON.stringify(manifest));
+      '
+      pnpm --filter @paperclipai/ui build
+      pnpm --filter @paperclipai/plugin-sdk build
+      NODE_OPTIONS=--max-old-space-size=4096 pnpm --filter @paperclipai/server build
+      pnpm --filter paperclipai build
+      test -f server/dist/index.js
+      test -f cli/dist/index.js
+      runHook postBuild
+    '';
+    installPhase = ''
+      runHook preInstall
+      mkdir -p "$out/lib/paperclip" "$out/bin"
+      cp -R . "$out/lib/paperclip"
+      makeWrapper ${nodejs}/bin/node "$out/bin/paperclip" \
+        --add-flags "$out/lib/paperclip/cli/dist/index.js" \
+        --set-default NODE_ENV production \
+        --set-default PAPERCLIP_BUILD_VERSION ${lib.escapeShellArg version} \
+        --prefix PATH : ${lib.escapeShellArg runtimePath}
+      makeWrapper ${nodejs}/bin/node "$out/bin/paperclip-server" \
+        --add-flags "--import $out/lib/paperclip/server/node_modules/tsx/dist/loader.mjs" \
+        --add-flags "$out/lib/paperclip/server/dist/index.js" \
+        --set-default NODE_ENV production \
+        --set-default PAPERCLIP_BUILD_VERSION ${lib.escapeShellArg version} \
+        --set-default SERVE_UI true \
+        --set-default HOST 127.0.0.1 \
+        --set-default PORT 3100 \
+        --prefix PATH : ${lib.escapeShellArg runtimePath}
+      runHook postInstall
+    '';
+    meta = {
+      description = "Control plane for autonomous AI companies";
+      homepage = "https://github.com/paperclipai/paperclip";
+      license = lib.licenses.mit;
+      maintainers = [ lib.maintainers.caniko ];
+      mainProgram = "paperclip";
+      platforms = [ "x86_64-linux" ];
+    };
+  });
+  # Embedded PostgreSQL binaries use an FHS interpreter and look for unversioned
+  # sonames. Repair the immutable bundle before exposing it as a service package.
+  runtime =
+    runCommand "paperclip-${version}"
+      {
+        pname = "paperclip";
+        inherit version;
+        inherit (unwrapped) meta;
+        passthru.unwrapped = unwrapped;
+        dontFixup = true;
+      }
+      ''
+        cp -a --reflink=auto ${unwrapped} "$out"
+        chmod u+w "$out/bin/paperclip" "$out/bin/paperclip-server"
+        substituteInPlace "$out/bin/paperclip" "$out/bin/paperclip-server" \
+          --replace-fail ${unwrapped} "$out"
+
+        while IFS= read -r -d "" executable; do
+          if ${patchelf}/bin/patchelf --print-interpreter "$executable" >/dev/null 2>&1; then
+            chmod u+w "$executable"
+            ${patchelf}/bin/patchelf --set-interpreter ${lib.escapeShellArg stdenv.cc.bintools.dynamicLinker} "$executable"
+          fi
+        done < <(find "$out/lib/paperclip/node_modules/.pnpm" \
+          -path '*/@embedded-postgres/*/native/bin/*' -type f -print0)
+
+        while IFS= read -r -d "" library; do
+          libDir="$(dirname "$library")"
+          libraryName="$(basename "$library")"
+          aliasName="$(printf '%s\n' "$libraryName" | sed -E 's/^(lib.+\.so\.[0-9]+)\.[0-9]+(\.[0-9]+)?$/\1/')"
+          if [ "$aliasName" = "$libraryName" ] || [ -e "$libDir/$aliasName" ]; then
+            continue
+          fi
+          chmod u+w "$libDir"
+          ln -s "$libraryName" "$libDir/$aliasName"
+          chmod u-w "$libDir"
+        done < <(find "$out/lib/paperclip/node_modules/.pnpm" \
+          -path '*/@embedded-postgres/*/native/lib/lib*.so.*.*' -type f -print0)
+      '';
+in
+runCommand "paperclip-${version}"
+  {
+    pname = "paperclip";
+    inherit version;
+    inherit (runtime) meta;
+    nativeBuildInputs = [ makeWrapper ];
+    passthru = {
+      inherit runtime unwrapped;
+      runnerd = runner;
+    };
+  }
+  ''
+    mkdir -p "$out/bin"
+    ln -s ${runtime}/lib "$out/lib"
+    makeWrapper ${runtime}/bin/paperclip "$out/bin/paperclip" \
+      --prefix PATH : ${lib.escapeShellArg (lib.makeBinPath [ nodejs ])}
+    makeWrapper ${runtime}/bin/paperclip-server "$out/bin/paperclip-server" \
+      --prefix PATH : ${lib.escapeShellArg (lib.makeBinPath [ nodejs ])} \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ stdenv.cc.cc.lib ]}
+    makeWrapper ${nodejs}/bin/node "$out/bin/paperclip-deployment" \
+      --add-flags "--import ${runtime}/lib/paperclip/server/node_modules/tsx/dist/loader.mjs" \
+      --add-flags "${runtime}/lib/paperclip/server/dist/deployment-entry.js" \
+      --prefix PATH : ${lib.escapeShellArg "${lib.makeBinPath [ nodejs ]}:${runtimePath}"} \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ stdenv.cc.cc.lib ]}
+  ''
