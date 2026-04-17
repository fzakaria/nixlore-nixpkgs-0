From: "ElnuDev" <elnu@elnu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] icingaweb2: don't hard-code nginx user in service
Date: Fri, 17 Apr 2026 02:13:41 +0000
Message-ID: <510765.patch.7028da51c2c1@nixpkgs.nixlore.dev>
In-Reply-To: <510765@nixpkgs.nixlore.dev>
References: <510765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510765/commits/7028da51c2c10f24cb60dc0c7fa852736be44971
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix b/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix
index 597d4951a0db..b7d9dd3dbfe1 100644
--- a/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix
+++ b/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix
@@ -200,8 +200,8 @@ in
           date.timezone = "${cfg.timezone}"
         '';
         settings = mapAttrs (name: mkDefault) {
-          "listen.owner" = "nginx";
-          "listen.group" = "nginx";
+          "listen.owner" = config.services.nginx.user;
+          "listen.group" = config.services.nginx.group;
           "listen.mode" = "0600";
           "pm" = "dynamic";
           "pm.max_children" = 75;
