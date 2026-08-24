From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nodebb: init module
Date: Mon, 24 Aug 2026 13:56:01 +0000
Message-ID: <556079.patch.90784f7ab8c3@nixpkgs.nixlore.dev>
In-Reply-To: <556079@nixpkgs.nixlore.dev>
References: <556079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556079/commits/90784f7ab8c38405807a280cc881a450a4ac61fc
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Defaults to PostgreSQL. createLocally uses peer auth on the unix
socket (apply rewrites the default host). Redis is supported;
Mongo is external-only. Extra plugins come from
nodebb.withPackages.

The VM test follows test/helpers/index.js: CSRF, write-API login,
topic create, then restart and check /api/recent. It probes
/api/v3/ping rather than grepping the Harmony homepage. Bundled
web-push is skipped on http:// URLs (VAPID wants https or mailto).

Assisted-by: Grok Build (xAI Grok 4.6)
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/nodebb.nix    | 408 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   5 +
 nixos/tests/nodebb/basic.nix                  | 124 ++++++
 nixos/tests/nodebb/default.nix                |  16 +
 nixos/tests/nodebb/eval.nix                   |  31 ++
 nixos/tests/nodebb/nodebb-api.py              | 120 ++++++
 8 files changed, 707 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/nodebb.nix
 create mode 100644 nixos/tests/nodebb/basic.nix
 create mode 100644 nixos/tests/nodebb/default.nix
 create mode 100644 nixos/tests/nodebb/eval.nix
 create mode 100644 nixos/tests/nodebb/nodebb-api.py

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 09593bc37dca..bd90f5970c19 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -24,6 +24,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [NodeBB](https://nodebb.org/), a Node.js forum that can federate over ActivityPub. Available as [services.nodebb](#opt-services.nodebb.enable).
+
 - [Portmaster](https://safing.io/portmaster/), a privacy-focused application
   firewall, is available through
   [services.portmaster](#opt-services.portmaster.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3edb228a793a..c55fef368ea3 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1784,6 +1784,7 @@
   ./services/web-apps/nifi.nix
   ./services/web-apps/nipap.nix
   ./services/web-apps/node-red.nix
+  ./services/web-apps/nodebb.nix
   ./services/web-apps/nostr-rs-relay.nix
   ./services/web-apps/ocis.nix
   ./services/web-apps/olivetin.nix
diff --git a/nixos/modules/services/web-apps/nodebb.nix b/nixos/modules/services/web-apps/nodebb.nix
new file mode 100644
index 000000000000..21fa33861ee5
--- /dev/null
+++ b/nixos/modules/services/web-apps/nodebb.nix
@@ -0,0 +1,408 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.nodebb;
+  settingsFormat = pkgs.formats.json { };
+  extraPluginIds = cfg.package.extraPluginIds or [ ];
+  dbType = cfg.database.type;
+
+  # web-push VAPID subject must be https: or mailto:.
+  defaultPlugins =
+    lib.filter (
+      p: p != "nodebb-plugin-web-push" || lib.hasPrefix "https://" cfg.settings.url
+    ) cfg.package.defaultPlugins
+    ++ extraPluginIds;
+
+  configFile =
+    let
+      unused = lib.filter (name: dbType != name) [
+        "mongo"
+        "postgres"
+        "redis"
+      ];
+    in
+    settingsFormat.generate "config.json" (
+      (lib.removeAttrs cfg.settings (unused ++ [ "database" ]))
+      // {
+        database = dbType;
+        plugins.active = cfg.plugins;
+        acpPluginInstallDisabled = true;
+      }
+    );
+
+  applyPassword =
+    if cfg.database.passwordFile != null then
+      ''
+        password=$(cat ${cfg.database.passwordFile})
+        jq --arg p "$password" '.${dbType}.password = $p' \
+          "$dest/config.json" > "$dest/config.json.new"
+        chmod 0600 "$dest/config.json.new"
+        mv "$dest/config.json.new" "$dest/config.json"
+      ''
+    else
+      ''
+        jq 'del(.${dbType}.password)' \
+          "$dest/config.json" > "$dest/config.json.new"
+        chmod 0600 "$dest/config.json.new"
+        mv "$dest/config.json.new" "$dest/config.json"
+      '';
+in
+{
+  options.services.nodebb = {
+    enable = lib.mkEnableOption "NodeBB";
+    package = lib.mkPackageOption pkgs "nodebb" { };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "nodebb";
+      description = "The user NodeBB runs as.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "nodebb";
+      description = "The group NodeBB runs as.";
+    };
+
+    plugins = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = defaultPlugins;
+      defaultText = lib.literalExpression ''
+        (lib.filter (p: p != "nodebb-plugin-web-push" || lib.hasPrefix "https://" config.services.nodebb.settings.url)
+          config.services.nodebb.package.defaultPlugins)
+        ++ (config.services.nodebb.package.extraPluginIds or [ ])
+      '';
+      example = [
+        "nodebb-plugin-markdown"
+        "nodebb-theme-harmony"
+      ];
+      description = ''
+        Plugin ids written to `plugins.active` in config.json. nconf resolves
+        `nconf.get("plugins:active")` to this nested list, which overrides the
+        database plugin set. Must include the active theme
+        (`nodebb-theme-harmony` by default) or setup fails. web-push is omitted
+        unless `settings.url` is https.
+
+        Extra packaged plugins come from `package = pkgs.nodebb.withPackages
+        (ps: [ … ])`; list their ids here if you override this option instead
+        of using the default.
+      '';
+    };
+
+    admin = {
+      username = lib.mkOption {
+        type = lib.types.str;
+        example = "admin";
+        description = "Admin username created on first setup.";
+      };
+
+      email = lib.mkOption {
+        type = lib.types.str;
+        example = "admin@example.com";
+        description = "Admin email created on first setup.";
+      };
+
+      passwordFile = lib.mkOption {
+        type = lib.types.path;
+        description = "File containing the admin password (first setup only).";
+      };
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to open `settings.port` in the firewall.";
+    };
+
+    database = {
+      type = lib.mkOption {
+        type = lib.types.enum [
+          "mongo"
+          "postgres"
+          "redis"
+        ];
+        default = "postgres";
+        description = "Primary database backend. Written to config.json as `database`.";
+      };
+
+      createLocally = lib.mkEnableOption "a local PostgreSQL or Redis instance for NodeBB";
+
+      passwordFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        description = ''
+          File containing the database password. Required for MongoDB and for
+          PostgreSQL when not using peer authentication. Optional for Redis.
+        '';
+      };
+    };
+
+    settings = lib.mkOption {
+      description = "Settings written to NodeBB's config.json.";
+      type = lib.types.submodule {
+        freeformType = settingsFormat.type;
+        options = {
+          url = lib.mkOption {
+            type = lib.types.str;
+            default = "http://localhost:4567";
+            description = "Public URL of this NodeBB.";
+          };
+
+          port = lib.mkOption {
+            type = lib.types.port;
+            default = 4567;
+            description = "Port NodeBB listens on.";
+          };
+
+          mongo = {
+            host = lib.mkOption {
+              type = lib.types.str;
+              default = "127.0.0.1";
+              description = "MongoDB host.";
+            };
+            port = lib.mkOption {
+              type = lib.types.port;
+              default = 27017;
+              description = "MongoDB port.";
+            };
+            username = lib.mkOption {
+              type = lib.types.str;
+              default = "nodebb";
+              description = "MongoDB user.";
+            };
+            database = lib.mkOption {
+              type = lib.types.str;
+              default = "nodebb";
+              description = "MongoDB database name.";
+            };
+          };
+
+          postgres = {
+            host = lib.mkOption {
+              type = lib.types.str;
+              default = "127.0.0.1";
+              # mkDefault in config recurses: generating config.json forces
+              # every settings.* value, including this one, whose mkIf would
+              # read cfg.settings. apply only reads database.createLocally + type.
+              apply =
+                host:
+                if cfg.database.createLocally && dbType == "postgres" && host == "127.0.0.1" then
+                  "/run/postgresql"
+                else
+                  host;
+              description = ''
+                PostgreSQL host. With `database.createLocally`, the default
+                `127.0.0.1` is rewritten to the unix socket so the service can
+                use peer authentication. Set a different host to keep TCP.
+              '';
+            };
+            port = lib.mkOption {
+              type = lib.types.port;
+              default = 5432;
+              description = "PostgreSQL port.";
+            };
+            username = lib.mkOption {
+              type = lib.types.str;
+              default = "nodebb";
+              description = "PostgreSQL user.";
+            };
+            database = lib.mkOption {
+              type = lib.types.str;
+              default = "nodebb";
+              description = "PostgreSQL database name.";
+            };
+            ssl = lib.mkOption {
+              type = lib.types.bool;
+              default = false;
+              description = "Whether to use TLS for PostgreSQL.";
+            };
+          };
+
+          redis = {
+            host = lib.mkOption {
+              type = lib.types.str;
+              default = "127.0.0.1";
+              description = "Redis host.";
+            };
+            port = lib.mkOption {
+              type = lib.types.port;
+              default = 6379;
+              description = "Redis port.";
+            };
+            database = lib.mkOption {
+              type = lib.types.int;
+              default = 0;
+              description = "Redis database index.";
+            };
+          };
+        };
+      };
+      default = { };
+    };
+  };
+
+  config = lib.mkMerge [
+    (lib.mkIf cfg.enable {
+      assertions = [
+        {
+          assertion = !(cfg.database.createLocally && dbType == "mongo");
+          message = "services.nodebb.database.createLocally does not provision MongoDB. Use an external MongoDB or set database.type to postgres or redis.";
+        }
+        {
+          assertion =
+            dbType != "postgres"
+            || cfg.database.passwordFile != null
+            || cfg.settings.postgres.host == "/run/postgresql";
+          message = "services.nodebb.database.passwordFile is required for PostgreSQL unless settings.postgres.host is the local unix socket.";
+        }
+        {
+          assertion = dbType != "mongo" || cfg.database.passwordFile != null;
+          message = "services.nodebb.database.passwordFile is required when using MongoDB.";
+        }
+        {
+          assertion =
+            !(cfg.database.createLocally && dbType == "postgres")
+            || cfg.settings.postgres.host != "/run/postgresql"
+            || cfg.settings.postgres.username == cfg.user;
+          message = "services.nodebb.settings.postgres.username must match services.nodebb.user when using the local unix socket.";
+        }
+      ];
+
+      systemd.services.nodebb = {
+        description = "NodeBB";
+        documentation = [ "https://docs.nodebb.org" ];
+        wantedBy = [ "multi-user.target" ];
+        after = [
+          "network-online.target"
+        ]
+        ++ lib.optional (cfg.database.createLocally && dbType == "postgres") "postgresql.service"
+        ++ lib.optional (cfg.database.createLocally && dbType == "redis") "redis-nodebb.service";
+        wants = [ "network-online.target" ];
+        requires =
+          lib.optional (cfg.database.createLocally && dbType == "postgres") "postgresql.service"
+          ++ lib.optional (cfg.database.createLocally && dbType == "redis") "redis-nodebb.service";
+
+        environment = {
+          NODE_ENV = "production";
+          CONFIG = "/var/lib/nodebb/config.json";
+        };
+
+        path = with pkgs; [
+          rsync
+          jq
+          cfg.package.nodejs
+        ];
+
+        serviceConfig = {
+          Type = "simple";
+          User = cfg.user;
+          Group = cfg.group;
+          StateDirectory = "nodebb";
+          StateDirectoryMode = "0750";
+          WorkingDirectory = "/var/lib/nodebb";
+          ExecStart = "${lib.getExe cfg.package.nodejs} app.js";
+          Restart = "on-failure";
+          RestartSec = "5s";
+          TimeoutStartSec = "15min";
+          UMask = "0077";
+          ProtectSystem = "strict";
+          ProtectHome = true;
+          PrivateTmp = true;
+          PrivateDevices = true;
+          NoNewPrivileges = true;
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_UNIX"
+          ];
+          ReadWritePaths = [ "/var/lib/nodebb" ];
+        };
+
+        preStart = ''
+          set -eu
+          src=${cfg.package}/lib/node_modules/nodebb
+          dest=/var/lib/nodebb
+
+          write_config() {
+            {
+              if [ -f "$dest/config.json" ]; then cat "$dest/config.json"; else echo '{}'; fi
+              cat ${configFile}
+            } | jq -s '.[0] * .[1] | del(."plugins:active")' > "$dest/config.json.new"
+            chmod 0600 "$dest/config.json.new"
+            mv "$dest/config.json.new" "$dest/config.json"
+            ${applyPassword}
+          }
+
+          mkdir -p "$dest/public/uploads/system" "$dest/logs"
+          write_config
+
+          if [ "${cfg.package}" != "$(cat "$dest/.install-hash" 2>/dev/null || true)" ]; then
+            rsync -a --chmod=u+w \
+              --exclude config.json \
+              --exclude public/uploads \
+              --exclude logs \
+              --exclude pidfile \
+              --exclude .install-hash \
+              "$src/" "$dest/"
+            mkdir -p "$dest/public/uploads/system" "$dest/logs"
+
+            export NODEBB_ADMIN_USERNAME=${lib.escapeShellArg cfg.admin.username}
+            export NODEBB_ADMIN_EMAIL=${lib.escapeShellArg cfg.admin.email}
+            export NODEBB_ADMIN_PASSWORD="$(cat ${cfg.admin.passwordFile})"
+            export NODEBB_DB=${lib.escapeShellArg dbType}
+            ${lib.optionalString (cfg.database.passwordFile != null) ''
+              export NODEBB_DB_PASSWORD="$(cat ${cfg.database.passwordFile})"
+            ''}
+            # nconf already loaded CONFIG; admin/DB secrets come from env.
+            # Do not pass config.json on argv (world-readable /proc/cmdline).
+            ./nodebb setup '{}'
+            write_config
+            echo ${lib.escapeShellArg "${cfg.package}"} > "$dest/.install-hash"
+          fi
+        '';
+      };
+
+      users = {
+        groups = lib.mkIf (cfg.group == "nodebb") { nodebb = { }; };
+        users = lib.mkIf (cfg.user == "nodebb") {
+          nodebb = {
+            inherit (cfg) group;
+            isSystemUser = true;
+          };
+        };
+      };
+
+      networking.firewall.allowedTCPPorts = lib.optional cfg.openFirewall cfg.settings.port;
+    })
+    (lib.mkIf (cfg.enable && cfg.database.createLocally && dbType == "postgres") {
+      services.postgresql = {
+        enable = true;
+        ensureDatabases = [ cfg.settings.postgres.database ];
+        ensureUsers = [
+          {
+            name = cfg.settings.postgres.username;
+            ensureDBOwnership = true;
+          }
+        ];
+      };
+    })
+    (lib.mkIf (cfg.enable && cfg.database.createLocally && dbType == "redis") {
+      services.nodebb.database.passwordFile = lib.mkDefault (
+        config.services.redis.servers.nodebb.requirePassFile
+      );
+      services.redis.servers.nodebb = {
+        enable = true;
+        port = cfg.settings.redis.port;
+      };
+    })
+  ];
+
+  meta.maintainers = with lib.maintainers; [
+    lucasew
+    prince213
+  ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d480c9263a77..451d00fea64c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1235,6 +1235,11 @@ in
   nixseparatedebuginfod2 = runTest ./nixseparatedebuginfod2.nix;
   nmtrust = runTest ./nmtrust.nix;
   node-red = runTest ./node-red.nix;
+  nodebb = recurseIntoAttrs (
+    import ./nodebb {
+      inherit pkgs runTest evalSystem;
+    }
+  );
   nohang = runTest ./nohang.nix;
   nomad = runTest ./nomad.nix;
   nominatim = runTest ./nominatim.nix;
diff --git a/nixos/tests/nodebb/basic.nix b/nixos/tests/nodebb/basic.nix
new file mode 100644
index 000000000000..a419113ca66f
--- /dev/null
+++ b/nixos/tests/nodebb/basic.nix
@@ -0,0 +1,124 @@
+{
+  lib,
+  pkgs,
+  database ? "postgres",
+  ...
+}:
+let
+  dummyPlugin =
+    pkgs.runCommand "nodebb-plugin-nixos-dummy"
+      {
+        passthru.pluginName = "nodebb-plugin-nixos-dummy";
+      }
+      ''
+        dest=$out/lib/node_modules/nodebb-plugin-nixos-dummy
+        mkdir -p "$dest"
+        cat > "$dest/package.json" <<'EOF'
+        {
+          "name": "nodebb-plugin-nixos-dummy",
+          "version": "0.0.1",
+          "main": "library.js"
+        }
+        EOF
+        cat > "$dest/plugin.json" <<'EOF'
+        {
+          "id": "nodebb-plugin-nixos-dummy",
+          "url": "https://nixos.org",
+          "library": "./library.js",
+          "hooks": []
+        }
+        EOF
+        printf '%s\n' "'use strict';" "module.exports = {};" > "$dest/library.js"
+      '';
+in
+{
+  name = "nodebb-${database}";
+
+  meta = {
+    maintainers = with lib.maintainers; [
+      lucasew
+      prince213
+    ];
+    teams = [ lib.teams.ngi ];
+  };
+
+  nodes.machine = {
+    virtualisation.memorySize = 3072;
+
+    environment.systemPackages = [
+      pkgs.python3
+      pkgs.jq
+    ];
+    environment.etc."nodebb-api.py".source = ./nodebb-api.py;
+
+    services.nodebb = {
+      enable = true;
+      package = pkgs.nodebb.withPackages (_: [ dummyPlugin ]);
+      database = {
+        type = database;
+        createLocally = true;
+      };
+      admin = {
+        username = "admin";
+        email = "admin@example.com";
+        passwordFile = pkgs.writeText "nodebb-admin-password" "nodebb-admin-pass";
+      };
+      settings.url = "http://localhost:4567";
+    };
+
+    services.redis.servers.nodebb.requirePassFile = lib.mkIf (database == "redis") (
+      pkgs.writeText "nodebb-redis-password" "nodebb-redis-pass"
+    );
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      port = toString nodes.machine.services.nodebb.settings.port;
+      url = nodes.machine.services.nodebb.settings.url;
+    in
+    ''
+      start_all()
+      machine.wait_for_unit("nodebb.service")
+      machine.wait_for_open_port(${port})
+
+      machine.succeed("test \"$(systemctl show -p NRestarts --value nodebb.service)\" = 0")
+      machine.succeed("test \"$(stat -c %a /var/lib/nodebb/config.json)\" = 600")
+      machine.fail("journalctl -u nodebb.service | grep -F EACCES")
+      machine.fail("journalctl -u nodebb.service | grep -F \"Error executing 'static:app.load'\"")
+      machine.fail("journalctl -u nodebb.service | grep -F theme-not-set-in-configuration")
+
+      machine.succeed("curl -sf ${url}/api/v3/ping | grep -q pong")
+      machine.succeed("curl -sf ${url}/api/config | grep -q csrf_token")
+      machine.succeed("test -f /var/lib/nodebb/.install-hash")
+      machine.fail("grep -q nodebb-admin-pass /nix/store/*-config.json")
+
+      machine.succeed("jq -e 'has(\"plugins:active\") | not' /var/lib/nodebb/config.json")
+      machine.succeed("jq -e '.plugins.active | index(\"nodebb-plugin-web-push\") == null' /var/lib/nodebb/config.json")
+      machine.succeed("jq -e '.plugins.active | index(\"nodebb-theme-harmony\")' /var/lib/nodebb/config.json")
+      machine.succeed("jq -e '.plugins.active | index(\"nodebb-plugin-nixos-dummy\")' /var/lib/nodebb/config.json")
+      machine.succeed("test -d /var/lib/nodebb/node_modules/nodebb-plugin-nixos-dummy")
+      machine.fail("journalctl -u nodebb.service | grep -F 'active but not installed'")
+
+      machine.succeed("jq -e 'has(\"postgres:password\") | not' /var/lib/nodebb/config.json")
+      machine.succeed("jq -e 'has(\"redis:password\") | not' /var/lib/nodebb/config.json")
+      ${lib.optionalString (database == "postgres") ''
+        machine.succeed("jq -e '.postgres.host == \"/run/postgresql\"' /var/lib/nodebb/config.json")
+        machine.succeed("jq -e '.postgres | has(\"password\") | not' /var/lib/nodebb/config.json")
+      ''}
+      ${lib.optionalString (database == "redis") ''
+        machine.succeed("jq -e '.redis.password == \"nodebb-redis-pass\"' /var/lib/nodebb/config.json")
+        machine.fail("grep -F nodebb-redis-pass /etc/systemd/system/nodebb.service")
+      ''}
+
+      machine.succeed("python3 /etc/nodebb-api.py setup")
+      machine.succeed("test \"$(journalctl -u nodebb.service | grep -c 'Enabling default theme')\" = 1")
+
+      machine.succeed("systemctl restart nodebb.service")
+      machine.wait_for_unit("nodebb.service")
+      machine.wait_for_open_port(${port})
+      machine.succeed("test \"$(systemctl show -p NRestarts --value nodebb.service)\" = 0")
+      machine.succeed("test \"$(journalctl -u nodebb.service | grep -c 'Enabling default theme')\" = 1")
+      machine.succeed("python3 /etc/nodebb-api.py persist")
+    '';
+}
diff --git a/nixos/tests/nodebb/default.nix b/nixos/tests/nodebb/default.nix
new file mode 100644
index 000000000000..6db5ae19eb5a
--- /dev/null
+++ b/nixos/tests/nodebb/default.nix
@@ -0,0 +1,16 @@
+{
+  pkgs,
+  runTest,
+  evalSystem,
+}:
+{
+  postgres = runTest {
+    imports = [ ./basic.nix ];
+    _module.args.database = "postgres";
+  };
+  redis = runTest {
+    imports = [ ./basic.nix ];
+    _module.args.database = "redis";
+  };
+  mongoCreateLocallyFails = pkgs.callPackage ./eval.nix { inherit evalSystem; };
+}
diff --git a/nixos/tests/nodebb/eval.nix b/nixos/tests/nodebb/eval.nix
new file mode 100644
index 000000000000..b0e9af67d01e
--- /dev/null
+++ b/nixos/tests/nodebb/eval.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  pkgs,
+  evalSystem,
+}:
+let
+  eval = evalSystem {
+    system.stateVersion = "26.11";
+    boot.loader.grub.enable = false;
+    fileSystems."/" = {
+      device = "nodev";
+      fsType = "tmpfs";
+    };
+    services.nodebb = {
+      enable = true;
+      database = {
+        type = "mongo";
+        createLocally = true;
+        passwordFile = "/dev/null";
+      };
+      admin = {
+        username = "admin";
+        email = "admin@example.com";
+        passwordFile = "/dev/null";
+      };
+    };
+  };
+  failed = builtins.filter (a: !a.assertion) eval.config.assertions;
+in
+assert lib.any (a: lib.hasInfix "MongoDB" a.message) failed;
+pkgs.runCommand "nodebb-mongo-createlocally-fails" { } "touch $out"
diff --git a/nixos/tests/nodebb/nodebb-api.py b/nixos/tests/nodebb/nodebb-api.py
new file mode 100644
index 000000000000..5c054ee8f73f
--- /dev/null
+++ b/nixos/tests/nodebb/nodebb-api.py
@@ -0,0 +1,120 @@
+#!/usr/bin/env python3
+"""Drive NodeBB the same way test/helpers/index.js does: CSRF from
+/api/config, then the v3 write API for login and topic create."""
+
+import json
+import os
+import sys
+import urllib.error
+import urllib.request
+from http.cookiejar import CookieJar
+
+BASE = os.environ.get("NODEBB_URL", "http://localhost:4567").rstrip("/")
+USER = os.environ.get("NODEBB_USER", "admin")
+PASSWORD = os.environ.get("NODEBB_PASSWORD", "nodebb-admin-pass")
+TITLE = "NixOS integration topic"
+STATE = "/tmp/nodebb-tid"
+
+cj = CookieJar()
+opener = urllib.request.build_opener(urllib.request.HTTPCookieProcessor(cj))
+
+
+def request(method, path, data=None, csrf=None):
+    url = BASE + path
+    body = None if data is None else json.dumps(data).encode()
+    req = urllib.request.Request(url, data=body, method=method)
+    req.add_header("Accept", "application/json")
+    if body is not None:
+        req.add_header("Content-Type", "application/json")
+    if csrf:
+        req.add_header("x-csrf-token", csrf)
+    try:
+        with opener.open(req) as resp:
+            raw = resp.read()
+            return json.loads(raw) if raw else {}
+    except urllib.error.HTTPError as e:
+        err = e.read().decode("utf-8", "replace")
+        raise SystemExit(f"{method} {path} -> {e.code}: {err}") from e
+
+
+def get(path):
+    return request("GET", path)
+
+
+def post(path, data, csrf):
+    return request("POST", path, data, csrf)
+
+
+def csrf_token():
+    cfg = get("/api/config")
+    token = cfg.get("csrf_token")
+    if not token:
+        raise SystemExit(f"no csrf_token in /api/config: {cfg!r}")
+    return token
+
+
+def login():
+    return post(
+        "/api/v3/utilities/login",
+        {"username": USER, "password": PASSWORD},
+        csrf_token(),
+    )
+
+
+def phase_setup():
+    ping = get("/api/v3/ping")
+    if ping.get("status", {}).get("code") != "ok" or not ping.get("response", {}).get("pong"):
+        raise SystemExit(f"write API ping failed: {ping!r}")
+
+    categories = get("/api/categories").get("categories") or []
+    names = [c.get("name") for c in categories]
+    if "General Discussion" not in names:
+        raise SystemExit(f"default categories missing: {names!r}")
+    cid = next(c["cid"] for c in categories if c.get("name") == "General Discussion")
+
+    session = login()
+    user = session.get("response") or {}
+    if session.get("status", {}).get("code") != "ok" or not user.get("uid"):
+        raise SystemExit(f"login failed: {session!r}")
+
+    # POST /api/v3/ping requires a session and echoes the resolved uid.
+    echo = request("POST", "/api/v3/ping", {"probe": True}, csrf_token())
+    if echo.get("response", {}).get("uid") != user["uid"]:
+        raise SystemExit(f"authenticated ping uid mismatch: {echo!r}")
+
+    created = post(
+        "/api/v3/topics",
+        {
+            "cid": cid,
+            "title": TITLE,
+            "content": "Posted from the NixOS test.",
+        },
+        csrf_token(),
+    )
+    topic = created.get("response") or {}
+    if created.get("status", {}).get("code") != "ok" or not topic.get("tid"):
+        raise SystemExit(f"topic create failed: {created!r}")
+    with open(STATE, "w", encoding="utf-8") as fh:
+        fh.write(str(topic["tid"]))
+    print(f"created tid={topic['tid']} uid={user['uid']}")
+
+
+def phase_persist():
+    if not os.path.exists(STATE):
+        raise SystemExit(f"missing {STATE}")
+    tid = open(STATE, encoding="utf-8").read().strip()
+    recent = get("/api/recent")
+    titles = [t.get("title") for t in recent.get("topics") or []]
+    if TITLE not in titles:
+        raise SystemExit(f"topic {tid} missing after restart: {titles!r}")
+    print(f"topic {tid} still listed on /api/recent")
+
+
+if __name__ == "__main__":
+    cmd = sys.argv[1] if len(sys.argv) > 1 else "setup"
+    if cmd == "setup":
+        phase_setup()
+    elif cmd == "persist":
+        phase_persist()
+    else:
+        raise SystemExit(f"unknown command: {cmd}")
