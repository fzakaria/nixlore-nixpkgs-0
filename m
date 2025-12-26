From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/vscode: policy config opt
Date: Fri, 26 Dec 2025 13:21:23 +0000
Message-ID: <474330.patch.ce7720d885a9@nixpkgs.nixlore.dev>
In-Reply-To: <474330@nixpkgs.nixlore.dev>
References: <474330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474330/commits/ce7720d885a92c3bcca61bf6cc612217df355d6f
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/vscode.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/modules/programs/vscode.nix b/nixos/modules/programs/vscode.nix
index f7d427eba14e..7677857b883f 100644
--- a/nixos/modules/programs/vscode.nix
+++ b/nixos/modules/programs/vscode.nix
@@ -36,6 +36,18 @@ in
       description = "List of extensions to install.";
     };
 
+    policies = lib.mkOption {
+      type = lib.types.attrs;
+      default = { };
+      example = lib.literalExpression ''
+        {
+          "UpdateMode" = "none";
+          "TelemetryLevel" = "off";
+        }
+      '';
+      description = "System-wide policies for VS Code in /etc/vscode/policy.json";
+    };
+
     finalPackage = lib.mkOption {
       type = lib.types.package;
       visible = false;
@@ -49,6 +61,10 @@ in
       cfg.finalPackage
     ];
 
+    environment.etc."vscode/policy.json" = lib.mkIf (cfg.policies != { }) {
+      text = builtins.toJSON cfg.policies;
+    };
+
     environment.variables.EDITOR = lib.mkIf cfg.defaultEditor (
       lib.mkOverride 900 cfg.finalPackage.meta.mainProgram
     );
