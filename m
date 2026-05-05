From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/traccar: add cfg.environment and cfg.package options
Date: Tue, 05 May 2026 08:23:21 +0000
Message-ID: <516776.patch.8f29bba8f783@nixpkgs.nixlore.dev>
In-Reply-To: <516776@nixpkgs.nixlore.dev>
References: <516776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516776/commits/8f29bba8f7839c5f7446a041d26300884d704dfc
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow the user to easily override the package to be used. Also add a
cfg.environment option that can be used to avoid XML string escape
shenanigans.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 nixos/modules/services/monitoring/traccar.nix | 22 +++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/traccar.nix b/nixos/modules/services/monitoring/traccar.nix
index 12622da99eb8..2738a0103607 100644
--- a/nixos/modules/services/monitoring/traccar.nix
+++ b/nixos/modules/services/monitoring/traccar.nix
@@ -42,6 +42,22 @@ in
 {
   options.services.traccar = {
     enable = lib.mkEnableOption "Traccar, an open source GPS tracking system";
+    package = lib.mkPackageOption pkgs "traccar" { };
+    environment = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
+      description = ''
+        Extra environment variables to pass to Traccar. Secrets should be passed
+        using the {option}`services.traccar.environmentFile` option instead.
+
+        See [the documentation](https://www.traccar.org/configuration-file/)
+        for more information.
+      '';
+      default = { };
+      example = {
+        CONFIG_USE_ENVIRONMENT_VARIABLES = "true";
+        DATABASE_URL = "jdbc:postgresql://localhost/traccar?socketFactory=org.newsclub.net.unix.AFUNIXSocketFactory$FactoryArg&socketFactoryArg=/run/postgresql/.s.PGSQL.5432";
+      };
+    };
     settingsFile = lib.mkOption {
       type = with lib.types; nullOr path;
       default = null;
@@ -93,6 +109,8 @@ in
         wantedBy = [ "multi-user.target" ];
         wants = [ "network-online.target" ];
 
+        inherit (cfg) environment;
+
         preStart = ''
           test -f '${configFilePath}' && rm -f '${configFilePath}'
 
@@ -107,9 +125,9 @@ in
 
         serviceConfig = {
           DynamicUser = true;
-          WorkingDirectory = "${pkgs.traccar}";
+          WorkingDirectory = "${cfg.package}";
           EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
-          ExecStart = "${lib.getExe pkgs.traccar} ${configFilePath}";
+          ExecStart = "${lib.getExe cfg.package} ${configFilePath}";
           LockPersonality = true;
           NoNewPrivileges = true;
           PrivateDevices = true;
