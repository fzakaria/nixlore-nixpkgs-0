From: "ZHANG Yuntian" <yt@radxa.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/irqbalance: add package option
Date: Tue, 02 Sep 2025 03:39:54 +0000
Message-ID: <439411.patch.1f0dfd6c7019@nixpkgs.nixlore.dev>
In-Reply-To: <439411@nixpkgs.nixlore.dev>
References: <439411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439411/commits/1f0dfd6c7019d8e9aea47bd4d9b161de850958ea
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it easier to override packages.
---
 nixos/modules/services/hardware/irqbalance.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/hardware/irqbalance.nix b/nixos/modules/services/hardware/irqbalance.nix
index 56a5db930d06..1235f72cce9c 100644
--- a/nixos/modules/services/hardware/irqbalance.nix
+++ b/nixos/modules/services/hardware/irqbalance.nix
@@ -11,15 +11,21 @@ let
 
 in
 {
-  options.services.irqbalance.enable = lib.mkEnableOption "irqbalance daemon";
+  options.services.irqbalance = {
+
+    enable = lib.mkEnableOption "irqbalance daemon";
+
+    package = lib.mkPackageOption pkgs "irqbalance" { };
+
+  };
 
   config = lib.mkIf cfg.enable {
 
-    environment.systemPackages = [ pkgs.irqbalance ];
+    environment.systemPackages = [ cfg.package ];
 
     systemd.services.irqbalance.wantedBy = [ "multi-user.target" ];
 
-    systemd.packages = [ pkgs.irqbalance ];
+    systemd.packages = [ cfg.package ];
 
   };
 
