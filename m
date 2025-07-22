From: "Mel Zuser" <mel@mzero.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/55] nixos/self-deploy: add hooks (#236)
Date: Tue, 22 Jul 2025 00:26:28 +0000
Message-ID: <427277.patch.c28dcfa9d569@nixpkgs.nixlore.dev>
In-Reply-To: <427277@nixpkgs.nixlore.dev>
References: <427277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427277/commits/c28dcfa9d569a20679e831e8b384e2e8af53e498
X-GitHub-Login: canberkkoc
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
index 4f11e8df18ad..7ebd733adf70 100644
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
           lib.cli.toGNUCommandLineShell { } {
             attr = cfg.nixAttribute;
@@ -185,12 +230,17 @@ in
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
