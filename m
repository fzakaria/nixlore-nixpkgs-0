From: "Ladas552" <me@ladas552.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/watt: add extraFlags option
Date: Thu, 22 Oct 2026 05:41:35 +0000
Message-ID: <577192.patch.030a4f7c604e@nixpkgs.nixlore.dev>
In-Reply-To: <577192@nixpkgs.nixlore.dev>
References: <577192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577192/commits/030a4f7c604eed7749e8b9729346d5224791d9e1
X-GitHub-Login: Ladas552
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/watt.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/hardware/watt.nix b/nixos/modules/services/hardware/watt.nix
index 56b3d6f5036d..a2f959c9e711 100644
--- a/nixos/modules/services/hardware/watt.nix
+++ b/nixos/modules/services/hardware/watt.nix
@@ -11,8 +11,9 @@ let
     mkEnableOption
     mkPackageOption
     getExe
+    concatStringsSep
     ;
-  inherit (lib.types) submodule;
+  inherit (lib.types) listOf str submodule;
 
   cfg = config.services.watt;
 
@@ -38,6 +39,16 @@ in
       type = submodule { freeformType = format.type; };
       description = "Configuration for Watt. Options at https://github.com/notaShelf/watt";
     };
+
+    extraFlags = mkOption {
+      type = listOf str;
+      default = [ ];
+      example = [ "-q" ];
+      description = ''
+        Extra flags passed to the Watt command in the service definition.
+      '';
+    };
+
   };
 
   config = mkIf cfg.enable {
@@ -59,7 +70,7 @@ in
       conflicts = map (service: "${service}.service") conflictingServices;
       serviceConfig = {
         WorkingDirectory = "";
-        ExecStart = getExe cfg.package;
+        ExecStart = "${getExe cfg.package} ${concatStringsSep " " cfg.extraFlags}";
         Restart = "on-failure";
 
         RuntimeDirectory = "watt";
