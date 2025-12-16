From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] writers.writeNginxConfig: support passing args to gixy
Date: Tue, 16 Dec 2025 21:41:40 +0000
Message-ID: <471466.patch.d7b03a8e8829@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466/commits/d7b03a8e882981991035118c05cb122f5ba035c5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables full access to pass arbitrary args from the module to the
gixy used for checking the resulting nginx configuration.
---
 .../services/web-servers/nginx/default.nix    | 48 +++++++++++++++++--
 pkgs/build-support/writers/scripts.nix        |  7 ++-
 2 files changed, 50 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 9bef1b87b5bb..11bb2383982d 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -187,7 +187,18 @@ let
   '';
 
   configFile =
-    (if cfg.validateConfigFile then pkgs.writers.writeNginxConfig else pkgs.writeText) "nginx.conf"
+    (
+      if cfg.checkConfig.enable then
+        (pkgs.writers.writeNginxConfig (
+          {
+            skips = lib.concatStringsSep "," cfg.checkConfig.skips;
+          }
+          // cfg.checkConfig.extraArgs
+        ))
+      else
+        pkgs.writeText
+    )
+      "nginx.conf"
       ''
         ${cfg.prependConfig}
 
@@ -1415,8 +1426,35 @@ in
         '';
         description = "Declarative vhost config";
       };
-      validateConfigFile = lib.mkEnableOption "validating configuration with pkgs.writeNginxConfig" // {
-        default = true;
+
+      checkConfig = {
+        enable = lib.mkEnableOption "check the resulting config with gixy" // {
+          default = true;
+        };
+
+        skips = lib.mkOption {
+          type = types.listOf types.str;
+          default = [ ];
+          example = [ "version_disclosure" ];
+          description = ''
+            List of gixy checks to skip.
+
+            Check {command}`gixy --help` for available plugins.
+          '';
+        };
+
+        extraArgs = lib.mkOption {
+          type = types.attrs;
+          default = { };
+          example = {
+            debug = true;
+          };
+          description = ''
+            Extra arguments passed to gixy.
+
+            Check {command}`gixy --help` for possible flags.
+          '';
+        };
       };
     };
   };
@@ -1463,6 +1501,10 @@ in
       `services.nginx.experimentalZstdSettings` which adds the same configuration as the
       removed option.
     '')
+    (mkRenamedOptionModule
+      [ "services" "nginx" "validateConfigFile" ]
+      [ "services" "nginx" "checkConfig" "enable" ]
+    )
   ];
 
   config = mkIf cfg.enable {
diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 7e2811d8e0e9..9a671437e5c4 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -1127,7 +1127,7 @@ rec {
   writeJSBin = name: writeJS "/bin/${name}";
 
   writeNginxConfig =
-    name: text:
+    gixyArgs: name: text:
     pkgs.runCommandLocal name
       {
         inherit text;
@@ -1140,7 +1140,10 @@ rec {
       ''
         printf "%s" "$text" | nginxfmt --max-empty-lines 0 - > $out
         sed -i 's/ ;/;/g' $out
-        gixy $out || (echo "\n\nThis can be caused by combining multiple incompatible services on the same hostname.\n\nFull merged config:\n\n"; cat $out; exit 1)
+        echo "gixy flags: ${lib.cli.toCommandLineShellGNU { } gixyArgs}"
+        gixy ${
+          lib.cli.toCommandLineShellGNU { } gixyArgs
+        } $out || (echo "\n\nThis can be caused by combining multiple incompatible services on the same hostname.\n\nFull merged config:\n\n"; cat $out; exit 1)
       '';
 
   /**
