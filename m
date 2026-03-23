From: "milas0" <anton_bergmark@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/antigravity: add new module
Date: Mon, 23 Mar 2026 10:42:20 +0000
Message-ID: <502511.patch.be3c3725f5ff@nixpkgs.nixlore.dev>
In-Reply-To: <502511@nixpkgs.nixlore.dev>
References: <502511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502511/commits/be3c3725f5ff98df77919fc820acc61fb9f394d5
X-GitHub-Login: milas0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix          |  1 +
 nixos/modules/programs/antigravity.nix | 57 ++++++++++++++++++++++++++
 2 files changed, 58 insertions(+)
 create mode 100644 nixos/modules/programs/antigravity.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7ed613ef87f0..20ffae981813 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -163,6 +163,7 @@
   ./programs/_1password.nix
   ./programs/alvr.nix
   ./programs/amnezia-vpn.nix
+  ./programs/antigravity.nix
   ./programs/appgate-sdp.nix
   ./programs/appimage.nix
   ./programs/arp-scan.nix
diff --git a/nixos/modules/programs/antigravity.nix b/nixos/modules/programs/antigravity.nix
new file mode 100644
index 000000000000..50e96045d813
--- /dev/null
+++ b/nixos/modules/programs/antigravity.nix
@@ -0,0 +1,57 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.programs.antigravity;
+in
+{
+  options.programs.antigravity = {
+    enable = lib.mkEnableOption "Antigravity editor";
+
+    defaultEditor = lib.mkEnableOption "" // {
+      description = ''
+        When enabled, configures Antigravity to be the default editor
+        using the EDITOR environment variable.
+      '';
+    };
+
+    package = lib.mkPackageOption pkgs "antigravity" {
+      extraDescription = "The final package will be customized with extensions from {option}`programs.antigravity.extensions`";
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
+      description = "Resulting customized Antigravity package.";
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
+    programs.antigravity.finalPackage = pkgs.vscode-with-extensions.override {
+      vscode = cfg.package;
+      vscodeExtensions = cfg.extensions;
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ milas0 ];
+}
\ No newline at end of file
