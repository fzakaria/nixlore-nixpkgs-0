From: "Pim Snel" <post@pimsnel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/documenso: init module
Date: Mon, 03 Nov 2025 19:57:03 +0000
Message-ID: <458221.patch.96cfee9eed4d@nixpkgs.nixlore.dev>
In-Reply-To: <458221@nixpkgs.nixlore.dev>
References: <458221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458221/commits/96cfee9eed4d015cf302d94a7689cc9fe7cfa770
X-GitHub-Login: mipmip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2511.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/documenso.md  |  41 ++++
 nixos/modules/services/web-apps/documenso.nix | 204 ++++++++++++++++++
 4 files changed, 248 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/documenso.md
 create mode 100644 nixos/modules/services/web-apps/documenso.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 2e73fe06aa0e..f493eb3cc540 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -176,6 +176,8 @@
 
 - [nixbit](https://github.com/pbek/nixbit), a GUI application for updating your NixOS system from a Nix Flakes Git repository. Available as [programs.nixbit](#opt-programs.nixbit.enable).
 
+- [documenso](https://github.com/documenso/documenso), a DocuSign alternative. Available as [services.documenso](#opt-services.documenso.enable).
+
 ## Backward Incompatibilities {#sec-release-25.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f66d92bf6f77..272485604472 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1580,6 +1580,7 @@
   ./services/web-apps/dependency-track.nix
   ./services/web-apps/dex.nix
   ./services/web-apps/discourse.nix
+  ./services/web-apps/documenso.nix
   ./services/web-apps/documize.nix
   ./services/web-apps/docuseal.nix
   ./services/web-apps/dokuwiki.nix
diff --git a/nixos/modules/services/web-apps/documenso.md b/nixos/modules/services/web-apps/documenso.md
new file mode 100644
index 000000000000..6eaf60dffd37
--- /dev/null
+++ b/nixos/modules/services/web-apps/documenso.md
@@ -0,0 +1,41 @@
+# Documenso {#module-services-documenso}
+
+Documenso is an open-source digital signature platform, offering a
+cost-effective and customizable alternative to proprietary solutions like
+DocuSign.
+
+## Quickstart {#module-services-documenso-quickstart}
+
+To run documenso in a non-production environment use this configuration.
+
+```
+{
+  services.documenso = {
+    enable = true;
+  };
+}
+```
+
+If you want to create some initial database content including an admin user run
+the following command:
+
+```ShellSession
+systemctl start documenso-seed-database
+```
+
+## Advanced configuration
+
+Checkout all available options in upstream
+[.env.example](https://github.com/documenso/documenso/blob/main/.env.example).
+You can set a custom environment file using the option `environmentFile`. Use
+this method the setup database connection and other settings, without storing
+secrets in Nix Store, e.g. using Age or Sops.
+
+```
+{
+  services.documenso = {
+    enable = true;
+    environmentFile = ./documenso.env;
+  };
+}
+```
diff --git a/nixos/modules/services/web-apps/documenso.nix b/nixos/modules/services/web-apps/documenso.nix
new file mode 100644
index 000000000000..9da427bb5298
--- /dev/null
+++ b/nixos/modules/services/web-apps/documenso.nix
@@ -0,0 +1,204 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.services.documenso;
+in
+{
+  options.services.documenso = {
+
+    enable = lib.mkEnableOption "Documenso service";
+
+    package = lib.mkOption {
+      type = lib.types.package;
+      default = pkgs.documenso;
+      defaultText = lib.literalExpression "pkgs.documenso";
+      description = ''
+        The documenso package to use.
+      '';
+    };
+
+    serverPort = lib.mkOption {
+      type = lib.types.port;
+      default = 3000;
+      description = "Port the documenso server listens on.";
+    };
+
+    database = {
+      name = lib.mkOption {
+        type = lib.types.str;
+        default = "documenso";
+        description = "Database name.";
+      };
+
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = "documenso";
+        description = "Database user.";
+      };
+
+      url = lib.mkOption {
+        type = lib.types.str;
+        default = "postgres://${config.services.documenso.database.user}@localhost/${config.services.documenso.database.name}?host=/run/postgresql";
+        defaultText = lib.literalExpression ''
+          "postgres://documenso@localhost/documenso?host=/run/postgresql";
+        '';
+        description = ''
+          Database url. Note that any secret here would be world-readable. Use
+          `services.documenso.environmentFile` instead to include database
+          secrets.
+        '';
+      };
+
+      createLocally = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = "Whether to create a local database automatically.";
+      };
+
+      seedDatabase = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Whether to seed the database with initial users and teams and
+          templates. If you set this to 'true' you can login after first
+          install with `admin@documenso.com` and `password` as password.
+        '';
+      };
+
+    };
+
+    authSecret = lib.mkOption {
+      type = lib.types.str;
+      default = "secret";
+      description = ''
+        NextAuth Secret. Used to encrypt the NextAuth.js JWT, and to hash
+        email verification tokens.
+        Change this value for production environments.
+      '';
+    };
+
+    privateEncryptionKey = lib.mkOption {
+      type = lib.types.str;
+      default = "secretsecret";
+      description = ''
+        Application Key for symmetric encryption and decryption
+        This should be a random string of at least 32 characters.
+        Change this value for production environments.
+      '';
+    };
+
+    privateEncryptionSecondairyKey = lib.mkOption {
+      type = lib.types.str;
+      default = "secretsecretsecret";
+      description = ''
+        Application Key for symmetric encryption and decryption
+        This should be a random string of at least 32 characters.
+        Change this value for production environments.
+      '';
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = ''
+        Environment file to load extra environment variables from.
+        See https://github.com/documenso/documenso/blob/main/.env.example for
+        common options.
+      '';
+    };
+
+  };
+
+  config = lib.mkIf cfg.enable {
+
+    assertions = [
+      {
+        assertion = cfg.database.createLocally -> cfg.database.name == cfg.database.user;
+        message = ''
+          Automatically provisioning the documenso database requires both database name and database user to be equal. '${cfg.database.name}' != '${cfg.database.user}'
+          To fix this problem, assign the same value to both options services.documenso.database.{name,user}.
+        '';
+      }
+    ];
+
+    services.postgresql = lib.optionalAttrs (cfg.database.createLocally) {
+      enable = lib.mkDefault true;
+
+      ensureDatabases = [ cfg.database.name ];
+      ensureUsers = [
+        {
+          name = cfg.database.user;
+          ensureDBOwnership = true;
+          ensureClauses.login = true;
+        }
+      ];
+    };
+
+    systemd.services =
+      let
+
+        environment = {
+          NEXTAUTH_SECRET = cfg.authSecret;
+          NEXT_PRIVATE_DATABASE_URL = cfg.database.url;
+          NEXT_PRIVATE_DIRECT_DATABASE_URL = cfg.database.url;
+          NEXT_PRIVATE_ENCRYPTION_KEY = cfg.privateEncryptionKey;
+          NEXT_PRIVATE_ENCRYPTION_SECONDARY_KEY = cfg.privateEncryptionSecondairyKey;
+          NEXT_PUBLIC_WEBAPP_URL = "http://localhost:${builtins.toString cfg.serverPort}";
+          NEXT_PRIVATE_INTERNAL_WEBAPP_URL = "http://localhost:${builtins.toString cfg.serverPort}";
+          PORT = builtins.toString cfg.serverPort;
+          #NEXT_PRIVATE_JOBS_PROVIDER="local";
+        };
+
+      in
+      {
+        documenso-server = {
+          inherit environment;
+          description = "documenso server";
+          wantedBy = [ "multi-user.target" ];
+          requires = [ "postgresql.target" ];
+          after = [ "postgresql.target" ];
+          serviceConfig = {
+            DynamicUser = true;
+            User = cfg.database.user;
+            ExecStart = "${cfg.package}/bin/documenso";
+            Restart = "always";
+          }
+          // lib.optionalAttrs (cfg.environmentFile != null) { EnvironmentFile = cfg.environmentFile; };
+        };
+      }
+      // lib.optionalAttrs (cfg.database.seedDatabase == true) {
+        documenso-seed-database = {
+
+          inherit environment;
+
+          description = "documenso database setup";
+          requires = [ "documenso-server.service" ];
+          after = [ "documenso-server.service" ];
+
+          script = ''
+            #!${pkgs.bash}/bin/bash
+            export PKG_CONFIG_PATH=${pkgs.openssl.dev}/lib/pkgconfig;
+            export PRISMA_QUERY_ENGINE_LIBRARY=${pkgs.prisma-engines}/lib/libquery_engine.node
+            export PRISMA_QUERY_ENGINE_BINARY=${pkgs.prisma-engines}/bin/query-engine
+            export PRISMA_SCHEMA_ENGINE_BINARY=${pkgs.prisma-engines}
+            export PATH=$PATH:${cfg.package}/node_modules/.bin
+            cd ${cfg.package}/packages/prisma
+            ${pkgs.prisma}/bin/prisma db seed
+          '';
+
+          serviceConfig = {
+            DynamicUser = true;
+            User = cfg.database.user;
+            Type = "oneshot";
+            RemainAfterExit = true;
+          }
+          // lib.optionalAttrs (cfg.environmentFile != null) { EnvironmentFile = cfg.environmentFile; };
+        };
+      };
+  };
+}
