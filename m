From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] treewide: don't wait for phpfpm-*.service in nixos tests
Date: Mon, 19 Jan 2026 04:25:32 +0000
Message-ID: <481526.patch.62a4702b87e5@nixpkgs.nixlore.dev>
In-Reply-To: <481526@nixpkgs.nixlore.dev>
References: <481526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481526/commits/62a4702b87e5e99128dcc193780c0e73f01eda0d
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/anuko-time-tracker.nix           | 1 -
 nixos/tests/bookstack.nix                    | 1 -
 nixos/tests/castopod.nix                     | 2 --
 nixos/tests/cloudlog.nix                     | 1 -
 nixos/tests/davis.nix                        | 9 +++------
 nixos/tests/dokuwiki.nix                     | 2 --
 nixos/tests/dolibarr.nix                     | 4 ----
 nixos/tests/drupal.nix                       | 2 --
 nixos/tests/engelsystem.nix                  | 2 +-
 nixos/tests/firefly-iii-data-importer.nix    | 1 -
 nixos/tests/firefly-iii.nix                  | 3 ---
 nixos/tests/jirafeau.nix                     | 1 -
 nixos/tests/kimai.nix                        | 1 -
 nixos/tests/limesurvey.nix                   | 1 -
 nixos/tests/matomo.nix                       | 1 -
 nixos/tests/mediawiki.nix                    | 6 ++----
 nixos/tests/moodle.nix                       | 2 +-
 nixos/tests/php/fpm.nix                      | 1 -
 nixos/tests/privatebin.nix                   | 1 -
 nixos/tests/prometheus-exporters.nix         | 9 ++++++---
 nixos/tests/roundcube.nix                    | 1 -
 nixos/tests/web-apps/grav.nix                | 1 -
 nixos/tests/web-apps/kanboard.nix            | 1 -
 nixos/tests/web-apps/movim/ejabberd-h2o.nix  | 1 -
 nixos/tests/web-apps/movim/prosody-nginx.nix | 1 -
 nixos/tests/web-apps/pixelfed/standard.nix   | 2 --
 nixos/tests/web-apps/rss-bridge/caddy.nix    | 1 -
 nixos/tests/web-apps/rss-bridge/nginx.nix    | 1 -
 nixos/tests/wordpress.nix                    | 2 --
 29 files changed, 13 insertions(+), 49 deletions(-)

diff --git a/nixos/tests/anuko-time-tracker.nix b/nixos/tests/anuko-time-tracker.nix
index 435cd411b7e4..25de5e0f2b51 100644
--- a/nixos/tests/anuko-time-tracker.nix
+++ b/nixos/tests/anuko-time-tracker.nix
@@ -11,7 +11,6 @@
   };
   testScript = ''
     start_all()
-    machine.wait_for_unit("phpfpm-anuko-time-tracker")
     machine.wait_for_open_port(80);
     machine.wait_until_succeeds("curl -s --fail -L http://localhost/time.php | grep 'Anuko Time Tracker'")
   '';
diff --git a/nixos/tests/bookstack.nix b/nixos/tests/bookstack.nix
index 59924e0395ee..dac5b2ccf734 100644
--- a/nixos/tests/bookstack.nix
+++ b/nixos/tests/bookstack.nix
@@ -44,7 +44,6 @@ in
   };
 
   testScript = ''
-    bookstackMysql.wait_for_unit("phpfpm-bookstack.service")
     bookstackMysql.wait_for_unit("nginx.service")
     bookstackMysql.wait_for_unit("mysql.service")
     bookstackMysql.succeed("curl -fvvv -Ls http://localhost/ | grep 'Log In'")
diff --git a/nixos/tests/castopod.nix b/nixos/tests/castopod.nix
index 608526c728c6..1aba5fa92759 100644
--- a/nixos/tests/castopod.nix
+++ b/nixos/tests/castopod.nix
@@ -233,8 +233,6 @@
 
   testScript = ''
     start_all()
-    castopod.wait_for_unit("castopod-setup.service")
-    castopod.wait_for_file("/run/phpfpm/castopod.sock")
     castopod.wait_for_unit("nginx.service")
     castopod.wait_for_open_port(80)
     castopod.wait_until_succeeds("curl -sS -f http://castopod.example.com")
diff --git a/nixos/tests/cloudlog.nix b/nixos/tests/cloudlog.nix
index a86e78289877..18a2234d6eb9 100644
--- a/nixos/tests/cloudlog.nix
+++ b/nixos/tests/cloudlog.nix
@@ -9,7 +9,6 @@
   };
   testScript = ''
     start_all()
-    machine.wait_for_unit("phpfpm-cloudlog")
     machine.wait_for_open_port(80);
     machine.wait_until_succeeds("curl -s -L --fail http://localhost | grep 'Login - Cloudlog'")
   '';
diff --git a/nixos/tests/davis.nix b/nixos/tests/davis.nix
index 4aa666dede95..5d12ab9b9f50 100644
--- a/nixos/tests/davis.nix
+++ b/nixos/tests/davis.nix
@@ -55,10 +55,7 @@
   testScript = ''
     start_all()
 
-    machine1.wait_for_unit("postgresql.target")
-    machine1.wait_for_unit("davis-env-setup.service")
-    machine1.wait_for_unit("davis-db-migrate.service")
-    machine1.wait_for_unit("phpfpm-davis.service")
+    machine1.wait_for_unit("nginx.service")
 
     with subtest("welcome screen loads"):
         machine1.succeed(
@@ -76,8 +73,8 @@
         machine1.succeed(
           "[[ $(grep -i 'location: ' headers | cut -d: -f2- | xargs echo) == /dashboard* ]]"
         )
-    machine2.wait_for_unit("davis-env-setup.service")
-    machine2.wait_for_unit("davis-db-migrate.service")
+
+    machine2.systemctl("start phpfpm-davis.service")
     machine2.wait_for_unit("phpfpm-davis.service")
     r = machine2.succeed(
         "find /var/lib/davis/var/log"
diff --git a/nixos/tests/dokuwiki.nix b/nixos/tests/dokuwiki.nix
index 2e30ab269c22..dd5afad8df43 100644
--- a/nixos/tests/dokuwiki.nix
+++ b/nixos/tests/dokuwiki.nix
@@ -126,8 +126,6 @@ in
 
     for machine in (dokuwiki_nginx, dokuwiki_caddy):
       for site_name in site_names:
-        machine.wait_for_unit(f"phpfpm-dokuwiki-{site_name}")
-
         machine.succeed("curl -sSfL http://site1.local/ | grep 'DokuWiki'")
         machine.fail("curl -sSfL 'http://site1.local/doku.php?do=login' | grep 'Login'")
 
diff --git a/nixos/tests/dolibarr.nix b/nixos/tests/dolibarr.nix
index 97ee0ebc7bb0..1b79e429c407 100644
--- a/nixos/tests/dolibarr.nix
+++ b/nixos/tests/dolibarr.nix
@@ -50,10 +50,6 @@
         def handle_endtag(self, tag): pass
         def handle_data(self, data): pass
 
-      # wait for app
-      for machine in (nginx_mysql, h2o_postgresql):
-        machine.wait_for_unit("phpfpm-dolibarr.service")
-
       # wait for web servers
       nginx_mysql.wait_for_unit("nginx.service")
       nginx_mysql.wait_for_open_port(80)
diff --git a/nixos/tests/drupal.nix b/nixos/tests/drupal.nix
index 6c143e00de01..5081ee25dd98 100644
--- a/nixos/tests/drupal.nix
+++ b/nixos/tests/drupal.nix
@@ -69,8 +69,6 @@ in
 
     for machine in (${lib.concatStringsSep ", " (builtins.attrNames nodes)}):
         for site_name in site_names:
-            machine.wait_for_unit(f"phpfpm-drupal-{site_name}")
-
             with subtest("website returns welcome screen"):
                 assert "Choose language" in machine.succeed(f"curl -k -L {site_name}")
 
diff --git a/nixos/tests/engelsystem.nix b/nixos/tests/engelsystem.nix
index a0eaff6bb1fe..28245b7d855d 100644
--- a/nixos/tests/engelsystem.nix
+++ b/nixos/tests/engelsystem.nix
@@ -25,7 +25,7 @@
 
   testScript = ''
     engelsystem.start()
-    engelsystem.wait_for_unit("phpfpm-engelsystem.service")
+    engelsystem.wait_for_unit("nginx.service")
     engelsystem.wait_until_succeeds("curl engelsystem/login -sS -f")
     engelsystem.succeed(
         "curl engelsystem/login -sS -f -c cookie | xmllint -html -xmlout - >login"
diff --git a/nixos/tests/firefly-iii-data-importer.nix b/nixos/tests/firefly-iii-data-importer.nix
index a068ff2d025e..f5fa6072ca05 100644
--- a/nixos/tests/firefly-iii-data-importer.nix
+++ b/nixos/tests/firefly-iii-data-importer.nix
@@ -20,7 +20,6 @@
     };
 
   testScript = ''
-    dataImporter.wait_for_unit("phpfpm-firefly-iii-data-importer.service")
     dataImporter.wait_for_unit("nginx.service")
     dataImporter.succeed("curl -fvvv -Ls http://localhost/token | grep 'Firefly III Data Import Tool'")
   '';
diff --git a/nixos/tests/firefly-iii.nix b/nixos/tests/firefly-iii.nix
index 41baf49f7735..029f9fe817f4 100644
--- a/nixos/tests/firefly-iii.nix
+++ b/nixos/tests/firefly-iii.nix
@@ -101,17 +101,14 @@ in
     };
 
   testScript = ''
-    fireflySqlite.wait_for_unit("phpfpm-firefly-iii.service")
     fireflySqlite.wait_for_unit("nginx.service")
     fireflySqlite.succeed("curl -fvvv -Ls http://localhost/ | grep 'Firefly III'")
     fireflySqlite.succeed("curl -fvvv -Ls http://localhost/v1/js/app.js")
     fireflySqlite.succeed("systemctl start firefly-iii-cron.service")
-    fireflyPostgresql.wait_for_unit("phpfpm-firefly-iii.service")
     fireflyPostgresql.wait_for_unit("nginx.service")
     fireflyPostgresql.wait_for_unit("postgresql.target")
     fireflyPostgresql.succeed("curl -fvvv -Ls http://localhost/ | grep 'Firefly III'")
     fireflyPostgresql.succeed("systemctl start firefly-iii-cron.service")
-    fireflyMysql.wait_for_unit("phpfpm-firefly-iii.service")
     fireflyMysql.wait_for_unit("nginx.service")
     fireflyMysql.wait_for_unit("mysql.service")
     fireflyMysql.succeed("curl -fvvv -Ls http://localhost/ | grep 'Firefly III'")
diff --git a/nixos/tests/jirafeau.nix b/nixos/tests/jirafeau.nix
index ebbd637a13ec..aaf7974badf9 100644
--- a/nixos/tests/jirafeau.nix
+++ b/nixos/tests/jirafeau.nix
@@ -14,7 +14,6 @@
 
   testScript = ''
     machine.start()
-    machine.wait_for_unit("phpfpm-jirafeau.service")
     machine.wait_for_unit("nginx.service")
     machine.wait_for_open_port(80)
     machine.succeed("curl -sSfL http://localhost/ | grep 'Jirafeau'")
diff --git a/nixos/tests/kimai.nix b/nixos/tests/kimai.nix
index 526aa7faeeb6..7856c3a4196c 100644
--- a/nixos/tests/kimai.nix
+++ b/nixos/tests/kimai.nix
@@ -13,7 +13,6 @@
     };
 
   testScript = ''
-    machine.wait_for_unit("phpfpm-kimai-localhost.service")
     machine.wait_for_unit("nginx.service")
     machine.wait_for_open_port(80)
     machine.succeed("curl -v --location --fail http://localhost/")
diff --git a/nixos/tests/limesurvey.nix b/nixos/tests/limesurvey.nix
index 3e24040c9903..a035fa1bc4d7 100644
--- a/nixos/tests/limesurvey.nix
+++ b/nixos/tests/limesurvey.nix
@@ -35,7 +35,6 @@
 
       start_all()
 
-      machine.wait_for_unit("phpfpm-limesurvey.service")
       machine.wait_for_unit("httpd.service")
       machine.wait_for_open_port(80)
       test()
diff --git a/nixos/tests/matomo.nix b/nixos/tests/matomo.nix
index 8163502e9ef2..f3eeb10049dc 100644
--- a/nixos/tests/matomo.nix
+++ b/nixos/tests/matomo.nix
@@ -22,7 +22,6 @@
   testScript = ''
     start_all()
     machine.wait_for_unit("mysql.service")
-    machine.wait_for_unit("phpfpm-matomo.service")
     machine.wait_for_unit("nginx.service")
 
     with subtest("matomo.js reachable via HTTP"):
diff --git a/nixos/tests/mediawiki.nix b/nixos/tests/mediawiki.nix
index eefb80a03c65..2e2b12476849 100644
--- a/nixos/tests/mediawiki.nix
+++ b/nixos/tests/mediawiki.nix
@@ -33,7 +33,7 @@ in
     testScript = ''
       start_all()
 
-      machine.wait_for_unit("phpfpm-mediawiki.service")
+      machine.wait_for_unit("httpd.service")
 
       page = machine.succeed("curl -fL http://localhost/")
       assert "MediaWiki has been installed" in page
@@ -48,7 +48,7 @@ in
     testScript = ''
       start_all()
 
-      machine.wait_for_unit("phpfpm-mediawiki.service")
+      machine.wait_for_unit("httpd.service")
 
       page = machine.succeed("curl -fL http://localhost/")
       assert "MediaWiki has been installed" in page
@@ -64,7 +64,6 @@ in
       { nodes, ... }:
       ''
         start_all()
-        machine.wait_for_unit("phpfpm-mediawiki.service")
         env = (
           "SCRIPT_NAME=/index.php",
           "SCRIPT_FILENAME=${nodes.machine.services.mediawiki.finalPackage}/share/mediawiki/index.php",
@@ -85,7 +84,6 @@ in
     testScript = ''
       start_all()
 
-      machine.wait_for_unit("phpfpm-mediawiki.service")
       machine.wait_for_unit("nginx.service")
 
       page = machine.succeed("curl -fL http://localhost/")
diff --git a/nixos/tests/moodle.nix b/nixos/tests/moodle.nix
index f3eee04b0d62..28fa8bdc0b3b 100644
--- a/nixos/tests/moodle.nix
+++ b/nixos/tests/moodle.nix
@@ -18,7 +18,7 @@
 
   testScript = ''
     start_all()
-    machine.wait_for_unit("phpfpm-moodle.service", timeout=1800)
+    machine.wait_for_unit("httpd.service", timeout=1800)
     machine.wait_until_succeeds("curl http://localhost/ | grep 'You are not logged in'")
   '';
 }
diff --git a/nixos/tests/php/fpm.nix b/nixos/tests/php/fpm.nix
index 928ab34f5ac2..c4b98d588c4c 100644
--- a/nixos/tests/php/fpm.nix
+++ b/nixos/tests/php/fpm.nix
@@ -50,7 +50,6 @@
     { ... }:
     ''
       machine.wait_for_unit("nginx.service")
-      machine.wait_for_unit("phpfpm-foobar.socket")
 
       # Check so we get an evaluated PHP back
       response = machine.succeed("curl -fvvv -s http://127.0.0.1:80/")
diff --git a/nixos/tests/privatebin.nix b/nixos/tests/privatebin.nix
index c920b6220084..eb49fd0796de 100644
--- a/nixos/tests/privatebin.nix
+++ b/nixos/tests/privatebin.nix
@@ -14,7 +14,6 @@
     };
 
   testScript = ''
-    dataImporter.wait_for_unit("phpfpm-privatebin.service")
     dataImporter.wait_for_unit("nginx.service")
     dataImporter.succeed("curl -fvvv -Ls http://localhost/ | grep 'PrivateBin'")
   '';
diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index c3405324a4a2..9ad62d86d399 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -1287,9 +1287,12 @@ let
           };
         };
         exporterTest = ''
-          wait_for_unit("phpfpm-php-fpm-exporter.service")
           wait_for_unit("prometheus-php-fpm-exporter.service")
-          succeed("curl -sSf http://localhost:9253/metrics | grep 'phpfpm_up{.*} 1'")
+          succeed("curl -sSf http://localhost:9253/metrics | grep 'phpfpm_up{.*} 0'")
+
+          systemctl("start phpfpm-php-fpm-exporter.service")
+          wait_for_unit("phpfpm-php-fpm-exporter.service")
+          wait_until_succeeds("curl -sSf http://localhost:9253/metrics | grep 'phpfpm_up{.*} 1'")
         '';
       };
 
@@ -1632,7 +1635,7 @@ let
       {
         exporterConfig = {
           enable = true;
-          metrics-file = "${pkgs.writeText "test.json" ''{}''}";
+          metrics-file = "${pkgs.writeText "test.json" "{}"}";
         };
         exporterTest = ''
           wait_for_unit("prometheus-shelly-exporter.service")
diff --git a/nixos/tests/roundcube.nix b/nixos/tests/roundcube.nix
index fd9c72915943..546fac1cfa40 100644
--- a/nixos/tests/roundcube.nix
+++ b/nixos/tests/roundcube.nix
@@ -31,7 +31,6 @@
   testScript = ''
     roundcube.start
     roundcube.wait_for_unit("postgresql.target")
-    roundcube.wait_for_unit("phpfpm-roundcube.service")
     roundcube.wait_for_unit("nginx.service")
     roundcube.succeed("curl -sSfL http://roundcube/ | grep 'Keep me logged in'")
   '';
diff --git a/nixos/tests/web-apps/grav.nix b/nixos/tests/web-apps/grav.nix
index ff371be7a7d5..e0a32ee70357 100644
--- a/nixos/tests/web-apps/grav.nix
+++ b/nixos/tests/web-apps/grav.nix
@@ -12,7 +12,6 @@
 
   testScript = ''
     start_all()
-    machine.wait_for_unit("phpfpm-grav.service")
     machine.wait_for_open_port(80)
 
     # The first request to a fresh install should result in a redirect to the
diff --git a/nixos/tests/web-apps/kanboard.nix b/nixos/tests/web-apps/kanboard.nix
index ec0fd0afff3b..1f787172dec8 100644
--- a/nixos/tests/web-apps/kanboard.nix
+++ b/nixos/tests/web-apps/kanboard.nix
@@ -15,7 +15,6 @@
   testScript = ''
     start_all()
     machine.wait_for_unit("nginx.service")
-    machine.wait_for_unit("phpfpm-kanboard.service")
     machine.wait_for_open_port(80)
 
     machine.succeed("curl -k --fail http://localhost", timeout=10)
diff --git a/nixos/tests/web-apps/movim/ejabberd-h2o.nix b/nixos/tests/web-apps/movim/ejabberd-h2o.nix
index e6f4a83c1b2b..584e05dee7e7 100644
--- a/nixos/tests/web-apps/movim/ejabberd-h2o.nix
+++ b/nixos/tests/web-apps/movim/ejabberd-h2o.nix
@@ -243,7 +243,6 @@ in
     ''
       ejabberdctl = "su ejabberd -s $(which ejabberdctl) "
 
-      server.wait_for_unit("phpfpm-movim.service")
       server.wait_for_unit("h2o.service")
       server.wait_for_open_port(${toString movim.port})
       server.wait_for_open_port(80)
diff --git a/nixos/tests/web-apps/movim/prosody-nginx.nix b/nixos/tests/web-apps/movim/prosody-nginx.nix
index 65aa66f2676e..ed597b3e9fbb 100644
--- a/nixos/tests/web-apps/movim/prosody-nginx.nix
+++ b/nixos/tests/web-apps/movim/prosody-nginx.nix
@@ -85,7 +85,6 @@ in
 
   testScript = # python
     ''
-      server.wait_for_unit("phpfpm-movim.service")
       server.wait_for_unit("nginx.service")
       server.wait_for_open_port(${toString movim.port})
       server.wait_for_open_port(80)
diff --git a/nixos/tests/web-apps/pixelfed/standard.nix b/nixos/tests/web-apps/pixelfed/standard.nix
index 6a3776fa8403..2b1bdd5b9ba9 100644
--- a/nixos/tests/web-apps/pixelfed/standard.nix
+++ b/nixos/tests/web-apps/pixelfed/standard.nix
@@ -23,8 +23,6 @@
   };
 
   testScript = ''
-    # Wait for Pixelfed PHP pool
-    server.wait_for_unit("phpfpm-pixelfed.service")
     # Wait for NGINX
     server.wait_for_unit("nginx.service")
     # Wait for HTTP port
diff --git a/nixos/tests/web-apps/rss-bridge/caddy.nix b/nixos/tests/web-apps/rss-bridge/caddy.nix
index 4e1d9b9347c9..c41ee76e371b 100644
--- a/nixos/tests/web-apps/rss-bridge/caddy.nix
+++ b/nixos/tests/web-apps/rss-bridge/caddy.nix
@@ -17,7 +17,6 @@ import ../../make-test-python.nix (
 
     testScript = ''
       machine.wait_for_unit("caddy.service")
-      machine.wait_for_unit("phpfpm-rss-bridge.service")
       machine.wait_for_open_port(80)
 
       # check for successful feed download
diff --git a/nixos/tests/web-apps/rss-bridge/nginx.nix b/nixos/tests/web-apps/rss-bridge/nginx.nix
index 78f3fd77aa2f..ba407c99008a 100644
--- a/nixos/tests/web-apps/rss-bridge/nginx.nix
+++ b/nixos/tests/web-apps/rss-bridge/nginx.nix
@@ -16,7 +16,6 @@ import ../../make-test-python.nix (
 
     testScript = ''
       machine.wait_for_unit("nginx.service")
-      machine.wait_for_unit("phpfpm-rss-bridge.service")
       machine.wait_for_open_port(80)
 
       # check for successful feed download
diff --git a/nixos/tests/wordpress.nix b/nixos/tests/wordpress.nix
index 53b4f733782a..8879f9269467 100644
--- a/nixos/tests/wordpress.nix
+++ b/nixos/tests/wordpress.nix
@@ -106,8 +106,6 @@ rec {
 
     for machine in (${lib.concatStringsSep ", " (builtins.attrNames nodes)}):
         for site_name in site_names:
-            machine.wait_for_unit(f"phpfpm-wordpress-{site_name}")
-
             with subtest("website returns welcome screen"):
                 assert "Welcome to the famous" in machine.succeed(f"curl -k -L {site_name}")
 
