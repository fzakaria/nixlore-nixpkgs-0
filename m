From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/comma: add nushell integration
Date: Sun, 18 Oct 2026 19:37:08 +0000
Message-ID: <575727.patch.cb14267c909d@nixpkgs.nixlore.dev>
In-Reply-To: <575727@nixpkgs.nixlore.dev>
References: <575727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575727/commits/cb14267c909d553bd9e1aa4b95c2326c5369d674
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 nixos/modules/programs/comma.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/programs/comma.nix b/nixos/modules/programs/comma.nix
index 89fa20fd4812..81824511268b 100644
--- a/nixos/modules/programs/comma.nix
+++ b/nixos/modules/programs/comma.nix
@@ -21,6 +21,9 @@ in
     enableFishIntegration = lib.mkEnableOption "comma command-not-found handler for fish" // {
       default = true;
     };
+    enableNushellIntegration = lib.mkEnableOption "comma command-not-found handler for nushell" // {
+      default = true;
+    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -35,6 +38,9 @@ in
       fish.interactiveShellInit = ''
         source ${cfg.package}/share/comma/command-not-found.fish
       '';
+      nushell.interactiveShellInit = lib.mkIf cfg.enableNushellIntegration ''
+        source ${cfg.package}/share/comma/command-not-found.nu
+      '';
 
       # Disable *other* command-not-found handlers
       command-not-found.enable = lib.mkIf (
@@ -44,6 +50,7 @@ in
         enableBashIntegration = lib.mkIf (cfg.enableBashIntegration) (lib.mkDefault false);
         enableZshIntegration = lib.mkIf (cfg.enableZshIntegration) (lib.mkDefault false);
         enableFishIntegration = lib.mkIf (cfg.enableFishIntegration) (lib.mkDefault false);
+        enableNushellIntegration = lib.mkIf (cfg.enableNushellIntegration) (lib.mkDefault false);
       };
     };
   };
