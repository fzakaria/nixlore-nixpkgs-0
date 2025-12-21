From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/activemq: pin to jdk17 (JDK 21 not officially supported)
Date: Sun, 21 Dec 2025 23:56:41 +0000
Message-ID: <473125.patch.785a8bcaaa9f@nixpkgs.nixlore.dev>
In-Reply-To: <473125@nixpkgs.nixlore.dev>
References: <473125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473125/commits/785a8bcaaa9fb97da097c8b8e7e0c01f67f07a41
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/amqp/activemq/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/amqp/activemq/default.nix b/nixos/modules/services/amqp/activemq/default.nix
index d2949fea84b0..b8dc7cd15c5e 100644
--- a/nixos/modules/services/amqp/activemq/default.nix
+++ b/nixos/modules/services/amqp/activemq/default.nix
@@ -11,7 +11,7 @@ let
   activemqBroker =
     pkgs.runCommand "activemq-broker"
       {
-        nativeBuildInputs = [ pkgs.jdk ];
+        nativeBuildInputs = [ cfg.jdk ];
       }
       ''
         mkdir -p $out/lib
@@ -30,6 +30,10 @@ in
 
       package = lib.mkPackageOption pkgs "activemq" { };
 
+      jdk = lib.mkPackageOption pkgs "JDK" {
+        default = "jdk17_headless";
+      };
+
       configurationDir = lib.mkOption {
         default = "${cfg.package}/conf";
         defaultText = lib.literalExpression ''"''${cfg.package}/conf"'';
@@ -127,7 +131,7 @@ in
       description = "Apache ActiveMQ Message Broker";
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
-      path = [ pkgs.jre ];
+      path = [ cfg.jdk ];
       serviceConfig.User = "activemq";
       script = ''
         source ${cfg.package}/lib/classpath.env
