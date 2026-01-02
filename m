From: "Patryk Wychowaniec" <pwychowaniec@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/autoUpgrade: skip for containers
Date: Fri, 02 Jan 2026 18:39:20 +0000
Message-ID: <476326.patch.a0a542cd3699@nixpkgs.nixlore.dev>
In-Reply-To: <476326@nixpkgs.nixlore.dev>
References: <476326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476326/commits/a0a542cd369915a44db858d6d607effec33fdc85
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/auto-upgrade.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index 8bb445db9352..cbed9aa5c55f 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -220,7 +220,7 @@ in
 
   config = lib.mkMerge [
 
-    {
+    (lib.mkIf (!config.boot.isContainer) {
       system = {
         autoUpgrade.rebootTriggers = [
           config.system.build.initialRamdisk
@@ -242,10 +242,16 @@ in
           text = lib.concatMapStringsSep "\n" (drv: drv.outPath) config.system.autoUpgrade.rebootTriggers;
         };
       };
-    }
+    })
 
     (lib.mkIf cfg.enable {
       assertions = [
+        {
+          assertion = !config.boot.isContainer;
+          message = ''
+            The option 'system.autoUpgrade.enable' cannot be enabled for a container.
+          '';
+        }
         {
           assertion = !((cfg.channel != null) && (cfg.flake != null));
           message = ''
