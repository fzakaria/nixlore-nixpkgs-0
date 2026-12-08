From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nftables: run commands directly to avoid scripts
Date: Tue, 08 Dec 2026 20:51:53 +0000
Message-ID: <599566.patch.e603cf39def4@nixpkgs.nixlore.dev>
In-Reply-To: <599566@nixpkgs.nixlore.dev>
References: <599566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599566/commits/e603cf39def42431c8d4001f04a766046df512c5
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/nftables.nix  | 31 +++++++------------
 1 file changed, 12 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
index 6f8cef316360..9c644f9a9864 100644
--- a/nixos/modules/services/networking/nftables.nix
+++ b/nixos/modules/services/networking/nftables.nix
@@ -298,7 +298,7 @@ in
       serviceConfig =
         let
           enabledTables = lib.filterAttrs (_: table: table.enable) cfg.tables;
-          deletionsScript = pkgs.writeScript "nftables-deletions" ''
+          deletionsScript = pkgs.writeText "nftables-deletions" ''
             ${
               if cfg.flushRuleset then
                 "flush ruleset"
@@ -313,21 +313,13 @@ in
             ${cfg.extraDeletions}
           '';
           deletionsScriptVar = "/run/nftables/deletions.nft";
-          makeDeletions = "${pkgs.nftables}/bin/nft -f ${deletionsScriptVar}";
-          ensureDeletions = pkgs.writeShellScript "nftables-ensure-deletions" ''
-            touch ${deletionsScriptVar}
-          '';
-          saveDeletionsScript = pkgs.writeShellScript "nftables-save-deletions" ''
-            cp ${deletionsScript} ${deletionsScriptVar}
-          '';
-          cleanupDeletionsScript = pkgs.writeShellScript "nftables-cleanup-deletions" ''
-            rm ${deletionsScriptVar}
-          '';
+          makeDeletions = "${lib.getExe pkgs.nftables} -f ${deletionsScriptVar}";
+          ensureDeletions = "${lib.getExe' pkgs.coreutils "touch"} ${deletionsScriptVar}";
+          saveDeletions = "${lib.getExe' pkgs.coreutils "cp"} ${deletionsScript} ${deletionsScriptVar}";
+          cleanupDeletions = "${lib.getExe' pkgs.coreutils "rm"} ${deletionsScriptVar}";
           rulesScript = pkgs.writeTextFile {
             name = "nftables-rules";
-            executable = true;
             text = ''
-              #! ${pkgs.nftables}/bin/nft -f
               # previous deletions, if any
               include "${deletionsScriptVar}"
               # current deletions
@@ -362,26 +354,27 @@ in
                 )
               }
               LD_PRELOAD="${pkgs.buildPackages.libredirect}/lib/libredirect.so ${pkgs.buildPackages.lklWithFirewall.lib}/lib/liblkl-hijack.so" \
-                ${pkgs.buildPackages.nftables}/bin/nft --check --file ruleset.conf
+                ${lib.getExe pkgs.buildPackages.nftables} --check --file ruleset.conf
             '';
           };
+          loadRules = "${lib.getExe pkgs.nftables} -f ${rulesScript}";
         in
         {
           Type = "oneshot";
           RemainAfterExit = true;
           ExecStart = [
             ensureDeletions
-            rulesScript
+            loadRules
           ];
-          ExecStartPost = saveDeletionsScript;
+          ExecStartPost = saveDeletions;
           ExecReload = [
             ensureDeletions
-            rulesScript
-            saveDeletionsScript
+            loadRules
+            saveDeletions
           ];
           ExecStop = [
             makeDeletions
-            cleanupDeletionsScript
+            cleanupDeletions
           ];
           RuntimeDirectory = "nftables";
           RuntimeDirectoryPreserve = true;
