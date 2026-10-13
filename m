From: "fsagbuya" <fa@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/flarum: raise PHP memory_limit for Flarum 2
Date: Tue, 13 Oct 2026 09:28:10 +0000
Message-ID: <573541.patch.06b605c82c15@nixpkgs.nixlore.dev>
In-Reply-To: <573541@nixpkgs.nixlore.dev>
References: <573541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573541/commits/06b605c82c15217147bf662d16b305ac67d28d97
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/flarum.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/flarum.nix b/nixos/modules/services/web-apps/flarum.nix
index abc4d8de8633..ad5e093486ec 100644
--- a/nixos/modules/services/web-apps/flarum.nix
+++ b/nixos/modules/services/web-apps/flarum.nix
@@ -38,6 +38,11 @@ let
     }
   );
 
+  # Flarum 2's cache:clear rebuilds all compiled assets, which needs more
+  # than PHP's default 128M memory limit.
+  memoryLimit = "512M";
+  flarumCli = "php -d memory_limit=${memoryLimit} flarum";
+
   phpFormat = pkgs.formats.php { };
 
   configPhpFile = phpFormat.generate "flarum-config.php" {
@@ -288,9 +293,11 @@ in
         "pm.min_spare_servers" = mkDefault 1;
         "pm.max_spare_servers" = mkDefault 3;
       };
-      phpOptions = ''
+      # mkBefore so the pool's own phpOptions can override these
+      phpOptions = mkBefore ''
         error_log = syslog
         log_errors = on
+        memory_limit = ${memoryLimit}
       '';
     };
 
@@ -383,7 +390,7 @@ in
               ${pkgs.replace-secret}/bin/replace-secret '@databasePassword@' \
                 ${escapeShellArg cfg.databasePasswordFile} /tmp/flarum-install.json
             ''}
-            php flarum install --file=/tmp/flarum-install.json
+            ${flarumCli} install --file=/tmp/flarum-install.json
           fi
           touch .flarum-installed
         fi
@@ -398,8 +405,8 @@ in
         fi
 
         if [ -f config.php ]; then
-          php flarum migrate
-          php flarum cache:clear
+          ${flarumCli} migrate
+          ${flarumCli} cache:clear
         fi
       '';
     };
