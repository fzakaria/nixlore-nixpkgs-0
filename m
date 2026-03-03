From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vscode: system-wide policies option
Date: Tue, 03 Mar 2026 12:26:00 +0000
Message-ID: <496195.patch.4663b523782d@nixpkgs.nixlore.dev>
In-Reply-To: <496195@nixpkgs.nixlore.dev>
References: <496195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496195/commits/4663b523782d601060edeac3822c15faef8d7945
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/vscode: bind policy change var name
nixos/vscode: requested changes
---
 nixos/modules/programs/vscode.nix            | 34 ++++++++++++++++----
 pkgs/applications/editors/vscode/generic.nix |  1 +
 2 files changed, 29 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/programs/vscode.nix b/nixos/modules/programs/vscode.nix
index a20b6b055b10..087278a6d4d0 100644
--- a/nixos/modules/programs/vscode.nix
+++ b/nixos/modules/programs/vscode.nix
@@ -7,6 +7,7 @@
 
 let
   cfg = config.programs.vscode;
+  jsonFormat = pkgs.formats.json { };
 in
 {
   options.programs.vscode = {
@@ -36,6 +37,21 @@ in
       description = "List of extensions to install.";
     };
 
+    enterprisePolicies = lib.mkOption {
+      type = jsonFormat.type;
+      default = { };
+      example = lib.literalExpression ''
+        {
+          "UpdateMode" = "none";
+          "TelemetryLevel" = "off";
+        }
+      '';
+      description = ''
+        System-wide policies for VSCode in `/etc/vscode/policy.json`.
+        See <https://code.visualstudio.com/docs/setup/enterprise#_centrally-manage-vs-code-settings> for more information.
+      '';
+    };
+
     finalPackage = lib.mkOption {
       type = lib.types.package;
       visible = false;
@@ -45,13 +61,19 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    environment.systemPackages = [
-      cfg.finalPackage
-    ];
+    environment = {
+      systemPackages = [
+        cfg.finalPackage
+      ];
 
-    environment.sessionVariables.EDITOR = lib.mkIf cfg.defaultEditor (
-      lib.mkOverride 900 cfg.finalPackage.meta.mainProgram
-    );
+      sessionVariables.EDITOR = lib.mkIf cfg.defaultEditor (
+        lib.mkOverride 900 cfg.finalPackage.meta.mainProgram
+      );
+
+      etc."vscode/policy.json" = lib.mkIf (cfg.enterprisePolicies != { }) {
+        source = jsonFormat.generate "vscode-policy.json" cfg.enterprisePolicies;
+      };
+    };
 
     programs.vscode.finalPackage = pkgs.vscode-with-extensions.override {
       vscode = cfg.package;
diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 8215bf9e7c05..85ff5de965c9 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -144,6 +144,7 @@ stdenv.mkDerivation (
           extraBwrapArgs = [
             "--bind-try /etc/nixos/ /etc/nixos/"
             "--ro-bind-try /etc/xdg/ /etc/xdg/"
+            "--ro-bind-try /etc/vscode/policy.json /etc/vscode/policy.json"
           ];
 
           # symlink shared assets, including icons and desktop entries
