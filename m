From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] stash: add contract options for secrets
Date: Fri, 02 Oct 2026 15:53:40 +0000
Message-ID: <569488.patch.2222f017e526@nixpkgs.nixlore.dev>
In-Reply-To: <569488@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488/commits/2222f017e5261b0fc4b2327191d0c06e881562dd
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the options `passwordSecret`, `jwtSecretKeySecret` and `sessionStoreKeySecret`. Each option takes a file secrets contract. If it is set, the module sets the related option `passwordFile`, `jwtSecretKeyFile` or `sessionStoreKeyFile` to the path of the secret file, with `mkDefault`.

The `*File` options keep their type and their default. Thus configurations that set them do not change.

If a configuration sets both options of a secret, the `*File` option replaces the path from the contract. An assertion stops this configuration.
---
 nixos/modules/services/web-apps/stash.nix | 108 ++++++++++++++++++++-
 nixos/tests/stash.nix                     | 109 ++++++++++++----------
 2 files changed, 169 insertions(+), 48 deletions(-)

diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
index e4e1c65d0932..3b8c124c83be 100644
--- a/nixos/modules/services/web-apps/stash.nix
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -1,5 +1,6 @@
 {
   config,
+  options,
   pkgs,
   lib,
   ...
@@ -8,6 +9,7 @@ let
   inherit (lib)
     getExe
     literalExpression
+    mkDefault
     mkEnableOption
     mkIf
     mkOption
@@ -366,6 +368,63 @@ let
             done
           '';
     };
+
+  # Type of the options that take a file secrets contract.
+  secretContractType = types.submodule {
+    options = {
+      input = mkOption {
+        description = "Input of the contract for file secrets.";
+        default = { };
+        type = types.submodule {
+          options = {
+            mode = mkOption {
+              description = ''
+                Mode the secret file must have.
+              '';
+              type = types.str;
+              default = "0400";
+              readOnly = true;
+            };
+
+            owner = mkOption {
+              description = ''
+                Linux user that must own the secret file.
+              '';
+              type = types.str;
+              default = cfg.user;
+              readOnly = true;
+            };
+
+            group = mkOption {
+              description = ''
+                Linux group that must own the secret file.
+              '';
+              type = types.str;
+              default = cfg.group;
+              readOnly = true;
+            };
+          };
+        };
+      };
+
+      output = mkOption {
+        description = "Output of the contract for file secrets.";
+        type = types.submodule {
+          options = {
+            path = mkOption {
+              type = types.str;
+              description = ''
+                Path to the file containing the secret generated out of band.
+
+                This path will exist after deploying to a target host,
+                it is not available through the nix store.
+              '';
+            };
+          };
+        };
+      };
+    };
+  };
 in
 {
   meta = {
@@ -431,14 +490,39 @@ in
         '';
       };
 
+      passwordSecret = mkOption {
+        type = types.nullOr secretContractType;
+        default = null;
+        description = ''
+          File secrets contract for the login password.
+          If set, it sets {option}`services.stash.passwordFile` to the path of the secret file.
+        '';
+      };
+
       jwtSecretKeyFile = mkOption {
         type = types.path;
         description = "Path to file containing a secret used to sign JWT tokens.";
       };
+      jwtSecretKeySecret = mkOption {
+        type = types.nullOr secretContractType;
+        default = null;
+        description = ''
+          File secrets contract for the secret used to sign JWT tokens.
+          If set, it sets {option}`services.stash.jwtSecretKeyFile` to the path of the secret file.
+        '';
+      };
       sessionStoreKeyFile = mkOption {
         type = types.path;
         description = "Path to file containing a secret for session store.";
       };
+      sessionStoreKeySecret = mkOption {
+        type = types.nullOr secretContractType;
+        default = null;
+        description = ''
+          File secrets contract for the secret for the session store.
+          If set, it sets {option}`services.stash.sessionStoreKeyFile` to the path of the secret file.
+        '';
+      };
 
       mutableSettings = mkOption {
         description = ''
@@ -463,6 +547,17 @@ in
   };
 
   config = mkIf cfg.enable {
+    # A contract option that is set gives the path of its `*File` option.
+    services.stash.passwordFile = mkIf (cfg.passwordSecret != null) (
+      mkDefault cfg.passwordSecret.output.path
+    );
+    services.stash.jwtSecretKeyFile = mkIf (cfg.jwtSecretKeySecret != null) (
+      mkDefault cfg.jwtSecretKeySecret.output.path
+    );
+    services.stash.sessionStoreKeyFile = mkIf (cfg.sessionStoreKeySecret != null) (
+      mkDefault cfg.sessionStoreKeySecret.output.path
+    );
+
     assertions = [
       {
         assertion =
@@ -471,7 +566,18 @@ in
           );
         message = "You must set either both username and password, or neither.";
       }
-    ];
+    ]
+    ++ lib.forEach [ "password" "jwtSecretKey" "sessionStoreKey" ] (
+      name:
+      let
+        fileOption = options.services.stash."${name}File";
+      in
+      {
+        # A definition with a higher priority than `mkDefault` replaces the path from the contract.
+        assertion = cfg."${name}Secret" == null || fileOption.highestPrio >= (mkDefault null).priority;
+        message = "Set only one of `services.stash.${name}File` and `services.stash.${name}Secret`.";
+      }
+    );
 
     services.stash.settings = {
       username = mkIf (cfg.username != null) cfg.username;
diff --git a/nixos/tests/stash.nix b/nixos/tests/stash.nix
index 838a5e8a43c6..7383b50c45ef 100644
--- a/nixos/tests/stash.nix
+++ b/nixos/tests/stash.nix
@@ -9,61 +9,76 @@ import ./make-test-python.nix (
     name = "stash";
     meta.maintainers = pkgs.stash.meta.maintainers;
 
-    nodes.machine = {
-      services.stash = {
-        inherit dataDir;
-        enable = true;
+    nodes.machine =
+      { config, ... }:
+      {
+        testing.hardcoded-secret."stash-password" = {
+          input = config.services.stash.passwordSecret.input;
+          content = "MyPassword";
+        };
+        testing.hardcoded-secret."jwt_secret_key" = {
+          input = config.services.stash.jwtSecretKeySecret.input;
+          content = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
+        };
+        testing.hardcoded-secret."session_store_key" = {
+          input = config.services.stash.sessionStoreKeySecret.input;
+          content = "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb";
+        };
+
+        services.stash = {
+          inherit dataDir;
+          enable = true;
 
-        username = "test";
-        passwordFile = pkgs.writeText "stash-password" "MyPassword";
+          username = "test";
+          passwordSecret.output = config.testing.hardcoded-secret."stash-password".output;
 
-        jwtSecretKeyFile = pkgs.writeText "jwt_secret_key" "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
-        sessionStoreKeyFile = pkgs.writeText "session_store_key" "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb";
+          jwtSecretKeySecret.output.path = config.testing.hardcoded-secret."jwt_secret_key".output.path;
+          sessionStoreKeySecret.output.path = config.testing.hardcoded-secret."session_store_key".output.path;
 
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
 
-        settings = {
-          inherit host port;
+          settings = {
+            inherit host port;
 
-          stash = [ { path = "/srv"; } ];
+            stash = [ { path = "/srv"; } ];
+          };
         };
       };
-    };
 
     testScript = ''
       machine.wait_for_unit("stash.service")
