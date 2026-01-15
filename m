From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vscode: system-wide policies option
Date: Thu, 15 Jan 2026 12:57:14 +0000
Message-ID: <480362.patch.0d6d5d1601a9@nixpkgs.nixlore.dev>
In-Reply-To: <480362@nixpkgs.nixlore.dev>
References: <480362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480362/commits/0d6d5d1601a94a65548b80f4e55d4f702fe73db9
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/vscode.nix | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/vscode.nix b/nixos/modules/programs/vscode.nix
index f7d427eba14e..ad84c6c6f5d2 100644
--- a/nixos/modules/programs/vscode.nix
+++ b/nixos/modules/programs/vscode.nix
@@ -7,6 +7,7 @@
 
 let
   cfg = config.programs.vscode;
+  format = pkgs.formats.json { };
 in
 {
   options.programs.vscode = {
@@ -36,6 +37,21 @@ in
       description = "List of extensions to install.";
     };
 
+    policies = lib.mkOption {
+      type = format.type;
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
@@ -49,7 +65,11 @@ in
       cfg.finalPackage
     ];
 
-    environment.variables.EDITOR = lib.mkIf cfg.defaultEditor (
+    environment.etc."vscode/policy.json" = lib.mkIf (cfg.policies != { }) {
+      source = format.generate "vscode-policy.json" cfg.policies;
+    };
+
+    environment.sessionVariables.EDITOR = lib.mkIf cfg.defaultEditor (
       lib.mkOverride 900 cfg.finalPackage.meta.mainProgram
     );
 
