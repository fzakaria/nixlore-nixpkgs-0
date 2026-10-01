From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/television: add nushell integration
Date: Thu, 01 Oct 2026 08:48:16 +0000
Message-ID: <568946.patch.9dcb2f8976ac@nixpkgs.nixlore.dev>
In-Reply-To: <568946@nixpkgs.nixlore.dev>
References: <568946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568946/commits/9dcb2f8976acb7c57631e13bfc1f96a0a594f568
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 nixos/modules/programs/television.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/programs/television.nix b/nixos/modules/programs/television.nix
index 51685f04d733..59ab33c84473 100644
--- a/nixos/modules/programs/television.nix
+++ b/nixos/modules/programs/television.nix
@@ -18,6 +18,7 @@ in
     enableBashIntegration = mkEnableOption "Bash integration";
     enableZshIntegration = mkEnableOption "Zsh integration";
     enableFishIntegration = mkEnableOption "Fish integration";
+    enableNushellIntegration = mkEnableOption "Nushell integration";
   };
 
   config = mkIf cfg.enable {
@@ -33,6 +34,9 @@ in
       fish.interactiveShellInit = mkIf cfg.enableFishIntegration ''
         source ${cfg.package}/share/television/completion.fish
       '';
+      nushell.interactiveShellInit = mkIf cfg.enableNushellIntegration ''
+        source ${cfg.package}/share/television/completion.nu
+      '';
     };
 
   };
