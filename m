From: "XlNTARO" <dmitrolutianskiy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upower: fix missing expectBatteryRecalibration
Date: Mon, 15 Jun 2026 14:46:57 +0000
Message-ID: <531978.patch.76cc89b11088@nixpkgs.nixlore.dev>
In-Reply-To: <531978@nixpkgs.nixlore.dev>
References: <531978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531978/commits/76cc89b11088c53430536ac8b25c8cf1edac6f49
X-GitHub-Login: Xlntaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/upower.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/hardware/upower.nix b/nixos/modules/services/hardware/upower.nix
index 8853ea9c1a83..e95c438b544c 100644
--- a/nixos/modules/services/hardware/upower.nix
+++ b/nixos/modules/services/hardware/upower.nix
@@ -211,6 +211,14 @@ in
           to `true`.
         '';
       };
+      expectBatteryRecalibration = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Lets you override the logic which would have shut down your laptop while
+          performing a battery recalibration.
+        '';
+      };
 
     };
 
@@ -261,6 +269,7 @@ in
         TimeAction = cfg.timeAction;
         AllowRiskyCriticalPowerAction = cfg.allowRiskyCriticalPowerAction;
         CriticalPowerAction = cfg.criticalPowerAction;
+        ExpectBatteryRecalibration = cfg.expectBatteryRecalibration;
       };
     };
   };
