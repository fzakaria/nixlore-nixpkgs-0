From: "trbn" <github.gd7px@trbn.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wallos: init at 6.0.1
Date: Tue, 08 Dec 2026 23:43:13 +0000
Message-ID: <599640.patch.bebb99ce8830@nixpkgs.nixlore.dev>
In-Reply-To: <599640@nixpkgs.nixlore.dev>
References: <599640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599640/commits/bebb99ce8830b47591000335ed0fdddf11411466
X-GitHub-Login: trbn1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Qwen3.8 Flash Next
---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/wallos.nix    | 413 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/wallos/default.nix                | 107 +++++
 pkgs/by-name/wa/wallos/package.nix            |  55 +++
 6 files changed, 579 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/wallos.nix
 create mode 100644 nixos/tests/wallos/default.nix
 create mode 100644 pkgs/by-name/wa/wallos/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f5dfe90c7fbb..b17c9ed6ccdc 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -16,6 +16,8 @@
 
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
 
+- [Wallos](https://github.com/ellite/Wallos), a self-hosted personal subscription tracker. Available as [services.wallos](#opt-services.wallos.enable).
+
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f94da27e010a..65bc56e6afe1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1906,6 +1906,7 @@
   ./services/web-apps/umami.nix
   ./services/web-apps/vikunja.nix
   ./services/web-apps/wakapi.nix
+  ./services/web-apps/wallos.nix
   ./services/web-apps/wanderer.nix
   ./services/web-apps/wealthfolio.nix
   ./services/web-apps/weblate.nix
diff --git a/nixos/modules/services/web-apps/wallos.nix b/nixos/modules/services/web-apps/wallos.nix
new file mode 100644
index 000000000000..d99aec0b5c3b
--- /dev/null
+++ b/nixos/modules/services/web-apps/wallos.nix
@@ -0,0 +1,413 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.wallos;
+
+  webserver = config.services.nginx;
+
+  phpPackage = cfg.phpPackage;
+
+  cronJobs = [
+    {
+      name = "update-next-payment";
+      script = "updatenextpayment";
+      schedule = "*-*-* 01:00:00";
+    }
+    {
+      name = "update-exchange-rates";
+      script = "updateexchange";
+      schedule = "*-*-* 02:00:00";
+    }
+    {
+      name = "send-cancellation-notifications";
+      script = "sendcancellationnotifications";
+      schedule = "*-*-* 08:00:00";
+    }
+    {
+      name = "send-notifications";
+      script = "sendnotifications";
+      schedule = "*-*-* 09:00:00";
+    }
+    {
+      name = "send-verification-emails";
+      script = "sendverificationemails";
+      schedule = "*-*-* *:00/2:00";
+    }
+    {
+      name = "send-reset-password-emails";
+      script = "sendresetpasswordemails";
+      schedule = "*-*-* *:00/2:00";
+    }
+    {
+      name = "check-for-updates";
+      script = "checkforupdates";
+      schedule = "*-*-* 00/6:00:00";
+    }
+    {
+      name = "store-total-yearly-cost";
+      script = "storetotalyearlycost";
+      schedule = "Mon *-*-* 01:30:00";
+    }
+    {
+      name = "cleanup-reset-tokens";
+      script = "cleanupresettokens";
+      schedule = "*-*-* 03:00:00";
+    }
+    {
+      name = "generate-recommendations-weekly";
+      script = "generaterecommendations";
+      args = [ "weekly" ];
+      schedule = "Mon *-*-* 03:30:00";
+      persistent = false;
+    }
+    {
+      name = "generate-recommendations-monthly";
+      script = "generaterecommendations";
+      args = [ "monthly" ];
+      schedule = "*-*-01 04:00:00";
+      persistent = false;
+    }
+  ];
+
+  documentRoot = "${cfg.package}/share/php/wallos";
+
+  writableDirs = [
+    {
+      state = "db";
+      root = "db";
+    }
+    {
+      state = "tmp";
+      root = ".tmp";
+    }
+    {
+      state = "logos";
+      root = "images/uploads/logos";
+    }
+  ];
+
+  ownVhost = cfg.virtualHost != null || webserver.enable;
+  webserverGroup = if ownVhost then webserver.group else cfg.group;
+  webserverUser = if ownVhost then webserver.user else cfg.user;
+
+  bindPairs = map (d: "${cfg.stateDir}/${d.state}:${documentRoot}/${d.root}") writableDirs;
+
+  timezone = if config.time.timeZone == null then "UTC" else config.time.timeZone;
+
+  environment = {
+    TZ = timezone;
+  }
+  // lib.optionalAttrs (cfg.serverUrl != null) {
+    WALLOS_SERVER_URL = cfg.serverUrl;
+  }
+  // cfg.extraEnv;
+
+  commonServiceConfig = {
+    Type = "oneshot";
+    User = cfg.user;
+    Group = cfg.group;
+    WorkingDirectory = documentRoot;
+    StateDirectory = lib.optional (lib.hasPrefix "/var/lib/" cfg.stateDir) (
+      lib.removePrefix "/var/lib/" cfg.stateDir
+    );
+    BindPaths = bindPairs;
+    ProtectSystem = "strict";
+    PrivateTmp = true;
+    PrivateDevices = true;
+    NoNewPrivileges = true;
+    TimeoutStartSec = 330;
+    UMask = "0007";
+  };
+in
+{
+  meta.maintainers = with lib.maintainers; [ trbn1 ];
+
+  options.services.wallos = {
+    enable = lib.mkEnableOption "Wallos subscription tracker";
+
+    package = lib.mkPackageOption pkgs "wallos" { };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "wallos";
+      description = "User that runs Wallos.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "wallos";
+      description = "Group of that user.";
+    };
+
+    stateDir = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/lib/wallos";
+      example = "/srv/wallos";
+      description = "Directory with the SQLite database, logo uploads and staging files.";
+    };
+
+    pool = lib.mkOption {
+      type = lib.types.str;
+      default = "wallos";
+      description = ''
+        Name of the php-fpm pool. The module creates the pool when this
+        option is `wallos` and gives it the writable bind mounts either way.
+        To bring your own pool, name an existing entry of
+        [](#opt-services.phpfpm.pools) here, set its `user` to
+        [](#opt-services.wallos.user) and its `listen.group` to the
+        webserver's group.
+      '';
+    };
+
+    virtualHost = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = "wallos";
+      example = lib.literalExpression "null";
+      description = ''
+        Name of the nginx virtual host to create. Set this option to `null`
+        to configure the vhost yourself in [](#opt-services.nginx.virtualHosts).
+      '';
+    };
+
+    serverUrl = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      example = "https://wallos.example.com";
+      description = ''
+        Base URL of this instance, passed as `WALLOS_SERVER_URL`. Wallos
+        needs it for notification links and OIDC.
+      '';
+    };
+
+    extraEnv = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
+      default = { };
+      example = lib.literalExpression ''
+        {
+          WALLOS_SMTP_HOST = "smtp.example.com";
+          WALLOS_SMTP_PORT = "465";
+          WALLOS_SMTP_ENCRYPTION = "ssl";
+          WALLOS_SMTP_FROM = "wallos@example.com";
+          WALLOS_SMTP_PASSWORD_FILE = "/run/secrets/wallos-smtp-password";
+        }
+      '';
+      description = ''
+        Extra environment for the php-fpm pool and the Wallos timers.
+
+        Wallos reads instance settings from the environment when the name
+        starts with `WALLOS_` or `OIDC_`, such as `WALLOS_SMTP_HOST` or
+        `OIDC_CLIENT_SECRET`. Keep secrets out of the Nix store: point a
+        `_FILE` variable at a file, such as `WALLOS_SMTP_PASSWORD_FILE`.
+        The `_FILE` variable wins over its plain counterpart.
+      '';
+    };
+
+    timers.enable =
+      lib.mkEnableOption "Wallos scheduled jobs for reminders, notifications and exchange rates"
+      // {
+        default = true;
+      };
+
+    phpPackage = lib.mkPackageOption pkgs "php" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = lib.hasPrefix "/" cfg.stateDir;
+        message = "`services.wallos.stateDir` must be an absolute path.";
+      }
+      {
+        assertion = (config.services.phpfpm.pools.${cfg.pool}.user or cfg.user) == cfg.user;
+        message = ''
+          The php-fpm pool in `services.wallos.pool` does not run as
+          `services.wallos.user`, so it cannot open the database or write to
+          the uploaded logos.
+        '';
+      }
+    ];
+
+    services.phpfpm.pools = lib.mkIf (cfg.pool == "wallos") {
+      wallos = {
+        inherit (cfg) user;
+        group = webserverGroup;
+        inherit phpPackage;
+        phpEnv = environment;
+        phpOptions = {
+          "date.timezone" = timezone;
+          upload_max_filesize = "256M";
+          post_max_size = "256M";
+        };
+        settings = lib.mapAttrs (_: lib.mkDefault) {
+          "listen.owner" = webserverUser;
+          "listen.group" = webserverGroup;
+          "listen.mode" = if ownVhost then "0600" else "0660";
+          "pm" = "dynamic";
+          "pm.max_children" = 15;
+          "pm.max_requests" = 500;
+          "pm.start_servers" = 2;
+          "pm.min_spare_servers" = 2;
+          "pm.max_spare_servers" = 5;
+          "catch_workers_output" = true;
+          "php_admin_value[error_log]" = "stderr";
+          "php_admin_flag[log_errors]" = true;
+        };
+      };
+    };
+
+    services.nginx = lib.mkIf (cfg.virtualHost != null) {
+      enable = true;
+      virtualHosts.${cfg.virtualHost} = {
+        root = documentRoot;
+        extraConfig = lib.mkDefault ''
+          client_max_body_size 256M;
+        '';
+        locations =
+          let
+            fastcgi = ''
+              include ${config.services.nginx.package}/conf/fastcgi.conf;
+              fastcgi_pass unix:${config.services.phpfpm.pools.${cfg.pool}.socket};
+            '';
+            deny = priority: {
+              inherit priority;
+              extraConfig = ''
+                deny all;
+                return 403;
+              '';
+            };
+          in
+          {
+            # denies must be before php handler
+            "~ ^/db/" = deny 10;
+            "~ \\.db$" = deny 15;
+            "~* images/uploads/logos/.*\\.php$" = deny 20;
+            "~ ^/\\.tmp/" = deny 30;
+            "~* ^/includes/.*\\.php$" = deny 40;
+            "~ \\.php$" = {
+              priority = 50;
+              extraConfig = fastcgi;
+            };
+            "~ ^/(endpoints|api)/ai/(generate_recommendations|translate_categories)\\.php$" = {
+              priority = 45;
+              extraConfig = ''
+                ${fastcgi}
+                fastcgi_read_timeout 330s;
+              '';
+            };
+            "~ ^/api/admin/run_job\\.php$" = {
+              priority = 45;
+              extraConfig = ''
+                ${fastcgi}
+                fastcgi_read_timeout 330s;
+              '';
+            };
+            "/" = {
+              priority = 60;
+              index = "index.php";
+              tryFiles = "$uri $uri/ /index.php?$args";
+            };
+          };
+      };
+    };
+
+    users.users.${cfg.user} = lib.mkIf (cfg.user == "wallos") {
+      description = "Wallos service user";
+      isSystemUser = true;
+      group = cfg.group;
+    };
+
+    users.groups.${cfg.group} = lib.mkIf (cfg.group == "wallos") { };
+
+    systemd.tmpfiles.settings."10-wallos" = {
+      "${cfg.stateDir}".d = {
+        mode = "0755";
+        user = cfg.user;
+        group = cfg.group;
+      };
+      "${cfg.stateDir}/db".d = {
+        mode = "0750";
+        user = cfg.user;
+        group = webserverGroup;
+      };
+      "${cfg.stateDir}/tmp".d = {
+        mode = "0750";
+        user = cfg.user;
+        group = webserverGroup;
+      };
+      "${cfg.stateDir}/logos".d = {
+        mode = "2750";
+        user = cfg.user;
+        group = webserverGroup;
+      };
+      "${cfg.stateDir}/logos/avatars".d = {
+        mode = "2750";
+        user = cfg.user;
+        group = webserverGroup;
+      };
+    };
+
+    systemd.services =
+      (lib.mapAttrs (_: lib.mkDefault) {
+        wallos-init = {
+          description = "Create the Wallos database and apply pending migrations";
+          wantedBy = [ "multi-user.target" ];
+          after = [ "systemd-tmpfiles-setup.service" ];
+          serviceConfig = commonServiceConfig // {
+            RemainAfterExit = true;
+            PrivateNetwork = true;
+          };
+          restartTriggers = [ cfg.package ];
+          inherit environment;
+          script = ''
+            ${phpPackage}/bin/php -d date.timezone=${timezone} endpoints/cronjobs/createdatabase.php
+            ${phpPackage}/bin/php -d date.timezone=${timezone} endpoints/db/migrate.php
+          '';
+        };
+      })
+      // lib.mapAttrs (_: lib.mkDefault) (
+        lib.listToAttrs (
+          map (job: {
+            name = "wallos-${job.name}";
+            value = {
+              description = "Wallos ${job.script} job";
+              after = [
+                "systemd-tmpfiles-setup.service"
+                "wallos-init.service"
+              ];
+              wants = [ "wallos-init.service" ];
+              serviceConfig = commonServiceConfig;
+              script = "${phpPackage}/bin/php -d date.timezone=${timezone} endpoints/cronjobs/${job.script}.php ${
+                lib.escapeShellArgs (job.args or [ ])
+              }";
+              inherit environment;
+            };
+          }) cronJobs
+        )
+      )
+      // {
+        "phpfpm-${cfg.pool}".serviceConfig.BindPaths = bindPairs;
+      }
+      // lib.optionalAttrs ownVhost {
+        nginx.serviceConfig.BindReadOnlyPaths = bindPairs;
+      };
+
+    systemd.timers = lib.mkIf cfg.timers.enable (
+      lib.listToAttrs (
+        map (job: {
+          name = "wallos-${job.name}";
+          value = {
+            wantedBy = [ "timers.target" ];
+            timerConfig = {
+              OnCalendar = job.schedule;
+              Persistent = job.persistent or true;
+            };
+          };
+        }) cronJobs
+      )
+    );
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index af6ef0de25b8..79a5503d78d4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2034,6 +2034,7 @@ in
   vsftpd = runTest ./vsftpd.nix;
   waagent = runTest ./waagent.nix;
   wakapi = runTest ./wakapi.nix;
+  wallos = runTest ./wallos;
   wanderer = runTest ./wanderer.nix;
   warpgate = runTest ./warpgate.nix;
   warzone2100 = runTest ./warzone2100.nix;
diff --git a/nixos/tests/wallos/default.nix b/nixos/tests/wallos/default.nix
new file mode 100644
index 000000000000..da45094bc08e
--- /dev/null
+++ b/nixos/tests/wallos/default.nix
@@ -0,0 +1,107 @@
+{
+  pkgs,
+  lib,
+  ...
+}:
+{
+  name = "wallos";
+
+  meta.maintainers = with lib.maintainers; [ trbn1 ];
+
+  nodes.machine =
+    { ... }:
+    {
+      services.wallos = {
+        enable = true;
+        virtualHost = "localhost";
+      };
+    };
+
+  testScript = ''
+    import json
+
+    machine.wait_for_unit("multi-user.target")
+    machine.wait_for_open_port(80)
+    machine.wait_for_unit("phpfpm-wallos.service")
+
+    with subtest("init created the database and its setup token"):
+        machine.wait_until_succeeds("test -e /var/lib/wallos/db/wallos.db")
+        machine.succeed("stat /var/lib/wallos/db/setup_token.db")
+
+    with subtest("all job timers are scheduled"):
+        machine.wait_until_succeeds(
+            "[ $(systemctl list-timers --all --no-legend 'wallos-*' | wc -l) -eq 11 ]"
+        )
+
+    with subtest("a scheduled job runs end to end"):
+        machine.succeed("systemctl start wallos-cleanup-reset-tokens.service")
+        assert machine.succeed(
+            "systemctl show -p Result --value wallos-cleanup-reset-tokens.service"
+        ).strip() == "success"
+
+    with subtest("health endpoint responds"):
+        assert machine.succeed("curl -sS http://localhost/health.php").strip() == "OK"
+
+    with subtest("bundled icon is served and the logo bind target exists"):
+        machine.succeed("curl -sf -o /dev/null http://localhost/images/uploads/icons/stripe.png")
+        machine.succeed("test -d /var/lib/wallos/logos")
+        machine.succeed("test -d /var/lib/wallos/logos/avatars")
+
+    with subtest("root redirects to setup on an empty database"):
+        code = machine.succeed("curl -sS -o /dev/null -w '%{http_code}' http://localhost/").strip()
+        assert code in ("200", "302"), f"unexpected status {code}"
+
+    with subtest("database and staging files are not served over http"):
+        for path in ["/db/wallos.db", "/db/setup_token.db", "/.tmp/probe.php"]:
+            code = machine.succeed(
+                f"curl -sS -o /dev/null -w '%{{http_code}}' http://localhost{path}"
+            ).strip()
+            assert code == "403", f"{path} answered {code}"
+
+    with subtest("api endpoints reach php and refuse anonymous callers"):
+        for path in [
+            "/api/ai/get_ai.php",
+            "/api/ai/generate_recommendations.php",
+            "/api/admin/run_job.php",
+        ]:
+            response = machine.succeed(f"curl -sS -X POST http://localhost{path}")
+            assert '"success":false' in response, f"{path} answered {response}"
+
+    with subtest("first user registers on an empty database"):
+        location = machine.succeed(
+            "curl -sS -o /dev/null -w '%{redirect_url}' -X POST http://localhost/registration.php "
+            "-d username=admin -d firstname=Ada -d lastname=Lovelace "
+            "-d email=admin@example.com -d password=tortoise-hare-1 "
+            "-d confirm_password=tortoise-hare-1 -d main_currency=EUR -d language=en"
+        ).strip()
+        assert "registered=true" in location, f"registration answered {location}"
+
+    with subtest("uploaded logos are served over http"):
+        machine.succeed("echo probe > /var/lib/wallos/logos/probe.txt")
+        machine.succeed("curl -sf http://localhost/images/uploads/logos/probe.txt | grep -q probe")
+
+    with subtest("the administrator backs up and the pool stages a restore"):
+        api_key = json.loads(
+            machine.succeed(
+                "curl -sS -X POST http://localhost/api/users/login.php"
+                " -d username=admin -d password=tortoise-hare-1"
+            )
+        )["api_key"]
+        machine.succeed(
+            f"curl -sf -o /tmp/backup.zip -X POST -H 'X-API-Key: {api_key}'"
+            " -F current_password=tortoise-hare-1 http://localhost/api/admin/backup.php"
+        )
+        assert machine.succeed("head -c 2 /tmp/backup.zip").strip() == "PK"
+        machine.succeed("echo not a zip > /tmp/junk.zip")
+        response = machine.succeed(
+            f"curl -sS -X POST -H 'X-API-Key: {api_key}' -F current_password=tortoise-hare-1"
+            " -F file=@/tmp/junk.zip http://localhost/api/admin/restore.php"
+        )
+        assert "extract" in response, response
+        machine.succeed("test -e /var/lib/wallos/tmp/restore.zip")
+
+    with subtest("login page serves the installed app"):
+        response = machine.succeed("curl -sS -L http://localhost/login.php")
+        assert "Wallos" in response
+  '';
+}
diff --git a/pkgs/by-name/wa/wallos/package.nix b/pkgs/by-name/wa/wallos/package.nix
new file mode 100644
index 000000000000..feec5ab082bd
--- /dev/null
+++ b/pkgs/by-name/wa/wallos/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+  nixosTests,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "wallos";
+  version = "6.0.1";
+
+  src = fetchFromGitHub {
+    owner = "ellite";
+    repo = "Wallos";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Fpg9vVb+CJ6tW5a1ohNh3TpJlzhe3krEPY2e3C7WC/Y=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/php/wallos
+    cp -r \
+      api db endpoints includes libs migrations \
+      images scripts styles webfonts \
+      *.php robots.txt service-worker.js \
+      LICENSE.md README.md \
+      $out/share/php/wallos
+
+    # bind targets
+    mkdir -p $out/share/php/wallos/.tmp
+    mkdir -p $out/share/php/wallos/images/uploads/logos
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  passthru.tests.wallos = nixosTests.wallos;
+
+  meta = {
+    description = "Self-hosted personal subscription tracker";
+    homepage = "https://github.com/ellite/Wallos";
+    changelog = "https://github.com/ellite/Wallos/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ trbn1 ];
+    platforms = lib.platforms.all;
+  };
+})
