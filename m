From: "milas0" <anton_bergmark@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/antigravity-ide: init module
Date: Fri, 17 Apr 2026 14:00:05 +0000
Message-ID: <510915.patch.05ccb79d0f18@nixpkgs.nixlore.dev>
In-Reply-To: <510915@nixpkgs.nixlore.dev>
References: <510915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510915/commits/05ccb79d0f18d55e5d891fc1bf8c093707850742
X-GitHub-Login: milas0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              |  1 +
 nixos/modules/programs/antigravity-ide.nix | 61 ++++++++++++++++++++++
 2 files changed, 62 insertions(+)
 create mode 100644 nixos/modules/programs/antigravity-ide.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1ffc2a70a7fe..3cd146833687 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -165,6 +165,7 @@
   ./programs/_1password.nix
   ./programs/alvr.nix
   ./programs/amnezia-vpn.nix
+  ./programs/antigravity-ide.nix
   ./programs/appgate-sdp.nix
   ./programs/appimage.nix
   ./programs/arp-scan.nix
diff --git a/nixos/modules/programs/antigravity-ide.nix b/nixos/modules/programs/antigravity-ide.nix
new file mode 100644
index 000000000000..2bef0732380f
--- /dev/null
+++ b/nixos/modules/programs/antigravity-ide.nix
@@ -0,0 +1,61 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.antigravity-ide;
+in
+{
+  options.programs.antigravity-ide = {
+    enable = lib.mkEnableOption "Antigravity IDE";
+
+    defaultEditor = lib.mkEnableOption "" // {
+      description = ''
+        When enabled, configures Antigravity IDE to be the default editor using the EDITOR environment variable.
+      '';
+    };
+
+    package = lib.mkPackageOption pkgs "antigravity-ide" {
+      extraDescription = "The final package will be customized with extensions from {option}`programs.antigravity-ide.extensions`";
+    };
+
+    extensions = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
+      default = [ ];
+      example = lib.literalExpression ''
+        with pkgs.vscode-extensions; [
+          bbenoist.nix
+          golang.go
+        ]
+      '';
+      description = "List of extensions to install.";
+    };
+
+    finalPackage = lib.mkOption {
+      type = lib.types.package;
+      visible = false;
+      readOnly = true;
+      description = "Resulting customized Antigravity IDE package.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [
+      cfg.finalPackage
+    ];
+
+    environment.sessionVariables.EDITOR = lib.mkIf cfg.defaultEditor (
+      lib.mkOverride 900 cfg.finalPackage.meta.mainProgram
+    );
+
+    programs.antigravity-ide.finalPackage = pkgs.vscode-with-extensions.override {
+      vscode = cfg.package;
+      vscodeExtensions = cfg.extensions;
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ milas ];
+}
