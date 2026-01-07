From: "Raheem Idowu" <abdurraheemidowu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zoxide: ensure zoxide last in shell init
Date: Wed, 07 Jan 2026 13:37:38 +0000
Message-ID: <477745.patch.5f28d5d02a7a@nixpkgs.nixlore.dev>
In-Reply-To: <477745@nixpkgs.nixlore.dev>
References: <477745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477745/commits/5f28d5d02a7ab1ade17663792661d6c0a6c64a61
X-GitHub-Login: R4H33M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is required by zoxide, otherwise warning emitted
---
 nixos/modules/programs/zoxide.nix | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/programs/zoxide.nix b/nixos/modules/programs/zoxide.nix
index de85259d0100..fb49c00e07fa 100644
--- a/nixos/modules/programs/zoxide.nix
+++ b/nixos/modules/programs/zoxide.nix
@@ -52,16 +52,22 @@ in
     environment.systemPackages = [ cfg.package ];
 
     programs = {
-      zsh.interactiveShellInit = mkIf cfg.enableZshIntegration ''
-        eval "$(${getExe cfg.package} init zsh ${cfgFlags} )"
-      '';
-      bash.interactiveShellInit = mkIf cfg.enableBashIntegration ''
-        eval "$(${getExe cfg.package} init bash ${cfgFlags} )"
-      '';
-      fish.interactiveShellInit = mkIf cfg.enableFishIntegration ''
-        ${getExe cfg.package} init fish ${cfgFlags} | source
-      '';
-      xonsh.config = ''
+      zsh.interactiveShellInit = mkIf cfg.enableZshIntegration (
+        lib.mkAfter ''
+          eval "$(${getExe cfg.package} init zsh ${cfgFlags} )"
+        ''
+      );
+      bash.interactiveShellInit = mkIf cfg.enableBashIntegration (
+        lib.mkAfter ''
+          eval "$(${getExe cfg.package} init bash ${cfgFlags} )"
+        ''
+      );
+      fish.interactiveShellInit = mkIf cfg.enableFishIntegration (
+        lib.mkAfter ''
+          ${getExe cfg.package} init fish ${cfgFlags} | source
+        ''
+      );
+      xonsh.config = lib.mkAfter ''
         execx($(${getExe cfg.package} init xonsh ${cfgFlags}), 'exec', __xonsh__.ctx, filename='zoxide')
       '';
     };
