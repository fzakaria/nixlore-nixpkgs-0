From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/goatcounter: add automigrate flag by default
Date: Thu, 22 Jan 2026 23:56:24 +0000
Message-ID: <482854.patch.15fc6216799c@nixpkgs.nixlore.dev>
In-Reply-To: <482854@nixpkgs.nixlore.dev>
References: <482854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482854/commits/15fc6216799cb797407efd912ab15667a61a6af2
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sumner Evans <me@sumnerevans.com>
---
 nixos/modules/services/web-apps/goatcounter.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/goatcounter.nix b/nixos/modules/services/web-apps/goatcounter.nix
index 318915fb88ff..4e78ab4378ff 100644
--- a/nixos/modules/services/web-apps/goatcounter.nix
+++ b/nixos/modules/services/web-apps/goatcounter.nix
@@ -61,6 +61,7 @@ in
             "serve"
             "-listen"
             "${cfg.address}:${toString cfg.port}"
+            "-automigrate"
           ]
           ++ lib.optionals cfg.proxy [
             "-tls"
