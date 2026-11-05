From: "Casey Link" <14830+Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/davis: run database migrations explicitly unattended
Date: Thu, 05 Nov 2026 09:49:17 +0000
Message-ID: <583543.patch.00ff2fde5075@nixpkgs.nixlore.dev>
In-Reply-To: <583543@nixpkgs.nixlore.dev>
References: <583543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583543/commits/00ff2fde50753314087d4897244f4e19dc768c08
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6-astra)
---
 nixos/modules/services/web-apps/davis.nix |  2 +-
 nixos/tests/davis.nix                     | 13 +++++++++++++
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/davis.nix b/nixos/modules/services/web-apps/davis.nix
index 8da8435441bd..22218e1ed46b 100644
--- a/nixos/modules/services/web-apps/davis.nix
+++ b/nixos/modules/services/web-apps/davis.nix
@@ -483,7 +483,7 @@ in
           ExecStart = [
             "${cfg.package}/bin/console cache:clear --no-debug"
             "${cfg.package}/bin/console cache:warmup --no-debug"
-            "${cfg.package}/bin/console doctrine:migrations:migrate"
+            "${cfg.package}/bin/console doctrine:migrations:migrate --no-interaction --allow-no-migration"
           ];
         };
         restartTriggers = [
diff --git a/nixos/tests/davis.nix b/nixos/tests/davis.nix
index bf2f0df541f5..8ee1c8d7db55 100644
--- a/nixos/tests/davis.nix
+++ b/nixos/tests/davis.nix
@@ -269,5 +269,18 @@ in
           page = standalone.succeed(f"{' '.join(env)} ${pkgs.fcgi}/bin/cgi-fcgi -bind -connect ${config.nodes.standalone.services.phpfpm.pools.davis.socket}")
           assert "<title>Davis</title>" in page, page
           assert "Status: 500" not in page, page
+
+      with subtest("migration failure prevents PHP-FPM startup"):
+          standalone.succeed("systemctl stop phpfpm-davis.service davis-db-migrate.service")
+          standalone.succeed("cp -p /var/lib/davis/davis.db /var/lib/davis/davis.db.backup")
+          standalone.succeed("printf 'not an SQLite database' > /var/lib/davis/davis.db")
+          standalone.fail("systemctl start phpfpm-davis.service")
+          standalone.succeed("systemctl is-failed davis-db-migrate.service")
+          standalone.fail("systemctl is-active phpfpm-davis.service")
+          standalone.succeed("mv /var/lib/davis/davis.db.backup /var/lib/davis/davis.db")
+          standalone.succeed("systemctl reset-failed davis-db-migrate.service phpfpm-davis.service")
+          standalone.succeed("systemctl start phpfpm-davis.service")
+          standalone.wait_for_unit("davis-db-migrate.service")
+          standalone.wait_for_unit("phpfpm-davis.service")
     '';
 }
