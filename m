From: "Mel Zuser" <mel@mzero.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/38] nixos/self-deploy: add hooks (#236)
Date: Wed, 06 May 2026 22:22:37 +0000
Message-ID: <517462.patch.7442b013cede@nixpkgs.nixlore.dev>
In-Reply-To: <517462@nixpkgs.nixlore.dev>
References: <517462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517462/commits/7442b013cede57808cd1c134ff24566c81912470
X-GitHub-Login: riz0id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- preActivationHook is inserted after: nix-build before:
switch-to-configuration
- postActivationHook is inserted after: switch-to-configuration before:
reboot
---
 nixos/modules/services/system/self-deploy.nix | 56 ++++++++++++++++++-
 1 file changed, 53 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
index 49ef1d8c57b9..6306ee054f85 100644
--- a/nixos/modules/services/system/self-deploy.nix
+++ b/nixos/modules/services/system/self-deploy.nix
@@ -80,6 +80,47 @@ in
       '';
     };
 
+
+    preBuildHook = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+
+      default = null;
+
+      description = ''
+        A shell splice run before the new configuration is built.
+      '';
+    };
+
+    postBuildHook = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+
+      default = null;
+
+      description = ''
+        A shell splice run after the new configuration is built.
+      '';
+    };
+
+    preActivationHook = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+
+      default = null;
+
+      description = ''
+        A shell splice run before the new configuration is activated.
+      '';
+    };
+
+    postActivationHook = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+
+      default = null;
+
+      description = ''
+        Shell splice run after the new configuration is activated.
+      '';
+    };
+
     repository = lib.mkOption {
       type =
         with lib.types;
@@ -152,9 +193,11 @@ in
 
       after = requires;
 
-      environment.GIT_SSH_COMMAND = lib.mkIf (
-        cfg.sshKeyFile != null
-      ) "${pkgs.openssh}/bin/ssh -i ${lib.escapeShellArg cfg.sshKeyFile}";
+      environment = {
+        GIT_SSH_COMMAND = lib.mkIf (cfg.sshKeyFile != null)
+          "${pkgs.openssh}/bin/ssh -i ${lib.escapeShellArg cfg.sshKeyFile}";
+        REPO_DIR = repositoryDirectory;
+      };
 
       restartIfChanged = false;
 
@@ -178,6 +221,8 @@ in
 
         ${gitWithRepo} checkout FETCH_HEAD
 
+        ${toString cfg.preBuildHook}
+
         nix-build${renderNixArgs cfg.nixArgs} ${
           lib.cli.toCommandLineShell
             (optionName: {
@@ -191,12 +236,17 @@ in
             }
         } ${lib.escapeShellArg "${repositoryDirectory}${cfg.nixFile}"}
 
+        ${toString cfg.postBuildHook}
+        ${toString cfg.preActivationHook}
+
         ${lib.optionalString (
           cfg.switchCommand != "test"
         ) "nix-env --profile /nix/var/nix/profiles/system --set ${outPath}"}
 
         ${outPath}/bin/switch-to-configuration ${cfg.switchCommand}
 
+        ${toString cfg.postActivationHook}
+
         rm ${outPath}
 
         ${gitWithRepo} gc --prune=all
