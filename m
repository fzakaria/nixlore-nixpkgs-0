From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] nixos/icosa-gallery: init module
Date: Wed, 11 Nov 2026 18:15:33 +0000
Message-ID: <586836.patch.298b55ca5a85@nixpkgs.nixlore.dev>
In-Reply-To: <586836@nixpkgs.nixlore.dev>
References: <586836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586836/commits/298b55ca5a85029f423818ff80ec045065b9cc6e
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/web-apps/icosa-gallery.nix       | 134 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/web-apps/icosa-gallery.nix        |  43 ++++++
 4 files changed, 179 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/icosa-gallery.nix
 create mode 100644 nixos/tests/web-apps/icosa-gallery.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index bfdd876c5c07..d44ddd7974b6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1770,6 +1770,7 @@
   ./services/web-apps/homer.nix
   ./services/web-apps/icingaweb2/icingaweb2.nix
   ./services/web-apps/icingaweb2/module-monitoring.nix
+  ./services/web-apps/icosa-gallery.nix
   ./services/web-apps/ifm.nix
   ./services/web-apps/immich-kiosk.nix
   ./services/web-apps/immich-public-proxy.nix
diff --git a/nixos/modules/services/web-apps/icosa-gallery.nix b/nixos/modules/services/web-apps/icosa-gallery.nix
new file mode 100644
index 000000000000..29ff8491e160
--- /dev/null
+++ b/nixos/modules/services/web-apps/icosa-gallery.nix
@@ -0,0 +1,134 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.icosa-gallery;
+in
+{
+  options.services.icosa-gallery = {
+    enable = lib.mkEnableOption "Icosa Gallery";
+    package = lib.mkPackageOption pkgs "icosa-gallery" { };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to open ports in the firewall.";
+    };
+
+    host = lib.mkOption {
+      type = lib.types.str;
+      default = "127.0.0.1";
+      description = "The host where Icosa Gallery is accessible.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 8000;
+      description = "The port where Icosa Gallery is accessible.";
+    };
+
+    enableLocalDB = lib.mkEnableOption "a local database for Icosa Gallery";
+
+    database = {
+      host = lib.mkOption {
+        type = lib.types.str;
+        default = "127.0.0.1";
+        description = "Database host address.";
+      };
+
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = "icosa-gallery";
+        description = "Database user.";
+      };
+
+      name = lib.mkOption {
+        type = lib.types.str;
+        default = "icosa-gallery";
+        description = "Database name.";
+      };
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = lib.types.attrsOf lib.types.str;
+        options = { };
+      };
+      default = { };
+      description = ''
+        Configuration for Icosa Gallery, will be passed as environment variables.
+        See <https://github.com/icosa-foundation/icosa-gallery/blob/main/django/django_project/settings.py>.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        environment.systemPackages = [ cfg.package ];
+
+        networking.firewall.allowedTCPPorts = lib.optional cfg.openFirewall cfg.port;
+
+        # https://docs.gunicorn.org/en/stable/deploy.html#systemd
+        systemd.services.icosa-gallery = {
+          description = "Icosa Gallery";
+          wantedBy = [ "multi-user.target" ];
+
+          environment = {
+            POSTGRES_HOST = cfg.database.host;
+            POSTGRES_DB = cfg.database.name;
+            POSTGRES_USER = cfg.database.user;
+            BASE_DIR = "/var/lib/icosa-gallery";
+          }
+          // cfg.settings;
+
+          serviceConfig = {
+            Type = "notify";
+            NotifyAccess = "main";
+            DynamicUser = true;
+            StateDirectory = "icosa-gallery";
+            WorkingDirectory = "/var/lib/icosa-gallery";
+            ExecStart = "${cfg.package}/opt/icosa-gallery/gunicorn django_project.wsgi:application --bind ${cfg.host}:${toString cfg.port} --timeout 900";
+            ExecReload = "${lib.getExe' pkgs.coreutils "kill"} -s HUP $MAINPID";
+            KillMode = "mixed";
+            TimeoutStopSec = "5";
+            PrivateTmp = true;
+            ProtectSystem = "strict";
+          };
+
+          preStart =
+            let
+              icosa-gallery = lib.getExe cfg.package;
+            in
+            ''
+              ${icosa-gallery} migrate
+              ${icosa-gallery} collectstatic --noinput
+              ${icosa-gallery} run_huey &
+            '';
+        };
+      }
+      (lib.mkIf (cfg.enableLocalDB) {
+        # use unix sockets
+        services.icosa-gallery.database.host = "";
+
+        systemd.services.icosa-gallery.after = [ "postgresql.target" ];
+
+        services.postgresql = {
+          enable = true;
+          ensureDatabases = [ cfg.database.name ];
+          ensureUsers = [
+            {
+              name = cfg.database.user;
+              ensureDBOwnership = true;
+            }
+          ];
+        };
+      })
+    ]
+  );
+
+  meta.teams = [ lib.teams.ngi ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f40c4dca0bd7..70cceaad3415 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -890,6 +890,7 @@ in
   i3wm = runTest ./i3wm.nix;
   icecast = runTest ./icecast.nix;
   icingaweb2 = runTest ./icingaweb2.nix;
+  icosa-gallery = runTest ./web-apps/icosa-gallery.nix;
   ifm = runTest ./ifm.nix;
   ifstate = import ./ifstate { inherit runTest; };
   iftop = runTest ./iftop.nix;
diff --git a/nixos/tests/web-apps/icosa-gallery.nix b/nixos/tests/web-apps/icosa-gallery.nix
new file mode 100644
index 000000000000..677f6516f8b5
--- /dev/null
+++ b/nixos/tests/web-apps/icosa-gallery.nix
@@ -0,0 +1,43 @@
+{ lib, ... }:
+{
+  name = "icosa-gallery";
+  meta.teams = [ lib.teams.ngi ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.icosa-gallery = {
+        enable = true;
+        openFirewall = true;
+        port = 8080;
+        enableLocalDB = true;
+        settings = {
+          # Do *NOT* do this in production!
+          POSTGRES_PASSWORD = "icosa-gallery";
+          DJANGO_SECRET_KEY = "g3tu0@_-fvhdn&p09mv)x9+x6^7q58&&r9l*k61k-m2f72j&z";
+          JWT_SECRET_KEY = "sd2k+@tt0x22_))w9wtv(h1278bc#mkd7jna5nannws(4vr^7";
+
+          DJANGO_DISABLE_CACHE = "1";
+          DEPLOYMENT_NO_SSL = "1";
+          DEPLOYMENT_ENV = "local";
+        };
+      };
+
+      # Do *NOT* do this in production!
+      services.postgresql.initialScript = pkgs.writeText "init-sql-script" ''
+        CREATE ROLE "icosa-gallery" LOGIN PASSWORD 'icosa-gallery';
+      '';
+    };
+
+  testScript =
+    { nodes, ... }:
+    let
+      port = toString nodes.machine.services.icosa-gallery.port;
+    in
+    ''
+      machine.start()
+      machine.wait_for_unit("icosa-gallery.service")
+      machine.wait_for_open_port(${port})
+      machine.succeed("curl -v http://localhost:${port} >&2")
+    '';
+}
