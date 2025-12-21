From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/activemq: add package option, add SystemD service description
Date: Sun, 21 Dec 2025 23:56:40 +0000
Message-ID: <473125.patch.5bb63c07b697@nixpkgs.nixlore.dev>
In-Reply-To: <473125@nixpkgs.nixlore.dev>
References: <473125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473125/commits/5bb63c07b6976134eb88ebe2ebd7900970e5a2a7
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/amqp/activemq/default.nix        | 27 ++++++++++---------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/amqp/activemq/default.nix b/nixos/modules/services/amqp/activemq/default.nix
index c59cd65fab5c..d2949fea84b0 100644
--- a/nixos/modules/services/amqp/activemq/default.nix
+++ b/nixos/modules/services/amqp/activemq/default.nix
@@ -15,7 +15,7 @@ let
       }
       ''
         mkdir -p $out/lib
-        source ${pkgs.activemq}/lib/classpath.env
+        source ${cfg.package}/lib/classpath.env
         export CLASSPATH
         ln -s "${./ActiveMQBroker.java}" ActiveMQBroker.java
         javac -d $out/lib ActiveMQBroker.java
@@ -26,16 +26,13 @@ in
 
   options = {
     services.activemq = {
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = ''
-          Enable the Apache ActiveMQ message broker service.
-        '';
-      };
+      enable = lib.mkEnableOption "Apache ActiveMQ message broker service";
+
+      package = lib.mkPackageOption pkgs "activemq" { };
+
       configurationDir = lib.mkOption {
-        default = "${pkgs.activemq}/conf";
-        defaultText = lib.literalExpression ''"''${pkgs.activemq}/conf"'';
+        default = "${cfg.package}/conf";
+        defaultText = lib.literalExpression ''"''${cfg.package}/conf"'';
         type = lib.types.str;
         description = ''
           The base directory for ActiveMQ's configuration.
@@ -43,6 +40,7 @@ in
           which should contain the configuration for the broker service.
         '';
       };
+
       configurationURI = lib.mkOption {
         type = lib.types.str;
         default = "xbean:activemq.xml";
@@ -54,6 +52,7 @@ in
           an activemq.xml configuration file in it.
         '';
       };
+
       baseDir = lib.mkOption {
         type = lib.types.str;
         default = "/var/activemq";
@@ -64,6 +63,7 @@ in
           this in activemq.xml.
         '';
       };
+
       javaProperties = lib.mkOption {
         type = lib.types.attrs;
         default = { };
@@ -78,7 +78,7 @@ in
             "activemq.base" = "${cfg.baseDir}";
             "activemq.data" = "${cfg.baseDir}/data";
             "activemq.conf" = "${cfg.configurationDir}";
-            "activemq.home" = "${pkgs.activemq}";
+            "activemq.home" = "${cfg.package}";
           }
           // attrs;
         description = ''
@@ -89,6 +89,7 @@ in
           given reasonable defaults.
         '';
       };
+
       extraJavaOptions = lib.mkOption {
         type = lib.types.separatedString " ";
         default = "";
@@ -111,6 +112,7 @@ in
     users.groups.activemq.gid = config.ids.gids.activemq;
 
     systemd.services.activemq_init = {
+      description = "Initialize Apache ActiveMQ Message Broker Data Directory";
       wantedBy = [ "activemq.service" ];
       partOf = [ "activemq.service" ];
       before = [ "activemq.service" ];
@@ -122,12 +124,13 @@ in
     };
 
     systemd.services.activemq = {
+      description = "Apache ActiveMQ Message Broker";
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
       path = [ pkgs.jre ];
       serviceConfig.User = "activemq";
       script = ''
-        source ${pkgs.activemq}/lib/classpath.env
+        source ${cfg.package}/lib/classpath.env
         export CLASSPATH=${activemqBroker}/lib:${cfg.configurationDir}:$CLASSPATH
         exec java \
           ${
