From: "6e696e6f" <dev@6e696e6f.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/phpfpm: improve LoadCredential support and add test case
Date: Fri, 12 Sep 2025 11:10:28 +0000
Message-ID: <442340.patch.f44c900544cd@nixpkgs.nixlore.dev>
In-Reply-To: <442340@nixpkgs.nixlore.dev>
References: <442340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442340/commits/f44c900544cde450fe3483e9b864d787143f4434
X-GitHub-Login: ninofaivre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/phpfpm/default.nix   | 29 +++++--------------
 nixos/tests/php/fpm.nix                       | 20 +++++++++++--
 2 files changed, 25 insertions(+), 24 deletions(-)

diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
index 3589cc22bbfe..b2eb1cd25346 100644
--- a/nixos/modules/services/web-servers/phpfpm/default.nix
+++ b/nixos/modules/services/web-servers/phpfpm/default.nix
@@ -23,7 +23,7 @@ let
 
   fpmCfgFile =
     pool: poolOpts:
-    pkgs.writeText "${poolOpts.systemdServiceName}.conf" ''
+    pkgs.writeText "phpfpm-${pool}.conf" ''
       [global]
       ${concatStringsSep "\n" (mapAttrsToList (n: v: "${n} = ${toStr v}") cfg.settings)}
       ${optionalString (cfg.extraConfig != null) cfg.extraConfig}
@@ -154,20 +154,6 @@ let
             details on configuration directives.
           '';
         };
-
-        systemdServiceName = mkOption {
-          type = types.str;
-          default = "phpfpm-${name}";
-          example = "phpfpm-poolName";
-          description = ''
-            Name of the systemd service generated for this pool.
-
-            ::: {.note}
-            This option is read-only.
-            :::
-          '';
-          readOnly = true;
-        };
       };
 
       config = {
@@ -292,7 +278,7 @@ in
 
     systemd.services = mapAttrs' (
       pool: poolOpts:
-      nameValuePair poolOpts.systemdServiceName {
+      nameValuePair "phpfpm-${pool}" {
         description = "PHP FastCGI Process Manager service for pool ${pool}";
         after = [ "network.target" ];
         wantedBy = [ "phpfpm.target" ];
@@ -308,13 +294,12 @@ in
                 mount
               ];
               text = ''
+                # remount CREDENTIALS_DIRECTORY so that inside the service
+                # mount namespace the pool user/group are perceived as root
+                # within this mount, thus allowing phpfpm workers to access
+                # the credentials
                 if [ -v CREDENTIALS_DIRECTORY ]; then
-                  OLD_CREDENTIALS_DIRECTORY="$CREDENTIALS_DIRECTORY"
-                  export CREDENTIALS_DIRECTORY="/tmp''${CREDENTIALS_DIRECTORY}"
-                  mkdir -p "$CREDENTIALS_DIRECTORY"
-                  mount -t tmpfs -o size=1M,nodev,nosuid,noexec,mode=500,uid="$(id -u "${poolOpts.user}")",gid="$(id -g "${poolOpts.group}")" tmpfs "$CREDENTIALS_DIRECTORY"
-                  cp -r "$OLD_CREDENTIALS_DIRECTORY"/. "$CREDENTIALS_DIRECTORY"
-                  chown -R "${poolOpts.user}:${poolOpts.group}" "$CREDENTIALS_DIRECTORY"
+                  mount -o "remount,X-mount.idmap=u:$(id -u):$(id -u "${poolOpts.user}"):1 g:$(id -g):$(id -g "${poolOpts.group}"):1" "$CREDENTIALS_DIRECTORY"
                 fi
 
                 exec ${poolOpts.phpPackage}/bin/php-fpm -y ${cfgFile} -c ${iniFile}
diff --git a/nixos/tests/php/fpm.nix b/nixos/tests/php/fpm.nix
index 21336ade042b..df85766132c5 100644
--- a/nixos/tests/php/fpm.nix
+++ b/nixos/tests/php/fpm.nix
@@ -13,10 +13,19 @@
 
         virtualHosts."phpfpm" =
           let
-            testdir = pkgs.writeTextDir "web/index.php" "<?php phpinfo();";
+            testdir = pkgs.linkFarm "testDir" {
+              "index.php" = pkgs.writeText "index.php" "<?php phpinfo();";
+              "loadTestCredential.php" = pkgs.writeText "loadTestCredential.php" ''
+                <?php
+                  echo file_get_contents(
+                    getenv('CREDENTIALS_DIRECTORY') . '/test'
+                  );
+                ?>
+              '';
+            };
           in
           {
-            root = "${testdir}/web";
+            root = testdir;
             locations."~ \\.php$".extraConfig = ''
               fastcgi_pass unix:${config.services.phpfpm.pools.foobar.socket};
               fastcgi_index index.php;
@@ -45,6 +54,9 @@
           "pm.start_servers" = 2;
         };
       };
+      systemd.services.phpfpm-foobar.serviceConfig.LoadCredential = [
+        "test:${pkgs.writeText "testCredential" "42"}"
+      ];
     };
   testScript =
     { ... }:
@@ -60,5 +72,9 @@
       for ext in ["json", "opcache", "pdo_mysql", "pdo_pgsql", "pdo_sqlite", "apcu"]:
           assert ext in response, f"Missing {ext} extension"
           machine.succeed(f'test -n "$(php -m | grep -i {ext})"')
+
+      # Check so php workers are able to read our test credential
+      response = machine.succeed("curl -fvvv -s http://127.0.0.1:80/loadTestCredential.php")
+      assert response == "42", "php worker not able to read test systemd credential"
     '';
 }
