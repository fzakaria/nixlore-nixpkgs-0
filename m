From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zwave-js-ui: fix OTA updates
Date: Sun, 20 Sep 2026 17:36:02 +0000
Message-ID: <565292.patch.f7611e4a9509@nixpkgs.nixlore.dev>
In-Reply-To: <565292@nixpkgs.nixlore.dev>
References: <565292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565292/commits/f7611e4a9509ebe7982069baedc84eed337e6705
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OTA updates failed with code ZW0261.
This failure occurred for two reasons:

1. DNS was not working with systemd hardening
2. Node could not resolve the SSL certificate
---
 .../services/home-automation/zwave-js-ui.nix    | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/home-automation/zwave-js-ui.nix b/nixos/modules/services/home-automation/zwave-js-ui.nix
index ea78ce0df428..d130768ce220 100644
--- a/nixos/modules/services/home-automation/zwave-js-ui.nix
+++ b/nixos/modules/services/home-automation/zwave-js-ui.nix
@@ -57,6 +57,12 @@ in
             visible = false;
             readOnly = true;
           };
+
+          NODE_EXTRA_CA_CERTS = mkOption {
+            default = config.security.pki.caBundle;
+            visible = false;
+            readOnly = true;
+          };
         };
       };
 
@@ -75,13 +81,22 @@ in
     systemd.services.zwave-js-ui = {
       environment = cfg.settings;
       wantedBy = [ "multi-user.target" ];
+      after = lib.optionals config.services.resolved.enable [ "systemd-resolved.service" ];
+      wants = lib.optionals config.services.resolved.enable [ "systemd-resolved.service" ];
       serviceConfig = {
         ExecStart = getExe cfg.package;
         RuntimeDirectory = "zwave-js-ui";
         StateDirectory = "zwave-js-ui";
         RootDirectory = "%t/zwave-js-ui";
         BindReadOnlyPaths = [
-          "/nix/store"
+          builtins.storeDir
+          "-/etc/hosts"
+          "-/etc/nsswitch.conf"
+          "-/etc/resolv.conf"
+        ]
+        ++ lib.optionals config.services.resolved.enable [
+          "/run/systemd/resolve/stub-resolv.conf"
+          "/run/systemd/resolve/resolv.conf"
         ];
         DeviceAllow = [ cfg.serialPort ];
         DynamicUser = true;
