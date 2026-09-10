From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netbird: add assertion for nftables ruleset flushing
Date: Thu, 10 Sep 2026 13:59:08 +0000
Message-ID: <561928.patch.0c9c66b6be79@nixpkgs.nixlore.dev>
In-Reply-To: <561928@nixpkgs.nixlore.dev>
References: <561928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561928/commits/0c9c66b6be791508c7f9a6be512dbfcbe79e8690
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/netbird.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index d2fe3de9db97..c9d57f02970d 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -501,6 +501,13 @@ in
       };
     })
     {
+      assertions = lib.optionals (cfg.clients != { }) [
+        {
+          assertion = !(config.networking.nftables.enable && config.networking.nftables.flushRuleset);
+          message = "networking.nftables.flushRuleset is enabled, which will flush the nftables tables installed by services.netbird.clients. Flushing these tables will break netbird functionality including DNS resolution and network routing.";
+        }
+      ];
+
       boot.extraModulePackages = optional (
         cfg.clients != { } && (versionOlder kernel.version "5.6")
       ) kernelPackages.wireguard;
