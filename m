From: "Thomas Gerbet" <thomas.gerbet@enalean.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/odoo: disable the database manager by default
Date: Fri, 30 Jan 2026 20:05:46 +0000
Message-ID: <485454.patch.c01ada658e8c@nixpkgs.nixlore.dev>
In-Reply-To: <485454@nixpkgs.nixlore.dev>
References: <485454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485454/commits/c01ada658e8cdb6751662622bbb56e3f8b22e475
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Nina Fromm <nina.fromm@cyberus-technology.de>
(cherry picked from commit 9174094e7411f7032ff963695a70efc82e5ea8ed)
---
 nixos/modules/services/finance/odoo.nix | 3 +++
 nixos/tests/odoo.nix                    | 1 +
 2 files changed, 4 insertions(+)

diff --git a/nixos/modules/services/finance/odoo.nix b/nixos/modules/services/finance/odoo.nix
index 4395010fe7a0..0c0c581fa987 100644
--- a/nixos/modules/services/finance/odoo.nix
+++ b/nixos/modules/services/finance/odoo.nix
@@ -103,6 +103,9 @@ in
       services.odoo.settings.options = {
         data_dir = "/var/lib/private/odoo/data";
         proxy_mode = cfg.domain != null;
+        # Disable the database manager by default
+        # https://www.odoo.com/documentation/master/administration/on_premise/deploy.html#database-manager-security
+        list_db = lib.mkDefault false;
       }
       // (lib.optionalAttrs (cfg.addons != [ ]) {
         addons_path = lib.concatMapStringsSep "," lib.escapeShellArg cfg.addons;
diff --git a/nixos/tests/odoo.nix b/nixos/tests/odoo.nix
index a36a7a5b9801..8bc768d13e92 100644
--- a/nixos/tests/odoo.nix
+++ b/nixos/tests/odoo.nix
@@ -29,5 +29,6 @@
     server.wait_for_unit("odoo.service")
     server.wait_until_succeeds("curl -s http://localhost:8069/web/database/selector | grep '<title>Odoo</title>'")
     server.succeed("curl -s http://localhost/web/database/selector | grep '<title>Odoo</title>'")
+    server.succeed("curl http://localhost/web/database/manager | grep 'database manager has been disabled'")
   '';
 }
