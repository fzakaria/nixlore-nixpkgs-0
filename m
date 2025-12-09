From: "Mingyi BAO" <bmyjacks@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/chrony: add pool support
Date: Tue, 09 Dec 2025 06:12:33 +0000
Message-ID: <469195.patch.4764971a7517@nixpkgs.nixlore.dev>
In-Reply-To: <469195@nixpkgs.nixlore.dev>
References: <469195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469195/commits/4764971a751788332034646dada6f9b31a557500
X-GitHub-Login: bmyjacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/ntp/chrony.nix        | 30 +++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
index f852d7a8210a..9d00a35d0f7b 100644
--- a/nixos/modules/services/networking/ntp/chrony.nix
+++ b/nixos/modules/services/networking/ntp/chrony.nix
@@ -19,9 +19,13 @@ let
       server: "server " + server + " " + cfg.serverOption + lib.optionalString (cfg.enableNTS) " nts"
     ) cfg.servers}
 
+    ${lib.concatMapStringsSep "\n" (
+      pool: "pool " + pool + " " + cfg.poolOption + lib.optionalString (cfg.enableNTS) " nts"
+    ) cfg.pools}
+
     ${lib.optionalString (
-      cfg.initstepslew.enabled && (cfg.servers != [ ])
-    ) "initstepslew ${toString cfg.initstepslew.threshold} ${lib.concatStringsSep " " cfg.servers}"}
+      cfg.initstepslew.enabled && ((cfg.servers != [ ]) || (cfg.pools != [ ]))
+    ) "initstepslew ${toString cfg.initstepslew.threshold} ${lib.concatStringsSep " " (cfg.servers ++ cfg.pools)}"}
 
     driftfile ${driftFile}
     keyfile ${keyFile}
@@ -67,6 +71,14 @@ in
         '';
       };
 
+      pools = lib.mkOption {
+        default = [ ];
+        type = lib.types.listOf lib.types.str;
+        description = ''
+          The set of NTP pools from which to synchronise.
+        '';
+      };
+
       serverOption = lib.mkOption {
         default = "iburst";
         type = lib.types.enum [
@@ -84,6 +96,20 @@ in
         '';
       };
 
+      poolOption = lib.mkOption {
+        default = "iburst";
+        type = lib.types.enum [
+          "iburst"
+          "offline"
+        ];
+        description = ''
+          Set option for pool directives.
+
+          Default is the same as server option. Use `iburst` to rapidly poll on
+          startup. Use `offline` to prevent polling on startup.
+        '';
+      };
+
       enableMemoryLocking = lib.mkOption {
         type = lib.types.bool;
         default =
