From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] unit: remove
Date: Sun, 18 Oct 2026 21:40:45 +0000
Message-ID: <575757.patch.540746d242c0@nixpkgs.nixlore.dev>
In-Reply-To: <575757@nixpkgs.nixlore.dev>
References: <575757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575757/commits/540746d242c02965f2124e75a437df14d96029d4
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repo is archived, thus we can assume the project is dead.
---
 nixos/modules/module-list.nix                 |   1 -
 nixos/modules/rename.nix                      |   3 +
 .../services/web-servers/unit/default.nix     | 163 ------------------
 nixos/tests/all-tests.nix                     |   1 -
 nixos/tests/web-servers/unit-php.nix          |  60 -------
 pkgs/by-name/un/unit/package.nix              |  96 -----------
 pkgs/top-level/aliases.nix                    |   1 +
 7 files changed, 4 insertions(+), 321 deletions(-)
 delete mode 100644 nixos/modules/services/web-servers/unit/default.nix
 delete mode 100644 nixos/tests/web-servers/unit-php.nix
 delete mode 100644 pkgs/by-name/un/unit/package.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7f29f1b2d5b8..c886c6872dda 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1928,7 +1928,6 @@
   ./services/web-servers/trafficserver/default.nix
   ./services/web-servers/ttyd.nix
   ./services/web-servers/tusd.nix
-  ./services/web-servers/unit/default.nix
   ./services/web-servers/uwsgi.nix
   ./services/web-servers/varnish/default.nix
   ./services/web-servers/vinyl-cache/default.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 7fbc59ef6a72..0fccb5ff331b 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -590,6 +590,9 @@ in
       ]
       "`services.overseerr` has been replaced by `services.seerr` as the project has been merged with Jellyseerr under Seerr."
     )
+    (mkRemovedOptionModule [ "services" "unit" ] ''
+      services.unit has been removed together with pkgs.unit.
+    '')
     # Do NOT add any option renames here, see top of the file
   ];
 }
diff --git a/nixos/modules/services/web-servers/unit/default.nix b/nixos/modules/services/web-servers/unit/default.nix
deleted file mode 100644
index a1f6be076e2f..000000000000
--- a/nixos/modules/services/web-servers/unit/default.nix
+++ /dev/null
@@ -1,163 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-with lib;
-
-let
-  cfg = config.services.unit;
-
-  configFile = pkgs.writeText "unit.json" cfg.config;
-
-in
-{
-  options = {
-    services.unit = {
-      enable = mkEnableOption "Unit App Server";
-      package = mkPackageOption pkgs "unit" { };
-      user = mkOption {
-        type = types.str;
-        default = "unit";
-        description = "User account under which unit runs.";
-      };
-      group = mkOption {
-        type = types.str;
-        default = "unit";
-        description = "Group account under which unit runs.";
-      };
-      stateDir = mkOption {
-        type = types.path;
-        default = "/var/spool/unit";
-        description = "Unit data directory.";
-      };
-      logDir = mkOption {
-        type = types.path;
-        default = "/var/log/unit";
-        description = "Unit log directory.";
-      };
-      config = mkOption {
-        type = types.str;
-        default = ''
-          {
-            "listeners": {},
-            "applications": {}
-          }
-        '';
-        example = ''
-          {
-            "listeners": {
-              "*:8300": {
-                "application": "example-php-72"
-              }
-            },
-            "applications": {
-              "example-php-72": {
-                "type": "php 7.2",
-                "processes": 4,
-                "user": "nginx",
-                "group": "nginx",
-                "root": "/var/www",
-                "index": "index.php",
-                "options": {
-                  "file": "/etc/php.d/default.ini",
-                  "admin": {
-                    "max_execution_time": "30",
-                    "max_input_time": "30",
-                    "display_errors": "off",
-                    "display_startup_errors": "off",
-                    "open_basedir": "/dev/urandom:/proc/cpuinfo:/proc/meminfo:/etc/ssl/certs:/var/www",
-                    "disable_functions": "exec,passthru,shell_exec,system"
-                  }
-                }
-              }
-            }
-          }
-        '';
-        description = "Unit configuration in JSON format. More details here <https://unit.nginx.org/configuration>";
-      };
-    };
-  };
-
-  config = mkIf cfg.enable {
-
-    environment.systemPackages = [ cfg.package ];
-
-    systemd.tmpfiles.rules = [
-      "d '${cfg.stateDir}' 0750 ${cfg.user} ${cfg.group} - -"
-      "d '${cfg.logDir}' 0750 ${cfg.user} ${cfg.group} - -"
-    ];
-
-    systemd.services.unit = {
-      description = "Unit App Server";
-      after = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-      preStart = ''
-        [ ! -e '${cfg.stateDir}/conf.json' ] || rm -f '${cfg.stateDir}/conf.json'
-      '';
-      postStart = ''
-        ${pkgs.curl}/bin/curl -X PUT --data-binary '@${configFile}' --unix-socket '/run/unit/control.unit.sock' 'http://localhost/config'
-      '';
-      serviceConfig = {
-        Type = "forking";
-        PIDFile = "/run/unit/unit.pid";
-        ExecStart = ''
-          ${cfg.package}/bin/unitd --control 'unix:/run/unit/control.unit.sock' --pid '/run/unit/unit.pid' \
-                                   --log '${cfg.logDir}/unit.log' --statedir '${cfg.stateDir}' --tmpdir '/tmp' \
-                                   --user ${cfg.user} --group ${cfg.group}
-        '';
-        ExecStop = ''
-          ${pkgs.curl}/bin/curl -X DELETE --unix-socket '/run/unit/control.unit.sock' 'http://localhost/config'
-        '';
-        # Runtime directory and mode
-        RuntimeDirectory = "unit";
-        RuntimeDirectoryMode = "0750";
-        # Access write directories
-        ReadWritePaths = [
-          cfg.stateDir
-          cfg.logDir
-        ];
-        # Security
-        NoNewPrivileges = true;
-        # Sandboxing
-        ProtectSystem = "strict";
-        ProtectHome = true;
-        PrivateTmp = true;
-        PrivateDevices = true;
-        PrivateUsers = false;
-        ProtectHostname = true;
-        ProtectClock = true;
-        ProtectKernelTunables = true;
-        ProtectKernelModules = true;
-        ProtectKernelLogs = true;
-        ProtectControlGroups = true;
-        RestrictAddressFamilies = [
-          "AF_UNIX"
-          "AF_INET"
-          "AF_INET6"
-        ];
-        LockPersonality = true;
-        MemoryDenyWriteExecute = false; # pcre2 jit
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-        PrivateMounts = true;
-        # System Call Filtering
-        SystemCallArchitectures = "native";
-      };
-    };
-
-    users.users = optionalAttrs (cfg.user == "unit") {
-      unit = {
-        group = cfg.group;
-        isSystemUser = true;
-      };
-    };
-
-    users.groups = optionalAttrs (cfg.group == "unit") {
-      unit = { };
-    };
-
-  };
-}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5ea9e2a0665a..c02afa50acc1 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1998,7 +1998,6 @@ in
   unbound = runTest ./unbound.nix;
   unifi = runTest ./unifi.nix;
   unit-perl = runTest ./web-servers/unit-perl.nix;
-  unit-php = runTest ./web-servers/unit-php.nix;
   unpackerr = runTest ./unpackerr.nix;
   upnp.iptables = handleTest ./upnp.nix { useNftables = false; };
   upnp.nftables = handleTest ./upnp.nix { useNftables = true; };
diff --git a/nixos/tests/web-servers/unit-php.nix b/nixos/tests/web-servers/unit-php.nix
deleted file mode 100644
index b1e70c1faa80..000000000000
--- a/nixos/tests/web-servers/unit-php.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{ pkgs, ... }:
-let
-  testdir = pkgs.writeTextDir "www/info.php" "<?php phpinfo();";
-
-in
-{
-  name = "unit-php-test";
-  meta.maintainers = with pkgs.lib.maintainers; [ izorkin ];
-
-  nodes.machine =
-    {
-      config,
-      lib,
-      pkgs,
-      ...
-    }:
-    {
-      services.unit = {
-        enable = true;
-        config = pkgs.lib.strings.toJSON {
-          listeners."*:9081".application = "php_82";
-          applications.php_82 = {
-            type = "php 8.2";
-            processes = 1;
-            user = "testuser";
-            group = "testgroup";
-            root = "${testdir}/www";
-            index = "info.php";
-            options.file = "${pkgs.unit.usedPhp82}/lib/php.ini";
-          };
-        };
-      };
-      users = {
-        users.testuser = {
-          isSystemUser = true;
-          uid = 1080;
-          group = "testgroup";
-        };
-        groups.testgroup = {
-          gid = 1080;
-        };
-      };
-    };
-  testScript = ''
-    machine.start()
-
-    machine.wait_for_unit("unit.service")
-    machine.wait_for_open_port(9081)
-
-    # Check so we get an evaluated PHP back
-    response = machine.succeed("curl -f -vvv -s http://127.0.0.1:9081/")
-    assert "PHP Version ${pkgs.unit.usedPhp82.version}" in response, "PHP version not detected"
-
-    # Check so we have database and some other extensions loaded
-    for ext in ["json", "opcache", "pdo_mysql", "pdo_pgsql", "pdo_sqlite"]:
-        assert ext in response, f"Missing {ext} extension"
-
-    machine.shutdown()
-  '';
-}
diff --git a/pkgs/by-name/un/unit/package.nix b/pkgs/by-name/un/unit/package.nix
deleted file mode 100644
index a473dee2e1d5..000000000000
--- a/pkgs/by-name/un/unit/package.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  nixosTests,
-  which,
-  pcre2,
-  withPython3 ? true,
-  python3,
-  ncurses,
-  withPHP82 ? true,
-  php82,
-  withPerl ? true,
-  perl,
-  withSSL ? true,
-  openssl ? null,
-  withIPv6 ? true,
-  withDebug ? false,
-}:
-
-let
-  phpConfig = {
-    embedSupport = true;
-    apxs2Support = false;
-    systemdSupport = false;
-    phpdbgSupport = false;
-    cgiSupport = false;
-    fpmSupport = false;
-  };
-
-  php82-unit = php82.override phpConfig;
-
-  inherit (lib) optional optionals optionalString;
-in
-stdenv.mkDerivation (finalAttrs: {
-  version = "1.35.0";
-  pname = "unit";
-
-  src = fetchFromGitHub {
-    owner = "nginx";
-    repo = "unit";
-    rev = finalAttrs.version;
-    sha256 = "sha256-0cMtU7wmy8GFKqxS8fXPIrMljYXBHzoxrUJCOJSzLMA=";
-  };
-
-  nativeBuildInputs = [ which ];
-
-  buildInputs = [
-    pcre2.dev
-  ]
-  ++ optionals withPython3 [
-    python3
-    ncurses
-  ]
-  ++ optional withPHP82 php82-unit
-  ++ optional withPerl perl
-  ++ optional withSSL openssl;
-
-  configureFlags = [
-    "--control=unix:/run/unit/control.unit.sock"
-    "--pid=/run/unit/unit.pid"
-    "--user=unit"
-    "--group=unit"
-  ]
-  ++ optional withSSL "--openssl"
-  ++ optional (!withIPv6) "--no-ipv6"
-  ++ optional withDebug "--debug";
-
-  # Optionally add the PHP derivations used so they can be addressed in the configs
-  usedPhp82 = optionals withPHP82 php82-unit;
-
-  postConfigure = ''
-    ${optionalString withPython3 "./configure python --module=python3  --config=python3-config  --lib-path=${python3}/lib"}
-    ${optionalString withPHP82 "./configure php    --module=php82    --config=${php82-unit.unwrapped.dev}/bin/php-config --lib-path=${php82-unit}/lib"}
-    ${optionalString withPerl "./configure perl   --module=perl     --perl=${perl}/bin/perl"}
-  '';
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    # 'EVP_PKEY_asn1_find_str' is deprecated since OpenSSL 3.6
-    "-Wno-error=deprecated-declarations"
-  ];
-
-  passthru.tests = {
-    unit-perl = nixosTests.unit-perl;
-    unit-php = nixosTests.unit-php;
-  };
-
-  meta = {
-    description = "Dynamic web and application server, designed to run applications in multiple languages";
-    mainProgram = "unitd";
-    homepage = "https://unit.nginx.org/";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ izorkin ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8b823e8238ce..3a6b9f48b6b0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2694,6 +2694,7 @@ mapAliases {
   unicorn-angr = throw "'unicorn-angr' has been removed as angr now uses upstream unicorn"; # Added 2026-08-20
   unifi-poller = throw "'unifi-poller' has been renamed to/replaced by 'unpoller'"; # Converted to throw 2025-10-27
   unifiedpush-common-proxies = warnAlias "'unifiedpush-common-proxies' has been renamed to 'common-proxies'" common-proxies; # Added 2026-09-27
+  unit = throw "'unit' is archived"; # Added 2026-10-18
   unixODBC = warnAlias "'unixODBC' has been renamed to 'unixodbc'" unixodbc; # Added 2026-02-12
   unixODBCDrivers = warnAlias "'unixODBCDrivers' has been renamed to 'unixodbcDrivers'" unixodbcDrivers; # Added 2026-02-12
   unrar_6 = throw "'unrar_6' has been renamed to/replaced by 'unrar'"; # Added 2026-03-11
