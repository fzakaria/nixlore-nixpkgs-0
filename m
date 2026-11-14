From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/wg-access-server: drop
Date: Sat, 14 Nov 2026 19:47:11 +0000
Message-ID: <588317.patch.325ad579acec@nixpkgs.nixlore.dev>
In-Reply-To: <588317@nixpkgs.nixlore.dev>
References: <588317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588317/commits/325ad579acec3f13691efc6cb09f98681ad2ca70
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2411.section.md   |   2 +-
 nixos/modules/module-list.nix                 |   1 -
 nixos/modules/rename.nix                      |   4 +
 .../services/networking/wg-access-server.nix  | 147 ------------------
 nixos/tests/all-tests.nix                     |   1 -
 nixos/tests/wg-access-server.nix              |  34 ----
 6 files changed, 5 insertions(+), 184 deletions(-)
 delete mode 100644 nixos/modules/services/networking/wg-access-server.nix
 delete mode 100644 nixos/tests/wg-access-server.nix

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index b96e012b72f2..eb5649c3da4f 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -161,7 +161,7 @@
 
 - [Collabora Online](https://www.collaboraonline.com/), a collaborative online office suite based on LibreOffice technology. Available as [services.collabora-online](options.html#opt-services.collabora-online.enable).
 
-- [wg-access-server](https://github.com/freifunkMUC/wg-access-server/), an all-in-one WireGuard VPN solution with a WebUI for connecting devices. Available as [services.wg-access-server](#opt-services.wg-access-server.enable).
+- [wg-access-server](https://github.com/freifunkMUC/wg-access-server/), an all-in-one WireGuard VPN solution with a WebUI for connecting devices. Available as `services.wg-access-server`.
 
 - [Pingvin Share](https://github.com/stonith404/pingvin-share), a self-hosted file sharing platform and an alternative for WeTransfer. Available as `services.pingvin-share`.
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e6054cb5673f..af0460b57701 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1521,7 +1521,6 @@
   ./services/networking/vwifi.nix
   ./services/networking/webhook.nix
   ./services/networking/websockify.nix
-  ./services/networking/wg-access-server.nix
   ./services/networking/wg-netmanager.nix
   ./services/networking/wg-quick.nix
   ./services/networking/wgautomesh.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 84868ce46ce1..a6beb6998bb2 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -419,6 +419,10 @@ in
       "services"
       "winstone"
     ] "The corresponding package was removed from nixpkgs.")
+    (mkRemovedOptionModule [
+      "services"
+      "wg-access-server"
+    ] "The corresponding package was removed from nixpkgs.")
     (mkRemovedOptionModule [ "services" "xserver" "displayManager" "auto" ] ''
       The services.xserver.displayManager.auto module has been removed
       because it was only intended for use in internal NixOS tests, and gave the
diff --git a/nixos/modules/services/networking/wg-access-server.nix b/nixos/modules/services/networking/wg-access-server.nix
deleted file mode 100644
index 0b26c7f5e5ba..000000000000
--- a/nixos/modules/services/networking/wg-access-server.nix
+++ /dev/null
@@ -1,147 +0,0 @@
-{
-  config,
-  pkgs,
-  lib,
-  ...
-}:
-let
-  inherit (lib)
-    mkEnableOption
-    mkPackageOption
-    mkOption
-    types
-    ;
-
-  cfg = config.services.wg-access-server;
-
-  settingsFormat = pkgs.formats.yaml { };
-  configFile = settingsFormat.generate "config.yaml" cfg.settings;
-in
-{
-
-  options.services.wg-access-server = {
-    enable = mkEnableOption "wg-access-server";
-
-    package = mkPackageOption pkgs "wg-access-server" { };
-
-    settings = mkOption {
-      type = lib.types.submodule {
-        freeformType = settingsFormat.type;
-        options = {
-          dns.enabled = mkOption {
-            type = types.bool;
-            default = true;
-            description = ''
-              Enable/disable the embedded DNS proxy server.
-              This is enabled by default and allows VPN clients to avoid DNS leaks by sending all DNS requests to wg-access-server itself.
-            '';
-          };
-          storage = mkOption {
-            type = types.str;
-            default = "sqlite3://db.sqlite";
-            description = "A storage backend connection string. See [storage docs](https://www.freie-netze.org/wg-access-server/3-storage/)";
-          };
-        };
-      };
-      description = "See <https://www.freie-netze.org/wg-access-server/2-configuration/> for possible options";
-    };
-
-    secretsFile = mkOption {
-      type = types.path;
-      description = ''
-        yaml file containing all secrets. this needs to be in the same structure as the configuration.
-
-        This must to contain the admin password and wireguard private key.
-        As well as the secrets for your auth backend.
-
-        Example:
-        ```yaml
-        adminPassword: <admin password>
-        wireguard:
-          privateKey: <wireguard private key>
-        auth:
-          oidc:
-            clientSecret: <client secret>
-        ```
-      '';
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    assertions =
-      map
-        (attrPath: {
-          assertion = !lib.hasAttrByPath attrPath config.services.wg-access-server.settings;
-          message = ''
-            {option}`services.wg-access-server.settings.${lib.concatStringsSep "." attrPath}` must definded
-            in {option}`services.wg-access-server.secretsFile`.
-          '';
-        })
-        [
-          [ "adminPassword" ]
-          [
-            "wireguard"
-            "privateKey"
-          ]
-          [
-            "auth"
-            "sessionStore"
-          ]
-          [
-            "auth"
-            "oidc"
-            "clientSecret"
-          ]
-          [
-            "auth"
-            "gitlab"
-            "clientSecret"
-          ]
-        ];
-
-    boot.kernel.sysctl = {
-      "net.ipv4.conf.all.forwarding" = "1";
-      "net.ipv6.conf.all.forwarding" = "1";
-    };
-
-    systemd.services.wg-access-server = {
-      description = "WG access server";
-      wantedBy = [ "multi-user.target" ];
-      requires = [ "network-online.target" ];
-      after = [ "network-online.target" ];
-
-      path = with pkgs; [
-        iptables
-      ];
-
-      serviceConfig =
-        let
-          capabilities = [
-            "CAP_NET_ADMIN"
-          ]
-          ++ lib.optional cfg.settings.dns.enabled "CAP_NET_BIND_SERVICE";
-        in
-        {
-          WorkingDirectory = "/var/lib/wg-access-server";
-          StateDirectory = "wg-access-server";
-
-          LoadCredential = [
-            "SECRETS_FILE:${cfg.secretsFile}"
-          ];
-
-          # merge secrets into main config
-          ExecStartPre = [
-            "${lib.getExe' pkgs.coreutils "install"} '${configFile}' \"\${STATE_DIRECTORY}\"/config.yml"
-            "${lib.getExe pkgs.yq-go} eval-all 'select(fileIndex == 0) * select(fileIndex == 1)' \"\${STATE_DIRECTORY}\"/config.yml --inplace \"\${CREDENTIALS_DIRECTORY}\"/SECRETS_FILE"
-          ];
-
-          ExecStart = "${lib.getExe cfg.package} serve --config \"\${STATE_DIRECTORY}\"/config.yml";
-
-          # Hardening
-          DynamicUser = true;
-          AmbientCapabilities = capabilities;
-          CapabilityBoundingSet = capabilities;
-        };
-    };
-  };
-}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5f9d855cc42f..4cd4d743370f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2020,7 +2020,6 @@ in
   watt = runTest ./watt.nix;
   webhook = runTest ./webhook.nix;
   weblate = runTest ./web-apps/weblate.nix;
-  wg-access-server = runTest ./wg-access-server.nix;
   whisparr_2 = runTest {
     imports = [ ./whisparr.nix ];
     _module.args.getPackage = pkgs: pkgs.whisparr_2;
diff --git a/nixos/tests/wg-access-server.nix b/nixos/tests/wg-access-server.nix
deleted file mode 100644
index cfd2c748ec1b..000000000000
--- a/nixos/tests/wg-access-server.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  pkgs,
-  lib,
-  kernelPackages ? null,
-  ...
-}:
-{
-  name = "wg-access-server";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ xanderio ];
-  };
-
-  nodes = {
-    server = {
-      services.wg-access-server = {
-        enable = true;
-        settings = {
-          adminUsername = "admin";
-        };
-        secretsFile = (
-          pkgs.writers.writeYAML "secrets.yaml" {
-            adminPassword = "hunter2";
-          }
-        );
-      };
-    };
-  };
-
-  testScript = ''
-    start_all()
-
-    server.wait_for_unit("wg-access-server.service")
-  '';
-}
