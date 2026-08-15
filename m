From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/jellystat: init jellystat module
Date: Sat, 15 Aug 2026 10:44:08 +0000
Message-ID: <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
In-Reply-To: <552946@nixpkgs.nixlore.dev>
References: <552946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552946/commits/03d7c60b5a14a9a5a0bbae33b3edf93c7578676e
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json               |  21 ++
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/misc/jellystat.md      |  91 ++++++
 nixos/modules/services/misc/jellystat.nix     | 276 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/jellystat.nix                     |  70 +++++
 7 files changed, 462 insertions(+)
 create mode 100644 nixos/modules/services/misc/jellystat.md
 create mode 100644 nixos/modules/services/misc/jellystat.nix
 create mode 100644 nixos/tests/jellystat.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 98828f5ce920..80e79525400c 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1,4 +1,25 @@
 {
+  "module-services-jellystat": [
+    "index.html#module-services-jellystat"
+  ],
+  "module-services-jellystat-configuration": [
+    "index.html#module-services-jellystat-configuration"
+  ],
+  "module-services-jellystat-external-database": [
+    "index.html#module-services-jellystat-external-database"
+  ],
+  "module-services-jellystat-paths": [
+    "index.html#module-services-jellystat-paths"
+  ],
+  "module-services-jellystat-quickstart": [
+    "index.html#module-services-jellystat-quickstart"
+  ],
+  "module-services-jellystat-secrets": [
+    "index.html#module-services-jellystat-secrets"
+  ],
+  "module-services-jellystat-troubleshooting": [
+    "index.html#module-services-jellystat-troubleshooting"
+  ],
   "module-services-netbird-relay": [
     "index.html#module-services-netbird-relay"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 4b72736cb1a7..b13c3ad97cda 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -165,6 +165,8 @@
 
 - [Greenlight](https://github.com/bigbluebutton/greenlight), an end-user web interface for the virtual classroom software BigBlueButton. Available as [services.greenlight](#opt-services.greenlight.enable).
 
+- [Jellystat](https://github.com/CyferShepard/Jellystat), a free and open source Statistics App for Jellyfin [services.jellystat](#opt-services.jellystat.enable).
+
 - [Matrix Authentication Service](https://github.com/element-hq/matrix-authentication-service) is an OAuth2.0 and OpenID Connect provider for Matrix homeservers (such as Synapse). It replaces standard password authentication with modern OpenID Connect flows, and can delegate authentication to upstream OIDC providers. Available as [services.matrix-authentication-service](#opt-services.matrix-authentication-service.enable).
 
 - [Krill](https://nlnetlabs.nl/projects/krill/about), RPKI CA and Publication Server written in Rust. Available as [services.krill](#opt-services.krill.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 00b07bed4e56..d4431b22d39e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -942,6 +942,7 @@
   ./services/misc/irkerd.nix
   ./services/misc/jackett.nix
   ./services/misc/jellyfin.nix
+  ./services/misc/jellystat.nix
   ./services/misc/kiwix-serve.nix
   ./services/misc/klipper.nix
   ./services/misc/languagetool.nix
diff --git a/nixos/modules/services/misc/jellystat.md b/nixos/modules/services/misc/jellystat.md
new file mode 100644
index 000000000000..818deeed11cf
--- /dev/null
+++ b/nixos/modules/services/misc/jellystat.md
@@ -0,0 +1,91 @@
+# Jellystat {#module-services-jellystat}
+
+[Jellystat](https://github.com/CyferShepard/Jellystat) is a free and open source statistics and analytics application for Jellyfin servers.
+
+## Quickstart {#module-services-jellystat-quickstart}
+
+```nix
+{
+  services.jellystat = {
+    enable = true;
+    openFirewall = true;
+    secretFiles.JWT_SECRET = "/run/secrets/jellystat-jwt";
+  };
+}
+```
+
+This configuration creates a local PostgreSQL database named `jellystat`. Jellystat connects to it over the Unix socket in {file}`/run/postgresql` with peer authentication, so no database password is needed.
+
+Open `http://<host>:3000` and create the first user, which becomes the administrator.
+
+## Configuration {#module-services-jellystat-configuration}
+
+{option}`services.jellystat.settings` maps directly onto the [environment variables](https://github.com/CyferShepard/Jellystat#environmental-variables) documented upstream.
+The module defines the common variables with types and defaults. Any other variable can be added as a string, integer or boolean:
+
+```nix
+{
+  services.jellystat.settings = {
+    TZ = "Australia/Brisbane";
+    JS_BASE_URL = "/jellystat";
+  };
+}
+```
+
+## Secrets {#module-services-jellystat-secrets}
+
+{option}`services.jellystat.secretFiles` maps environment variable names to files.
+The module passes each file to the service with systemd `LoadCredential=` and exports its contents at startup, so secrets never enter the Nix store.
+This works with secret-management tools such as sops-nix or agenix.
+
+{option}`services.jellystat.secretFiles.JWT_SECRET` is required. Add other secrets the same way:
+
+```nix
+{
+  services.jellystat = {
+    settings.JS_GEOLITE_ACCOUNT_ID = "123456";
+    secretFiles.JS_GEOLITE_LICENSE_KEY = "/run/secrets/geolite-license-key";
+  };
+}
+```
+
+## External PostgreSQL {#module-services-jellystat-external-database}
+
+```nix
+{
+  services.jellystat = {
+    enable = true;
+    database.createLocally = false;
+
+    settings = {
+      POSTGRES_IP = "db.example.com";
+      POSTGRES_USER = "jellystat";
+      POSTGRES_SSL_ENABLED = true;
+    };
+
+    secretFiles = {
+      JWT_SECRET = "/run/secrets/jellystat-jwt";
+      POSTGRES_PASSWORD = "/run/secrets/jellystat-db-password";
+    };
+  };
+}
+```
+
+{option}`services.jellystat.secretFiles.POSTGRES_PASSWORD` is required when {option}`services.jellystat.database.createLocally` is disabled.
+
+## Directories {#module-services-jellystat-paths}
+
+By default, Jellystat stores its state in {file}`/var/lib/jellystat`:
+
+- {file}`/var/lib/jellystat/backups`, set as `JS_BACKUP_DIR`
+- {file}`/var/lib/jellystat/env`, set as `JS_ENV_DIR`
+
+Change the location with {option}`services.jellystat.dataDir`.
+The module creates the directories automatically: through `StateDirectory=` below {file}`/var/lib`, and through systemd-tmpfiles anywhere else.
+
+## Troubleshooting {#module-services-jellystat-troubleshooting}
+
+```ShellSession
+systemctl status jellystat.service
+journalctl -u jellystat.service
+```
diff --git a/nixos/modules/services/misc/jellystat.nix b/nixos/modules/services/misc/jellystat.nix
new file mode 100644
index 000000000000..f968929c475a
--- /dev/null
+++ b/nixos/modules/services/misc/jellystat.nix
@@ -0,0 +1,276 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.jellystat;
+
+  defaultUser = "jellystat";
+  defaultGroup = "jellystat";
+
+  # StateDirectory= only manages paths below /var/lib.
+  stateDir = lib.removePrefix "/var/lib/" cfg.dataDir;
+  useStateDirectory = lib.hasPrefix "/var/lib/" cfg.dataDir;
+
+  toEnvValue = v: if lib.isBool v then lib.boolToString v else toString v;
+
+  secretFiles = lib.filterAttrs (_: v: v != null) cfg.secretFiles;
+in
+{
+  options.services.jellystat = {
+    enable = lib.mkEnableOption "Jellystat, a statistics app for Jellyfin";
+
+    package = lib.mkPackageOption pkgs "jellystat" { };
+
+    openFirewall = lib.mkEnableOption "opening the firewall for Jellystat's HTTP port";
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = defaultUser;
+      description = ''
+        User account under which Jellystat runs. The user is only created
+        automatically when left at the default.
+      '';
+    };
+
+    dataDir = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/lib/jellystat";
+      description = ''
+        Persistent Jellystat state directory, holding the `backups` and `env`
+        subdirectories.
+
+        Directories below {file}`/var/lib` are managed with systemd's
+        `StateDirectory=`, other locations with systemd-tmpfiles.
+      '';
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = defaultGroup;
+      description = ''
+        Group under which Jellystat runs. The group is only created
+        automatically when left at the default.
+      '';
+    };
+
+    database.createLocally = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Whether to create a local PostgreSQL database for Jellystat.
+        Jellystat connects to it over a Unix socket using peer
+        authentication, so no password is required.
+      '';
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = lib.types.attrsOf (
+          lib.types.oneOf [
+            lib.types.bool
+            lib.types.int
+            lib.types.str
+          ]
+        );
+
+        options = {
+          JS_PORT = lib.mkOption {
+            type = lib.types.port;
+            default = 3000;
+            description = "Port Jellystat listens on.";
+          };
+
+          JS_LISTEN_IP = lib.mkOption {
+            type = lib.types.str;
+            default = "0.0.0.0";
+            description = "Address Jellystat listens on.";
+          };
+
+          POSTGRES_IP = lib.mkOption {
+            type = lib.types.str;
+            default = "/run/postgresql";
+            description = ''
+              PostgreSQL host, or the directory containing its Unix socket.
+            '';
+          };
+
+          POSTGRES_PORT = lib.mkOption {
+            type = lib.types.port;
+            default = config.services.postgresql.settings.port;
+            defaultText = lib.literalExpression "config.services.postgresql.settings.port";
+            description = "PostgreSQL port.";
+          };
+
+          POSTGRES_USER = lib.mkOption {
+            type = lib.types.str;
+            default = cfg.user;
+            defaultText = lib.literalExpression "config.services.jellystat.user";
+            description = "PostgreSQL user.";
+          };
+
+          POSTGRES_DB = lib.mkOption {
+            type = lib.types.str;
+            default = cfg.settings.POSTGRES_USER;
+            defaultText = lib.literalExpression "config.services.jellystat.settings.POSTGRES_USER";
+            description = "PostgreSQL database name.";
+          };
+        };
+      };
+      default = { };
+      example = {
+        TZ = "Australia/Brisbane";
+        JS_BASE_URL = "/jellystat";
+        POSTGRES_SSL_ENABLED = true;
+      };
+      description = ''
+        Environment variables passed to Jellystat. See the
+        [upstream documentation](https://github.com/CyferShepard/Jellystat#environmental-variables)
+        for the available variables. Secrets belong in
+        {option}`services.jellystat.secretFiles` instead.
+      '';
+    };
+
+    secretFiles = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = lib.types.attrsOf lib.types.path;
+
+        options = {
+          JWT_SECRET = lib.mkOption {
+            type = lib.types.path;
+            description = "Path to a file containing the JWT signing secret.";
+          };
+
+          POSTGRES_PASSWORD = lib.mkOption {
+            type = lib.types.nullOr lib.types.path;
+            default = null;
+            description = ''
+              Path to a file containing the PostgreSQL password. Not needed when
+              {option}`services.jellystat.database.createLocally` is enabled.
+            '';
+          };
+        };
+      };
+      example = lib.literalExpression ''
+        {
+          JWT_SECRET = "/run/secrets/jellystat-jwt";
+          JS_GEOLITE_LICENSE_KEY = "/run/secrets/geolite-key";
+        }
+      '';
+      description = ''
+        Files whose contents are exported as environment variables, keyed by
+        variable name. They are passed to the service with systemd
+        `LoadCredential=` and never copied into the Nix store.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion =
+          cfg.database.createLocally
+          -> cfg.settings.POSTGRES_USER == cfg.user && cfg.settings.POSTGRES_DB == cfg.settings.POSTGRES_USER;
+        message = ''
+          services.jellystat.database.createLocally uses peer authentication, so
+          settings.POSTGRES_USER and settings.POSTGRES_DB must both equal services.jellystat.user.
+        '';
+      }
+      {
+        assertion = !cfg.database.createLocally -> cfg.secretFiles.POSTGRES_PASSWORD != null;
+        message = ''
+          services.jellystat.secretFiles.POSTGRES_PASSWORD must be set when
+          services.jellystat.database.createLocally is disabled.
+        '';
+      }
+    ];
+
+    services.jellystat.settings = lib.mapAttrs (_: lib.mkDefault) {
+      JS_BACKUP_DIR = "${cfg.dataDir}/backups";
+      JS_ENV_DIR = "${cfg.dataDir}/env";
+    };
+
+    users = {
+      users = lib.mkIf (cfg.user == defaultUser) {
+        ${defaultUser} = {
+          description = "Jellystat service user";
+          inherit (cfg) group;
+          isSystemUser = true;
+        };
+      };
+      groups = lib.mkIf (cfg.group == defaultGroup) { ${defaultGroup} = { }; };
+    };
+
+    systemd.tmpfiles.settings."10-jellystat" = lib.mkIf (!useStateDirectory) (
+      lib.genAttrs
+        [
+          cfg.dataDir
+          "${cfg.dataDir}/backups"
+          "${cfg.dataDir}/env"
+        ]
+        (_: {
+          d = {
+            inherit (cfg) user group;
+            mode = ":0750";
+          };
+        })
+    );
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.settings.JS_PORT ];
+
+    services.postgresql = lib.mkIf cfg.database.createLocally {
+      enable = true;
+      ensureDatabases = [ cfg.settings.POSTGRES_DB ];
+      ensureUsers = [
+        {
+          name = cfg.settings.POSTGRES_USER;
+          ensureDBOwnership = true;
+        }
+      ];
+    };
+
+    systemd.services.jellystat = {
+      description = "Jellystat service";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network-online.target" ] ++ lib.optional cfg.database.createLocally "postgresql.target";
+      requires = lib.optional cfg.database.createLocally "postgresql.target";
+      wants = [ "network-online.target" ];
+
+      # Jellystat refuses to start when POSTGRES_PASSWORD is undefined, even
+      # though peer authentication does not use it.
+      environment =
+        lib.optionalAttrs (cfg.secretFiles.POSTGRES_PASSWORD == null) { POSTGRES_PASSWORD = ""; }
+        // lib.mapAttrs (_: toEnvValue) cfg.settings;
+
+      script = ''
+        ${lib.concatMapStrings (name: ''
+          export ${name}="$(< "$CREDENTIALS_DIRECTORY/${name}")"
+        '') (lib.attrNames secretFiles)}
+        exec ${lib.getExe cfg.package}
+      '';
+
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        WorkingDirectory = "${cfg.package}/share/jellystat/backend";
+        LoadCredential = lib.mapAttrsToList (name: file: "${name}:${file}") secretFiles;
+        StateDirectory = lib.mkIf useStateDirectory [
+          stateDir
+          "${stateDir}/backups"
+          "${stateDir}/env"
+        ];
+        StateDirectoryMode = ":0750";
+        Restart = "always";
+        RestartSec = "5s";
+      };
+    };
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ mistyttm ];
+    doc = ./jellystat.md;
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index ce264b9103f7..6be7ef56406b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -924,6 +924,7 @@ in
   isso = runTest ./isso.nix;
   jackett = runTest ./jackett.nix;
   jellyfin = runTest ./jellyfin.nix;
+  jellystat = runTest ./jellystat.nix;
   jenkins = runTest ./jenkins.nix;
   jenkins-cli = runTest ./jenkins-cli.nix;
   jibri = runTest ./jibri.nix;
diff --git a/nixos/tests/jellystat.nix b/nixos/tests/jellystat.nix
new file mode 100644
index 000000000000..c8bbb47acfcc
--- /dev/null
+++ b/nixos/tests/jellystat.nix
@@ -0,0 +1,70 @@
+{ lib, pkgs, ... }:
+{
+  name = "jellystat";
+  meta.maintainers = with lib.maintainers; [ mistyttm ];
+
+  nodes =
+    let
+      common = {
+        services.jellystat = {
+          enable = true;
+          secretFiles.JWT_SECRET = pkgs.writeText "jellystat-jwt" "test-jwt-secret";
+        };
+      };
+    in
+    {
+      machine = common;
+      customDataDir = lib.recursiveUpdate common {
+        services.jellystat.dataDir = "/srv/jellystat";
+      };
+    };
+
+  testScript = ''
+    import json
+
+    start_all()
+    machine.wait_for_unit("jellystat.service")
+    machine.wait_for_open_port(3000)
+
+    with subtest("state directories are created"):
+        machine.succeed("test -d /var/lib/jellystat/backups")
+        machine.succeed("test -d /var/lib/jellystat/env")
+
+    with subtest("database is reachable over the socket"):
+        config = json.loads(machine.wait_until_succeeds(
+            "curl --fail -s http://localhost:3000/auth/isConfigured"
+        ))
+        assert config["state"] == 0, f"unexpected state: {config}"
+
+    with subtest("protected API rejects unauthenticated requests"):
+        machine.succeed(
+            "test $(curl -s -o /dev/null -w '%{http_code}' http://localhost:3000/api/getconfig) = 401"
+        )
+
+    with subtest("first user can be created and log in"):
+        creds = json.dumps({"username": "admin", "password": "admin"})
+        machine.succeed(
+            f"curl --fail -s -H 'Content-Type: application/json' -d '{creds}' "
+            "http://localhost:3000/auth/createuser"
+        )
+        # Signing the token requires JWT_SECRET from LoadCredential.
+        token = json.loads(machine.succeed(
+            f"curl --fail -s -H 'Content-Type: application/json' -d '{creds}' "
+            "http://localhost:3000/auth/login"
+        ))["token"]
+        assert token, "login returned no token"
+
+    with subtest("authenticated API request succeeds"):
+        config = json.loads(machine.succeed(
+            f"curl --fail -s -H 'Authorization: Bearer {token}' "
+            "http://localhost:3000/api/getconfig"
+        ))
+        assert config["APP_USER"] == "admin", f"unexpected config: {config}"
+
+    with subtest("custom dataDir is created"):
+        customDataDir.wait_for_unit("jellystat.service")
+        customDataDir.wait_for_open_port(3000)
+        for d in ["/srv/jellystat/backups", "/srv/jellystat/env"]:
+            customDataDir.succeed(f"test \"$(stat -c %U:%G {d})\" = jellystat:jellystat")
+  '';
+}
