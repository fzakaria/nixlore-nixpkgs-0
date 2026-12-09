From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixosTests.liberaforms: init
Date: Wed, 09 Dec 2026 14:54:20 +0000
Message-ID: <599868.patch.72895c333983@nixpkgs.nixlore.dev>
In-Reply-To: <599868@nixpkgs.nixlore.dev>
References: <599868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599868/commits/72895c3339839fcb9bc8592d4bc2c8bda1982ebb
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: eljamm <fedi.jamoussi@protonmail.ch>
(cherry picked from commit 107849d55e2c18ba46adc72babf82e87546c5a86)
---
 .../networking/liberaforms/default.nix        | 85 +++++++++++++---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/liberaforms.nix                   | 97 +++++++++++++++++++
 pkgs/by-name/li/liberaforms/package.nix       |  5 +
 4 files changed, 177 insertions(+), 11 deletions(-)
 create mode 100644 nixos/tests/liberaforms.nix

diff --git a/nixos/modules/services/networking/liberaforms/default.nix b/nixos/modules/services/networking/liberaforms/default.nix
index c9e9a59c3c1c..f92b3c697171 100644
--- a/nixos/modules/services/networking/liberaforms/default.nix
+++ b/nixos/modules/services/networking/liberaforms/default.nix
@@ -35,6 +35,54 @@ in
       description = "Open the ports in the firewall";
     };
 
+    database = {
+      createLocally = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Whether to create the PostgreSQL database and user locally.
+          Disable this when using an external PostgreSQL server.
+        '';
+      };
+
+      host = lib.mkOption {
+        type = lib.types.str;
+        default = "/run/postgresql";
+        example = "db.example.com";
+        description = "Database host address or Unix socket directory.";
+      };
+
+      port = lib.mkOption {
+        type = lib.types.nullOr lib.types.port;
+        default = null;
+        example = 5432;
+        description = "Database port.";
+      };
+
+      name = lib.mkOption {
+        type = lib.types.str;
+        default = "liberaforms";
+        description = "Database name.";
+      };
+
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = "liberaforms";
+        description = "Database user.";
+      };
+
+      passwordFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.externalPath;
+        default = null;
+        example = "/run/keys/liberaforms-db-password";
+        description = ''
+          File containing the password for `database.user`.
+          Not required when `database.createLocally` is enabled,
+          because local connections use peer authentication over the Unix socket.
+        '';
+      };
+    };
+
     secrets = {
       keyFile = lib.mkOption {
         type = lib.types.nullOr lib.types.externalPath;
@@ -81,21 +129,31 @@ in
         assertion = !(cfg.settings ? CRYPTO_KEY);
         message = "Use `services.liberaforms.secrets.cryptoFile`, instead.";
       }
+      {
+        assertion = !(cfg.database.createLocally && (cfg.database.user != "liberaforms"));
+        message = ''
+          `services.liberaforms.database.user` must be "liberaforms" when
+          `services.liberaforms.database.createLocally` is enabled,
+          because local connections use peer authentication.
+        '';
+      }
     ];
 
     systemd.services.liberaforms = {
       description = "LiberaForms";
       wantedBy = [ "multi-user.target" ];
-      requires = [ "postgresql.target" ];
-      after = [
-        "network.target"
-        "postgresql.target"
-      ];
+      requires = lib.optional cfg.database.createLocally "postgresql.target";
+      after = [ "network.target" ] ++ lib.optional cfg.database.createLocally "postgresql.target";
       environment = {
-        PGHOST = "/run/postgresql";
-        PGDATABASE = "liberaforms";
         ENV_FILE = settingsFile;
         UPLOADS_DIR = "${stateDir}/uploads";
+
+        PGDATABASE = cfg.database.name;
+        PGHOST = cfg.database.host;
+        PGUSER = cfg.database.user;
+      }
+      // lib.optionalAttrs (cfg.database.port != null) {
+        PGPORT = toString cfg.database.port;
       };
       serviceConfig = {
         User = "liberaforms";
@@ -109,7 +167,8 @@ in
         LoadCredential = [
           "secret-key:${cfg.secrets.keyFile}"
         ]
-        ++ lib.optional (cfg.secrets.cryptoFile != null) "crypto-key:${cfg.secrets.cryptoFile}";
+        ++ lib.optional (cfg.secrets.cryptoFile != null) "crypto-key:${cfg.secrets.cryptoFile}"
+        ++ lib.optional (cfg.database.passwordFile != null) "db-password:${cfg.database.passwordFile}";
       };
       unitConfig = {
         StartLimitBurst = 5;
@@ -123,20 +182,24 @@ in
           export CRYPTO_KEY="$(<"$CREDENTIALS_DIRECTORY/crypto-key")"
         ''}
 
+        ${lib.optionalString (cfg.database.passwordFile != null) ''
+          export PGPASSWORD="$(<"$CREDENTIALS_DIRECTORY/db-password")"
+        ''}
+
         liberaforms-flask database upgrade
         exec liberaforms --bind "127.0.0.1:${toString cfg.port}"
       '';
     };
 
-    services.postgresql = {
+    services.postgresql = lib.mkIf cfg.database.createLocally {
       enable = true;
       ensureUsers = [
         {
-          name = "liberaforms";
+          name = cfg.database.user;
           ensureDBOwnership = true;
         }
       ];
-      ensureDatabases = [ "liberaforms" ];
+      ensureDatabases = [ cfg.database.name ];
     };
 
     users = {
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2d37daf88e22..8597b300b09b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1031,6 +1031,7 @@ in
   lemurs-wayland-script = runTest ./lemurs/lemurs-wayland-script.nix;
   lemurs-xorg = runTest ./lemurs/lemurs-xorg.nix;
   lemurs-xorg-script = runTest ./lemurs/lemurs-xorg-script.nix;
+  liberaforms = runTest ./liberaforms.nix;
   libinput = runTest ./libinput.nix;
   librechat = runTest ./librechat.nix;
   librenms = runTest ./librenms.nix;
diff --git a/nixos/tests/liberaforms.nix b/nixos/tests/liberaforms.nix
new file mode 100644
index 000000000000..18408384659d
--- /dev/null
+++ b/nixos/tests/liberaforms.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  ...
+}:
+
+{
+  name = "liberaforms";
+  meta.maintainers = lib.teams.ngi.members;
+
+  nodes = {
+    machine =
+      { pkgs, ... }:
+      {
+        imports = [
+          {
+            services.liberaforms = {
+              enable = true;
+              openFirewall = true;
+
+              reverseProxy = {
+                enable = true;
+                ssl = false;
+                host = "liberaforms.test";
+              };
+
+              secrets.keyFile = "/etc/liberaforms-secret";
+
+              settings = {
+                ROOT_USER = "ngi@nixos.org";
+                SESSION_TYPE = "filesystem";
+                TOKEN_EXPIRATION = 604800;
+                DEFAULT_TIMEZONE = "Asia/Shanghai";
+                TOTAL_UPLOADS_LIMIT = "1 GB";
+                DEFAULT_USER_UPLOADS_LIMIT = "50 MB";
+                ENABLE_REMOTE_STORAGE = false;
+                MAX_MEDIA_SIZE = 512000;
+                MAX_ATTACHMENT_SIZE = 1572864;
+                ENABLE_PROMETHEUS_METRICS = false;
+                ENABLE_RSS_FEED = false;
+                DEFAULT_LANGUAGE = "en-US";
+              };
+            };
+
+            networking.extraHosts = ''
+              127.0.0.1 liberaforms.test
+            '';
+          }
+        ];
+
+        # WARN: Don't use this module in production as it will copy the secret
+        # to the world-readable Nix store.
+        environment.etc."liberaforms-secret".text = "a_secret_key";
+      };
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      cfg = nodes.machine.services.liberaforms;
+    in
+    # python
+    ''
+      start_all()
+      machine.wait_for_unit("multi-user.target")
+
+      machine.wait_for_unit("liberaforms.service")
+      machine.wait_until_succeeds("curl --fail http://0.0.0.0:${toString cfg.port}/")
+
+      machine.wait_for_unit("nginx.service")
+      machine.wait_until_succeeds(
+          "curl --fail --resolve liberaforms.test:80:127.0.0.1 ${cfg.settings.BASE_URL}"
+      )
+      machine.succeed(
+          "curl -sI --resolve liberaforms.test:80:127.0.0.1 ${cfg.settings.BASE_URL}"
+          " | grep -qi 'x-frame-options: SAMEORIGIN'"
+      )
+    '';
+
+  # Debug interactively with:
+  # - nix run -f . nixosTests.liberaforms.driverInteractive -L
+  # - run_tests()
+  interactive.sshBackdoor.enable = true;
+  interactive.nodes.machine =
+    { config, ... }:
+    let
+      cfg = config.services.liberaforms;
+    in
+    {
+      virtualisation.forwardPorts = [
+        {
+          from = "host";
+          host.port = cfg.port;
+          guest.port = if cfg.reverseProxy.enable then 80 else cfg.port;
+        }
+      ];
+    };
+}
diff --git a/pkgs/by-name/li/liberaforms/package.nix b/pkgs/by-name/li/liberaforms/package.nix
index 8ec94b2f1ff0..2cbbaf075468 100644
--- a/pkgs/by-name/li/liberaforms/package.nix
+++ b/pkgs/by-name/li/liberaforms/package.nix
@@ -11,6 +11,7 @@
   libxslt,
 
   # tests
+  nixosTests,
   postgresqlTestHook,
 }:
 
@@ -141,6 +142,10 @@ python3Packages.buildPythonPackage (finalAttrs: {
     cp test.ini.example test.ini
   '';
 
+  passthru = {
+    tests = nixosTests.liberaforms;
+  };
+
   meta = {
     description = "Ethical form software";
     homepage = "https://liberaforms.org";
