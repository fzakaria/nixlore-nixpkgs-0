From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/automatic-timezoned: whitelist the geoclue demo agent
Date: Mon, 30 Nov 2026 04:55:04 +0000
Message-ID: <595381.patch.f87a7d76fdda@nixpkgs.nixlore.dev>
In-Reply-To: <595381@nixpkgs.nixlore.dev>
References: <595381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595381/commits/f87a7d76fdda602f9abf95ed911132cffa27334f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/automatic-timezoned.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/system/automatic-timezoned.nix b/nixos/modules/services/system/automatic-timezoned.nix
index c1156a269d39..d1bf393d43ba 100644
--- a/nixos/modules/services/system/automatic-timezoned.nix
+++ b/nixos/modules/services/system/automatic-timezoned.nix
@@ -72,6 +72,7 @@ in
 
     services.geoclue2 = {
       enable = true;
+      whitelistedAgents = lib.mkOptionDefault [ "geoclue-demo-agent" ];
       appConfig.automatic-timezoned = {
         isAllowed = true;
         isSystem = true;
