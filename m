From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] stash: use secret contract for passwords
Date: Sun, 10 Aug 2025 13:48:08 +0000
Message-ID: <432529.patch.4137216103f7@nixpkgs.nixlore.dev>
In-Reply-To: <432529@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529/commits/4137216103f78afb02529d929473fff3f6e16dae
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/stash.nix |  32 +++++--
 nixos/tests/stash.nix                     | 112 +++++++++++++---------
 2 files changed, 91 insertions(+), 53 deletions(-)

diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
index 72d4d67cd6cf..8ca657ff328d 100644
--- a/nixos/modules/services/web-apps/stash.nix
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -418,7 +418,7 @@ in
       };
 
       passwordFile = mkOption {
-        type = types.nullOr types.path;
+        type = types.nullOr config.contracts.secret.consumer;
         default = null;
         example = "/path/to/password/file";
         description = ''
@@ -432,11 +432,11 @@ in
       };
 
       jwtSecretKeyFile = mkOption {
-        type = types.path;
+        type = config.contracts.secret.consumer;
         description = "Path to file containing a secret used to sign JWT tokens.";
       };
       sessionStoreKeyFile = mkOption {
-        type = types.path;
+        type = config.contracts.secret.consumer;
         description = "Path to file containing a secret for session store.";
       };
 
@@ -479,6 +479,26 @@ in
       scrapers_path = mkIf (!cfg.mutableScrapers) cfg.scrapers;
     };
 
+    # I would prefer to have these in the "default" attr of the `services.stash.passwordFile` option
+    # but I couldn't make it work.
+    services.stash.passwordFile.input = mkIf (cfg.passwordFile != null) {
+      owner = cfg.user;
+      group = cfg.group;
+      mode = "0400";
+    };
+    # Just as an example, this is forbidden thanks to the readOnly property in consumer.output;
+    # services.stash.jwtSecretKeyFile.output.path = "/ash";
+    services.stash.jwtSecretKeyFile.input = {
+      owner = cfg.user;
+      group = cfg.group;
+      mode = "0400";
+    };
+    services.stash.sessionStoreKeyFile.input = {
+      owner = cfg.user;
+      group = cfg.group;
+      mode = "0400";
+    };
+
     networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.settings.port ];
 
     users.users.${cfg.user} = {
@@ -514,9 +534,9 @@ in
               install -d ${cfg.settings.generated}
               if [[ -z "${toString cfg.mutableSettings}" || ! -f ${cfg.dataDir}/config.yml ]]; then
                 env \
-                  password=$(< ${cfg.passwordFile}) \
-                  jwtSecretKeyFile=$(< ${cfg.jwtSecretKeyFile}) \
-                  sessionStoreKeyFile=$(< ${cfg.sessionStoreKeyFile}) \
+                  password=$(< ${cfg.passwordFile.output.path}) \
+                  jwtSecretKeyFile=$(< ${cfg.jwtSecretKeyFile.output.path}) \
+                  sessionStoreKeyFile=$(< ${cfg.sessionStoreKeyFile.output.path}) \
                   ${lib.getExe pkgs.yq-go} '
                     .jwt_secret_key = strenv(jwtSecretKeyFile) |
                     .session_store_key = strenv(sessionStoreKeyFile) |
diff --git a/nixos/tests/stash.nix b/nixos/tests/stash.nix
index 838a5e8a43c6..d7611cadb27a 100644
--- a/nixos/tests/stash.nix
+++ b/nixos/tests/stash.nix
@@ -9,61 +9,79 @@ import ./make-test-python.nix (
     name = "stash";
     meta.maintainers = pkgs.stash.meta.maintainers;
 
-    nodes.machine = {
-      services.stash = {
-        inherit dataDir;
-        enable = true;
+    nodes.machine =
+      { config, ... }:
+      {
+        imports = [
+          ../modules/testing/hardcodedSecret.nix
+        ];
 
-        username = "test";
-        passwordFile = pkgs.writeText "stash-password" "MyPassword";
+        services.stash = {
+          inherit dataDir;
+          enable = true;
 
-        jwtSecretKeyFile = pkgs.writeText "jwt_secret_key" "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
-        sessionStoreKeyFile = pkgs.writeText "session_store_key" "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb";
+          username = "test";
+          passwordFile.provider = config.testing.hardcodedSecret."stash-password".secret;
 
-        plugins =
-          let
-            src = pkgs.fetchFromGitHub {
-              owner = "stashapp";
-              repo = "CommunityScripts";
-              rev = "9b6fac4934c2fac2ef0859ea68ebee5111fc5be5";
-              hash = "sha256-PO3J15vaA7SD4r/LyHlXjnpaeYAN9Q++O94bIWdz7OA=";
-            };
-          in
-          [
-            (pkgs.runCommand "stashNotes" { inherit src; } ''
-              mkdir -p $out/plugins
-              cp -r $src/plugins/stashNotes $out/plugins/stashNotes
-            '')
-            (pkgs.runCommand "Theme-Plex" { inherit src; } ''
-              mkdir -p $out/plugins
-              cp -r $src/themes/Theme-Plex $out/plugins/Theme-Plex
-            '')
-          ];
+          jwtSecretKeyFile.provider = config.testing.hardcodedSecret."jwt_secret_key".secret;
+          sessionStoreKeyFile.provider = config.testing.hardcodedSecret."session_store_key".secret;
 
-        mutableScrapers = true;
-        scrapers =
-          let
-            src = pkgs.fetchFromGitHub {
-              owner = "stashapp";
-              repo = "CommunityScrapers";
-              rev = "2ece82d17ddb0952c16842b0775274bcda598d81";
-              hash = "sha256-AEmnvM8Nikhue9LNF9dkbleYgabCvjKHtzFpMse4otM=";
-            };
-          in
-          [
-            (pkgs.runCommand "FTV" { inherit src; } ''
-              mkdir -p $out/scrapers/FTV
-              cp -r $src/scrapers/FTV.yml $out/scrapers/FTV
-            '')
-          ];
+          plugins =
+            let
+              src = pkgs.fetchFromGitHub {
+                owner = "stashapp";
+                repo = "CommunityScripts";
+                rev = "9b6fac4934c2fac2ef0859ea68ebee5111fc5be5";
+                hash = "sha256-PO3J15vaA7SD4r/LyHlXjnpaeYAN9Q++O94bIWdz7OA=";
+              };
+            in
+            [
+              (pkgs.runCommand "stashNotes" { inherit src; } ''
+                mkdir -p $out/plugins
+                cp -r $src/plugins/stashNotes $out/plugins/stashNotes
+              '')
+              (pkgs.runCommand "Theme-Plex" { inherit src; } ''
+                mkdir -p $out/plugins
+                cp -r $src/themes/Theme-Plex $out/plugins/Theme-Plex
+              '')
+            ];
 
-        settings = {
-          inherit host port;
+          mutableScrapers = true;
+          scrapers =
+            let
+              src = pkgs.fetchFromGitHub {
+                owner = "stashapp";
+                repo = "CommunityScrapers";
+                rev = "2ece82d17ddb0952c16842b0775274bcda598d81";
+                hash = "sha256-AEmnvM8Nikhue9LNF9dkbleYgabCvjKHtzFpMse4otM=";
+              };
+            in
+            [
+              (pkgs.runCommand "FTV" { inherit src; } ''
+                mkdir -p $out/scrapers/FTV
+                cp -r $src/scrapers/FTV.yml $out/scrapers/FTV
+              '')
+            ];
 
-          stash = [ { path = "/srv"; } ];
+          settings = {
+            inherit host port;
+
+            stash = [ { path = "/srv"; } ];
+          };
+        };
+        testing.hardcodedSecret."stash-password" = {
+          secret.consumer = config.services.stash.passwordFile;
+          content = "MyPassword";
+        };
+        testing.hardcodedSecret."jwt_secret_key" = {
+          secret.consumer = config.services.stash.jwtSecretKeyFile;
+          content = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
+        };
+        testing.hardcodedSecret."session_store_key" = {
+          secret.consumer = config.services.stash.sessionStoreKeyFile;
+          content = "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb";
         };
       };
-    };
 
     testScript = ''
       machine.wait_for_unit("stash.service")
