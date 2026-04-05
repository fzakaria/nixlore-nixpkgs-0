From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/gradient: init
Date: Sun, 05 Apr 2026 15:31:24 +0000
Message-ID: <506976.patch.fc57f2fb5111@nixpkgs.nixlore.dev>
In-Reply-To: <506976@nixpkgs.nixlore.dev>
References: <506976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506976/commits/fc57f2fb51115d1c5ac0252a4ff9b00ff76b3295
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   2 +
 .../gradient/default.nix                      | 538 ++++++++++++++++++
 .../gradient/worker.nix                       | 226 ++++++++
 4 files changed, 768 insertions(+)
 create mode 100644 nixos/modules/services/continuous-integration/gradient/default.nix
 create mode 100644 nixos/modules/services/continuous-integration/gradient/worker.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 4e4e84f900d1..25d312b17660 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -28,6 +28,8 @@
 
 - [Atlantis](https://github.com/runatlantis/atlantis), a tool for automating Terraform pull requests. Available as [services.atlantis](#opt-services.atlantis.enable).
 
+- [Gradient](https://github.com/wavelens/gradient), a Nix-based continuous integration system. Available as [services.gradient](#opt-services.gradient.enable).
+
 - [Portmaster](https://safing.io/portmaster/), a privacy-focused application
   firewall, is available through
   [services.portmaster](#opt-services.portmaster.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b16cf08b663e..3014fe4973ea 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -538,6 +538,8 @@
   ./services/continuous-integration/gitlab-runner/runner.nix
   ./services/continuous-integration/gocd-agent/default.nix
   ./services/continuous-integration/gocd-server/default.nix
+  ./services/continuous-integration/gradient/default.nix
+  ./services/continuous-integration/gradient/worker.nix
   ./services/continuous-integration/hercules-ci-agent/default.nix
   ./services/continuous-integration/hydra/builder.nix
   ./services/continuous-integration/hydra/default.nix
diff --git a/nixos/modules/services/continuous-integration/gradient/default.nix b/nixos/modules/services/continuous-integration/gradient/default.nix
new file mode 100644
index 000000000000..af8f06b49194
--- /dev/null
+++ b/nixos/modules/services/continuous-integration/gradient/default.nix
@@ -0,0 +1,538 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+let
+  cfg = config.services.gradient;
+  env = cfg.environmentVariables;
+  workerEnv = cfg.worker.environmentVariables;
+  serverAddress = "http://${env.GRADIENT_LISTEN_ADDR}:${toString env.GRADIENT_PORT}";
+  traceDir = env.GRADIENT_LOG_TRACE_DIR or null;
+  isTrue =
+    value:
+    lib.elem value [
+      true
+      "true"
+    ];
+
+  jsonFormat = pkgs.formats.json { };
+
+  stateKeyDefaults = {
+    users = key: {
+      username = key;
+      name = key;
+    };
+
+    projects = key: {
+      name = key;
+      display_name = key;
+      public = false;
+    };
+
+    tasks = key: {
+      name = key;
+      display_name = key;
+    };
+
+    integrations = key: { name = key; };
+
+    caches = key: {
+      name = key;
+      display_name = key;
+      public = false;
+    };
+
+    roles = key: { name = key; };
+
+    api_keys = key: { name = key; };
+
+    teams = key: {
+      name = key;
+      display_name = key;
+    };
+
+    workers = key: { display_name = key; };
+  };
+
+  state =
+    builtins.removeAttrs cfg.state [ "validate" ]
+    // lib.mapAttrs (
+      collection: keyDefaults:
+      lib.mapAttrs (key: entry: keyDefaults key // entry) (cfg.state.${collection} or { })
+    ) stateKeyDefaults;
+
+  stateJsonFile = jsonFormat.generate "gradient-state.json" state;
+
+  validatedStateJsonFile =
+    if cfg.state.validate then
+      pkgs.runCommand "gradient-state-validated.json" { __structuredAttrs = true; } ''
+        ${lib.getExe cfg.packages.server} --state-file ${stateJsonFile} --state-validate
+        cp ${stateJsonFile} $out
+      ''
+    else
+      stateJsonFile;
+
+  secretVariables = {
+    jwtFile = "GRADIENT_SECRETS_JWT_FILE";
+    cryptFile = "GRADIENT_SECRETS_CRYPT_FILE";
+    databaseUrlFile = "GRADIENT_DATABASE_URL_FILE";
+    oidcClientSecretFile = "GRADIENT_OIDC_CLIENT_SECRET_FILE";
+    scimTokenFile = "GRADIENT_SCIM_TOKEN_FILE";
+    smtpPasswordFile = "GRADIENT_EMAIL_SMTP_PASSWORD_FILE";
+    s3SecretAccessKeyFile = "GRADIENT_S3_SECRET_ACCESS_KEY_FILE";
+    githubAppPrivateKeyFile = "GRADIENT_GITHUB_APP_PRIVATE_KEY_FILE";
+    githubAppWebhookSecretFile = "GRADIENT_GITHUB_APP_WEBHOOK_SECRET_FILE";
+    sshHostKeyFile = "GRADIENT_SSH_HOST_KEY_FILE";
+    metricsTokenFile = "GRADIENT_METRICS_TOKEN_FILE";
+  };
+
+  secretFiles = lib.filterAttrs (_: file: file != null) cfg.secrets;
+
+  actionSecretFields = {
+    send_web_request = "token";
+    send_matrix_message = "access_token";
+    send_slack_message = "webhook_url";
+  };
+
+  stateCredentials = lib.concatLists (
+    lib.mapAttrsToList (
+      _: user:
+      lib.optional (
+        user.password_file or null != null
+      ) "gradient_user_${user.username}_password:${user.password_file}"
+    ) state.users
+    ++ lib.mapAttrsToList (_: project: [
+      "gradient_project_${project.name}_private_key:${project.private_key_file}"
+    ]) state.projects
+    ++ lib.mapAttrsToList (_: cache: [
+      "gradient_cache_${cache.name}_signing_key:${cache.signing_key_file}"
+    ]) state.caches
+    ++ lib.mapAttrsToList (_: apiKey: [
+      "gradient_api_${apiKey.name}_key:${apiKey.key_file}"
+    ]) state.api_keys
+    ++ lib.mapAttrsToList (_: worker: [
+      "gradient_worker_${worker.worker_id}_token:${worker.token_file}"
+    ]) state.workers
+    ++ lib.mapAttrsToList (
+      _: int:
+      lib.optional (
+        int.secret_file or null != null
+      ) "gradient_integration_${int.name}_secret:${int.secret_file}"
+      ++ lib.optional (
+        int.access_token_file or null != null
+      ) "gradient_integration_${int.name}_token:${int.access_token_file}"
+    ) state.integrations
+    ++ lib.mapAttrsToList (
+      _: task:
+      lib.concatMap (
+        action:
+        let
+          field = actionSecretFields.${action.type} or null;
+          file = if field == null then null else action.config."${field}_file" or null;
+        in
+        lib.optional (file != null) "gradient_action_${action.name}_${field}:${file}"
+      ) (task.actions or [ ])
+    ) state.tasks
+  );
+
+  localWorker = cfg.worker.enable && cfg.localWorker;
+
+  identityHash = builtins.hashString "sha256" "gradient-local-worker:${config.networking.hostName}";
+  localIdentity = lib.concatStringsSep "-" [
+    (builtins.substring 0 8 identityHash)
+    (builtins.substring 8 4 identityHash)
+    (builtins.substring 12 4 identityHash)
+    (builtins.substring 16 4 identityHash)
+    (builtins.substring 20 12 identityHash)
+  ];
+
+  localTokenFile = "${workerEnv.GRADIENT_WORKER_BASE_DIR}/local-token";
+  localPeersFile = "${workerEnv.GRADIENT_WORKER_BASE_DIR}/local-peers";
+in
+{
+  meta.maintainers = pkgs.gradient.meta.maintainers;
+
+  options.services.gradient = {
+    enable = lib.mkEnableOption "Gradient, a Nix-CI for Teams";
+
+    packages = {
+      server = lib.mkPackageOption pkgs "gradient" { };
+      frontend = lib.mkPackageOption pkgs [ "gradient" "frontend" ] { };
+    };
+
+    domain = lib.mkOption {
+      type = lib.types.str;
+      example = "gradient.example.com";
+      description = "Domain under which Gradient is reachable.";
+    };
+
+    environmentVariables = lib.mkOption {
+      type =
+        with lib.types;
+        lazyAttrsOf (
+          nullOr (oneOf [
+            bool
+            int
+            str
+            path
+          ])
+        );
+
+      default = { };
+
+      example = {
+        GRADIENT_OIDC_ENABLE = true;
+        GRADIENT_OIDC_CLIENT_ID = "gradient";
+        GRADIENT_OIDC_DISCOVERY_URL = "https://id.example.com/.well-known/openid-configuration";
+        GRADIENT_GC_INTERVAL_SECS = 600;
+      };
+
+      description = ''
+        Environment variables of the Gradient server.
+        The [configuration reference](https://wavelens.github.io/gradient/reference/configuration) lists every variable and its default.
+        Set a variable to `null` to unset it.
+        Secrets belong into {option}`services.gradient.secrets`.
+      '';
+    };
+
+    secrets =
+      lib.mapAttrs (
+        _: variable:
+        lib.mkOption {
+          type = lib.types.nullOr lib.types.path;
+          default = null;
+          description = ''
+            File containing the secret behind {env}`${variable}`, loaded as a systemd credential.
+          '';
+        }
+      ) secretVariables
+      // {
+        jwtFile = lib.mkOption {
+          type = lib.types.path;
+          description = "File containing the secret used to sign JWTs.";
+        };
+
+        cryptFile = lib.mkOption {
+          type = lib.types.path;
+          description = "File containing the key used to encrypt secrets in the database.";
+        };
+      };
+
+    state = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = jsonFormat.type;
+        options.validate = lib.mkOption {
+          type = lib.types.bool;
+          default = true;
+          description = ''
+            Whether to check the state option with the server's `--state-validate` flag at
+            build time. Schema and reference errors then fail at build time instead of at
+            runtime.
+          '';
+        };
+      };
+      default = { };
+      example = lib.literalExpression ''
+        {
+          users.alice = {
+            email = "alice@example.com";
+            password_file = "/etc/gradient/secrets/alice_password";
+            superuser = true;
+          };
+          projects.acme-corp = {
+            private_key_file = "/etc/gradient/secrets/acme_ssh_key";
+            created_by = "alice";
+          };
+          tasks.web-app = {
+            project = "acme-corp";
+            repository = "https://github.com/acme-corp/web-app.git";
+            wildcard = "nixosConfigurations.*.config.system.build.toplevel";
+            created_by = "alice";
+            triggers = [
+              {
+                type = "polling";
+                config.interval_secs = 300;
+              }
+            ];
+          };
+          caches.main-cache = {
+            signing_key_file = "/etc/gradient/secrets/main_cache_key";
+            projects = [ "acme-corp" ];
+            created_by = "alice";
+          };
+        }
+      '';
+      description = ''
+        Declarative Gradient state, written as JSON to the server's state file.
+        The [state reference](https://wavelens.github.io/gradient/reference/state) documents the available fields.
+        Fields naming an entry, such as `name`, `username` and `display_name`, default to its attribute name.
+        Files in `password_file`, `private_key_file`, `signing_key_file`, `key_file`,
+        `token_file`, `secret_file`, `access_token_file` and the secret files of task
+        actions become systemd credentials of the server.
+      '';
+    };
+
+    localWorker = lib.mkOption {
+      type = lib.types.bool;
+      default = cfg.worker.enable;
+      defaultText = lib.literalExpression "config.services.gradient.worker.enable";
+      description = ''
+        Whether to register the {option}`services.gradient.worker` on this host automatically,
+        with an ID from the hostname and a token and peers file from the first start.
+        The state-declared team `server` is part of every new project.
+      '';
+    };
+
+    nginx = {
+      enable = lib.mkEnableOption "an nginx virtual host for Gradient" // {
+        default = true;
+      };
+
+      frontend = lib.mkEnableOption "serving the Gradient web frontend" // {
+        default = true;
+      };
+
+      exposeProto = lib.mkEnableOption "`/proto` for remote workers and federation";
+    };
+
+    postgres.enable = lib.mkEnableOption "a local PostgreSQL database for Gradient";
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.localWorker -> cfg.worker.enable;
+        message = "Enable services.gradient.worker for services.gradient.localWorker.";
+      }
+    ];
+
+    services = {
+      gradient = {
+        environmentVariables = lib.mapAttrs (_: lib.mkDefault) {
+          GRADIENT_LISTEN_ADDR = "127.0.0.1";
+          GRADIENT_PORT = 3000;
+          GRADIENT_USE_TLS = true;
+          GRADIENT_BASE_DIR = "/var/lib/gradient";
+          GRADIENT_SERVE_URL = "http${lib.optionalString (isTrue env.GRADIENT_USE_TLS) "s"}://${cfg.domain}";
+          GRADIENT_FRONTEND_URL = env.GRADIENT_SERVE_URL;
+          GRADIENT_DATABASE_URL = "postgresql://gradient@localhost/gradient?host=/run/postgresql";
+        };
+
+        state = lib.mkIf localWorker {
+          teams.server = {
+            display_name = "Server";
+            new_projects.workers = true;
+          };
+
+          workers.local = {
+            display_name = "Local Worker";
+            worker_id = localIdentity;
+            token_file = localTokenFile;
+            team = "server";
+          };
+        };
+
+        worker = lib.mkIf localWorker {
+          peersFile = lib.mkDefault localPeersFile;
+          serverUrl = lib.mkDefault "ws://127.0.0.1:${toString env.GRADIENT_PORT}/proto";
+          id = lib.mkDefault localIdentity;
+        };
+      };
+
+      nginx = lib.mkIf cfg.nginx.enable {
+        enable = true;
+        virtualHosts.${cfg.domain} = {
+          enableACME = lib.mkDefault (isTrue env.GRADIENT_USE_TLS);
+          forceSSL = lib.mkDefault (isTrue env.GRADIENT_USE_TLS);
+          http2 = true;
+          http3 = lib.mkDefault (isTrue (env.GRADIENT_USE_QUIC or false));
+          locations = {
+            "/" = lib.mkIf cfg.nginx.frontend {
+              root = "${cfg.packages.frontend}/share/gradient-frontend";
+              tryFiles = "$uri $uri/ /index.html";
+            };
+
+            "/api/" = {
+              proxyPass = serverAddress;
+              proxyWebsockets = true;
+              extraConfig = ''
+                client_max_body_size 0;
+                proxy_buffering off;
+                proxy_request_buffering off;
+                proxy_connect_timeout 1h;
+                proxy_send_timeout 1h;
+                proxy_read_timeout 1h;
+              '';
+            };
+
+            "/proto" = lib.mkIf cfg.nginx.exposeProto {
+              proxyPass = serverAddress;
+              proxyWebsockets = true;
+              extraConfig = ''
+                proxy_buffer_size 256k;
+                proxy_buffers 4 256k;
+                proxy_connect_timeout 90d;
+                proxy_send_timeout 90d;
+                proxy_read_timeout 90d;
+              '';
+            };
+
+            "~ ^/cache/[^/]+/proto$" = {
+              proxyPass = serverAddress;
+              proxyWebsockets = true;
+              extraConfig = ''
+                proxy_buffer_size 256k;
+                proxy_buffers 4 256k;
+                proxy_connect_timeout 1d;
+                proxy_send_timeout 1d;
+                proxy_read_timeout 1d;
+              '';
+            };
+
+            "/cache/" = {
+              proxyPass = serverAddress;
+              proxyWebsockets = true;
+              extraConfig = ''
+                client_max_body_size 0;
+                proxy_buffering off;
+                proxy_request_buffering off;
+                proxy_connect_timeout 1h;
+                proxy_send_timeout 1h;
+                proxy_read_timeout 1h;
+              '';
+            };
+          };
+        };
+      };
+
+      postgresql = lib.mkIf cfg.postgres.enable {
+        enable = true;
+        ensureDatabases = [ "gradient" ];
+        ensureUsers = [
+          {
+            name = "gradient";
+            ensureDBOwnership = true;
+          }
+        ];
+
+        settings = {
+          max_connections = lib.mkDefault 200;
+          max_locks_per_transaction = lib.mkDefault 1024;
+        };
+      };
+    };
+
+    systemd = {
+      services.gradient-local-worker-token = lib.mkIf localWorker {
+        description = "Gradient local worker credentials";
+        requiredBy = [ "gradient-worker.service" ];
+        before = [ "gradient-worker.service" ];
+
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+          User = "gradient-worker";
+          Group = "gradient-worker";
+          StateDirectory = "gradient-worker";
+          UMask = "0277";
+        };
+
+        script = ''
+          rm -f ${localTokenFile}.new ${localPeersFile}.new
+          if [ ! -s ${localTokenFile} ]; then
+            ${lib.getExe pkgs.openssl} rand -base64 48 > ${localTokenFile}.new
+            mv ${localTokenFile}.new ${localTokenFile}
+          fi
+          printf '*:%s\n' "$(cat ${localTokenFile})" > ${localPeersFile}.new
+          mv ${localPeersFile}.new ${localPeersFile}
+        '';
+      };
+
+      tmpfiles.settings."10-gradient-trace" = lib.mkIf (traceDir != null) {
+        ${traceDir}.d = {
+          user = "gradient";
+          group = "gradient";
+          mode = "0750";
+        };
+      };
+
+      services.gradient-server = {
+        wantedBy = [ "multi-user.target" ];
+        after = [
+          "network.target"
+          "systemd-tmpfiles-setup.service"
+        ]
+        ++ lib.optional cfg.postgres.enable "postgresql.target"
+        ++ lib.optional localWorker "gradient-local-worker-token.service";
+        requires = lib.optional localWorker "gradient-local-worker-token.service";
+
+        serviceConfig = {
+          Type = "notify";
+          ExecStart = lib.getExe cfg.packages.server;
+          TimeoutStartSec = "infinity";
+          StateDirectory = "gradient";
+          User = "gradient";
+          Group = "gradient";
+          PrivateTmp = true;
+          ProtectHome = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectProc = "invisible";
+          ProtectSystem = "strict";
+          ReadWritePaths = [ env.GRADIENT_BASE_DIR ] ++ lib.optional (traceDir != null) traceDir;
+          Restart = "on-failure";
+          RestartSec = 10;
+          LimitNOFILE = 65535;
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_UNIX"
+          ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          WorkingDirectory = env.GRADIENT_BASE_DIR;
+          LoadCredential = [
+            "gradient_state:${validatedStateJsonFile}"
+          ]
+          ++ lib.mapAttrsToList (name: file: "gradient_${name}:${file}") secretFiles
+          ++ stateCredentials;
+        };
+
+        unitConfig = {
+          StartLimitIntervalSec = 60;
+          StartLimitBurst = 5;
+        };
+
+        environment =
+          lib.mapAttrs (
+            _: value: if lib.isBool value then lib.boolToString value else lib.mapNullable toString value
+          ) env
+          // lib.mapAttrs' (
+            name: _: lib.nameValuePair secretVariables.${name} "%d/gradient_${name}"
+          ) secretFiles
+          // {
+            NIX_REMOTE = "daemon";
+            XDG_CACHE_HOME = "${env.GRADIENT_BASE_DIR}/www/.cache";
+            GRADIENT_STATE_FILE = "%d/gradient_state";
+            GRADIENT_CREDENTIALS_DIR = "%d";
+          };
+      };
+    };
+
+    users = {
+      groups.gradient = { };
+      users.gradient = {
+        description = "Gradient user";
+        isSystemUser = true;
+        home = env.GRADIENT_BASE_DIR;
+        createHome = true;
+        group = "gradient";
+      };
+    };
+  };
+}
diff --git a/nixos/modules/services/continuous-integration/gradient/worker.nix b/nixos/modules/services/continuous-integration/gradient/worker.nix
new file mode 100644
index 000000000000..fe0d3d27d418
--- /dev/null
+++ b/nixos/modules/services/continuous-integration/gradient/worker.nix
@@ -0,0 +1,226 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+let
+  cfg = config.services.gradient.worker;
+  env = cfg.environmentVariables;
+  gcrootsDir = env.GRADIENT_WORKER_GCROOTS_DIR or "";
+  traceDir = env.GRADIENT_WORKER_LOG_TRACE_DIR or null;
+in
+{
+  options.services.gradient.worker = {
+    enable = lib.mkEnableOption "the Gradient worker";
+    packages = {
+      gradient = lib.mkPackageOption pkgs "gradient" { };
+      nix = lib.mkOption {
+        type = lib.types.package;
+        default = cfg.packages.gradient.nix;
+        defaultText = lib.literalExpression "config.services.gradient.worker.packages.gradient.nix";
+        description = ''
+          Nix package providing the {command}`nix` for system feature detection.
+          The default is Gradient's Nix fork, matching the worker's embedded evaluator.
+        '';
+      };
+
+      git = lib.mkOption {
+        type = lib.types.package;
+        default = config.programs.git.package;
+        defaultText = lib.literalExpression "config.programs.git.package";
+        description = "Git package available to the worker for cloning repositories.";
+      };
+
+      ssh = lib.mkOption {
+        type = lib.types.package;
+        default = config.programs.ssh.package;
+        defaultText = lib.literalExpression "config.programs.ssh.package";
+        description = ''
+          OpenSSH package used as {env}`GIT_SSH_COMMAND` to fetch private flake inputs.
+        '';
+      };
+    };
+
+    environmentVariables = lib.mkOption {
+      type =
+        with lib.types;
+        lazyAttrsOf (
+          nullOr (oneOf [
+            bool
+            int
+            str
+            path
+          ])
+        );
+
+      default = { };
+      example = {
+        GRADIENT_WORKER_BUILD_MAX_CONCURRENT = 8;
+      };
+      description = ''
+        Environment variables of the Gradient worker.
+        The [configuration reference](https://wavelens.github.io/gradient/reference/configuration) lists every variable and its default.
+        Set a variable to `null` to unset it.
+      '';
+    };
+
+    peersFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = ''
+        File of peer tokens for challenge-response authentication with the server,
+        with `peer_id:token` per line and `#` starting a comment.
+
+        ```
+        <uuid>:<token>
+        *:<token>
+        ```
+
+        Use peer ID `*` to match any UUID in the server's challenge.
+        Tokens are 48 byte random secrets, for example from {command}`openssl rand -base64 48`.
+        Register them via the API through `POST /api/v1/projects/{project}/workers`.
+        Set it to `null` for open mode without authentication; avoid that in a production setup.
+      '';
+    };
+
+    id = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      example = "00000000-0000-0000-0000-000000000000";
+      description = "UUID identifying the worker to the Gradient server.";
+    };
+
+    serverUrl = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      example = "wss://gradient.example.com/proto";
+      description = "WebSocket URL of the Gradient server the worker connects to.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services = {
+      gradient.worker.environmentVariables = lib.mapAttrs (_: lib.mkDefault) {
+        GRADIENT_WORKER_BASE_DIR = "/var/lib/gradient-worker";
+        GRADIENT_WORKER_GCROOTS_DIR = "/nix/var/nix/gcroots/gradient";
+        GRADIENT_WORKER_LISTEN_ADDR = "127.0.0.1";
+        GRADIENT_WORKER_PORT = 3100;
+        GRADIENT_WORKER_NIX_BIN = lib.getExe' cfg.packages.nix "nix";
+        GRADIENT_WORKER_SSH_BIN = lib.getExe' cfg.packages.ssh "ssh";
+        GRADIENT_WORKER_CAPABILITIES_FETCH = true;
+        GRADIENT_WORKER_CAPABILITIES_EVAL = true;
+        GRADIENT_WORKER_CAPABILITIES_BUILD = true;
+      };
+    };
+
+    systemd = {
+      tmpfiles.settings."10-gradient-worker" =
+        lib.optionalAttrs (gcrootsDir != "") {
+          ${gcrootsDir}.d = {
+            user = "gradient-worker";
+            group = "gradient-worker";
+            mode = "0755";
+          };
+        }
+        // lib.optionalAttrs (traceDir != null) {
+          ${traceDir}.d = {
+            user = "gradient-worker";
+            group = "gradient-worker";
+            mode = "0750";
+          };
+        };
+
+      services.gradient-worker = {
+        wantedBy = [ "multi-user.target" ];
+        after = [
+          "network.target"
+          "systemd-tmpfiles-setup.service"
+        ];
+        path = [
+          cfg.packages.git
+          cfg.packages.nix
+          cfg.packages.ssh
+        ];
+
+        serviceConfig = {
+          Type = "notify";
+          ExecStart = lib.getExe' cfg.packages.gradient "gradient-worker";
+          StateDirectory = "gradient-worker";
+          User = "gradient-worker";
+          Group = "gradient-worker";
+          PrivateTmp = true;
+          ProtectHome = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectProc = "invisible";
+          ProtectSystem = "strict";
+          ReadWritePaths = [
+            env.GRADIENT_WORKER_BASE_DIR
+          ]
+          ++ lib.optional (gcrootsDir != "") gcrootsDir
+          ++ lib.optional (traceDir != null) traceDir;
+          Restart = "on-failure";
+          RestartSec = 10;
+          KillMode = "mixed";
+          LimitNOFILE = 65535;
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_UNIX"
+          ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          WorkingDirectory = env.GRADIENT_WORKER_BASE_DIR;
+          LoadCredential = lib.optional (cfg.peersFile != null) "gradient_worker_peers:${cfg.peersFile}";
+        };
+
+        unitConfig = {
+          StartLimitIntervalSec = 60;
+          StartLimitBurst = 5;
+        };
+
+        environment =
+          lib.mapAttrs (
+            _: value: if lib.isBool value then lib.boolToString value else lib.mapNullable toString value
+          ) env
+          // {
+            NIX_REMOTE = "daemon";
+            XDG_CACHE_HOME = "${env.GRADIENT_WORKER_BASE_DIR}/www/.cache";
+          }
+          // lib.optionalAttrs (cfg.peersFile != null) {
+            GRADIENT_WORKER_PEERS_FILE = "%d/gradient_worker_peers";
+          }
+          // lib.optionalAttrs (cfg.id != null) {
+            GRADIENT_WORKER_ID = cfg.id;
+          }
+          // lib.optionalAttrs (cfg.serverUrl != null) {
+            GRADIENT_WORKER_SERVER_URL = cfg.serverUrl;
+          };
+      };
+    };
+
+    nix.settings = {
+      trusted-users = [ "gradient-worker" ];
+      experimental-features = [
+        "nix-command"
+        "flakes"
+        "ca-derivations"
+      ];
+    };
+
+    users = {
+      groups.gradient-worker = { };
+      users.gradient-worker = {
+        description = "Gradient Worker user";
+        isSystemUser = true;
+        home = env.GRADIENT_WORKER_BASE_DIR;
+        createHome = true;
+        group = "gradient-worker";
+      };
+    };
+  };
+}
