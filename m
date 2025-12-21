From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/activemq: fix failing activemq service
Date: Sun, 21 Dec 2025 23:56:43 +0000
Message-ID: <473125.patch.fa71e52f8d05@nixpkgs.nixlore.dev>
In-Reply-To: <473125@nixpkgs.nixlore.dev>
References: <473125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473125/commits/fa71e52f8d05a5c23a270d30d57644e7deca8c08
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Set `jolokia.conf` properties to point to `jolokia-access.xml` file in
  the configuration directory.

* Update `extraJavaOptions` example to add `-Djava.security.auth.login.config`
  required to enable ActiveMQ admin interface authentication
---
 nixos/modules/services/amqp/activemq/default.nix | 15 ++++++++++-----
 nixos/tests/activemq.nix                         |  5 ++++-
 2 files changed, 14 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/amqp/activemq/default.nix b/nixos/modules/services/amqp/activemq/default.nix
index ba0758302e4f..9e2dbca770c6 100644
--- a/nixos/modules/services/amqp/activemq/default.nix
+++ b/nixos/modules/services/amqp/activemq/default.nix
@@ -83,6 +83,7 @@ in
             "activemq.data" = "${cfg.baseDir}/data";
             "activemq.conf" = "${cfg.configurationDir}";
             "activemq.home" = "${cfg.package}";
+            "jolokia.conf" = "file:${cfg.configurationDir}/jolokia-access.xml";
           }
           // attrs;
         description = ''
@@ -97,11 +98,15 @@ in
       extraJavaOptions = lib.mkOption {
         type = lib.types.listOf lib.types.str;
         default = [ ];
-        example = [
-          "-Xmx2G"
-          "-Xms2G"
-          "-XX:MaxPermSize=512M"
-        ];
+        example = lib.literalExpression ''
+          [
+            "-Xmx2G"
+            "-Xms2G"
+            "-XX:MaxPermSize=512M"
+            "-Djava.util.logging.config.file=''${cfg.configurationDir}/logging.properties"
+            "-Djava.security.auth.login.config=''${cfg.configurationDir}/login.config"
+          ]
+        '';
         description = ''
           Add extra options here that you want to be sent to the
           Java runtime when the broker service is started.
diff --git a/nixos/tests/activemq.nix b/nixos/tests/activemq.nix
index 701f21c4254f..32655aa32b8f 100644
--- a/nixos/tests/activemq.nix
+++ b/nixos/tests/activemq.nix
@@ -5,11 +5,14 @@
   meta.maintainers = [ lib.maintainers.anthonyroussel ];
 
   nodes.machine =
-    { pkgs, ... }:
+    { pkgs, config, ... }:
     {
       services.activemq = {
         enable = true;
         package = pkgs.activemq;
+        extraJavaOptions = [
+          "-Djava.security.auth.login.config=${config.services.activemq.configurationDir}/login.config"
+        ];
       };
     };
 
