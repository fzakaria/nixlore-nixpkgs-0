From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] castopod: remove
Date: Sun, 18 Oct 2026 21:40:50 +0000
Message-ID: <575757.patch.639c1ea41c06@nixpkgs.nixlore.dev>
In-Reply-To: <575757@nixpkgs.nixlore.dev>
References: <575757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575757/commits/639c1ea41c06b0862f9c801f7b45eede8eff2560
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on php82, hasn't been updated in three years despite upstream
releases. Removing since it's effectively unmaintained.
---
 nixos/doc/manual/redirects.json               |   6 -
 .../manual/release-notes/rl-2311.section.md   |   2 +-
 nixos/modules/module-list.nix                 |   1 -
 nixos/modules/rename.nix                      |   3 +
 nixos/modules/services/web-apps/castopod.md   |  28 --
 nixos/modules/services/web-apps/castopod.nix  | 349 ------------------
 nixos/tests/all-tests.nix                     |   1 -
 nixos/tests/castopod.nix                      | 248 -------------
 pkgs/by-name/ca/castopod/package.nix          |  57 ---
 pkgs/by-name/ca/castopod/update.sh            |  89 -----
 pkgs/top-level/aliases.nix                    |   1 +
 11 files changed, 5 insertions(+), 780 deletions(-)
 delete mode 100644 nixos/modules/services/web-apps/castopod.md
 delete mode 100644 nixos/modules/services/web-apps/castopod.nix
 delete mode 100644 nixos/tests/castopod.nix
 delete mode 100644 pkgs/by-name/ca/castopod/package.nix
 delete mode 100755 pkgs/by-name/ca/castopod/update.sh

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index a4e803a3fb4f..d2a545946ff0 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1183,12 +1183,6 @@
   "module-services-draupnir-setup-ems": [
     "index.html#module-services-draupnir-setup-ems"
   ],
-  "module-services-castopod": [
-    "index.html#module-services-castopod"
-  ],
-  "module-services-castopod-quickstart": [
-    "index.html#module-services-castopod-quickstart"
-  ],
   "module-services-c2fmzq": [
     "index.html#module-services-c2fmzq"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 4d80b16a63d6..12461d28a640 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -947,7 +947,7 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
 
 - [Castopod](https://castopod.org/), an open-source hosting platform made for
   podcasters who want to engage and interact with their audience. Available as
-  [services.castopod](#opt-services.castopod.enable).
+  services.castopod.
 
 - [Typesense](https://github.com/typesense/typesense), a fast, typo-tolerant
   search engine for building delightful search experiences. Available as
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c886c6872dda..2a09934cf97a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1689,7 +1689,6 @@
   ./services/web-apps/bulwark.nix
   ./services/web-apps/c2fmzq-server.nix
   ./services/web-apps/calibre-web.nix
-  ./services/web-apps/castopod.nix
   ./services/web-apps/changedetection-io.nix
   ./services/web-apps/chhoto-url.nix
   ./services/web-apps/cloudlog.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 0fccb5ff331b..a4e9282affeb 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -593,6 +593,9 @@ in
     (mkRemovedOptionModule [ "services" "unit" ] ''
       services.unit has been removed together with pkgs.unit.
     '')
+    (mkRemovedOptionModule [ "services" "castopod" ] ''
+      services.castopod has been removed together with pkgs.castopod.
+    '')
     # Do NOT add any option renames here, see top of the file
   ];
 }
diff --git a/nixos/modules/services/web-apps/castopod.md b/nixos/modules/services/web-apps/castopod.md
deleted file mode 100644
index c69970b623b6..000000000000
--- a/nixos/modules/services/web-apps/castopod.md
+++ /dev/null
@@ -1,28 +0,0 @@
-# Castopod {#module-services-castopod}
-
-Castopod is an open-source hosting platform made for podcasters who want to engage and interact with their audience.
-
-## Quickstart {#module-services-castopod-quickstart}
-
-Configure ACME (<https://nixos.org/manual/nixos/unstable/#module-security-acme>).
-Use the following configuration to start a public instance of Castopod on `castopod.example.com` domain:
-
-```nix
-{
-  networking.firewall.allowedTCPPorts = [
-    80
-    443
-  ];
-  services.castopod = {
-    enable = true;
-    database.createLocally = true;
-    nginx.virtualHost = {
-      serverName = "castopod.example.com";
-      enableACME = true;
-      forceSSL = true;
-    };
-  };
-}
-```
-
-Go to `https://castopod.example.com/cp-install` to create superadmin account after applying the above configuration.
diff --git a/nixos/modules/services/web-apps/castopod.nix b/nixos/modules/services/web-apps/castopod.nix
deleted file mode 100644
index 9bd82d9d5ef0..000000000000
--- a/nixos/modules/services/web-apps/castopod.nix
+++ /dev/null
@@ -1,349 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  cfg = config.services.castopod;
-  fpm = config.services.phpfpm.pools.castopod;
-
-  user = "castopod";
-
-  # https://docs.castopod.org/getting-started/install.html#requirements
-  phpPackage = pkgs.php82.withExtensions (
-    { enabled, all }:
-    with all;
-    [
-      intl
-      curl
-      mbstring
-      gd
-      exif
-      mysqlnd
-    ]
-    ++ enabled
-  );
-in
-{
-  meta.doc = ./castopod.md;
-  meta.maintainers = with lib.maintainers; [ alexoundos ];
-
-  options.services = {
-    castopod = {
-      enable = lib.mkEnableOption "Castopod, a hosting platform for podcasters";
-      package = lib.mkPackageOption pkgs "castopod" { };
-      dataDir = lib.mkOption {
-        type = lib.types.path;
-        default = "/var/lib/castopod";
-        description = ''
-          The path where castopod stores all data. This path must be in sync
-          with the castopod package (where it is hardcoded during the build in
-          accordance with its own `dataDir` argument).
-        '';
-      };
-      database = {
-        createLocally = lib.mkOption {
-          type = lib.types.bool;
-          default = true;
-          description = ''
-            Create the database and database user locally.
-          '';
-        };
-        hostname = lib.mkOption {
-          type = lib.types.str;
-          default = "localhost";
-          description = "Database hostname.";
-        };
-        name = lib.mkOption {
-          type = lib.types.str;
-          default = "castopod";
-          description = "Database name.";
-        };
-        user = lib.mkOption {
-          type = lib.types.str;
-          default = user;
-          description = "Database user.";
-        };
-        passwordFile = lib.mkOption {
-          type = lib.types.nullOr lib.types.path;
-          default = null;
-          example = "/run/keys/castopod-dbpassword";
-          description = ''
-            A file containing the password corresponding to
-            [](#opt-services.castopod.database.user).
-
-            This file is loaded using systemd LoadCredentials.
-          '';
-        };
-      };
-      settings = lib.mkOption {
-        type =
-          with lib.types;
-          attrsOf (oneOf [
-            str
-            int
-            bool
-          ]);
-        default = { };
-        example = {
-          "email.protocol" = "smtp";
-          "email.SMTPHost" = "localhost";
-          "email.SMTPUser" = "myuser";
-          "email.fromEmail" = "castopod@example.com";
-        };
-        description = ''
-          Environment variables used for Castopod.
-          See [](https://code.castopod.org/adaures/castopod/-/blob/main/.env.example)
-          for available environment variables.
-        '';
-      };
-      environmentFile = lib.mkOption {
-        type = lib.types.nullOr lib.types.path;
-        default = null;
-        example = "/run/keys/castopod-env";
-        description = ''
-          Environment file to inject e.g. secrets into the configuration.
-          See [](https://code.castopod.org/adaures/castopod/-/blob/main/.env.example)
-          for available environment variables.
-
-          This file is loaded using systemd LoadCredentials.
-        '';
-      };
-      configureNginx = lib.mkOption {
-        type = lib.types.bool;
-        default = true;
-        description = "Configure nginx as a reverse proxy for CastoPod.";
-      };
-      localDomain = lib.mkOption {
-        type = lib.types.str;
-        example = "castopod.example.org";
-        description = "The domain serving your CastoPod instance.";
-      };
-      poolSettings = lib.mkOption {
-        type =
-          with lib.types;
-          attrsOf (oneOf [
-            str
-            int
-            bool
-          ]);
-        default = {
-          "pm" = "dynamic";
-          "pm.max_children" = "32";
-          "pm.start_servers" = "2";
-          "pm.min_spare_servers" = "2";
-          "pm.max_spare_servers" = "4";
-          "pm.max_requests" = "500";
-        };
-        description = ''
-          Options for Castopod's PHP pool. See the documentation on `php-fpm.conf` for details on configuration directives.
-        '';
-      };
-      maxUploadSize = lib.mkOption {
-        type = lib.types.str;
-        default = "512M";
-        description = ''
-          Maximum supported size for a file upload in. Maximum HTTP body
-          size is set to this value for nginx and PHP (because castopod doesn't
-          support chunked uploads yet:
-          https://code.castopod.org/adaures/castopod/-/issues/330).
-
-          Note, that practical upload size limit is smaller. For example, with
-          512 MiB setting - around 500 MiB is possible.
-        '';
-      };
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    services.castopod.settings =
-      let
-        sslEnabled =
-          with config.services.nginx.virtualHosts.${cfg.localDomain};
-          addSSL || forceSSL || onlySSL || enableACME || useACMEHost != null;
-        baseURL = "http${lib.optionalString sslEnabled "s"}://${cfg.localDomain}";
-      in
-      lib.mapAttrs (_: lib.mkDefault) {
-        "app.forceGlobalSecureRequests" = sslEnabled;
-        "app.baseURL" = baseURL;
-
-        "media.baseURL" = baseURL;
-        "media.root" = "media";
-        "media.storage" = cfg.dataDir;
-
-        "admin.gateway" = "admin";
-        "auth.gateway" = "auth";
-
-        "database.default.hostname" = cfg.database.hostname;
-        "database.default.database" = cfg.database.name;
-        "database.default.username" = cfg.database.user;
-        "database.default.DBPrefix" = "cp_";
-
-        "cache.handler" = "file";
-      };
-
-    services.phpfpm.pools.castopod = {
-      inherit user;
-      group = config.services.nginx.group;
-      inherit phpPackage;
-      phpOptions = ''
-        # https://code.castopod.org/adaures/castopod/-/blob/develop/docker/production/common/uploads.template.ini
-        file_uploads = On
-        memory_limit = 512M
-        upload_max_filesize = ${cfg.maxUploadSize}
-        post_max_size = ${cfg.maxUploadSize}
-        max_execution_time = 300
-        max_input_time = 300
-      '';
-      settings = {
-        "listen.owner" = config.services.nginx.user;
-        "listen.group" = config.services.nginx.group;
-      }
-      // cfg.poolSettings;
-    };
-
-    systemd.services.castopod-setup = {
-      after = lib.optional config.services.mysql.enable "mysql.service";
-      requires = lib.optional config.services.mysql.enable "mysql.service";
-      wantedBy = [ "multi-user.target" ];
-      path = [
-        pkgs.openssl
-        phpPackage
-      ];
-      script =
-        let
-          envFile = "${cfg.dataDir}/.env";
-          media = "${cfg.settings."media.storage"}/${cfg.settings."media.root"}";
-        in
-        ''
-          mkdir -p ${cfg.dataDir}/writable/{cache,logs,session,temp,uploads}
-
-          if [ ! -d ${lib.escapeShellArg media} ]; then
-            cp --no-preserve=mode,ownership -r ${cfg.package}/share/castopod/public/media ${lib.escapeShellArg media}
-          fi
-
-          if [ ! -f ${cfg.dataDir}/salt ]; then
-            openssl rand -base64 33 > ${cfg.dataDir}/salt
-          fi
-
-          cat <<'EOF' > ${envFile}
-          ${lib.generators.toKeyValue { } cfg.settings}
-          EOF
-
-          echo "analytics.salt=$(cat ${cfg.dataDir}/salt)" >> ${envFile}
-
-          ${
-            if (cfg.database.passwordFile != null) then
-              ''
-                echo "database.default.password=$(<"$CREDENTIALS_DIRECTORY/dbpasswordfile")" >> ${envFile}
-              ''
-            else
-              ''
-                echo "database.default.password=" >> ${envFile}
-              ''
-          }
-
-          ${lib.optionalString (cfg.environmentFile != null) ''
-            cat "$CREDENTIALS_DIRECTORY/envfile" >> ${envFile}
-          ''}
-
-          php ${cfg.package}/share/castopod/spark castopod:database-update
-        '';
-      serviceConfig = {
-        StateDirectory = "castopod";
-        LoadCredential =
-          lib.optional (cfg.environmentFile != null) "envfile:${cfg.environmentFile}"
-          ++ (lib.optional (cfg.database.passwordFile != null) "dbpasswordfile:${cfg.database.passwordFile}");
-        WorkingDirectory = "${cfg.package}/share/castopod";
-        Type = "oneshot";
-        RemainAfterExit = true;
-        User = user;
-        Group = config.services.nginx.group;
-        ReadWritePaths = cfg.dataDir;
-      };
-    };
-
-    systemd.services.castopod-scheduled = {
-      after = [ "castopod-setup.service" ];
-      wantedBy = [ "multi-user.target" ];
-      path = [ phpPackage ];
-      script = ''
-        php ${cfg.package}/share/castopod/spark tasks:run
-      '';
-      serviceConfig = {
-        StateDirectory = "castopod";
-        WorkingDirectory = "${cfg.package}/share/castopod";
-        Type = "oneshot";
-        User = user;
-        Group = config.services.nginx.group;
-        ReadWritePaths = cfg.dataDir;
-        LogLevelMax = "notice"; # otherwise periodic tasks flood the journal
-      };
-    };
-
-    systemd.timers.castopod-scheduled = {
-      wantedBy = [ "timers.target" ];
-      timerConfig = {
-        OnCalendar = "*-*-* *:*:00";
-        Unit = "castopod-scheduled.service";
-      };
-    };
-
-    services.mysql = lib.mkIf cfg.database.createLocally {
-      enable = true;
-      package = lib.mkDefault pkgs.mariadb;
-      ensureDatabases = [ cfg.database.name ];
-      ensureUsers = [
-        {
-          name = cfg.database.user;
-          ensurePermissions = {
-            "${cfg.database.name}.*" = "ALL PRIVILEGES";
-          };
-        }
-      ];
-    };
-
-    services.nginx = lib.mkIf cfg.configureNginx {
-      enable = true;
-      virtualHosts."${cfg.localDomain}" = {
-        root = lib.mkForce "${cfg.package}/share/castopod/public";
-
-        extraConfig = ''
-          try_files $uri $uri/ /index.php?$args;
-          index index.php index.html;
-          client_max_body_size ${cfg.maxUploadSize};
-        '';
-
-        locations."^~ /${cfg.settings."media.root"}/" = {
-          root = cfg.settings."media.storage";
-          extraConfig = ''
-            add_header Access-Control-Allow-Origin "*";
-            expires max;
-            access_log off;
-          '';
-        };
-
-        locations."~ \\.php$" = {
-          fastcgiParams = {
-            SERVER_NAME = "$host";
-          };
-          extraConfig = ''
-            fastcgi_intercept_errors on;
-            fastcgi_index index.php;
-            fastcgi_pass unix:${fpm.socket};
-            try_files $uri =404;
-            fastcgi_read_timeout 3600;
-            fastcgi_send_timeout 3600;
-          '';
-        };
-      };
-    };
-
-    users.users.${user} = lib.mapAttrs (_: lib.mkDefault) {
-      description = "Castopod user";
-      isSystemUser = true;
-      group = config.services.nginx.group;
-    };
-  };
-}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c02afa50acc1..8fd49aa6ed95 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -398,7 +398,6 @@ in
     imports = [ ./cassandra.nix ];
     _module.args.getPackage = pkgs: pkgs.cassandra;
   };
-  castopod = runTest ./castopod.nix;
   centrifugo = runTest ./centrifugo.nix;
   ceph-multi-node-bluestore = runTestOn [ "aarch64-linux" "x86_64-linux" ] (
     import ./ceph-multi-node-bluestore.nix { }
diff --git a/nixos/tests/castopod.nix b/nixos/tests/castopod.nix
deleted file mode 100644
index 608526c728c6..000000000000
--- a/nixos/tests/castopod.nix
+++ /dev/null
@@ -1,248 +0,0 @@
-{ pkgs, lib, ... }:
-{
-  name = "castopod";
-  meta = with lib.maintainers; {
-    maintainers = [ alexoundos ];
-  };
-
-  nodes.castopod =
-    { nodes, ... }:
-    {
-      # otherwise 500 MiB file upload fails!
-      virtualisation.diskSize = 512 + 3 * 512;
-
-      networking.firewall.allowedTCPPorts = [ 80 ];
-      networking.extraHosts = lib.strings.concatStringsSep "\n" (
-        lib.attrsets.mapAttrsToList (
-          name: _: "127.0.0.1 ${name}"
-        ) nodes.castopod.services.nginx.virtualHosts
-      );
-
-      services.castopod = {
-        enable = true;
-        database.createLocally = true;
-        localDomain = "castopod.example.com";
-        maxUploadSize = "512M";
-      };
-    };
-
-  nodes.client =
-    {
-      nodes,
-      pkgs,
-      lib,
-      ...
-    }:
-    let
-      domain = nodes.castopod.services.castopod.localDomain;
-
-      getIP = node: (builtins.head node.networking.interfaces.eth1.ipv4.addresses).address;
-
-      targetPodcastSize = 500 * 1024 * 1024;
-      lameMp3Bitrate = 348300;
-      lameMp3FileAdjust = -800;
-      targetPodcastDuration = toString ((targetPodcastSize + lameMp3FileAdjust) / (lameMp3Bitrate / 8));
-      bannerWidth = 3000;
-      banner = pkgs.runCommand "gen-castopod-cover.jpg" { } ''
-        ${pkgs.imagemagick}/bin/magick `
-        `-background green -bordercolor white -gravity northwest xc:black `
-        `-duplicate 99 `
-        `-seed 1 -resize "%[fx:rand()*72+24]" `
-        `-seed 0 -rotate "%[fx:rand()*360]" -border 6x6 -splice 16x36 `
-        `-seed 0 -rotate "%[fx:floor(rand()*4)*90]" -resize "150x50!" `
-        `+append -crop 10x1@ +repage -roll "+%[fx:(t%2)*72]+0" -append `
-        `-resize ${toString bannerWidth} -quality 1 $out
-      '';
-
-      coverWidth = toString 3000;
-      cover = pkgs.runCommand "gen-castopod-banner.jpg" { } ''
-        ${pkgs.imagemagick}/bin/magick `
-        `-background white -bordercolor white -gravity northwest xc:black `
-        `-duplicate 99 `
-        `-seed 1 -resize "%[fx:rand()*72+24]" `
-        `-seed 0 -rotate "%[fx:rand()*360]" -border 6x6 -splice 36x36 `
-        `-seed 0 -rotate "%[fx:floor(rand()*4)*90]" -resize "144x144!" `
-        `+append -crop 10x1@ +repage -roll "+%[fx:(t%2)*72]+0" -append `
-        `-resize ${coverWidth} -quality 1 $out
-      '';
-    in
-    {
-      networking.extraHosts = lib.strings.concatStringsSep "\n" (
-        lib.attrsets.mapAttrsToList (
-          name: _: "${getIP nodes.castopod} ${name}"
-        ) nodes.castopod.services.nginx.virtualHosts
-      );
-
-      environment.systemPackages =
-        let
-          username = "admin";
-          email = "admin@${domain}";
-          password = "Abcd1234";
-          podcastTitle = "Some Title";
-          episodeTitle = "Episode Title";
-          browser-test =
-            pkgs.writers.writePython3Bin "browser-test"
-              {
-                libraries = [ pkgs.python3Packages.selenium ];
-                flakeIgnore = [
-                  "E124"
-                  "E501"
-                ];
-              }
-              ''
-                from selenium.webdriver.common.by import By
-                from selenium.webdriver import Firefox
-                from selenium.webdriver.firefox.options import Options
-                from selenium.webdriver.firefox.service import Service
-                from selenium.webdriver.support.ui import WebDriverWait
-                from selenium.webdriver.support import expected_conditions as EC
-                from subprocess import STDOUT
-                import logging
-
-                selenium_logger = logging.getLogger("selenium")
-                selenium_logger.setLevel(logging.DEBUG)
-                selenium_logger.addHandler(logging.StreamHandler())
-
-                options = Options()
-                options.add_argument('--headless')
-                service = Service(log_output=STDOUT)
-                driver = Firefox(options=options, service=service)
-                driver = Firefox(options=options)
-                driver.implicitly_wait(30)
-                driver.set_page_load_timeout(60)
-
-                # install ##########################################################
-
-                driver.get('http://${domain}/cp-install')
-
-                wait = WebDriverWait(driver, 20)
-
-                wait.until(EC.title_contains("installer"))
-
-                driver.find_element(By.CSS_SELECTOR, '#username').send_keys(
-                    '${username}'
-                )
-                driver.find_element(By.CSS_SELECTOR, '#email').send_keys(
-                    '${email}'
-                )
-                driver.find_element(By.CSS_SELECTOR, '#password').send_keys(
-                    '${password}'
-                )
-                driver.find_element(By.XPATH,
-                                    "//button[contains(., 'Finish install')]"
-                ).click()
-
-                wait.until(EC.title_contains("Auth"))
-
-                driver.find_element(By.CSS_SELECTOR, '#email').send_keys(
-                    '${email}'
-                )
-                driver.find_element(By.CSS_SELECTOR, '#password').send_keys(
-                    '${password}'
-                )
-                driver.find_element(By.XPATH,
-                                    "//button[contains(., 'Login')]"
-                ).click()
-
-                wait.until(EC.title_contains("Admin dashboard"))
-
-                # create podcast ###################################################
-
-                driver.get('http://${domain}/admin/podcasts/new')
-
-                wait.until(EC.title_contains("Create podcast"))
-
-                driver.find_element(By.CSS_SELECTOR, '#cover').send_keys(
-                    '${cover}'
-                )
-                driver.find_element(By.CSS_SELECTOR, '#banner').send_keys(
-                    '${banner}'
-                )
-                driver.find_element(By.CSS_SELECTOR, '#title').send_keys(
-                    '${podcastTitle}'
-                )
-                driver.find_element(By.CSS_SELECTOR, '#handle').send_keys(
-                    'some_handle'
-                )
-                driver.find_element(By.CSS_SELECTOR, '#description').send_keys(
-                    'Some description'
-                )
-                driver.find_element(By.CSS_SELECTOR, '#owner_name').send_keys(
-                    'Owner Name'
-                )
-                driver.find_element(By.CSS_SELECTOR, '#owner_email').send_keys(
-                    'owner@email.xyz'
-                )
-                driver.find_element(By.XPATH,
-                                    "//button[contains(., 'Create podcast')]"
-                ).click()
-
-                wait.until(EC.title_contains("${podcastTitle}"))
-
-                driver.find_element(By.XPATH,
-                                    "//span[contains(., 'Add an episode')]"
-                ).click()
-
-                wait.until(EC.title_contains("Add an episode"))
-
-                # upload podcast ###################################################
-
-                driver.find_element(By.CSS_SELECTOR, '#audio_file').send_keys(
-                    '/tmp/podcast.mp3'
-                )
-                driver.find_element(By.CSS_SELECTOR, '#cover').send_keys(
-                    '${cover}'
-                )
-                driver.find_element(By.CSS_SELECTOR, '#description').send_keys(
-                    'Episode description'
-                )
-                driver.find_element(By.CSS_SELECTOR, '#title').send_keys(
-                    '${episodeTitle}'
-                )
-                driver.find_element(By.XPATH,
-                                    "//button[contains(., 'Create episode')]"
-                ).click()
-
-                wait.until(EC.title_contains("${episodeTitle}"))
-
-                driver.close()
-                driver.quit()
-              '';
-        in
-        [
-          pkgs.firefox-unwrapped
-          pkgs.geckodriver
-          browser-test
-          (pkgs.writeShellApplication {
-            name = "build-mp3";
-            runtimeInputs = with pkgs; [
-              sox
-              lame
-            ];
-            text = ''
-              out=/tmp/podcast.mp3
-              sox -n -r 48000 -t wav - synth ${targetPodcastDuration} sine 440 `
-              `| lame --noreplaygain --cbr -q 9 -b 320 - $out
-              FILESIZE="$(stat -c%s $out)"
-              [ "$FILESIZE" -gt 0 ]
-              [ "$FILESIZE" -le "${toString targetPodcastSize}" ]
-            '';
-          })
-        ];
-    };
-
-  testScript = ''
-    start_all()
-    castopod.wait_for_unit("castopod-setup.service")
-    castopod.wait_for_file("/run/phpfpm/castopod.sock")
-    castopod.wait_for_unit("nginx.service")
-    castopod.wait_for_open_port(80)
-    castopod.wait_until_succeeds("curl -sS -f http://castopod.example.com")
-
-    client.succeed("build-mp3")
-
-    with subtest("Create superadmin, log in, create and upload a podcast"):
-        client.succeed(\
-          "PYTHONUNBUFFERED=1 systemd-cat -t browser-test browser-test")
-  '';
-}
diff --git a/pkgs/by-name/ca/castopod/package.nix b/pkgs/by-name/ca/castopod/package.nix
deleted file mode 100644
index ff97a11c338a..000000000000
--- a/pkgs/by-name/ca/castopod/package.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  stdenv,
-  fetchurl,
-  ffmpeg-headless,
-  lib,
-  nixosTests,
-  dataDir ? "/var/lib/castopod",
-}:
-stdenv.mkDerivation {
-  pname = "castopod";
-  version = "1.11.0";
-
-  src = fetchurl {
-    url = "https://code.castopod.org/adaures/castopod/uploads/0f1fbf6eb849b208e26b53d930b9e22f/castopod-1.11.0.tar.gz";
-    sha256 = "09l4q8v809jnvgx9vpa1fyjhgqdbbrwkyk591kx5k1gg935rmgnx";
-  };
-
-  dontBuild = true;
-  dontFixup = true;
-
-  postPatch = ''
-    # not configurable at runtime unfortunately:
-    substituteInPlace app/Config/Paths.php \
-      --replace "__DIR__ . '/../../writable'" "'${dataDir}/writable'"
-
-    substituteInPlace modules/Admin/Controllers/DashboardController.php \
-      --replace "disk_total_space('./')" "disk_total_space('${dataDir}')"
-
-    # configuration file must be writable, place it to ${dataDir}
-    substituteInPlace modules/Install/Controllers/InstallController.php \
-      --replace "ROOTPATH" "'${dataDir}/'"
-    substituteInPlace public/index.php spark \
-      --replace "DotEnv(ROOTPATH)" "DotEnv('${dataDir}')"
-
-    # ffmpeg is required for Video Clips feature
-    substituteInPlace modules/MediaClipper/VideoClipper.php \
-      --replace "ffmpeg" "${ffmpeg-headless}/bin/ffmpeg"
-    substituteInPlace modules/Admin/Controllers/VideoClipsController.php \
-      --replace "which ffmpeg" "echo ${ffmpeg-headless}/bin/ffmpeg"
-  '';
-
-  installPhase = ''
-    mkdir -p $out/share/castopod
-    cp -r . $out/share/castopod
-  '';
-
-  passthru.tests.castopod = nixosTests.castopod;
-  passthru.updateScript = ./update.sh;
-
-  meta = {
-    description = "Open-source hosting platform made for podcasters who want to engage and interact with their audience";
-    homepage = "https://castopod.org";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ alexoundos ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/by-name/ca/castopod/update.sh b/pkgs/by-name/ca/castopod/update.sh
deleted file mode 100755
index 343cf1579059..000000000000
--- a/pkgs/by-name/ca/castopod/update.sh
+++ /dev/null
@@ -1,89 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i bash -p curl jq
-set -euo pipefail
-
-nixpkgs="$(git rev-parse --show-toplevel)"
-castopod_nix="$(dirname "$0")/package.nix"
-
-# https://www.meetup.com/api/guide/#p02-querying-section
-query='
-query allReleases($fullPath: ID!, $first: Int, $last: Int, $before: String, $after: String, $sort: ReleaseSort) {
-  project(fullPath: $fullPath) {
-    id
-    releases(
-      first: $first
-      last: $last
-      before: $before
-      after: $after
-      sort: $sort
-    ) {
-      nodes {
-        ...Release
-        __typename
-      }
-      __typename
-    }
-    __typename
-  }
-}
-
-fragment Release on Release {
-  id
-  name
-  tagName
-  releasedAt
-  createdAt
-  upcomingRelease
-  historicalRelease
-  assets {
-    links {
-      nodes {
-        id
-        name
-        url
-        directAssetUrl
-        linkType
-        __typename
-      }
-      __typename
-    }
-    __typename
-  }
-  __typename
-}
-'
-variables='{
-  "fullPath": "adaures/castopod",
-  "first": 1,
-  "sort": "RELEASED_AT_DESC"
-}'
-
-post=$(cat <<EOF
-{"query": "$(echo $query)", "variables": $(echo $variables)}
-EOF
-)
-
-json="$(curl -s -X POST https://code.castopod.org/api/graphql \
-  -H 'Content-Type: application/json' \
-  -d "$post")"
-
-echo "$json"
-TAG=$(echo $json | jq -r '.data.project.releases.nodes[].tagName')
-ASSET_URL=$(echo $json | jq -r '.data.project.releases.nodes[].assets.links.nodes[].url' | grep .tar.gz$)
-
-CURRENT_VERSION=$(nix eval -f "$nixpkgs" --raw castopod.version)
-VERSION=${TAG:1}
-
-if [[ "$CURRENT_VERSION" == "$VERSION" ]]; then
-  echo "castopod is up-to-date: ${CURRENT_VERSION}"
-  exit 0
-fi
-
-SHA256=$(nix-prefetch-url "$ASSET_URL")
-
-URL=$(echo $ASSET_URL | sed -e 's/[\/&]/\\&/g')
-
-sed -e "s/version =.*;/version = \"$VERSION\";/g" \
-    -e "s/url =.*;/url = \"$URL\";/g" \
-    -e "s/sha256 =.*;/sha256 = \"$SHA256\";/g" \
-    -i "$castopod_nix"
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8100cdf521e4..40c8a0b0232e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -484,6 +484,7 @@ mapAliases {
   cargonode = throw "'cargonode' has been removed due to lack of upstream maintenance"; # Added 2025-06-18
   carp = throw "'carp' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
   cask = throw "'cask' has been renamed to/replaced by 'emacs.pkgs.cask'"; # Converted to throw 2025-10-27
+  castopod = throw "'castopod' has been removed due to lack of in-tree maintenance"; # Added 2026-10-18
   catalyst-browser = throw "'catalyst-browser' has been removed due to a lack of maintenance and not satisfying our security criteria for browsers."; # Added 2025-06-25
   cataract = throw "'cataract' has been removed due to a lack of maintenance"; # Added 2025-08-25
   cataract-unstable = throw "'cataract-unstable' has been removed due to a lack of maintenance"; # Added 2025-08-25
