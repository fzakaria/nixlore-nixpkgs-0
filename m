From: "Jack Rosenberg" <github@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] nixos/traefik: fix static config file, remove envsubst, add default dynamic.dir
Date: Tue, 17 Feb 2026 21:30:40 +0000
Message-ID: <491513.patch.3852d481c7f2@nixpkgs.nixlore.dev>
In-Reply-To: <491513@nixpkgs.nixlore.dev>
References: <491513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491513/commits/3852d481c7f2f32d4b77cfd076717bf8306f04cc
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/pangolin.nix  |  1 -
 .../modules/services/web-servers/traefik.nix  | 45 ++++---------------
 2 files changed, 8 insertions(+), 38 deletions(-)

diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
index 6846d03dd9ac..2bd284a97472 100644
--- a/nixos/modules/services/networking/pangolin.nix
+++ b/nixos/modules/services/networking/pangolin.nix
@@ -429,7 +429,6 @@ in
     services.traefik = {
       enable = true;
       supplementaryGroups = [ "fossorial" ];
-      dataDir = "${cfg.dataDir}/config/traefik";
       static.settings = {
         providers.http = {
           endpoint = "http://localhost:${toString finalSettings.server.internal_port}/api/v1/traefik-config";
diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index 2f7e6611c342..21de2a2d844e 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -48,8 +48,6 @@ let
       format.generate "static_config.json" cfg.static.settings
     else
       cfg.static.file;
-
-  finalStaticFile = if cfg.useEnvSubst then "/run/traefik/config.json" else staticFile;
 in
 {
   imports = [
@@ -168,8 +166,9 @@ in
         '';
       };
       dir = mkOption {
-        default = null;
-        example = literalExpression "/var/lib/traefik/dynamic";
+        default = if cfg.dynamic.file == opt.dynamic.file.default then "/var/lib/traefik/dynamic" else null;
+        defaultText = literalExpression "if cfg.dynamic.file == opt.dynamic.file.default then '/var/lib/traefik/dynamic' else null";
+        example = literalExpression "/etc/traefik/";
         type = nullOr path;
         description = ''
           Path to the directory Traefik should watch for configuration files.
@@ -313,35 +312,9 @@ in
         ::: {.warn}
         The traefik static configuration methods (env, CLI, and file) are mutually exclusive.
         :::
-
-        Rather than setting secret values with the traefik environment variable syntax,
-        it is recommended to set arbitrary environment variables, then reference them with `$VARNAME` in e.g.
-        {option}`services.traefik.static.settings`, like so:
-        ```nix
-        {
-          services.traefik = {
-            static.settings.somesecretvalue = "$SECRETNAME";
-            useEnvSubst = true; # Necessary in order to use environment variables in the Traefik config.
-            environmentFiles = [ /path/to/file/that/defines/SECRETNAME ];
-          };
-        }
         ```
       '';
     };
-
-    useEnvSubst = mkOption {
-      default = cfg.environmentFiles != [ ];
-      defaultText = "config.services.traefik.environmentFiles != [ ]";
-      type = bool;
-      example = true;
-      description = ''
-        Whether to use `envSubst` in the `ExecStartPre` phase to augment the generated static config. See {option}`services.traefik.environmentFiles`.
-
-        ::: {.note}
-        If you use environment files with Traefik but *do not* utilise environment variables in the static config, this can safely be disabled to reduce startup time.
-        :::
-      '';
-    };
   };
 
   config = mkIf cfg.enable {
@@ -388,8 +361,7 @@ in
         '';
       }
       {
-        assertion =
-          cfg.dynamic.files != opt.dynamic.files.default -> cfg.dynamic.dir != opt.dynamic.dir.default;
+        assertion = cfg.dynamic.files != opt.dynamic.files.default -> cfg.dynamic.dir != null;
         message = ''
           'services.traefik.dynamic.files' requires the dynamic file provider to be set
           to a directory. Please set a path for 'services.traefik.dynamic.dir'.
@@ -436,10 +408,10 @@ in
         "custom-migrated".settings = cfg.dynamic.settings;
       };
       static.settings =
-        mkIf (cfg.dynamic.dir != opt.dynamic.dir.default || cfg.dynamic.file != opt.dynamic.file.default)
+        mkIf (cfg.dynamic.dir != null || cfg.dynamic.file != opt.dynamic.file.default)
           {
             providers.file = {
-              directory = mkIf (cfg.dynamic.dir != opt.dynamic.dir.default) cfg.dynamic.dir;
+              directory = mkIf (cfg.dynamic.dir != null) cfg.dynamic.dir;
               filename = mkIf (cfg.dynamic.file != opt.dynamic.file.default) cfg.dynamic.file;
               watch = mkDefault true;
             };
@@ -453,11 +425,10 @@ in
       wantedBy = [ "multi-user.target" ];
       startLimitIntervalSec = 86400;
       startLimitBurst = 5;
+      unitConfig.Documentation = "https://doc.traefik.io/traefik/";
       serviceConfig = {
-        Documentation = "https://doc.traefik.io/traefik/";
         EnvironmentFile = cfg.environmentFiles;
-        ExecStartPre = optional cfg.useEnvSubst "${getExe pkgs.envsubst} -i '${staticFile}' > '${finalStaticFile}'";
-        ExecStart = "${getExe cfg.package} --configfile=${finalStaticFile}";
+        ExecStart = "${getExe cfg.package} --configfile=${staticFile}";
         Type = "notify";
         User = cfg.user;
         Group = cfg.group;
