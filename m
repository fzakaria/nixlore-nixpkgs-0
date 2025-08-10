From: "Daniel Thwaites" <danth@danth.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-optimise: mark service as oneshot
Date: Sun, 10 Aug 2025 16:37:01 +0000
Message-ID: <432565.patch.6af46cb083fc@nixpkgs.nixlore.dev>
In-Reply-To: <432565@nixpkgs.nixlore.dev>
References: <432565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432565/commits/6af46cb083fc4734f49ebf785b2f174da1e1709b
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-optimise.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nix-optimise.nix b/nixos/modules/services/misc/nix-optimise.nix
index ad12e9a83d2f..b5ba9b1958d0 100644
--- a/nixos/modules/services/misc/nix-optimise.nix
+++ b/nixos/modules/services/misc/nix-optimise.nix
@@ -67,7 +67,10 @@ in
         description = "Nix Store Optimiser";
         # No point this if the nix daemon (and thus the nix store) is outside
         unitConfig.ConditionPathIsReadWrite = "/nix/var/nix/daemon-socket";
-        serviceConfig.ExecStart = "${config.nix.package}/bin/nix-store --optimise";
+        serviceConfig = {
+          Type = "oneshot";
+          ExecStart = "${config.nix.package}/bin/nix-store --optimise";
+        };
         startAt = lib.optionals cfg.automatic cfg.dates;
         # do not start and delay when switching
         restartIfChanged = false;
