From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/govee2mqtt: add extraArgs option
Date: Wed, 07 Oct 2026 21:33:58 +0000
Message-ID: <571509.patch.7f2f269ecac0@nixpkgs.nixlore.dev>
In-Reply-To: <571509@nixpkgs.nixlore.dev>
References: <571509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571509/commits/7f2f269ecac01adcffd99959c188cb800fef5455
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/home-automation/govee2mqtt.nix   | 24 ++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/home-automation/govee2mqtt.nix b/nixos/modules/services/home-automation/govee2mqtt.nix
index 48c676538ddf..1652be980b5d 100644
--- a/nixos/modules/services/home-automation/govee2mqtt.nix
+++ b/nixos/modules/services/home-automation/govee2mqtt.nix
@@ -2,6 +2,7 @@
   config,
   lib,
   pkgs,
+  utils,
   ...
 }:
 
@@ -37,6 +38,16 @@ in
         See upstream documentation <https://github.com/wez/govee2mqtt/blob/main/docs/CONFIG.md>.
       '';
     };
+
+    extraArgs = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [ "--http-port=9876" ];
+      description = ''
+        Extra arguments to pass to `govee serve`.
+        See {command}`govee serve --help` for available arguments.
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -63,9 +74,16 @@ in
           "GOVEE_CACHE_DIR=/var/cache/govee2mqtt"
         ];
         EnvironmentFile = cfg.environmentFile;
-        ExecStart =
-          "${lib.getExe cfg.package} serve --govee-iot-key=/var/lib/govee2mqtt/iot.key --govee-iot-cert=/var/lib/govee2mqtt/iot.cert"
-          + " --amazon-root-ca=${pkgs.cacert.unbundled}/etc/ssl/certs/Amazon_Root_CA_1:66c9fcf99bf8c0a39e2f0788a43e696365bca.crt";
+        ExecStart = utils.escapeSystemdExecArgs (
+          [
+            (lib.getExe cfg.package)
+            "serve"
+            "--govee-iot-key=/var/lib/govee2mqtt/iot.key"
+            "--govee-iot-cert=/var/lib/govee2mqtt/iot.cert"
+            "--amazon-root-ca=${pkgs.cacert.unbundled}/etc/ssl/certs/Amazon_Root_CA_1:66c9fcf99bf8c0a39e2f0788a43e696365bca.crt"
+          ]
+          ++ cfg.extraArgs
+        );
         Group = cfg.group;
         Restart = "on-failure";
         StateDirectory = "govee2mqtt";
