From: "Boris Ralichkov" <git@ralichkov.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/glance: add `configFile` option
Date: Wed, 24 Dec 2025 20:23:29 +0000
Message-ID: <473922.patch.5f593153dce6@nixpkgs.nixlore.dev>
In-Reply-To: <473922@nixpkgs.nixlore.dev>
References: <473922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473922/commits/5f593153dce64c1c5dea21fb079d9a2a7e9f7696
X-GitHub-Login: ralichkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduces the `configFile` option to use an external configuration
file instead of constructing one from `settings`.
---
 nixos/modules/services/web-apps/glance.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/glance.nix b/nixos/modules/services/web-apps/glance.nix
index 016fb9f7d993..86d5d5ece9a0 100644
--- a/nixos/modules/services/web-apps/glance.nix
+++ b/nixos/modules/services/web-apps/glance.nix
@@ -18,7 +18,7 @@ let
     ;
 
   settingsFormat = pkgs.formats.yaml { };
-  settingsFile = "/run/glance/glance.yaml";
+  settingsFile = if cfg.configFile != null then cfg.configFile else "/run/glance/glance.yaml";
 in
 {
   options.services.glance = {
@@ -99,6 +99,16 @@ in
       '';
     };
 
+    configFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      example = lib.literalExpression "./glance.yaml";
+      description = ''
+        Path to a YAML configuration file for Glance.
+        If set, `services.glance.settings` will be ignored.
+      '';
+    };
+
     environmentFile = mkOption {
       type = types.nullOr types.path;
       description =
@@ -172,13 +182,14 @@ in
       ];
 
       serviceConfig = {
-        ExecStartPre =
+        ExecStartPre = lib.optionalString (cfg.configFile == null) (
           # Use "+" to run as root because the secrets may not be accessible to glance
           "+"
           + pkgs.writeShellScript "glance-start-pre" ''
             ${utils.genJqSecretsReplacementSnippet cfg.settings settingsFile}
             chown $USER ${settingsFile}
-          '';
+          ''
+        );
         ExecStart = "${getExe cfg.package} --config ${settingsFile}";
         Restart = "on-failure";
         WorkingDirectory = "/var/lib/glance";
