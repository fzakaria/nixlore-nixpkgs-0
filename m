From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/miniflux: use golang apparmor abstraction
Date: Fri, 19 Sep 2025 18:34:15 +0000
Message-ID: <444413.patch.00a6cc5bc104@nixpkgs.nixlore.dev>
In-Reply-To: <444413@nixpkgs.nixlore.dev>
References: <444413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444413/commits/00a6cc5bc104fbda703aa402101eb39d88da8e14
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch fixes "DENIED" audit log entries of `nixosTests.miniflux`.
---
 nixos/modules/services/web-apps/miniflux.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
index 8b89c03b24bc..db51ee10e263 100644
--- a/nixos/modules/services/web-apps/miniflux.nix
+++ b/nixos/modules/services/web-apps/miniflux.nix
@@ -186,6 +186,7 @@ in
         include <abstractions/base>
         include <abstractions/nameservice>
         include <abstractions/ssl_certs>
+        include <abstractions/golang>
         include "${pkgs.apparmorRulesFromClosure { name = "miniflux"; } cfg.package}"
         r ${cfg.package}/bin/miniflux,
         r @{sys}/kernel/mm/transparent_hugepage/hpage_pmd_size,
