From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nfc-nci: remove forced module loading
Date: Fri, 17 Jul 2026 11:33:07 +0000
Message-ID: <542922.patch.0f9db2ae74e6@nixpkgs.nixlore.dev>
In-Reply-To: <542922@nixpkgs.nixlore.dev>
References: <542922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542922/commits/0f9db2ae74e6783eef2d692c8f768caff2bd89e1
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/nfc-nci.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/hardware/nfc-nci.nix b/nixos/modules/hardware/nfc-nci.nix
index 21c2e859ad8d..3bea93934e12 100644
--- a/nixos/modules/hardware/nfc-nci.nix
+++ b/nixos/modules/hardware/nfc-nci.nix
@@ -181,10 +181,6 @@ in
       config.boot.kernelPackages.nxp-pn5xx
     ];
 
-    boot.kernelModules = [
-      "nxp-pn5xx"
-    ];
-
     # libnfc-nci calls sched_setscheduler via pthread_setschedparam, which would be blocked by upstream SystemCallFilter=~@resources
     systemd.services.pcscd.serviceConfig.SystemCallFilter = lib.mkIf cfg.enableIFD [
       "sched_setscheduler"
