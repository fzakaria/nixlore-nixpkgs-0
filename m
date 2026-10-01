From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/atuin: add nushell integration
Date: Thu, 01 Oct 2026 08:48:13 +0000
Message-ID: <568945.patch.ea4058dcad1e@nixpkgs.nixlore.dev>
In-Reply-To: <568945@nixpkgs.nixlore.dev>
References: <568945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568945/commits/ea4058dcad1e0e0823ec8b5612c4853c8890bb1d
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 nixos/modules/programs/atuin.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/programs/atuin.nix b/nixos/modules/programs/atuin.nix
index c473c56e21f1..a14f426796e5 100644
--- a/nixos/modules/programs/atuin.nix
+++ b/nixos/modules/programs/atuin.nix
@@ -34,6 +34,11 @@ in
       defaultText = lib.literalExpression "config.programs.fish.enable";
     };
 
+    enableNushellIntegration = lib.mkEnableOption "Nushell integration" // {
+      default = config.programs.nushell.enable;
+      defaultText = lib.literalExpression "config.programs.nushell.enable";
+    };
+
     flags = lib.mkOption {
       type = lib.types.listOf lib.types.str;
       default = [ ];
@@ -161,6 +166,15 @@ in
       ${lib.getExe cfg.package} init fish ${escapeShellArgs cfg.flags} | source
     '';
 
+    programs.nushell.interactiveShellInit = lib.mkIf cfg.enableNushellIntegration ''
+      source ${
+        pkgs.runCommand "atuin-nushell-config.nu" { nativeBuildInputs = [ pkgs.writableTmpDirAsHomeHook ]; }
+          ''
+            ${lib.getExe cfg.package} init nu ${escapeShellArgs cfg.flags} > "$out"
+          ''
+      }
+    '';
+
     systemd = lib.mkIf (cfg.daemon.enable && pkgs.stdenv.hostPlatform.isLinux) {
       user.services.atuin-daemon = {
         unitConfig = {
