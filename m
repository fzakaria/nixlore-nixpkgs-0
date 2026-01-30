From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus/mqtt-exporter: add `package` option
Date: Fri, 30 Jan 2026 07:49:34 +0000
Message-ID: <485251.patch.90bdf7c4cbae@nixpkgs.nixlore.dev>
In-Reply-To: <485251@nixpkgs.nixlore.dev>
References: <485251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485251/commits/90bdf7c4cbae888687e49766197ecee4751afce9
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/monitoring/prometheus/exporters/mqtt.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mqtt.nix b/nixos/modules/services/monitoring/prometheus/exporters/mqtt.nix
index f9fbb3d323da..6029a9a4bf1c 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/mqtt.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/mqtt.nix
@@ -11,6 +11,7 @@ let
     mkIf
     mkEnableOption
     mkOption
+    mkPackageOption
     types
     ;
   cfg = config.services.prometheus.exporters.mqtt;
@@ -21,6 +22,7 @@ in
   # https://github.com/kpetremann/mqtt-exporter/tree/master?tab=readme-ov-file#configuration
   port = 9000;
   extraOpts = {
+    package = mkPackageOption pkgs "mqtt-exporter" { };
     keepFullTopic = mkEnableOption "Keep entire topic instead of the first two elements only. Usecase: Shelly 3EM";
     logLevel = mkOption {
       type = types.enum [
@@ -134,7 +136,7 @@ in
     };
     serviceConfig = {
       EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
-      ExecStart = lib.getExe pkgs.mqtt-exporter;
+      ExecStart = lib.getExe cfg.package;
     };
   };
 }
