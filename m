From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/seerr: fix local PostgreSQL ownership
Date: Tue, 02 Jun 2026 14:33:56 +0000
Message-ID: <527158.patch.745344928f75@nixpkgs.nixlore.dev>
In-Reply-To: <527158@nixpkgs.nixlore.dev>
References: <527158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527158/commits/745344928f7573bfedcb6e52921f3322b27a62b9
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 nixos/modules/services/misc/seerr.nix | 11 ++++++++++-
 nixos/tests/seerr.nix                 |  8 ++++++++
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/seerr.nix b/nixos/modules/services/misc/seerr.nix
index f960368902e8..76333788cb24 100644
--- a/nixos/modules/services/misc/seerr.nix
+++ b/nixos/modules/services/misc/seerr.nix
@@ -155,6 +155,10 @@ in
         assertion = localPostgresql -> cfg.database.user == "seerr";
         message = "services.seerr.database.user must be \"seerr\" when services.seerr.database.createLocally is true.";
       }
+      {
+        assertion = localPostgresql -> builtins.match "[a-zA-Z_][a-zA-Z0-9_-]*" cfg.database.name != null;
+        message = "services.seerr.database.name must be a valid PostgreSQL identifier when services.seerr.database.createLocally is true.";
+      }
     ];
 
     services.postgresql = lib.mkIf localPostgresql {
@@ -163,11 +167,16 @@ in
       ensureUsers = [
         {
           name = cfg.database.user;
-          ensureDBOwnership = true;
         }
       ];
     };
 
+    systemd.services.postgresql-setup.postStart = lib.mkIf localPostgresql (
+      lib.mkAfter ''
+        psql -tAc 'ALTER DATABASE "${cfg.database.name}" OWNER TO "${cfg.database.user}";'
+      ''
+    );
+
     systemd.services.seerr = {
       description = "Seerr, a requests manager for Jellyfin";
       after = [ "network.target" ] ++ lib.optional localPostgresql "postgresql.target";
diff --git a/nixos/tests/seerr.nix b/nixos/tests/seerr.nix
index 6f2576ef7b9f..63bf3d18641a 100644
--- a/nixos/tests/seerr.nix
+++ b/nixos/tests/seerr.nix
@@ -46,5 +46,13 @@
             "test \"$(sudo -u postgres psql -tAc "
             "\"select count(*) from information_schema.tables where table_schema = 'public'\" seerr)\" -gt 0"
         )
+        postgres.succeed("systemctl restart seerr.service")
+        postgres.wait_for_unit("seerr.service")
+        postgres.wait_for_open_port(5055)
+        postgres.succeed(
+            "test \"$(sudo -u postgres psql -tAc "
+            "\"select count(*) from information_schema.tables where table_schema = 'public'\" seerr)\" -gt 0",
+            "curl --fail http://localhost:5055/",
+        )
   '';
 }
