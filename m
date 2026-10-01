From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/liberaforms: init
Date: Thu, 01 Oct 2026 08:33:52 +0000
Message-ID: <568938.patch.cc4c28a24e97@nixpkgs.nixlore.dev>
In-Reply-To: <568938@nixpkgs.nixlore.dev>
References: <568938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568938/commits/cc4c28a24e9745a9990d93227bde20dac6b34f90
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: eljamm <fedi.jamoussi@protonmail.ch>
---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../networking/liberaforms/default.nix        | 154 +++++++++++++
 .../networking/liberaforms/reverse-proxy.nix  | 111 ++++++++++
 .../networking/liberaforms/settings.nix       | 205 ++++++++++++++++++
 5 files changed, 473 insertions(+)
 create mode 100644 nixos/modules/services/networking/liberaforms/default.nix
 create mode 100644 nixos/modules/services/networking/liberaforms/reverse-proxy.nix
 create mode 100644 nixos/modules/services/networking/liberaforms/settings.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 8bcecc62dbc1..95714e0c6f0a 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -12,6 +12,8 @@
 
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
 
+- [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
+
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c93c4dda7b3f..d95520f8988f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1332,6 +1332,7 @@
   ./services/networking/krill.nix
   ./services/networking/lambdabot.nix
   ./services/networking/legit.nix
+  ./services/networking/liberaforms
   ./services/networking/libreqos.nix
   ./services/networking/libreswan.nix
   ./services/networking/livekit-ingress.nix
diff --git a/nixos/modules/services/networking/liberaforms/default.nix b/nixos/modules/services/networking/liberaforms/default.nix
new file mode 100644
index 000000000000..c9e9a59c3c1c
--- /dev/null
+++ b/nixos/modules/services/networking/liberaforms/default.nix
@@ -0,0 +1,154 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.liberaforms;
+
+  format = pkgs.formats.pythonVars { };
+  settingsFile = format.generate "dotenv" cfg.settings;
+
+  stateDir = "/var/lib/liberaforms";
+in
+
+{
+  imports = [
+    ./reverse-proxy.nix
+  ];
+
+  options.services.liberaforms = {
+    enable = lib.mkEnableOption "LiberaForms";
+    package = lib.mkPackageOption pkgs "liberaforms" { };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 8000;
+      description = "Liberaforms service port.";
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Open the ports in the firewall";
+    };
+
+    secrets = {
+      keyFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.externalPath;
+        default = null;
+        example = "/run/keys/liberaforms-secret-key";
+        description = ''
+          File containing the secret key for session management and CSRF protection.
+          Generate with: python3 -c 'import secrets; print(secrets.token_hex(32))'.
+        '';
+      };
+
+      cryptoFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.externalPath;
+        default = null;
+        example = "/run/keys/liberaforms-crypto-key";
+        description = ''
+          Encryption key for form data. Required if E2EE_MODE is not DISABLED.
+          Generate with: liberaforms-flask cryptokey create
+        '';
+      };
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule (lib.modules.importApply ./settings.nix { inherit format; });
+      default = { };
+      description = ''
+        Configuration for LiberaForms, which will be passed as environment variables.
+        See <https://codeberg.org/LiberaForms/server/src/branch/main/dotenv.example>.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.secrets.keyFile != null;
+        message = "`services.liberaforms.secrets.keyFile` must be set to a file containing the secret key.";
+      }
+      {
+        assertion = !(cfg.settings ? SECRET_KEY);
+        message = "Use `services.liberaforms.secrets.keyFile`, instead.";
+      }
+      {
+        assertion = !(cfg.settings ? CRYPTO_KEY);
+        message = "Use `services.liberaforms.secrets.cryptoFile`, instead.";
+      }
+    ];
+
+    systemd.services.liberaforms = {
+      description = "LiberaForms";
+      wantedBy = [ "multi-user.target" ];
+      requires = [ "postgresql.target" ];
+      after = [
+        "network.target"
+        "postgresql.target"
+      ];
+      environment = {
+        PGHOST = "/run/postgresql";
+        PGDATABASE = "liberaforms";
+        ENV_FILE = settingsFile;
+        UPLOADS_DIR = "${stateDir}/uploads";
+      };
+      serviceConfig = {
+        User = "liberaforms";
+        Group = "liberaforms";
+        Restart = "on-failure";
+        RestartSec = 5;
+        CacheDirectory = "liberaforms";
+        LogsDirectory = "liberaforms";
+        StateDirectory = "liberaforms";
+        WorkingDirectory = stateDir;
+        LoadCredential = [
+          "secret-key:${cfg.secrets.keyFile}"
+        ]
+        ++ lib.optional (cfg.secrets.cryptoFile != null) "crypto-key:${cfg.secrets.cryptoFile}";
+      };
+      unitConfig = {
+        StartLimitBurst = 5;
+        StartLimitInterval = 100;
+      };
+      path = [ cfg.package ];
+      script = ''
+        export SECRET_KEY="$(<"$CREDENTIALS_DIRECTORY/secret-key")"
+
+        ${lib.optionalString (cfg.secrets.cryptoFile != null) ''
+          export CRYPTO_KEY="$(<"$CREDENTIALS_DIRECTORY/crypto-key")"
+        ''}
+
+        liberaforms-flask database upgrade
+        exec liberaforms --bind "127.0.0.1:${toString cfg.port}"
+      '';
+    };
+
+    services.postgresql = {
+      enable = true;
+      ensureUsers = [
+        {
+          name = "liberaforms";
+          ensureDBOwnership = true;
+        }
+      ];
+      ensureDatabases = [ "liberaforms" ];
+    };
+
+    users = {
+      users.liberaforms = {
+        isSystemUser = true;
+        group = "liberaforms";
+      };
+      groups.liberaforms = { };
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf (cfg.openFirewall && !cfg.reverseProxy.enable) [
+      cfg.port
+    ];
+  };
+}
diff --git a/nixos/modules/services/networking/liberaforms/reverse-proxy.nix b/nixos/modules/services/networking/liberaforms/reverse-proxy.nix
new file mode 100644
index 000000000000..eb9508f430f2
--- /dev/null
+++ b/nixos/modules/services/networking/liberaforms/reverse-proxy.nix
@@ -0,0 +1,111 @@
+{
+  config,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.services.liberaforms;
+  stateDir = "/var/lib/liberaforms";
+in
+
+{
+  options.services.liberaforms = {
+    reverseProxy = {
+      enable = lib.mkEnableOption "a HTTP reverse proxy for LiberaForms";
+
+      host = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        example = "liberaforms.localdomain";
+        description = ''
+          The fully qualified domain name to bind to. Sets `services.liberaforms.settings.BASE_URL`.
+
+          This is required when using `services.liberaforms.reverseProxy.enable = true`.
+        '';
+      };
+      ssl = lib.mkOption {
+        type = lib.types.nullOr lib.types.bool;
+        default = null;
+        example = true;
+        description = ''
+          Whether to enable SSL for the reverse proxy.
+
+          This is required when using `services.liberaforms.reverseProxy.enable = true`.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf (cfg.enable && cfg.reverseProxy.enable) {
+    assertions = [
+      {
+        assertion = (cfg.reverseProxy.host != null) && (cfg.reverseProxy.ssl != null);
+        message = ''
+          `services.liberaforms.reverseProxy.enable` requires `services.liberaforms.reverseProxy.host` and `services.liberaforms.reverseProxy.ssl` to be set.
+        '';
+      }
+    ];
+
+    services.liberaforms.settings.BASE_URL = lib.mkDefault "${
+      if cfg.reverseProxy.ssl then "https" else "http"
+    }://${cfg.reverseProxy.host}";
+
+    # See:
+    # https://codeberg.org/LiberaForms/server/src/branch/main/docs/nginx.example
+    services.nginx = {
+      enable = true;
+
+      virtualHosts.${cfg.reverseProxy.host} = {
+        enableACME = lib.mkDefault cfg.reverseProxy.ssl;
+        forceSSL = lib.mkDefault cfg.reverseProxy.ssl;
+
+        extraConfig = ''
+          add_header Referrer-Policy "origin-when-cross-origin";
+          add_header X-Content-Type-Options nosniff;
+
+          client_max_body_size 2m;
+        '';
+
+        locations = {
+          "/" = {
+            recommendedProxySettings = true;
+            proxyPass = "http://127.0.0.1:${toString cfg.port}";
+            extraConfig = ''
+              proxy_pass_header server;
+              if ($request_uri !~ "/embed") {
+                 add_header Referrer-Policy "origin-when-cross-origin";
+                 add_header X-Content-Type-Options nosniff;
+                 add_header X-Frame-Options "SAMEORIGIN";
+              }
+            '';
+          };
+          "/static/" = {
+            alias = "${cfg.package}/share/liberaforms/liberaforms/static/";
+          };
+          "= /favicon.ico" = {
+            alias = "${stateDir}/uploads/media/brand/favicon.ico";
+          };
+          "= /logo.png" = {
+            alias = "${stateDir}/uploads/media/brand/logo.png";
+          };
+          "/file/media/" = {
+            alias = "${stateDir}/uploads/media/";
+          };
+          "/metrics" = {
+            return = 404;
+          };
+        };
+      };
+    };
+
+    security.acme = lib.mkIf cfg.reverseProxy.ssl {
+      acceptTerms = lib.mkDefault true;
+      defaults.email = lib.mkDefault cfg.settings.ROOT_USER;
+    };
+
+    users.groups.liberaforms.members = [
+      config.services.nginx.user
+    ];
+  };
+}
diff --git a/nixos/modules/services/networking/liberaforms/settings.nix b/nixos/modules/services/networking/liberaforms/settings.nix
new file mode 100644
index 000000000000..cb2f07d3c8ba
--- /dev/null
+++ b/nixos/modules/services/networking/liberaforms/settings.nix
@@ -0,0 +1,205 @@
+{ format }:
+
+{
+  lib,
+  ...
+}:
+{
+  freeformType = format.type;
+
+  options = {
+    BASE_URL = lib.mkOption {
+      type = lib.types.str;
+      example = "https://mydomain.com";
+      description = "Base URL for the LiberaForms instance.";
+    };
+
+    ROOT_USER = lib.mkOption {
+      type = lib.types.str;
+      example = "admin@example.com";
+      description = "Email address of the root/admin user.";
+    };
+
+    DEFAULT_LANGUAGE = lib.mkOption {
+      type = lib.types.enum [
+        "ca-ES"
+        "cs-CZ"
+        "de-DE"
+        "en-US"
+        "es-ES"
+        "eu-ES"
+        "fr-FR"
+        "gl-ES"
+        "ru-RU"
+        "ta-IN"
+        "uk-UA"
+        "zh-CN"
+      ];
+      default = "en-US";
+      description = "Default language for the interface.";
+    };
+
+    TMP_DIR = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/cache/liberaforms";
+      description = "Temporary directory for file operations.";
+    };
+
+    E2EE_MODE = lib.mkOption {
+      type = lib.types.enum [
+        "DISABLED"
+        "AVAILABLE"
+        "ENABLED_BY_DEFAULT"
+        "REQUIRED"
+      ];
+      default = "AVAILABLE";
+      description = ''
+        End-to-End Encryption mode for forms.
+
+        - **DISABLED**: E2EE not available
+        - **AVAILABLE**: Users may enable E2EE per form
+        - **ENABLED_BY_DEFAULT**: E2EE enabled by default, users may decline
+        - **REQUIRED**: E2EE required, unencrypted forms cannot be created
+      '';
+    };
+
+    TOKEN_EXPIRATION = lib.mkOption {
+      type = lib.types.int;
+      default = 604800;
+      example = 86400;
+      description = ''
+        Maximum valid age for password resets and invitations, in seconds.
+        86400 = 24h, 604800 = 7 days.
+      '';
+    };
+
+    SECONDS_TO_POST = lib.mkOption {
+      type = lib.types.int;
+      default = 20;
+      description = ''
+        Client-side spam prevention.
+        Forms submitted before this many seconds must wait. Set to 0 to disable.
+      '';
+    };
+
+    SESSION_TYPE = lib.mkOption {
+      type = lib.types.enum [
+        "filesystem"
+        "memcached"
+        "sqlalchemy"
+      ];
+      default = "filesystem";
+      description = ''
+        Session storage backend.
+        Using 'filesystem' is good for most installations, while 'sqlalchemy' is good for development and smaller installations.
+        Using 'memcached' is good for larger installations, but requires a Memcached server.
+      '';
+    };
+
+    ENABLE_CONFIRMATION_EMAIL = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Enable confirmation emails for form submissions.";
+    };
+
+    ENABLE_UPLOADS = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = "Enable file uploads on forms.";
+    };
+
+    ENABLE_REMOTE_STORAGE = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Enable remote storage (S3-compatible) for uploads.";
+    };
+
+    TOTAL_UPLOADS_LIMIT = lib.mkOption {
+      type = lib.types.str;
+      default = "1 GB";
+      description = "Total storage limit for all uploads combined.";
+    };
+
+    DEFAULT_USER_UPLOADS_LIMIT = lib.mkOption {
+      type = lib.types.str;
+      default = "50 MB";
+      description = "Default storage limit per user.";
+    };
+
+    MAX_MEDIA_SIZE = lib.mkOption {
+      type = lib.types.int;
+      default = 512000;
+      description = "Maximum media file size in bytes (512000 = 500 KiB).";
+    };
+
+    MAX_ATTACHMENT_SIZE = lib.mkOption {
+      type = lib.types.int;
+      default = 1572864;
+      description = "Maximum attachment file size in bytes (1572864 = 1.5 MiB).";
+    };
+
+    LOG_DIR = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/log/liberaforms";
+      description = "Directory where logs will be saved.";
+    };
+
+    DEFAULT_TIMEZONE = lib.mkOption {
+      type = lib.types.str;
+      default = "Europe/Madrid";
+      description = ''
+        Default timezone.
+        See [assets/timezones.txt](https://codeberg.org/LiberaForms/server/src/branch/main/assets/timezones.txt) for valid options.
+      '';
+    };
+
+    ENABLE_RSS_FEED = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Enable RSS feed for public forms.";
+    };
+
+    ENABLE_PROMETHEUS_METRICS = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Enable Prometheus /metrics endpoint for monitoring.";
+    };
+
+    FLASK_CONFIG = lib.mkOption {
+      type = lib.types.enum [
+        "production"
+        "development"
+      ];
+      default = "production";
+      description = "Flask application configuration mode.";
+    };
+
+    FLASK_DEBUG = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Enable Flask debug mode.";
+    };
+
+    LOG_LEVEL = lib.mkOption {
+      type = lib.types.enum [
+        "CRITICAL"
+        "ERROR"
+        "WARNING"
+        "INFO"
+        "DEBUG"
+      ];
+      default = "INFO";
+      description = ''
+        Logging level.
+
+        CRITICAL:50 <- ERROR:40 <- WARNING:30 <- INFO:20 <- DEBUG:10.
+      '';
+    };
+
+    LOG_SERVER_PORT = lib.mkOption {
+      type = lib.types.int;
+      default = 9000;
+      description = "Port for the log server.";
+    };
+  };
+}
