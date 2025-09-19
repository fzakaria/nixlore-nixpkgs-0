From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/miniflux: cleanup apparmor profile
Date: Fri, 19 Sep 2025 18:34:16 +0000
Message-ID: <444413.patch.2bda2d98a528@nixpkgs.nixlore.dev>
In-Reply-To: <444413@nixpkgs.nixlore.dev>
References: <444413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444413/commits/2bda2d98a5284e66dae006ebc0e7ddbcc823934f
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since apparmor 4.0 support for transparent hugepage is included via the
base abstraction.

https://gitlab.com/apparmor/apparmor/-/commit/3844e4522086897fa0ff2f5f049c61cffb845d80
---
 nixos/modules/services/web-apps/miniflux.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
index db51ee10e263..a2ed4c5f6f46 100644
--- a/nixos/modules/services/web-apps/miniflux.nix
+++ b/nixos/modules/services/web-apps/miniflux.nix
@@ -189,7 +189,6 @@ in
         include <abstractions/golang>
         include "${pkgs.apparmorRulesFromClosure { name = "miniflux"; } cfg.package}"
         r ${cfg.package}/bin/miniflux,
-        r @{sys}/kernel/mm/transparent_hugepage/hpage_pmd_size,
         rw /run/miniflux/**,
       }
     '';
