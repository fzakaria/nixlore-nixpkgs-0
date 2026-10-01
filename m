From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/starship: add nushell integration
Date: Thu, 01 Oct 2026 08:48:31 +0000
Message-ID: <568951.patch.b896862bf176@nixpkgs.nixlore.dev>
In-Reply-To: <568951@nixpkgs.nixlore.dev>
References: <568951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568951/commits/b896862bf17655acb5daf1c109ac44522f9a911e
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 nixos/modules/programs/starship.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/nixos/modules/programs/starship.nix b/nixos/modules/programs/starship.nix
index 46166690724d..65fb1bd63e21 100644
--- a/nixos/modules/programs/starship.nix
+++ b/nixos/modules/programs/starship.nix
@@ -50,6 +50,9 @@ in
     enableXonshIntegration = lib.mkEnableOption "Xonsh integration" // {
       default = true;
     };
+    enableNushellIntegration = lib.mkEnableOption "Nushell integration" // {
+      default = true;
+    };
 
     interactiveOnly =
       lib.mkEnableOption ''
@@ -188,6 +191,20 @@ in
         del _os, _sc
         execx($(${cfg.package}/bin/starship init xonsh))
     '';
+
+    programs.nushell.interactiveShellInit = lib.mkIf cfg.enableNushellIntegration ''
+      if $env.TERM? != "dumb" {
+        let config = $env.STARSHIP_CONFIG? | default ($env.HOME | path join ".config/starship.toml")
+        if ($config | path type) != "file" {
+          $env.STARSHIP_CONFIG = "${settingsFile}"
+        }
+        use ${
+          pkgs.runCommand "starship-nushell-config.nu" { } ''
+            ${cfg.package}/bin/starship init nu > "$out"
+          ''
+        }
+      }
+    '';
   };
 
   meta.maintainers = pkgs.starship.meta.maintainers;
