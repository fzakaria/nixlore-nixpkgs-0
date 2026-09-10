From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nftables: document flushRuleset default
Date: Thu, 10 Sep 2026 13:33:58 +0000
Message-ID: <561914.patch.7d044fd72140@nixpkgs.nixlore.dev>
In-Reply-To: <561914@nixpkgs.nixlore.dev>
References: <561914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561914/commits/7d044fd72140a9aa485bd2843321341127e655c9
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is currently a hidden default.
---
 .../modules/services/networking/nftables.nix  | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
index 5a6671d1ccf3..956825eec616 100644
--- a/nixos/modules/services/networking/nftables.nix
+++ b/nixos/modules/services/networking/nftables.nix
@@ -121,7 +121,17 @@ in
       '';
     };
 
-    networking.nftables.flushRuleset = lib.mkEnableOption "flushing the entire ruleset on each reload";
+    networking.nftables.flushRuleset = lib.mkOption {
+      type = lib.types.bool;
+      description = "flushing the entire ruleset on each reload";
+      default =
+        lib.versionOlder config.system.stateVersion "23.11"
+        || (cfg.rulesetFile != null || cfg.ruleset != "");
+      defaultText = lib.literalExpression ''
+        lib.versionOlder config.system.stateVersion "23.11"
+        || (config.networking.nftables.rulesetFile != null || config.networking.nftables.ruleset != "")
+      '';
+    };
 
     networking.nftables.extraDeletions = lib.mkOption {
       type = lib.types.lines;
@@ -187,7 +197,7 @@ in
         The ruleset to be used with nftables.  Should be in a format that
         can be loaded using "/bin/nft -f".  The ruleset is updated atomically.
         Note that if the tables should be cleaned first, either:
-        - networking.nftables.flushRuleset = true; needs to be set (flushes all tables)
+        - networking.nftables.flushRuleset = true; needs to be set, and will be by default when this rulset is defined.
         - networking.nftables.extraDeletions needs to be set
         - or networking.nftables.tables can be used, which will clean up the table automatically
       '';
@@ -276,11 +286,6 @@ in
   config = lib.mkIf cfg.enable {
     boot.blacklistedKernelModules = [ "ip_tables" ];
     environment.systemPackages = [ pkgs.nftables ];
-    # versionOlder for backportability, remove afterwards
-    networking.nftables.flushRuleset = lib.mkDefault (
-      lib.versionOlder config.system.stateVersion "23.11"
-      || (cfg.rulesetFile != null || cfg.ruleset != "")
-    );
     systemd.services.nftables = {
       description = "nftables firewall";
       after = [ "sysinit.target" ];
