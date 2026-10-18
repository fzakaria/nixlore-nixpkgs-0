From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nix-index: add nushell integration
Date: Sun, 18 Oct 2026 19:37:07 +0000
Message-ID: <575727.patch.672d274a1baa@nixpkgs.nixlore.dev>
In-Reply-To: <575727@nixpkgs.nixlore.dev>
References: <575727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575727/commits/672d274a1baa9577eb9bb1845751dacd86514d9a
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 nixos/modules/programs/nix-index.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/programs/nix-index.nix b/nixos/modules/programs/nix-index.nix
index 21e9eb9e1765..a7ac9240efe9 100644
--- a/nixos/modules/programs/nix-index.nix
+++ b/nixos/modules/programs/nix-index.nix
@@ -24,6 +24,10 @@ in
     enableFishIntegration = mkEnableOption "Fish integration" // {
       default = true;
     };
+
+    enableNushellIntegration = mkEnableOption "Nushell integration" // {
+      default = true;
+    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -66,5 +70,9 @@ in
             ${wrapper} $argv
         end
       '';
+
+    programs.nushell.interactiveShellInit = lib.mkIf cfg.enableNushellIntegration ''
+      $env.config.hooks.command_not_found = source ${cfg.package}/etc/profile.d/command-not-found.nu
+    '';
   };
 }
