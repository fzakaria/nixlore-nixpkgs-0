From: "Erin of Yukis" <erin-dev@yukis.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/goatcounter: Always run with `-automigrate` flag
Date: Mon, 27 Apr 2026 17:18:09 +0000
Message-ID: <514110.patch.73cdb80c8c0d@nixpkgs.nixlore.dev>
In-Reply-To: <514110@nixpkgs.nixlore.dev>
References: <514110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514110/commits/73cdb80c8c0df19860ec8e381e55fedb510ecc25
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is mentioned by upstream to ensure migrations are always performed
automatically on upgrade:
https://github.com/arp242/goatcounter#updating
---
 nixos/modules/services/web-apps/goatcounter.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/goatcounter.nix b/nixos/modules/services/web-apps/goatcounter.nix
index 318915fb88ff..1f024f239d5a 100644
--- a/nixos/modules/services/web-apps/goatcounter.nix
+++ b/nixos/modules/services/web-apps/goatcounter.nix
@@ -59,6 +59,7 @@ in
           [
             (lib.getExe cfg.package)
             "serve"
+            "-automigrate"
             "-listen"
             "${cfg.address}:${toString cfg.port}"
           ]
