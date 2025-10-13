From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/esdm: add kernel seeder service and cleanup maintainers
Date: Mon, 13 Oct 2025 19:18:15 +0000
Message-ID: <451758.patch.6e19ebafa0e0@nixpkgs.nixlore.dev>
In-Reply-To: <451758@nixpkgs.nixlore.dev>
References: <451758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451758/commits/6e19ebafa0e03a1c9ef2063cf3307fae5f678f71
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 nixos/modules/services/security/esdm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/esdm.nix b/nixos/modules/services/security/esdm.nix
index 398bd8a08917..44a74813fe01 100644
--- a/nixos/modules/services/security/esdm.nix
+++ b/nixos/modules/services/security/esdm.nix
@@ -45,6 +45,7 @@ in
       {
         systemd.packages = [ cfg.package ];
         systemd.services."esdm-server".wantedBy = [ "basic.target" ];
+        systemd.services."esdm-kernel-seeder".wantedBy = [ "basic.target" ];
       }
       # It is necessary to set those options for these services to be started by systemd in NixOS
       (lib.mkIf cfg.enableLinuxCompatServices {
@@ -64,7 +65,6 @@ in
   );
 
   meta.maintainers = with lib.maintainers; [
-    orichter
     thillux
   ];
 }
