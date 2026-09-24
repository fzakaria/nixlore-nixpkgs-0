From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/netbird: add assertion for nftables ruleset flushing"
Date: Thu, 24 Sep 2026 15:44:51 +0000
Message-ID: <566552.patch.8ab0f1471e77@nixpkgs.nixlore.dev>
In-Reply-To: <566552@nixpkgs.nixlore.dev>
References: <566552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566552/commits/8ab0f1471e77af0270c371b9cbdb80e0b49d4620
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 0c9c66b6be791508c7f9a6be512dbfcbe79e8690.
---
 nixos/modules/services/networking/netbird.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index c9d57f02970d..d2fe3de9db97 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -501,13 +501,6 @@ in
       };
     })
     {
-      assertions = lib.optionals (cfg.clients != { }) [
-        {
-          assertion = !(config.networking.nftables.enable && config.networking.nftables.flushRuleset);
-          message = "networking.nftables.flushRuleset is enabled, which will flush the nftables tables installed by services.netbird.clients. Flushing these tables will break netbird functionality including DNS resolution and network routing.";
-        }
-      ];
-
       boot.extraModulePackages = optional (
         cfg.clients != { } && (versionOlder kernel.version "5.6")
       ) kernelPackages.wireguard;
