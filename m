From: "Fatih Altinok" <fatihaltinok@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/crab-hole: Add `openFirewall` option to `services.crab-hole`
Date: Thu, 23 Jul 2026 20:04:27 +0000
Message-ID: <545002.patch.6718b04e1356@nixpkgs.nixlore.dev>
In-Reply-To: <545002@nixpkgs.nixlore.dev>
References: <545002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545002/commits/6718b04e13563ced9be8a616d85187ac0d384583
X-GitHub-Login: frontsideair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `openFirewall` option similar to pi-hole for easier usage. Fixes #542947
---
 nixos/modules/services/networking/crab-hole.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/networking/crab-hole.nix b/nixos/modules/services/networking/crab-hole.nix
index 31af31e7a225..47cb35066d30 100644
--- a/nixos/modules/services/networking/crab-hole.nix
+++ b/nixos/modules/services/networking/crab-hole.nix
@@ -35,6 +35,12 @@ in
 
       package = lib.mkPackageOption pkgs "crab-hole" { };
 
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Open ports in the firewall for crab-hole's DNS server.";
+      };
+
       supplementaryGroups = lib.mkOption {
         type = lib.types.listOf lib.types.str;
         default = [ ];
@@ -170,6 +176,11 @@ in
         RestartSec = 1;
       };
     };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedUDPPorts = [ 53 ];
+      allowedTCPPorts = [ 53 ];
+    };
   };
 
   meta.maintainers = [
