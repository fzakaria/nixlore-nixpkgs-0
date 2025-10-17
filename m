From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] filesender: remove
Date: Fri, 17 Oct 2025 15:54:39 +0000
Message-ID: <452965.patch.a1c24d0868d5@nixpkgs.nixlore.dev>
In-Reply-To: <452965@nixpkgs.nixlore.dev>
References: <452965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452965/commits/a1c24d0868d5300041e8056389ba900dac87b952
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This depends on `simplesamlphp` which is one major version behind, was
packaged in an outdated version from the beginning and is known
vulnerable in nixpkgs. As a result, I decided to remove simplesamlphp
and all its reverse dependencies.
---
 nixos/doc/manual/redirects.json               |   6 -
 .../manual/release-notes/rl-2405.section.md   |   2 +-
 .../manual/release-notes/rl-2511.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 -
 nixos/modules/rename.nix                      |   3 +
 nixos/modules/services/web-apps/filesender.md |  55 ----
 .../modules/services/web-apps/filesender.nix  | 254 ------------------
 nixos/tests/all-tests.nix                     |   1 -
 nixos/tests/filesender.nix                    | 146 ----------
 pkgs/by-name/fi/filesender/package.nix        |  43 ---
 .../filesender/separate_mutable_paths.patch   | 122 ---------
 pkgs/top-level/aliases.nix                    |   1 +
 12 files changed, 7 insertions(+), 629 deletions(-)
 delete mode 100644 nixos/modules/services/web-apps/filesender.md
 delete mode 100644 nixos/modules/services/web-apps/filesender.nix
 delete mode 100644 nixos/tests/filesender.nix
 delete mode 100644 pkgs/by-name/fi/filesender/package.nix
 delete mode 100644 pkgs/by-name/fi/filesender/separate_mutable_paths.patch

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 3ddfa1b1c385..e7a60706ecfe 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -824,12 +824,6 @@
   "module-services-glance-quickstart": [
     "index.html#module-services-glance-quickstart"
   ],
-  "module-services-filesender": [
-    "index.html#module-services-filesender"
-  ],
-  "module-services-filesender-quickstart": [
-    "index.html#module-services-filesender-quickstart"
-  ],
   "module-services-discourse": [
     "index.html#module-services-discourse"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 1cbf71a7aad8..7b4080ea3f39 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -92,7 +92,7 @@ The pre-existing `services.ankisyncd` has been marked deprecated and will be dro
 
 - [FCast Receiver](https://fcast.org), an open-source alternative to Chromecast and AirPlay. Available as [programs.fcast-receiver](#opt-programs.fcast-receiver.enable).
 
-- [FileSender](https://filesender.org/), a file sharing software. Available as [services.filesender](#opt-services.filesender.enable).
+- [FileSender](https://filesender.org/), a file sharing software. Available as `services.filesender`.
 
 - [Firefly-iii](https://www.firefly-iii.org), a free and open source personal finance manager. Available as [services.firefly-iii](#opt-services.firefly-iii.enable).
 
diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index e0dd13567a43..72a784afab78 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -346,6 +346,8 @@
 
 - `bcachefs` file systems will now use the out-of-tree module for supported kernels. The in-tree module is unmaintained and users are strongly recommended to switch to kernels that support the out-of-tree module.
 
+- `services.filesender` and the package `filesender` have been removed because they depend on `simplesamlphp`.
+
 - `services.gitea` supports sending notifications with sendmail again. To do this, activate the parameter `services.gitea.mailerUseSendmail` and configure SMTP server.
 
 - `networking.wireless.networks.<name>` now has an option to specify SSID, hence allowing duplicated SSID setup. The BSSID option is added along side with this.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ccbfd4d5c0d7..f00d30e89ccb 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1587,7 +1587,6 @@
   ./services/web-apps/fediwall.nix
   ./services/web-apps/fider.nix
   ./services/web-apps/filebrowser.nix
-  ./services/web-apps/filesender.nix
   ./services/web-apps/firefly-iii-data-importer.nix
   ./services/web-apps/firefly-iii.nix
   ./services/web-apps/flarum.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index a4ed680bd552..4c156727e6df 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -401,6 +401,9 @@ in
       services.invoiceplane has been removed since the service only supported PHP 8.1 which is EOL
       and removed from nixpkgs.
     '')
+    (mkRemovedOptionModule [ "services" "filesender" ] ''
+      services.filesender has been removed since it depends on simplesamlphp which was severely unmaintained.
+    '')
     (mkRemovedOptionModule [ "services" "postfixadmin" ] ''
       services.postfixadmin has been removed since it was unmaintained in nixpkgs and the version
       available only supported PHP 8.1 which is EOL.
diff --git a/nixos/modules/services/web-apps/filesender.md b/nixos/modules/services/web-apps/filesender.md
deleted file mode 100644
index 0f768857e905..000000000000
--- a/nixos/modules/services/web-apps/filesender.md
+++ /dev/null
@@ -1,55 +0,0 @@
-# FileSender {#module-services-filesender}
-
-[FileSender](https://filesender.org/software/) is a software that makes it easy to send and receive big files.
-
-## Quickstart {#module-services-filesender-quickstart}
-
-FileSender uses [SimpleSAMLphp](https://simplesamlphp.org/) for authentication, which needs to be configured separately.
-
-Minimal working instance of FileSender that uses password-authentication would look like this:
-
-```nix
-let
-  format = pkgs.formats.php { };
-in
-{
-  networking.firewall.allowedTCPPorts = [
-    80
-    443
-  ];
-  services.filesender = {
-    enable = true;
-    localDomain = "filesender.example.com";
-    configureNginx = true;
-    database.createLocally = true;
-
-    settings = {
-      auth_sp_saml_authentication_source = "default";
-      auth_sp_saml_uid_attribute = "uid";
-      storage_filesystem_path = "<STORAGE PATH FOR UPLOADED FILES>";
-      admin = "admin";
-      admin_email = "admin@example.com";
-      email_reply_to = "noreply@example.com";
-    };
-  };
-  services.simplesamlphp.filesender = {
-    settings = {
-      "module.enable".exampleauth = true;
-    };
-    authSources = {
-      admin = [ "core:AdminPassword" ];
-      default = format.lib.mkMixedArray [ "exampleauth:UserPass" ] {
-        "admin:admin123" = {
-          uid = [ "admin" ];
-          cn = [ "admin" ];
-          mail = [ "admin@example.com" ];
-        };
-      };
-    };
-  };
-}
-```
-
-::: {.warning}
-Example above uses hardcoded clear-text password, in production you should use other authentication method like LDAP. You can check supported authentication methods [in SimpleSAMLphp documentation](https://simplesamlphp.org/docs/stable/simplesamlphp-idp.html).
-:::
diff --git a/nixos/modules/services/web-apps/filesender.nix b/nixos/modules/services/web-apps/filesender.nix
deleted file mode 100644
index f2339e6e32b1..000000000000
--- a/nixos/modules/services/web-apps/filesender.nix
+++ /dev/null
@@ -1,254 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  format = pkgs.formats.php { finalVariable = "config"; };
-
-  cfg = config.services.filesender;
-  simpleSamlCfg = config.services.simplesamlphp.filesender;
-  fpm = config.services.phpfpm.pools.filesender;
-
-  filesenderConfigDirectory = pkgs.runCommand "filesender-config" { } ''
-    mkdir $out
-    cp ${format.generate "config.php" cfg.settings} $out/config.php
-  '';
-in
-{
-  meta = {
-    maintainers = with lib.maintainers; [ nhnn ];
-    doc = ./filesender.md;
-  };
-
-  options.services.filesender = with lib; {
-    enable = mkEnableOption "FileSender";
-    package = mkPackageOption pkgs "filesender" { };
-    user = mkOption {
-      description = "User under which filesender runs.";
-      type = types.str;
-      default = "filesender";
-    };
-    database = {
-      createLocally = mkOption {
-        type = types.bool;
-        default = true;
-        description = ''
-          Create the PostgreSQL database and database user locally.
-        '';
-      };
-      hostname = mkOption {
-        type = types.str;
-        default = "/run/postgresql";
-        description = "Database hostname.";
-      };
-      port = mkOption {
-        type = types.port;
-        default = 5432;
-        description = "Database port.";
-      };
-      name = mkOption {
-        type = types.str;
-        default = "filesender";
-        description = "Database name.";
-      };
-      user = mkOption {
-        type = types.str;
-        default = "filesender";
-        description = "Database user.";
-      };
-      passwordFile = mkOption {
-        type = types.nullOr types.path;
-        default = null;
-        example = "/run/keys/filesender-dbpassword";
-        description = ''
-          A file containing the password corresponding to
-          [](#opt-services.filesender.database.user).
-        '';
-      };
-    };
-    settings = mkOption {
-      type = types.submodule {
-        freeformType = format.type;
-        options = {
-          site_url = mkOption {
-            type = types.str;
-            description = "Site URL. Used in emails, to build URLs for logging in, logging out, build URL for upload endpoint for web workers, to include scripts etc.";
-          };
-          admin = mkOption {
-            type = types.commas;
-            description = ''
-              UIDs (as per the configured saml_uid_attribute) of FileSender administrators.
-              Accounts with these UIDs can access the Admin page through the web UI.
-            '';
-          };
-          admin_email = mkOption {
-            type = types.commas;
-            description = ''
-              Email address of FileSender administrator(s).
-              Emails regarding disk full etc. are sent here.
-              You should use a role-address here.
-            '';
-          };
-          storage_filesystem_path = mkOption {
-            type = types.nullOr types.str;
-            description = "When using storage type filesystem this is the absolute path to the file system where uploaded files are stored until they expire. Your FileSender storage root.";
-          };
-          log_facilities = mkOption {
-            type = format.type;
-            default = [ { type = "error_log"; } ];
-            description = "Defines where FileSender logging is sent. You can sent logging to a file, to syslog or to the default PHP log facility (as configured through your webserver's PHP module). The directive takes an array of one or more logging targets. Logging can be sent to multiple targets simultaneously. Each logging target is a list containing the name of the logging target and a number of attributes which vary per log target. See below for the exact definiation of each log target.";
-          };
-        };
-      };
-      default = { };
-      description = ''
-        Configuration options used by FileSender.
-        See [](https://docs.filesender.org/filesender/v2.0/admin/configuration/)
-        for available options.
-      '';
-    };
-    configureNginx = mkOption {
-      type = types.bool;
-      default = true;
-      description = "Configure nginx as a reverse proxy for FileSender.";
-    };
-    localDomain = mkOption {
-      type = types.str;
-      example = "filesender.example.org";
-      description = "The domain serving your FileSender instance.";
-    };
-    poolSettings = mkOption {
-      type =
-        with types;
-        attrsOf (oneOf [
-          str
-          int
-          bool
-        ]);
-      default = {
-        "pm" = "dynamic";
-        "pm.max_children" = "32";
-        "pm.start_servers" = "2";
-        "pm.min_spare_servers" = "2";
-        "pm.max_spare_servers" = "4";
-        "pm.max_requests" = "500";
-      };
-      description = ''
-        Options for FileSender's PHP pool. See the documentation on `php-fpm.conf` for details on configuration directives.
-      '';
-    };
-  };
-  config = lib.mkIf cfg.enable {
-    services.simplesamlphp.filesender = {
-      phpfpmPool = "filesender";
-      localDomain = cfg.localDomain;
-      settings.baseurlpath = lib.mkDefault "https://${cfg.localDomain}/saml";
-    };
-
-    services.phpfpm = {
-      pools.filesender = {
-        user = cfg.user;
-        group = config.services.nginx.group;
-        phpEnv = {
-          FILESENDER_CONFIG_DIR = toString filesenderConfigDirectory;
-          SIMPLESAMLPHP_CONFIG_DIR = toString simpleSamlCfg.configDir;
-        };
-        settings = {
-          "listen.owner" = config.services.nginx.user;
-          "listen.group" = config.services.nginx.group;
-        }
-        // cfg.poolSettings;
-      };
-    };
-
-    services.nginx = lib.mkIf cfg.configureNginx {
-      enable = true;
-      virtualHosts.${cfg.localDomain} = {
-        root = "${cfg.package}/www";
-        extraConfig = ''
-          index index.php;
-        '';
-        locations = {
-          "/".extraConfig = ''
-            try_files $uri $uri/ /index.php?args;
-          '';
-          "~ [^/]\\.php(/|$)" = {
-            extraConfig = ''
-              fastcgi_split_path_info  ^(.+\.php)(/.+)$;
-              fastcgi_pass  unix:${fpm.socket};
-              include ${pkgs.nginx}/conf/fastcgi.conf;
-              fastcgi_intercept_errors on;
-              fastcgi_param PATH_INFO       $fastcgi_path_info;
-              fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
-            '';
-          };
-          "~ /\\.".extraConfig = "deny all;";
-        };
-      };
-    };
-
-    services.postgresql = lib.mkIf cfg.database.createLocally {
-      enable = true;
-      ensureDatabases = [ cfg.database.name ];
-      ensureUsers = [
-        {
-          name = cfg.database.user;
-          ensureDBOwnership = true;
-        }
-      ];
-    };
-
-    services.filesender.settings = lib.mkMerge [
-      (lib.mkIf cfg.database.createLocally {
-        db_host = "/run/postgresql";
-        db_port = "5432";
-        db_password = "."; # FileSender requires it even when on UNIX socket auth.
-      })
-      (lib.mkIf (!cfg.database.createLocally) {
-        db_host = cfg.database.hostname;
-        db_port = toString cfg.database.port;
-        db_password = format.lib.mkRaw "file_get_contents('${cfg.database.passwordFile}')";
-      })
-      {
-        site_url = lib.mkDefault "https://${cfg.localDomain}";
-        db_type = "pgsql";
-        db_username = cfg.database.user;
-        db_database = cfg.database.name;
-        "auth_sp_saml_simplesamlphp_url" = "/saml";
-        "auth_sp_saml_simplesamlphp_location" = "${simpleSamlCfg.libDir}";
-      }
-    ];
-
-    systemd.services.filesender-initdb = {
-      description = "Init filesender DB";
-
-      wantedBy = [
-        "multi-user.target"
-        "phpfpm-filesender.service"
-      ];
-      after = [ "postgresql.target" ];
-
-      restartIfChanged = true;
-
-      serviceConfig = {
-        Environment = [
-          "FILESENDER_CONFIG_DIR=${toString filesenderConfigDirectory}"
-          "SIMPLESAMLPHP_CONFIG_DIR=${toString simpleSamlCfg.configDir}"
-        ];
-        Type = "oneshot";
-        Group = config.services.nginx.group;
-        User = "filesender";
-        ExecStart = "${fpm.phpPackage}/bin/php ${cfg.package}/scripts/upgrade/database.php";
-      };
-    };
-
-    users.extraUsers.filesender = lib.mkIf (cfg.user == "filesender") {
-      home = "/var/lib/filesender";
-      group = config.services.nginx.group;
-      createHome = true;
-      isSystemUser = true;
-    };
-  };
-}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1f1f5ae5e043..66a599383a95 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -532,7 +532,6 @@ in
   ferretdb = import ./ferretdb.nix { inherit pkgs runTest; };
   fider = runTest ./fider.nix;
   filebrowser = runTest ./filebrowser.nix;
-  filesender = runTest ./filesender.nix;
   filesystems-overlayfs = runTest ./filesystems-overlayfs.nix;
   firefly-iii = runTest ./firefly-iii.nix;
   firefly-iii-data-importer = runTest ./firefly-iii-data-importer.nix;
diff --git a/nixos/tests/filesender.nix b/nixos/tests/filesender.nix
deleted file mode 100644
index b81b2ab04af3..000000000000
--- a/nixos/tests/filesender.nix
+++ /dev/null
@@ -1,146 +0,0 @@
-{ pkgs, lib, ... }:
-{
-  name = "filesender";
-  meta = {
-    maintainers = with lib.maintainers; [ nhnn ];
-    broken = pkgs.stdenv.hostPlatform.isAarch64; # selenium.common.exceptions.WebDriverException: Message: Unsupported platform/architecture combination: linux/aarch64
-  };
-
-  nodes.filesender =
-    { ... }:
-    let
-      format = pkgs.formats.php { };
-    in
-    {
-      networking.firewall.allowedTCPPorts = [ 80 ];
-
-      services.filesender.enable = true;
-      services.filesender.localDomain = "filesender";
-      services.filesender.settings = {
-        auth_sp_saml_authentication_source = "default";
-        auth_sp_saml_uid_attribute = "uid";
-        storage_filesystem_path = "/tmp";
-        site_url = "http://filesender";
-        force_ssl = false;
-        admin = "";
-        admin_email = "admin@localhost";
-        email_reply_to = "noreply@localhost";
-      };
-      services.simplesamlphp.filesender = {
-        settings = {
-          baseurlpath = "http://filesender/saml";
-          "module.enable".exampleauth = true;
-        };
-        authSources = {
-          admin = [ "core:AdminPassword" ];
-          default = format.lib.mkMixedArray [ "exampleauth:UserPass" ] {
-            "user:password" = {
-              uid = [ "user" ];
-              cn = [ "user" ];
-              mail = [ "user@nixos.org" ];
-            };
-          };
-        };
-      };
-    };
-
-  nodes.client =
-    {
-      pkgs,
-      nodes,
-      ...
-    }:
-    let
-      filesenderIP = (builtins.head (nodes.filesender.networking.interfaces.eth1.ipv4.addresses)).address;
-    in
-    {
-      networking.hosts.${filesenderIP} = [ "filesender" ];
-
-      environment.systemPackages =
-        let
-          username = "user";
-          password = "password";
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
-                from selenium.webdriver.firefox.firefox_profile import FirefoxProfile
-                from selenium.webdriver.firefox.service import Service
-                from selenium.webdriver.support.ui import WebDriverWait
-                from selenium.webdriver.support import expected_conditions as EC
-                from subprocess import STDOUT
-                import string
-                import random
-                import logging
-                import time
-                selenium_logger = logging.getLogger("selenium")
-                selenium_logger.setLevel(logging.DEBUG)
-                selenium_logger.addHandler(logging.StreamHandler())
-                profile = FirefoxProfile()
-                profile.set_preference("browser.download.folderList", 2)
-                profile.set_preference("browser.download.manager.showWhenStarting", False)
-                profile.set_preference("browser.download.dir", "/tmp/firefox")
-                profile.set_preference("browser.helperApps.neverAsk.saveToDisk", "text/plain;text/txt")
-                options = Options()
-                options.profile = profile
-                options.add_argument('--headless')
-                service = Service(log_output=STDOUT)
-                driver = Firefox(options=options)
-                driver.set_window_size(1024, 768)
-                driver.implicitly_wait(30)
-                driver.get('http://filesender/')
-                wait = WebDriverWait(driver, 20)
-                wait.until(EC.title_contains("FileSender"))
-                driver.find_element(By.ID, "btn_logon").click()
-                wait.until(EC.title_contains("Enter your username and password"))
-                driver.find_element(By.ID, 'username').send_keys(
-                    '${username}'
-                )
-                driver.find_element(By.ID, 'password').send_keys(
-                    '${password}'
-                )
-                driver.find_element(By.ID, "submit_button").click()
-                wait.until(EC.title_contains("FileSender"))
-                wait.until(EC.presence_of_element_located((By.ID, "topmenu_logoff")))
-                test_string = "".join(random.choices(string.ascii_uppercase + string.digits, k=20))
-                with open("/tmp/test_file.txt", "w") as file:
-                    file.write(test_string)
-                driver.find_element(By.ID, "files").send_keys("/tmp/test_file.txt")
-                time.sleep(2)
-                driver.find_element(By.CSS_SELECTOR, '.start').click()
-                wait.until(EC.presence_of_element_located((By.CSS_SELECTOR, ".download_link")))
-                download_link = driver.find_element(By.CSS_SELECTOR, '.download_link > textarea').get_attribute('value').strip()
-                driver.get(download_link)
-                wait.until(EC.presence_of_element_located((By.CSS_SELECTOR, ".download")))
-                driver.find_element(By.CSS_SELECTOR, '.download').click()
-                wait.until(EC.presence_of_element_located((By.CSS_SELECTOR, ".ui-dialog-buttonset > button:nth-child(2)")))
-                driver.find_element(By.CSS_SELECTOR, ".ui-dialog-buttonset > button:nth-child(2)").click()
-                driver.close()
-                driver.quit()
-              '';
-        in
-        [
-          pkgs.firefox-unwrapped
-          pkgs.geckodriver
-          browser-test
-        ];
-    };
-
-  testScript = ''
-    start_all()
-    filesender.wait_for_file("/run/phpfpm/filesender.sock")
-    filesender.wait_for_open_port(80)
-    if "If you have received an invitation to access this site as a guest" not in client.wait_until_succeeds("curl -sS -f http://filesender"):
-      raise Exception("filesender returned invalid html")
-    client.succeed("browser-test")
-  '';
-}
diff --git a/pkgs/by-name/fi/filesender/package.nix b/pkgs/by-name/fi/filesender/package.nix
deleted file mode 100644
index 5d8736839bcb..000000000000
--- a/pkgs/by-name/fi/filesender/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  lib,
-  nixosTests,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "filesender";
-  version = "2.57";
-
-  src = fetchFromGitHub {
-    owner = "filesender";
-    repo = "filesender";
-    tag = "filesender-${finalAttrs.version}";
-    hash = "sha256-I/9Y64jWm7QdQ1yhjCHkLfkKrzV6y0Rp+wkZbDP86fw=";
-  };
-
-  patches = [
-    # /nix/store is read-only, but filesender searches config and logs inside of installation directory.
-    # This patch changes search directories to FILESENDER_CONFIG_DIR and FILESENDER_LOG_DIR environment variables.
-    ./separate_mutable_paths.patch
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/
-    cp -R . $out/
-
-    runHook postInstall
-  '';
-
-  passthru.tests = {
-    inherit (nixosTests) filesender;
-  };
-
-  meta = {
-    description = "Web application for sending large files to other users";
-    homepage = "https://filesender.org/";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ nhnn ];
-  };
-})
diff --git a/pkgs/by-name/fi/filesender/separate_mutable_paths.patch b/pkgs/by-name/fi/filesender/separate_mutable_paths.patch
deleted file mode 100644
index c320e5872168..000000000000
--- a/pkgs/by-name/fi/filesender/separate_mutable_paths.patch
+++ /dev/null
@@ -1,122 +0,0 @@
-diff --git a/classes/utils/Config.class.php b/classes/utils/Config.class.php
-index a4d819bc..318defdf 100644
---- a/classes/utils/Config.class.php
-+++ b/classes/utils/Config.class.php
-@@ -30,7 +30,7 @@
-  * OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
-  */
- 
--if (!defined('FILESENDER_BASE')) {        // Require environment (fatal)
-+if (!defined('FILESENDER_BASE') || !defined("FILESENDER_CONFIG_DIR")) {        // Require environment (fatal)
-     die('Missing environment');
- }
- 
-@@ -116,7 +116,7 @@ class Config
-         }
-         
-         // Check if main config exists
--        $main_config_file = FILESENDER_BASE.'/config/config.php';
-+        $main_config_file = FILESENDER_CONFIG_DIR.'/config.php';
-         if (!file_exists($main_config_file)) {
-             throw new ConfigFileMissingException($main_config_file);
-         }
-@@ -136,7 +136,7 @@ class Config
- 
- 
-         // load password file if it is there
--        $pass_config_file = FILESENDER_BASE.'/config/config-passwords.php';
-+        $pass_config_file = FILESENDER_CONFIG_DIR.'/config-passwords.php';
-         if (file_exists($pass_config_file)) {
-             $config = array();
-             include_once($pass_config_file);
-@@ -153,7 +153,7 @@ class Config
-                 throw new ConfigBadParameterException('virtualhost');
-             }
-             
--            $config_file = FILESENDER_BASE.'/config/'.$virtualhost.'/config.php';
-+            $config_file = FILESENDER_CONFIG_DIR.$virtualhost.'/config.php';
-             if (!file_exists($config_file)) {
-                 throw new ConfigFileMissingException($config_file);
-             } // Should exist even if empty
-@@ -175,7 +175,7 @@ class Config
-                         }
-                         foreach ($regex_and_configs as $regex => $extra_config_name) {
-                                 if (preg_match('`'.$regex.'`', $auth_attrs[$attr])) {
--                                        $extra_config_file = FILESENDER_BASE.'/config/config-' . $extra_config_name . '.php';
-+                                        $extra_config_file = FILESENDER_CONFIG_DIR.'/config-' . $extra_config_name . '.php';
-                                         if (file_exists($extra_config_file)) {
-                                                 $config = array();
-                                                 include_once($extra_config_file);
-@@ -204,7 +204,7 @@ class Config
-         // Load config overrides if any
-         $overrides_cfg = self::get('config_overrides');
-         if ($overrides_cfg) {
--            $overrides_file = FILESENDER_BASE.'/config/'.($virtualhost ? $virtualhost.'/' : '').'config_overrides.json';
-+            $overrides_file = FILESENDER_CONFIG_DIR.($virtualhost ? $virtualhost.'/' : '').'config_overrides.json';
-             
-             $overrides = file_exists($overrides_file) ? json_decode(trim(file_get_contents($overrides_file))) : new StdClass();
-             
-@@ -431,7 +431,7 @@ class Config
-     public static function getVirtualhosts()
-     {
-         $virtualhosts = array();
--        foreach (scandir(FILESENDER_BASE.'/config') as $item) {
-+        foreach (scandir(FILESENDER_CONFIG_DIR) as $item) {
-             if (!preg_match('`^(.+)\.conf\.php$`', $item, $match)) {
-                 continue;
-             }
-diff --git a/config/csrf-protector-config.php b/config/csrf-protector-config.php
-index 83759ca4..ea4a3173 100755
---- a/config/csrf-protector-config.php
-+++ b/config/csrf-protector-config.php
-@@ -40,7 +40,7 @@ return array(
- 	 // The following should be set correctly from your config.php
- 	 // information
- 	"jsUrl" => $config['site_url'] . "/js/csrfprotector.js",
--	"logDirectory" => FILESENDER_BASE.'/log/',
-+	"logDirectory" => FILESENDER_LOG_DIR,
- 
-         // I found that leaving this with the _ as default
-         // caused the implicit token to be stripped
-diff --git a/includes/ConfigDefaults.php b/includes/ConfigDefaults.php
-index 733550e7..8d99b5f0 100644
---- a/includes/ConfigDefaults.php
-+++ b/includes/ConfigDefaults.php
-@@ -224,7 +224,7 @@ $default = array(
-     'log_facilities' => array(
-         array(
-             'type' => 'file',
--            'path' => FILESENDER_BASE.'/log/',
-+            'path' => FILESENDER_LOG_DIR,
-             'rotate' => 'hourly'
-         )
-     ),
-diff --git a/includes/ConfigValidation.php b/includes/ConfigValidation.php
-index 5c1e7f61..b1fb57e4 100644
---- a/includes/ConfigValidation.php
-+++ b/includes/ConfigValidation.php
-@@ -31,9 +31,9 @@
-  */
- 
- // Require environment (fatal)
--if(!defined('FILESENDER_BASE')) die('Missing environment');
-+if(!defined('FILESENDER_BASE') || !defined("FILESENDER_CONFIG_DIR")) die('Missing environment');
- 
--if(!file_exists(FILESENDER_BASE.'/config/config.php'))
-+if(!file_exists(FILESENDER_CONFIG_DIR.'/config.php'))
-     die('Configuration file not found');
- 
- ConfigValidator::addCheck('site_url', 'string');
-diff --git a/includes/init.php b/includes/init.php
-index ba7fa82f..31812c54 100644
---- a/includes/init.php
-+++ b/includes/init.php
-@@ -35,6 +35,8 @@ if(PHP_INT_SIZE !== 8) {
- }
- 
- define('FILESENDER_BASE', dirname( __DIR__ ));
-+define('FILESENDER_CONFIG_DIR', getenv('FILESENDER_CONFIG_DIR', true) ?: (FILESENDER_BASE.'/config'));
-+define('FILESENDER_LOG_DIR', getenv('FILESENDER_LOG_DIR', true) ?: (FILESENDER_BASE.'/log'));
- 
- // Include classes autoloader
- require_once(FILESENDER_BASE.'/classes/autoload.php');
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f7633dfb2ee1..051d3a593994 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -916,6 +916,7 @@ mapAliases {
   ffmpeg_5-full = throw "ffmpeg_5-full has been removed, please use another version"; # Added 2024-07-12
   FIL-plugins = fil-plugins; # Added 2024-06-12
   fileschanged = throw "'fileschanged' has been removed as it is unmaintained upstream"; # Added 2024-04-19
+  filesender = throw "'filesender' has been removed because of its simplesamlphp dependency"; # Added 2025-10-17
   filet = throw "'filet' has been removed as the upstream repo has been deleted"; # Added 2025-02-07
   finger_bsd = bsd-finger; # Added 2022-03-14
   fingerd_bsd = bsd-fingerd; # Added 2022-03-14
