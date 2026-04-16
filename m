From: "den.aspects.pol" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/honk: drop
Date: Thu, 16 Apr 2026 09:17:54 +0000
Message-ID: <510538.patch.1dd8cb059a5d@nixpkgs.nixlore.dev>
In-Reply-To: <510538@nixpkgs.nixlore.dev>
References: <510538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510538/commits/1dd8cb059a5d45b637bcccb91983b89458fc6941
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json               |  11 +-
 .../manual/release-notes/rl-2311.section.md   |   5 +-
 .../manual/release-notes/rl-2605.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 -
 nixos/modules/rename.nix                      |   4 +
 nixos/modules/services/web-apps/honk.md       |  23 ---
 nixos/modules/services/web-apps/honk.nix      | 158 ------------------
 nixos/tests/all-tests.nix                     |   1 -
 nixos/tests/honk.nix                          |  34 ----
 9 files changed, 13 insertions(+), 226 deletions(-)
 delete mode 100644 nixos/modules/services/web-apps/honk.md
 delete mode 100644 nixos/modules/services/web-apps/honk.nix
 delete mode 100644 nixos/tests/honk.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index c6cd7d8c5158..57c6a731ac68 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1087,12 +1087,6 @@
   "module-services-jitsi-configuration": [
     "index.html#module-services-jitsi-configuration"
   ],
-  "module-services-honk": [
-    "index.html#module-services-honk"
-  ],
-  "module-services-honk-basic-usage": [
-    "index.html#module-services-honk-basic-usage"
-  ],
   "module-services-hatsu": [
     "index.html#module-services-hatsu"
   ],
@@ -2952,5 +2946,10 @@
   ],
   "ch-reference": [
     "index.html#ch-reference"
+  ],
+  "sec-release-26.05-incompatibilities-services-honk-removed": [
+    "release-notes.html#sec-release-26.05-incompatibilities-services-honk-removed",
+    "index.html#module-services-honk",
+    "index.html#module-services-honk-basic-usage"
   ]
 }
diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 6a6a9b668a85..4d80b16a63d6 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -1044,9 +1044,8 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
   wrapper around Z-Wave JS to access it via a WebSocket. Available as
   [services.zwave-js](#opt-services.zwave-js.enable).
 
-- [Honk](https://humungus.tedunangst.com/r/honk), a complete ActivityPub server
-  with minimal setup and support costs. Available as
-  [services.honk](#opt-services.honk.enable).
+- Honk, a complete ActivityPub server with minimal setup and support costs.
+  Available as services.honk.
 
 - [ferretdb](https://www.ferretdb.io/), an open-source proxy, converting the
   MongoDB 6.0+ wire protocol queries to PostgreSQL or SQLite. Available as
diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index d811f1f8e786..7552ce53787e 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -416,6 +416,8 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
 
 - `programs.benchexec.enable = true` no longer sets `programs.pqos-wrapper.enable = true` as the corresponding module has been deleted.
 
+- []{#sec-release-26.05-incompatibilities-services-honk-removed} `services.honk` has been removed due to lack of maintenance upstream, and source repository is now no longer existing.
+
 ## Other Notable Changes {#sec-release-26.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7fb0c1e79616..0abaea5c229e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1741,7 +1741,6 @@
   ./services/web-apps/hledger-web.nix
   ./services/web-apps/homebox.nix
   ./services/web-apps/homer.nix
-  ./services/web-apps/honk.nix
   ./services/web-apps/icingaweb2/icingaweb2.nix
   ./services/web-apps/icingaweb2/module-monitoring.nix
   ./services/web-apps/ifm.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 458ff1f7d407..bc5b0fdf23d5 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -242,6 +242,10 @@ in
       ]
       "The grafana-agent module has been removed. Consider migrating to `grafana-alloy` (`services.alloy.enable`). See <https://grafana.com/docs/alloy/latest/set-up/migrate/>"
     )
+    (mkRemovedOptionModule [
+      "services"
+      "honk"
+    ] "The honk module has been removed.")
     (mkRemovedOptionModule
       [
         "services"
diff --git a/nixos/modules/services/web-apps/honk.md b/nixos/modules/services/web-apps/honk.md
deleted file mode 100644
index f34085f7dc52..000000000000
--- a/nixos/modules/services/web-apps/honk.md
+++ /dev/null
@@ -1,23 +0,0 @@
-# Honk {#module-services-honk}
-
-With Honk on NixOS you can quickly configure a complete ActivityPub server with
-minimal setup and support costs.
-
-## Basic usage {#module-services-honk-basic-usage}
-
-A minimal configuration looks like this:
-
-```nix
-{
-  services.honk = {
-    enable = true;
-    host = "0.0.0.0";
-    port = 8080;
-    username = "username";
-    passwordFile = "/etc/honk/password.txt";
-    servername = "honk.example.com";
-  };
-
-  networking.firewall.allowedTCPPorts = [ 8080 ];
-}
-```
diff --git a/nixos/modules/services/web-apps/honk.nix b/nixos/modules/services/web-apps/honk.nix
deleted file mode 100644
index 54abe58e708e..000000000000
--- a/nixos/modules/services/web-apps/honk.nix
+++ /dev/null
@@ -1,158 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  cfg = config.services.honk;
-
-  honk-initdb-script =
-    cfg:
-    pkgs.writeShellApplication {
-      name = "honk-initdb-script";
-
-      runtimeInputs = with pkgs; [ coreutils ];
-
-      text = ''
-        PW=$(cat "$CREDENTIALS_DIRECTORY/honk_passwordFile")
-
-        echo -e "${cfg.username}\n''$PW\n${cfg.host}:${toString cfg.port}\n${cfg.servername}" | ${lib.getExe cfg.package} -datadir "$STATE_DIRECTORY" init
-      '';
-    };
-in
-{
-  options = {
-    services.honk = {
-      enable = lib.mkEnableOption "the Honk server";
-      package = lib.mkPackageOption pkgs "honk" { };
-
-      host = lib.mkOption {
-        default = "127.0.0.1";
-        description = ''
-          The host name or IP address the server should listen to.
-        '';
-        type = lib.types.str;
-      };
-
-      port = lib.mkOption {
-        default = 8080;
-        description = ''
-          The port the server should listen to.
-        '';
-        type = lib.types.port;
-      };
-
-      username = lib.mkOption {
-        description = ''
-          The admin account username.
-        '';
-        type = lib.types.str;
-      };
-
-      passwordFile = lib.mkOption {
-        description = ''
-          Password for admin account.
-          NOTE: Should be string not a store path, to prevent the password from being world readable
-        '';
-        type = lib.types.path;
-      };
-
-      servername = lib.mkOption {
-        description = ''
-          The server name.
-        '';
-        type = lib.types.str;
-      };
-
-      extraJS = lib.mkOption {
-        default = null;
-        description = ''
-          An extra JavaScript file to be loaded by the client.
-        '';
-        type = lib.types.nullOr lib.types.path;
-      };
-
-      extraCSS = lib.mkOption {
-        default = null;
-        description = ''
-          An extra CSS file to be loaded by the client.
-        '';
-        type = lib.types.nullOr lib.types.path;
-      };
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    assertions = [
-      {
-        assertion = cfg.username or "" != "";
-        message = ''
-          You have to define a username for Honk (`services.honk.username`).
-        '';
-      }
-      {
-        assertion = cfg.servername or "" != "";
-        message = ''
-          You have to define a servername for Honk (`services.honk.servername`).
-        '';
-      }
-    ];
-
-    systemd.services.honk-initdb = {
-      description = "Honk server database setup";
-      requiredBy = [ "honk.service" ];
-      before = [ "honk.service" ];
-
-      serviceConfig = {
-        LoadCredential = [
-          "honk_passwordFile:${cfg.passwordFile}"
-        ];
-        Type = "oneshot";
-        StateDirectory = "honk";
-        DynamicUser = true;
-        RemainAfterExit = true;
-        ExecStart = lib.getExe (honk-initdb-script cfg);
-        PrivateTmp = true;
-      };
-
-      unitConfig = {
-        ConditionPathExists = [
-          # Skip this service if the database already exists
-          "!%S/honk/honk.db"
-        ];
-      };
-    };
-
-    systemd.services.honk = {
-      description = "Honk server";
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
-      bindsTo = [ "honk-initdb.service" ];
-      preStart = ''
-        mkdir -p $STATE_DIRECTORY/views
-        ${lib.optionalString (cfg.extraJS != null) "ln -fs ${cfg.extraJS} $STATE_DIRECTORY/views/local.js"}
-        ${lib.optionalString (
-          cfg.extraCSS != null
-        ) "ln -fs ${cfg.extraCSS} $STATE_DIRECTORY/views/local.css"}
-        ${lib.getExe cfg.package} -datadir $STATE_DIRECTORY -viewdir ${cfg.package}/share/honk backup $STATE_DIRECTORY/backup
-        ${lib.getExe cfg.package} -datadir $STATE_DIRECTORY -viewdir ${cfg.package}/share/honk upgrade
-        ${lib.getExe cfg.package} -datadir $STATE_DIRECTORY -viewdir ${cfg.package}/share/honk cleanup
-      '';
-      serviceConfig = {
-        ExecStart = ''
-          ${lib.getExe cfg.package} -datadir $STATE_DIRECTORY -viewdir ${cfg.package}/share/honk
-        '';
-        StateDirectory = "honk";
-        DynamicUser = true;
-        PrivateTmp = "yes";
-        Restart = "on-failure";
-      };
-    };
-  };
-
-  meta = {
-    maintainers = [ ];
-    doc = ./honk.md;
-  };
-}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 386dc9914b98..b834c97fe953 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -874,7 +874,6 @@ in
   homebridge = runTest ./homebridge.nix;
   homepage-dashboard = runTest ./homepage-dashboard.nix;
   homer = handleTest ./homer { };
-  honk = runTest ./honk.nix;
   hoogle = runTest ./hoogle.nix;
   hostname = import ./hostname.nix {
     inherit pkgs runTest;
diff --git a/nixos/tests/honk.nix b/nixos/tests/honk.nix
deleted file mode 100644
index c455fff8ecfd..000000000000
--- a/nixos/tests/honk.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib, ... }:
-
-{
-  name = "honk-server";
-
-  nodes = {
-    machine =
-      { pkgs, ... }:
-      {
-        services.honk = {
-          enable = true;
-          host = "0.0.0.0";
-          port = 8080;
-          username = "username";
-          passwordFile = "${pkgs.writeText "honk-password" "secure"}";
-          servername = "servername";
-        };
-      };
-  };
-
-  testScript = ''
-    machine.start()
-    machine.wait_for_unit("honk.service")
-    machine.wait_for_open_port(8080)
-
-    machine.stop_job("honk")
-    machine.wait_for_closed_port(8080)
-
-    machine.start_job("honk")
-    machine.wait_for_open_port(8080)
-  '';
-
-  meta.maintainers = [ ];
-}
