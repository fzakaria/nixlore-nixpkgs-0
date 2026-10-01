From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zoxide: add nushell integration
Date: Thu, 01 Oct 2026 08:48:10 +0000
Message-ID: <568944.patch.79c7821c72ef@nixpkgs.nixlore.dev>
In-Reply-To: <568944@nixpkgs.nixlore.dev>
References: <568944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568944/commits/79c7821c72ef9c928b1d51e3c134bd333135ed47
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 nixos/modules/programs/zoxide.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/programs/zoxide.nix b/nixos/modules/programs/zoxide.nix
index d93e44f86093..f61e8117284a 100644
--- a/nixos/modules/programs/zoxide.nix
+++ b/nixos/modules/programs/zoxide.nix
@@ -33,6 +33,9 @@ in
     enableXonshIntegration = mkEnableOption "Xonsh integration" // {
       default = true;
     };
+    enableNushellIntegration = mkEnableOption "Nushell integration" // {
+      default = true;
+    };
 
     flags = mkOption {
       type = listOf str;
@@ -61,6 +64,13 @@ in
       fish.interactiveShellInit = mkIf cfg.enableFishIntegration (mkAfter ''
         ${getExe cfg.package} init fish ${cfgFlags} | source
       '');
+      nushell.interactiveShellInit = mkIf cfg.enableNushellIntegration (mkAfter ''
+        source ${
+          pkgs.runCommand "zoxide-nushell-config.nu" { } ''
+            ${getExe cfg.package} init nushell ${cfgFlags} > "$out"
+          ''
+        }
+      '');
       xonsh.config = ''
         execx($(${getExe cfg.package} init xonsh ${cfgFlags}), 'exec', __xonsh__.ctx, filename='zoxide')
       '';
