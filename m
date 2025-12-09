From: "Mingyi BAO" <bmyjacks@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/chrony: reformat code
Date: Tue, 09 Dec 2025 06:12:34 +0000
Message-ID: <469195.patch.6f316e012847@nixpkgs.nixlore.dev>
In-Reply-To: <469195@nixpkgs.nixlore.dev>
References: <469195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469195/commits/6f316e01284765470eb825bab82b6172197ce3f6
X-GitHub-Login: bmyjacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ntp/chrony.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
index 9d00a35d0f7b..fe8082126ba1 100644
--- a/nixos/modules/services/networking/ntp/chrony.nix
+++ b/nixos/modules/services/networking/ntp/chrony.nix
@@ -23,9 +23,11 @@ let
       pool: "pool " + pool + " " + cfg.poolOption + lib.optionalString (cfg.enableNTS) " nts"
     ) cfg.pools}
 
-    ${lib.optionalString (
-      cfg.initstepslew.enabled && ((cfg.servers != [ ]) || (cfg.pools != [ ]))
-    ) "initstepslew ${toString cfg.initstepslew.threshold} ${lib.concatStringsSep " " (cfg.servers ++ cfg.pools)}"}
+    ${lib.optionalString (cfg.initstepslew.enabled && ((cfg.servers != [ ]) || (cfg.pools != [ ])))
+      "initstepslew ${toString cfg.initstepslew.threshold} ${
+        lib.concatStringsSep " " (cfg.servers ++ cfg.pools)
+      }"
+    }
 
     driftfile ${driftFile}
     keyfile ${keyFile}
