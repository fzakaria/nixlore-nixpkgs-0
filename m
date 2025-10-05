From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/68] nixos/freeradius: replace `preStart` with `ExecStartPre`
Date: Sun, 05 Oct 2025 08:03:07 +0000
Message-ID: <448763.patch.5d41770eb3eb@nixpkgs.nixlore.dev>
In-Reply-To: <448763@nixpkgs.nixlore.dev>
References: <448763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448763/commits/5d41770eb3ebb3953588ed8bfb0e2aa00b37ffa3
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/freeradius.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/freeradius.nix b/nixos/modules/services/networking/freeradius.nix
index cd766f919579..569734f6d70b 100644
--- a/nixos/modules/services/networking/freeradius.nix
+++ b/nixos/modules/services/networking/freeradius.nix
@@ -13,11 +13,9 @@ let
     wantedBy = [ "multi-user.target" ];
     after = [ "network.target" ];
     wants = [ "network.target" ];
-    preStart = ''
-      ${cfg.package}/bin/radiusd -C -d ${cfg.configDir} -l stdout
-    '';
 
     serviceConfig = {
+      ExecStartPre = "${cfg.package}/bin/radiusd -C -d ${cfg.configDir} -l stdout";
       ExecStart =
         "${cfg.package}/bin/radiusd -f -d ${cfg.configDir} -l stdout" + lib.optionalString cfg.debug " -xx";
       ExecReload = [
