From: "Pedro Alves" <pta2002@pta2002.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/autobrr: replace sessionSecret with environmentFile
Date: Wed, 25 Mar 2026 11:39:28 +0000
Message-ID: <503341.patch.0d5d8ed94cf4@nixpkgs.nixlore.dev>
In-Reply-To: <503341@nixpkgs.nixlore.dev>
References: <503341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503341/commits/0d5d8ed94cf4609df6800103a52c9d9a535f4084
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dasel package, which was being used to load the session secret into
the config file, had major changes in the interface on v3. This meant
that this service has been broken since #494240 got merged.

To fix this, rather than adapt the parameters to the new version, make
it even more configurable by using an environmentFile to specify these
configuration options, rather than use dasel to patch the config file
just for the session secret.

This is also more flexible, since it allows setting other options such
as the OIDC secrets with the environment, rather than just the session
secret.
---
 nixos/modules/services/misc/autobrr.nix | 34 ++++++++++++++++++-------
 nixos/tests/autobrr.nix                 |  2 +-
 2 files changed, 26 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/misc/autobrr.nix b/nixos/modules/services/misc/autobrr.nix
index 9ea4cef85ac5..65cc3aa95134 100644
--- a/nixos/modules/services/misc/autobrr.nix
+++ b/nixos/modules/services/misc/autobrr.nix
@@ -8,10 +8,18 @@
 let
   cfg = config.services.autobrr;
   configFormat = pkgs.formats.toml { };
-  configTemplate = configFormat.generate "autobrr.toml" cfg.settings;
-  templaterCmd = ''${lib.getExe pkgs.dasel} put -f '${configTemplate}' -v "$(${config.systemd.package}/bin/systemd-creds cat sessionSecret)" -o %S/autobrr/config.toml "sessionSecret"'';
+  configFile = configFormat.generate "autobrr.toml" cfg.settings;
 in
 {
+  imports = [
+    (lib.mkRemovedOptionModule [ "services" "autobrr" "secretFile" ] ''
+      The services.autobrr.secretFile option has been removed.
+      Instead, please provide this secret by setting the
+      AUTOBRR__SESSION_SECRET environment variable using
+      services.autobrr.environmentFile.
+    '')
+  ];
+
   options = {
     services.autobrr = {
       enable = lib.mkEnableOption "Autobrr";
@@ -22,9 +30,17 @@ in
         description = "Open ports in the firewall for the Autobrr web interface.";
       };
 
-      secretFile = lib.mkOption {
-        type = lib.types.path;
-        description = "File containing the session secret for the Autobrr web interface.";
+      environmentFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        description = ''
+          Environment file to be passed to the systemd service. Useful for
+          passing secrets to the service.
+
+          Refer to
+          <https://autobrr.com/installation/docker#environment-variables> for a
+          list of environment variables.
+        '';
       };
 
       settings = lib.mkOption {
@@ -57,7 +73,8 @@ in
           Session secrets should not be passed via settings, as
           these are stored in the world-readable nix store.
 
-          Use the secretFile option instead.'';
+          Use the environmentFile option to set the AUTOBRR__SESSION_SECRET
+          variable instead.'';
       }
     ];
 
@@ -73,11 +90,10 @@ in
       serviceConfig = {
         Type = "simple";
         DynamicUser = true;
-        LoadCredential = "sessionSecret:${cfg.secretFile}";
         StateDirectory = "autobrr";
-        ExecStartPre = "${lib.getExe pkgs.bash} -c '${templaterCmd}'";
-        ExecStart = "${lib.getExe cfg.package} --config %S/autobrr";
+        ExecStart = "${lib.getExe cfg.package} --config ${configFile}";
         Restart = "on-failure";
+        EnvironmentFile = cfg.environmentFile;
       };
     };
 
diff --git a/nixos/tests/autobrr.nix b/nixos/tests/autobrr.nix
index c6b820057272..01feaec704d9 100644
--- a/nixos/tests/autobrr.nix
+++ b/nixos/tests/autobrr.nix
@@ -11,7 +11,7 @@
         enable = true;
         # We create this secret in the Nix store (making it readable by everyone).
         # DO NOT DO THIS OUTSIDE OF TESTS!!
-        secretFile = pkgs.writeText "session_secret" "not-secret";
+        environmentFile = pkgs.writeText "session_secret" "AUTOBRR__SESSION_SECRET=not-secret";
       };
     };
 
