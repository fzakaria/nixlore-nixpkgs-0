From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/atticd: add local PostgreSQL provisioning
Date: Thu, 16 Jul 2026 11:01:21 +0000
Message-ID: <542533.patch.d517554f9350@nixpkgs.nixlore.dev>
In-Reply-To: <542533@nixpkgs.nixlore.dev>
References: <542533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542533/commits/d517554f935027ac1f048201c98fc48635e85b05
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an opt-in local PostgreSQL backend using peer-authenticated Unix sockets, while preserving SQLite as the default. Extend the NixOS test to cover schema creation, cache operations, and restart persistence.

Assisted-by: OpenAI Codex (GPT-5)
---
 nixos/modules/services/networking/atticd.nix | 35 +++++++++++++++++++-
 nixos/tests/atticd.nix                       | 29 ++++++++++++++++
 2 files changed, 63 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/atticd.nix b/nixos/modules/services/networking/atticd.nix
index 9eada4062c83..8951f7559bda 100644
--- a/nixos/modules/services/networking/atticd.nix
+++ b/nixos/modules/services/networking/atticd.nix
@@ -10,6 +10,9 @@ let
 
   cfg = config.services.atticd;
 
+  localPostgresql = cfg.database.createLocally;
+  localPostgresqlUrl = "postgresql://${cfg.user}@localhost/${cfg.user}?host=/run/postgresql";
+
   format = pkgs.formats.toml { };
 
   checkedConfigFile =
@@ -100,6 +103,16 @@ in
         default = "atticd";
       };
 
+      database.createLocally = lib.mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to automatically create a local PostgreSQL database and user
+          named after `services.atticd.user`. The database is accessed through
+          the local Unix socket using peer authentication.
+        '';
+      };
+
       settings = lib.mkOption {
         description = ''
           Structured configurations of atticd.
@@ -147,8 +160,26 @@ in
           Then, set `services.atticd.environmentFile` to the quoted absolute path of the file.
         '';
       }
+      {
+        assertion = localPostgresql -> cfg.settings.database.url == localPostgresqlUrl;
+        message = ''
+          services.atticd.settings.database.url must use the automatically
+          configured local PostgreSQL URL when database.createLocally is true.
+        '';
+      }
     ];
 
+    services.postgresql = lib.mkIf localPostgresql {
+      enable = true;
+      ensureDatabases = [ cfg.user ];
+      ensureUsers = [
+        {
+          name = cfg.user;
+          ensureDBOwnership = true;
+        }
+      ];
+    };
+
     services.atticd.settings = {
       chunking = lib.mkDefault {
         nar-size-threshold = 65536;
@@ -157,7 +188,9 @@ in
         max-size = 262144; # 256 KiB
       };
 
-      database.url = lib.mkDefault "sqlite:///var/lib/atticd/server.db?mode=rwc";
+      database.url = lib.mkDefault (
+        if localPostgresql then localPostgresqlUrl else "sqlite:///var/lib/atticd/server.db?mode=rwc"
+      );
 
       # "storage" is internally tagged
       # if the user sets something the whole thing must be replaced
diff --git a/nixos/tests/atticd.nix b/nixos/tests/atticd.nix
index 5768da1def7a..82c6d24ac083 100644
--- a/nixos/tests/atticd.nix
+++ b/nixos/tests/atticd.nix
@@ -26,6 +26,18 @@ in
       ];
     };
 
+    postgres = {
+      services.atticd = {
+        enable = true;
+        inherit environmentFile;
+        database.createLocally = true;
+      };
+
+      environment.systemPackages = [
+        pkgs.attic-client
+      ];
+    };
+
     s3 = {
       services.atticd = {
         enable = true;
@@ -80,6 +92,23 @@ in
           local.succeed("attic cache create test-cache")
           local.succeed("attic push test-cache ${environmentFile}")
 
+      with subtest("PostgreSQL metadata survives a restart"):
+          postgres.wait_for_unit("postgresql.service")
+          postgres.wait_for_unit("atticd.service")
+          postgres.succeed(
+              "test \"$(sudo -u postgres psql -tAc \"select datdba::regrole::text from pg_database where datname = 'atticd'\")\" = atticd",
+              "test \"$(sudo -u postgres psql -tAc \"select count(*) from pg_tables where schemaname not in ('pg_catalog', 'information_schema')\" atticd)\" -gt 0",
+              "test ! -e /var/lib/atticd/server.db",
+          )
+
+          token = postgres.succeed("atticd-atticadm make-token --sub stop --validity 1y --create-cache '*' --pull '*' --push '*' --delete '*' --configure-cache '*' --configure-cache-retention '*'").strip()
+          postgres.succeed(f"attic login postgres http://localhost:8080 {token}")
+          postgres.succeed("attic cache create test-cache")
+          postgres.succeed("attic push test-cache ${environmentFile}")
+          postgres.succeed("systemctl restart atticd.service")
+          postgres.wait_for_unit("atticd.service")
+          postgres.succeed("attic cache info test-cache")
+
       with subtest("s3 storage push"):
           s3.wait_for_unit("garage.service")
           s3.wait_for_open_port(3901)
