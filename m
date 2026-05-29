From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qui: serve config from the Nix store
Date: Fri, 29 May 2026 06:08:54 +0000
Message-ID: <525437.patch.b20c8a6c40c8@nixpkgs.nixlore.dev>
In-Reply-To: <525437@nixpkgs.nixlore.dev>
References: <525437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525437/commits/b20c8a6c40c81391bb8a9895b0aeae9b4a7ef222
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/qui.nix | 20 ++++++++++----
 nixos/tests/qui.nix                    | 37 +++++++++++++++++++++-----
 2 files changed, 46 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/torrent/qui.nix b/nixos/modules/services/torrent/qui.nix
index faeb50650308..ffc9cf2a6bf8 100644
--- a/nixos/modules/services/torrent/qui.nix
+++ b/nixos/modules/services/torrent/qui.nix
@@ -16,6 +16,7 @@ let
     ;
   inherit (lib.types)
     bool
+    externalPath
     path
     port
     str
@@ -72,6 +73,18 @@ in
         type = submodule {
           freeformType = configFormat.type;
           options = {
+            dataDir = mkOption {
+              type = externalPath;
+              default = stateDir;
+              description = ''
+                Directory where qui stores its SQLite database `qui.db` and other runtime data.
+
+                Must be an absolute path outside the Nix store, writable by the qui service user.
+                At the default location, the service provisions and owns this directory via systemd's `StateDirectory=`.
+                If set to a different location, the directory must already exist and be writable by `services.qui.user`.
+              '';
+            };
+
             host = mkOption {
               type = str;
               default = "127.0.0.1";
@@ -123,12 +136,9 @@ in
 
         LoadCredential = "sessionSecret:${cfg.secretFile}";
         Environment = [ "QUI__SESSION_SECRET_FILE=%d/sessionSecret" ];
-        StateDirectory = "qui";
+        StateDirectory = mkIf (cfg.settings.dataDir == stateDir) "%N";
 
-        ExecStartPre = ''
-          ${pkgs.coreutils}/bin/install -m 600 '${configFile}' '%S/qui/config.toml'
-        '';
-        ExecStart = "${getExe cfg.package} serve --config-dir %S/qui";
+        ExecStart = "${getExe cfg.package} serve --config-dir ${configFile}";
         Restart = "on-failure";
 
         # Based on qbittorrent and nemorosa hardening settings
diff --git a/nixos/tests/qui.nix b/nixos/tests/qui.nix
index cd3cc27f65ce..4d36da46d05e 100644
--- a/nixos/tests/qui.nix
+++ b/nixos/tests/qui.nix
@@ -17,12 +17,29 @@
         secretFile = testSecretFile;
       };
 
-      # Use port other than default to test if settings options work.
-      specialisation.settingsPort.configuration = {
-        services.qui = {
-          enable = true;
-          secretFile = testSecretFile;
-          settings.port = 7777;
+      specialisation = {
+        # Use port other than default to test if settings options work.
+        settingsPort.configuration = {
+          services.qui = {
+            enable = true;
+            secretFile = testSecretFile;
+            settings.port = 7777;
+          };
+        };
+
+        # Use dataDir other than default to test if the wiring is correct
+        relocatedDataDir.configuration = {
+          services.qui = {
+            enable = true;
+            secretFile = testSecretFile;
+            settings.dataDir = "/var/lib/qui-data";
+          };
+
+          systemd.tmpfiles.settings."10-qui"."/var/lib/qui-data".d = {
+            user = "qui";
+            group = "qui";
+            mode = "0750";
+          };
         };
       };
     };
@@ -31,6 +48,7 @@
     { nodes, ... }:
     let
       settingsPort = "${nodes.machine.system.build.toplevel}/specialisation/settingsPort";
+      relocatedDataDir = "${nodes.machine.system.build.toplevel}/specialisation/relocatedDataDir";
     in
     # python
     ''
@@ -40,8 +58,15 @@
         machine.wait_until_succeeds(f"curl --fail http://localhost:{port}")
 
       test_webui(7476)
+      machine.succeed("test -f /var/lib/qui/qui.db")
+      machine.succeed('systemctl show qui.service --property=StateDirectory --value | grep -qx qui')
 
       machine.succeed("${settingsPort}/bin/switch-to-configuration test")
       test_webui(7777)
+
+      machine.succeed("${relocatedDataDir}/bin/switch-to-configuration test")
+      test_webui(7476)
+      machine.succeed("test -f /var/lib/qui-data/qui.db")
+      machine.succeed('test -z "$(systemctl show qui.service --property=StateDirectory --value)"')
     '';
 }
