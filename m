From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/polkit: reload instead of restart on system path change
Date: Thu, 10 Dec 2026 10:46:37 +0000
Message-ID: <600279.patch.49be54137cbd@nixpkgs.nixlore.dev>
In-Reply-To: <600279@nixpkgs.nixlore.dev>
References: <600279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600279/commits/49be54137cbde699a56ddce3297fd41af652ded6
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/polkit.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
index 58197f44b029..dc26e956568d 100644
--- a/nixos/modules/security/polkit.nix
+++ b/nixos/modules/security/polkit.nix
@@ -113,9 +113,10 @@ in
     systemd.packages = [ cfg.package.out ];
 
     systemd.services.polkit = {
-      restartTriggers = [ config.system.path ];
+      restartTriggers = [ cfg.package.out ];
       reloadTriggers = [
         config.environment.etc."polkit-1/rules.d/10-nixos.rules".source
+        config.system.path
       ];
       serviceConfig.ExecStart = [
         # nuke default ExecStart
