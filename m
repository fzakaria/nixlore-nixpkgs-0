From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/traccar: add cfg.environment and cfg.package options
Date: Sat, 14 Nov 2026 19:07:40 +0000
Message-ID: <588307.patch.169271b35d18@nixpkgs.nixlore.dev>
In-Reply-To: <588307@nixpkgs.nixlore.dev>
References: <588307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588307/commits/169271b35d18873944b27e8332fe3f7953dbf0d2
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow the user to easily override the package to be used. Also add a
cfg.environment option that can be used to avoid XML string escape
shenanigans.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
(cherry picked from commit 8f29bba8f7839c5f7446a041d26300884d704dfc)
---
 nixos/modules/services/monitoring/traccar.nix | 22 +++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/traccar.nix b/nixos/modules/services/monitoring/traccar.nix
index e1e73dc93e02..21f297a43b1d 100644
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
