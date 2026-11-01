From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/immich: inherit maintainers from immich package
Date: Sun, 01 Nov 2026 18:08:20 +0000
Message-ID: <581862.patch.a05cac8b4385@nixpkgs.nixlore.dev>
In-Reply-To: <581862@nixpkgs.nixlore.dev>
References: <581862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581862/commits/a05cac8b43850fffebfa8ef5abc2e00e0a520a65
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/immich.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index 933c8b1682cb..1d58bf2e5468 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -493,6 +493,6 @@ in
     users.groups = mkIf (cfg.group == "immich") { immich = { }; };
   };
   meta = {
-    maintainers = with lib.maintainers; [ jvanbruegge ];
+    inherit (pkgs.immich.meta) maintainers;
   };
 }
