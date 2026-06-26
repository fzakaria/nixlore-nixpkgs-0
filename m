From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/gitlab: introduce seperate module for container registry
Date: Fri, 26 Jun 2026 11:01:46 +0000
Message-ID: <535595.patch.3f015b912442@nixpkgs.nixlore.dev>
In-Reply-To: <535595@nixpkgs.nixlore.dev>
References: <535595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535595/commits/3f015b9124423c494e7c658536e94709919fe6c2
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitLab 19.0 with GitLab container registry (GLCR) 4.40 starts migrating
to a real database as metadata backend. We should follow that and offer
our users a migration way to this backend. CNCF Distribution (previously
known as Docker Distribution) doesn't support this kind of metadata
storage and it also seems off to implement this in the
`services.dockerRegistry` NixOS module as the GLCR
moved quite far away from CNCF Distribution.

This change additionally changes the default user GLCR runs in to make it
less confusing for users, especially as the user is also now used to
connect to PostgreSQL.

This change also modifies the module for GitLab 19.0 / GLCR 4.40 support.
---
 .../manual/release-notes/rl-2611.section.md   |   4 +
 nixos/modules/module-list.nix                 |   1 +
 .../misc/gitlab/container-registry.nix        | 387 ++++++++++++++++++
 nixos/modules/services/misc/gitlab/default.md |  14 +
 .../modules/services/misc/gitlab/default.nix  | 124 +-----
 5 files changed, 407 insertions(+), 123 deletions(-)
 create mode 100644 nixos/modules/services/misc/gitlab/container-registry.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d4b6c2ce9a16..7a34afdef925 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -99,6 +99,8 @@
 
 - String values passed to `services.phpfpm.settings`, `services.phpfpm.pools.<name>.phpEnv`, and `services.phpfpm.pools.<name>.settings` are now properly quoted and escaped, except for the `${}` syntax that is left as-is. If you are manually escaping these values, please adjust accordingly.
 
+- `services.gitlab.registry` has been modified so that the GitLab container registry runs in the `gitlab-container-registry` system user. This behavior can be modified with the `services.gitlab.registry.user` option.
+
 - `systemd.user.extraConfig` has been removed in favor of the structured [](#opt-systemd.user.settings.Manager) option. Use `systemd.user.settings.Manager` to set any `systemd-user.conf(5)` option directly. For example, replace `systemd.user.extraConfig = "DefaultTimeoutStartSec=60";` with `systemd.user.settings.Manager.DefaultTimeoutStartSec = 60;`.
 
 - `matrix-appservice-discord` was removed from nixpkgs along with its NixOS module (`services.matrix-appservice-discord`) as it is no longer actively maintained upstream. Use the actively-maintained puppeting bridge [`mautrix-discord`](#opt-services.mautrix-discord.enable) instead.
@@ -158,6 +160,8 @@
   This makes fully declarative deployments safer: Otherwise the user needed to either accept Plausible's unauthenticated "first launch" setup wizard, which lets anyone reaching the instance create the first admin account, or do more work (deploying with NixOS's default binding to `localhost` without exposing it publicly, going through the wizard, and then deploying Plausible exposed to the Internet).
   This option was previously removed with NixOS 25.05 due to an upstream Plausible change making declarative admin creation more difficult, but this change re-implements the admin creation directly.
 
+- `services.gitlab.registry` now uses PostgreSQL as database storage for new installations and supports old installations that use the filesystem as metadata storage. It creates the required PostgreSQL database and user. Users can manually migrate their old metadata storage
+
 - The `newuidmap` and `newgidmap` security wrappers are now installed with `cap_setuid`/`cap_setgid` file capabilities instead of the setuid-root bit, matching shadow's `--with-fcaps` install mode and other major distributions. Rootless containers (podman, docker-rootless, unprivileged user namespaces) are unaffected. The only behavioural change is that mapping host uid 0 via `/etc/subuid` (which NixOS never configures by default) additionally requires `cap_setfcap`; users who explicitly grant uid 0 in a subuid range can restore the previous behaviour with `security.wrappers.newuidmap.capabilities = lib.mkForce "cap_setuid,cap_setfcap+ep";`.
 
 - The `authelia` module now uses systemd's `LoadCredential` to load all files defined in `secrets`. As such, these files no longer need to be readable by the authelia user and group: they can for example be set to be only readable by the root user.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a9e27aef78d3..9ae47d7dbae7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -883,6 +883,7 @@
   ./services/misc/gammu-smsd.nix
   ./services/misc/geoipupdate.nix
   ./services/misc/gitea.nix
+  ./services/misc/gitlab/container-registry.nix
   ./services/misc/gitlab/default.nix
   ./services/misc/gitolite.nix
   ./services/misc/gitweb.nix
diff --git a/nixos/modules/services/misc/gitlab/container-registry.nix b/nixos/modules/services/misc/gitlab/container-registry.nix
new file mode 100644
index 000000000000..94649f3d2d49
--- /dev/null
+++ b/nixos/modules/services/misc/gitlab/container-registry.nix
@@ -0,0 +1,387 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.gitlab.registry;
+
+  jsonFmt = pkgs.formats.json { };
+
+  enableDatabase = cfg.settings.database.enabled == true || cfg.settings.database.enabled == "prefer";
+  # We only want to create a database if we're actually going to connect to it.
+  databaseActuallyCreateLocally = cfg.databaseCreateLocally && cfg.settings.database.host == "";
+  enableDatabaseLocally = enableDatabase && cfg.settings.database.host == "";
+  configFile = jsonFmt.generate "gitlab-container-registry-config.json" cfg.settings;
+in
+{
+  imports = [
+    (lib.mkRenamedOptionModule
+      [ "services" "gitlab" "registry" "issuer" ]
+      [
+        "services"
+        "gitlab"
+        "registry"
+        "settings"
+        "auth"
+        "token"
+        "issuer"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "gitlab" "registry" "serviceName" ]
+      [
+        "services"
+        "gitlab"
+        "registry"
+        "settings"
+        "auth"
+        "token"
+        "service"
+      ]
+    )
+    (lib.mkRemovedOptionModule [
+      "services"
+      "gitlab"
+      "registry"
+      "port"
+    ] "Use services.gitlab.registry.settings.http.addr instead.")
+  ];
+  options.services.gitlab.registry = {
+    enable = lib.mkEnableOption "GitLab container registry";
+    package = lib.mkPackageOption pkgs "gitlab-container-registry" {
+      extraDescription = ''
+        External container registries such as `pkgs.distribution` are not supported
+        anymore since GitLab 16.0.0.
+      '';
+    };
+    host = lib.mkOption {
+      type = lib.types.str;
+      default = config.services.gitlab.host;
+      defaultText = lib.literalExpression "config.services.gitlab.host";
+      description = "Address of the GitLab instance, Gitlab Contianer Registry connects to.";
+    };
+    certFile = lib.mkOption {
+      type = lib.types.path;
+      description = "Path to GitLab container registry certificate.";
+    };
+    keyFile = lib.mkOption {
+      type = lib.types.path;
+      description = "Path to GitLab container registry certificate key.";
+    };
+    defaultForProjects = lib.mkOption {
+      type = lib.types.bool;
+      default = cfg.enable;
+      defaultText = lib.literalExpression "config.services.gitlab.registry.enable";
+      description = "If GitLab container registry should be enabled by default for projects.";
+    };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "gitlab-container-registry";
+      description = "User the registry runs as";
+    };
+
+    externalAddress = lib.mkOption {
+      type = lib.types.str;
+      default = "";
+      description = "External address used to access registry from the internet";
+    };
+    externalPort = lib.mkOption {
+      type = lib.types.port;
+      description = "External port used to access registry from the internet";
+    };
+
+    databaseCreateLocally = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Whether a database should be automatically created on the
+        local host. Set this to `false` if you plan
+        to provision a local database yourself. This has no effect
+        if {option}`services.gitlab.registry.settings.database.host` is customized.
+      '';
+    };
+
+    storagePath = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default =
+        if lib.versionAtLeast config.system.stateVersion "27.05" then
+          "/var/lib/gitlab-container-registry"
+        else
+          "/var/lib/docker-registry";
+      defaultText = lib.literalExpression ''
+        if lib.versionAtLeast config.system.stateVersion "27.05" then
+        "/var/lib/gitlab-container-registry"
+        else
+        "/var/lib/docker-registry"
+      '';
+      description = ''
+        GitLab container registry storage path for the filesystem storage backend. Set to
+        null to configure another backend via settings.
+      '';
+    };
+
+    enableDelete = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Enable delete for manifests and blobs.";
+    };
+
+    enableRedisCache = lib.mkEnableOption "redis as blob cache";
+
+    redisUrl = lib.mkOption {
+      type = lib.types.str;
+      default = "localhost:6379";
+      description = "Set redis host and port.";
+    };
+
+    redisPassword = lib.mkOption {
+      type = lib.types.str;
+      default = "";
+      description = "Set redis password.";
+    };
+
+    settings = lib.mkOption {
+      description = ''
+        GitLab container registry configuration.
+      '';
+      default = { };
+      type = lib.types.submodule {
+        freeformType = jsonFmt.type;
+
+        options = {
+          version = lib.mkOption {
+            type = lib.types.str;
+            default = "0.1";
+            description = "Version of the configuration file";
+          };
+
+          auth.token = {
+            realm = lib.mkOption {
+              type = lib.types.str;
+              description = "The realm in which the registry server authenticates.";
+              default = "http${
+                lib.optionalString (config.services.gitlab.https == true) "s"
+              }://${cfg.host}/jwt/auth";
+              defaultText = lib.literalExpression ''
+                "http''${
+                  lib.optionalString (config.services.gitlab.https == true) "s"
+                }://''${cfg.host}/jwt/auth"
+              '';
+            };
+            service = lib.mkOption {
+              type = lib.types.str;
+              description = "The service being authenticated";
+              default = "container_registry";
+            };
+            issuer = lib.mkOption {
+              type = lib.types.str;
+              description = "The name of the token issuer. The issuer inserts this into the token so it must match the value configured for the issuer.";
+              default = "gitlab-issuer";
+            };
+            rootcertbundle = lib.mkOption {
+              type = lib.types.path;
+              default = cfg.certFile;
+              defaultText = lib.literalExpression "config.services.gitlab.registry.certFile";
+              readOnly = true;
+              description = "The absolute path to the root certificate bundle. This bundle contains the public part of the certificates used to sign authentication tokens.";
+            };
+          };
+          database = {
+            enabled = lib.mkOption {
+              type = lib.types.oneOf [
+                lib.types.bool
+                (lib.types.enum [ "prefer" ])
+              ];
+              default = "prefer";
+              description = ''
+                Whether to enable the database metadata store.
+
+                "prefer" is a mode that uses the database as metadata store, but falls back to the filesystem store when it has not been imported yet into the database.
+              '';
+            };
+            dbname = lib.mkOption {
+              type = lib.types.str;
+              default = "gitlab-container-registry";
+              description = "The database name that is used.";
+            };
+            host = lib.mkOption {
+              type = lib.types.str;
+              default = "";
+              description = "The database host GitLab container registry connects to. An empty string means 'use local unix socket connection'";
+            };
+          };
+          health.storagedriver = {
+            enabled = lib.mkEnableOption "storage driver health checks" // {
+              default = true;
+            };
+            threshold = lib.mkOption {
+              type = lib.types.ints.unsigned;
+              default = 3;
+              description = "The number of times the check must fail before the state is marked as unhealthy";
+            };
+          };
+          http = {
+            addr = lib.mkOption {
+              type = lib.types.str;
+              default = "127.0.0.1:4567";
+              description = "Address the contianer registry listens on.";
+            };
+            headers.X-Content-Type-Options = lib.mkOption {
+              type = lib.types.listOf lib.types.str;
+              default = [ "nosniff" ];
+              description = "Value the X-Content-Type-Options HTTP header should be set to. 'nosniff' is recommended by GitLab.";
+            };
+          };
+          log.fields.service = lib.mkOption {
+            type = lib.types.str;
+            default = "gitlab-container-registry";
+            description = "The service name added to log messages";
+          };
+          storage.cache.blobdescriptor = lib.mkOption {
+            type = lib.types.str;
+            default = if cfg.enableRedisCache then "redis" else "inmemory";
+            defaultText = lib.literalExpression "if config.services.gitlab.registry.enableRedisCache then \"redis\" else \"inmemory\"";
+            description = "Backend to use for caching.";
+          };
+        };
+      };
+    };
+
+    garbageCollection = {
+      enable = lib.mkEnableOption "garbage collection";
+
+      dates = lib.mkOption {
+        default = "daily";
+        type = lib.types.str;
+        description = ''
+          Specification (in the format described by
+          {manpage}`systemd.time(7)`) of the time at
+          which the garbage collection will occur.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.databaseCreateLocally -> databaseActuallyCreateLocally;
+        message = "'services.gitlab.registry.databaseCreateLocally' has no effect when services.gitlab.registry.database.host is customized. Please set 'services.gitlab.registry.databaseCreateLocally' to 'false' and setup the database manually or remove your custom value for 'services.gitlab.registry.database.host'";
+      }
+    ];
+    environment.etc."gitlab-container-registry-config.json".source = configFile;
+    services.gitlab.registry.settings = {
+      # This must be true, otherwise GitLab won't manage it correctly
+      delete.enabled = true;
+      # GitLab container registry enables the redis cache as soon as the redis key exists in the config file.
+      redis = lib.mkIf cfg.enableRedisCache (
+        {
+          addr = "${cfg.redisUrl}";
+          password = "${cfg.redisPassword}";
+        }
+        // (builtins.mapAttrs (_: lib.mkDefault) {
+          db = 0;
+          dialtimeout = "10ms";
+          readtimeout = "10ms";
+          writetimeout = "10ms";
+          pool = {
+            maxidle = 16;
+            maxactive = 64;
+            idletimeout = "300s";
+          };
+        })
+      );
+      storage.filesystem.rootdirectory = lib.mkIf (cfg.storagePath != null) cfg.storagePath;
+    };
+
+    systemd.services.gitlab-registry-cert = {
+      path = with pkgs; [ openssl ];
+
+      script =
+        let
+          user = config.services.gitlab.user;
+          group = config.services.gitlab.group;
+        in
+        ''
+          mkdir -p $(dirname ${cfg.keyFile}) $(dirname ${cfg.certFile})
+          openssl req -nodes -newkey rsa:4096 -keyout ${cfg.keyFile} -out /tmp/registry-auth.csr -subj "/CN=${cfg.settings.auth.token.issuer}"
+          openssl x509 -in /tmp/registry-auth.csr -out ${cfg.certFile} -req -signkey ${cfg.keyFile} -days 3650
+          chown ${user}:${group} $(dirname ${cfg.keyFile}) $(dirname ${cfg.certFile}) ${cfg.keyFile} ${cfg.certFile}
+        '';
+
+      unitConfig = {
+        ConditionPathExists = "!${cfg.certFile}";
+      };
+      serviceConfig = {
+        Type = "oneshot";
+        Slice = "system-gitlab.slice";
+      };
+    };
+
+    systemd.services.gitlab-container-registry = {
+      description = "GitLab Container Registry";
+      wantedBy = [ "multi-user.target" ];
+      # Ensure Docker Registry launches after the certificate generation job
+      wants = [ "gitlab-registry-cert.service" ];
+      after = [
+        "network.target"
+        "gitlab-registry-cert.service"
+      ]
+      ++ lib.optionals enableDatabaseLocally [ "postgresql.target" ];
+      requires = lib.optionals enableDatabaseLocally [ "postgresql.target" ];
+
+      preStart = lib.mkIf enableDatabaseLocally "${lib.getExe cfg.package} database migrate up --skip-post-deployment ${configFile}";
+
+      postStart = lib.mkIf enableDatabaseLocally "${lib.getExe cfg.package} database migrate up ${configFile}";
+
+      serviceConfig = {
+        ExecStart = "${lib.getExe cfg.package} serve ${configFile}";
+        User = cfg.user;
+        WorkingDirectory = cfg.storagePath;
+        AmbientCapabilities = "cap_net_bind_service";
+      };
+    };
+
+    # This is only required for legacy metadata, database metadata backend does online garbage collection
+    systemd.services.gitlab-container-registry-garbage-collect = {
+      description = "Run Garbage Collection for GitLab container registry";
+
+      restartIfChanged = false;
+      unitConfig.X-StopOnRemoval = false;
+
+      serviceConfig.Type = "oneshot";
+
+      script = ''
+        ${lib.getExe cfg.package} garbage-collect ${configFile}
+        /run/current-system/systemd/bin/systemctl restart gitlab-container-registry.service
+      '';
+
+      startAt = lib.optional cfg.garbageCollection.enable cfg.garbageCollection.dates;
+    };
+
+    services.postgresql = lib.mkIf databaseActuallyCreateLocally {
+      ensureDatabases = [ "gitlab-container-registry" ];
+      ensureUsers = [
+        {
+          name = "gitlab-container-registry";
+          ensureDBOwnership = true;
+        }
+      ];
+    };
+
+    users.users.gitlab-container-registry = lib.mkIf (cfg.user == "gitlab-container-registry") (
+      (lib.optionalAttrs (cfg.storagePath != null) {
+        createHome = true;
+        home = cfg.storagePath;
+      })
+      // {
+        group = "gitlab-container-registry";
+        isSystemUser = true;
+      }
+    );
+    users.groups.gitlab-container-registry = lib.mkIf (cfg.user == "gitlab-container-registry") { };
+  };
+}
diff --git a/nixos/modules/services/misc/gitlab/default.md b/nixos/modules/services/misc/gitlab/default.md
index f37feb9df6fe..cc619b21ce69 100644
--- a/nixos/modules/services/misc/gitlab/default.md
+++ b/nixos/modules/services/misc/gitlab/default.md
@@ -124,6 +124,20 @@ A list of all available rake tasks can be obtained by running:
 $ sudo -u git -H gitlab-rake -T
 ```
 
+## GitLab Container Registry Migration to database metadata store
+
+For a general explanation please read the [official documentation](https://docs.gitlab.com/administration/packages/container_registry_metadata_database/).
+
+With the NixOS module, please run the following steps for the three-step import:
+
+* `systemctl stop gitlab-container-registry`
+* `sudo -u gitlab-container-registry database import --step-one --log-to-stdout /etc/gitlab-container-registry-config.json`
+* `sudo -u gitlab-container-registry database import --step-two --log-to-stdout /etc/gitlab-container-registry-config.json`
+* `sudo -u gitlab-container-registry database import --step-three --log-to-stdout /etc/gitlab-container-registry-config.json`
+
+Please make sure that `services.gitlab.registry.settings.database.enabled` is `true` or `"prefer"` before restarting the
+`gitlab-container-registry` systemd service.
+
 ## Runner {#module-services-gitlab-runner}
 
 GitLab Runner is a CI runner which is an executable which you can host yourself.
diff --git a/nixos/modules/services/misc/gitlab/default.nix b/nixos/modules/services/misc/gitlab/default.nix
index 2a2105d76112..b7463ec23ebe 100644
--- a/nixos/modules/services/misc/gitlab/default.nix
+++ b/nixos/modules/services/misc/gitlab/default.nix
@@ -177,7 +177,7 @@ let
         port = cfg.registry.externalPort;
         key = cfg.registry.keyFile;
         api_url = "http://${config.services.dockerRegistry.listenAddress}:${toString config.services.dockerRegistry.port}/";
-        issuer = cfg.registry.issuer;
+        issuer = cfg.registry.settings.auth.token.issuer;
       };
       elasticsearch.indexer_path = "${pkgs.gitlab-elasticsearch-indexer}/bin/gitlab-elasticsearch-indexer";
       extra = { };
@@ -576,73 +576,6 @@ in
         '';
       };
 
-      registry = {
-        enable = mkOption {
-          type = types.bool;
-          default = false;
-          description = "Enable GitLab container registry.";
-        };
-        package = mkOption {
-          type = types.package;
-          default =
-            if versionAtLeast config.system.stateVersion "23.11" then
-              pkgs.gitlab-container-registry
-            else
-              pkgs.distribution;
-          defaultText = literalExpression "pkgs.distribution";
-          description = ''
-            Container registry package to use.
-
-            External container registries such as `pkgs.distribution` are not supported
-            anymore since GitLab 16.0.0.
-          '';
-        };
-        host = mkOption {
-          type = types.str;
-          default = config.services.gitlab.host;
-          defaultText = literalExpression "config.services.gitlab.host";
-          description = "GitLab container registry host name.";
-        };
-        port = mkOption {
-          type = types.port;
-          default = 4567;
-          description = "GitLab container registry port.";
-        };
-        certFile = mkOption {
-          type = types.path;
-          description = "Path to GitLab container registry certificate.";
-        };
-        keyFile = mkOption {
-          type = types.path;
-          description = "Path to GitLab container registry certificate-key.";
-        };
-        defaultForProjects = mkOption {
-          type = types.bool;
-          default = cfg.registry.enable;
-          defaultText = literalExpression "config.${opt.registry.enable}";
-          description = "If GitLab container registry should be enabled by default for projects.";
-        };
-        issuer = mkOption {
-          type = types.str;
-          default = "gitlab-issuer";
-          description = "GitLab container registry issuer.";
-        };
-        serviceName = mkOption {
-          type = types.str;
-          default = "container_registry";
-          description = "GitLab container registry service name.";
-        };
-        externalAddress = mkOption {
-          type = types.str;
-          default = "";
-          description = "External address used to access registry from the internet";
-        };
-        externalPort = mkOption {
-          type = types.port;
-          description = "External port used to access registry from the internet";
-        };
-      };
-
       smtp = {
         enable = mkOption {
           type = types.bool;
@@ -1175,16 +1108,6 @@ in
 
   config = mkIf cfg.enable {
     warnings = [
-      (mkIf
-        (
-          cfg.registry.enable
-          && versionAtLeast (getVersion cfg.packages.gitlab) "16.0.0"
-          && cfg.registry.package == pkgs.distribution
-        )
-        ''
-          Support for container registries other than gitlab-container-registry has ended since GitLab 16.0.0 and is scheduled for removal in a future release.
-          Please back up your data and migrate to the gitlab-container-registry package.''
-      )
       (mkIf
         (
           versionAtLeast (getVersion cfg.packages.gitlab) "16.2.0"
@@ -1335,51 +1258,6 @@ in
         };
       };
 
-    systemd.services.gitlab-registry-cert = optionalAttrs cfg.registry.enable {
-      path = with pkgs; [ openssl ];
-
-      script = ''
-        mkdir -p $(dirname ${cfg.registry.keyFile})
-        mkdir -p $(dirname ${cfg.registry.certFile})
-        openssl req -nodes -newkey rsa:4096 -keyout ${cfg.registry.keyFile} -out /tmp/registry-auth.csr -subj "/CN=${cfg.registry.issuer}"
-        openssl x509 -in /tmp/registry-auth.csr -out ${cfg.registry.certFile} -req -signkey ${cfg.registry.keyFile} -days 3650
-        chown ${cfg.user}:${cfg.group} $(dirname ${cfg.registry.keyFile})
-        chown ${cfg.user}:${cfg.group} $(dirname ${cfg.registry.certFile})
-        chown ${cfg.user}:${cfg.group} ${cfg.registry.keyFile}
-        chown ${cfg.user}:${cfg.group} ${cfg.registry.certFile}
-      '';
-
-      unitConfig = {
-        ConditionPathExists = "!${cfg.registry.certFile}";
-      };
-      serviceConfig = {
-        Type = "oneshot";
-        Slice = "system-gitlab.slice";
-      };
-    };
-
-    # Ensure Docker Registry launches after the certificate generation job
-    systemd.services.docker-registry = optionalAttrs cfg.registry.enable {
-      wants = [ "gitlab-registry-cert.service" ];
-      after = [ "gitlab-registry-cert.service" ];
-    };
-
-    # Enable Docker Registry, if GitLab-Container Registry is enabled
-    services.dockerRegistry = optionalAttrs cfg.registry.enable {
-      enable = true;
-      enableDelete = true; # This must be true, otherwise GitLab won't manage it correctly
-      package = cfg.registry.package;
-      port = cfg.registry.port;
-      extraConfig = {
-        auth.token = {
-          realm = "http${optionalString (cfg.https == true) "s"}://${cfg.host}/jwt/auth";
-          service = cfg.registry.serviceName;
-          issuer = cfg.registry.issuer;
-          rootcertbundle = cfg.registry.certFile;
-        };
-      };
-    };
-
     # Use postfix to send out mails.
     services.postfix.enable = mkDefault (cfg.smtp.enable && cfg.smtp.address == "localhost");
 
