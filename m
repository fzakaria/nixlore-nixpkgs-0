From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/firewall: allow extra table content with nftables
Date: Tue, 26 May 2026 10:33:07 +0000
Message-ID: <524405.patch.0fb93639b700@nixpkgs.nixlore.dev>
In-Reply-To: <524405@nixpkgs.nixlore.dev>
References: <524405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524405/commits/0fb93639b700d5cb81e341a26f68d091e63fddb5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is useful for shared definitions and data structures.
---
 .../services/networking/firewall-nftables.nix   | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/nixos/modules/services/networking/firewall-nftables.nix b/nixos/modules/services/networking/firewall-nftables.nix
index 093160e78dbf..2b38a23eb6b9 100644
--- a/nixos/modules/services/networking/firewall-nftables.nix
+++ b/nixos/modules/services/networking/firewall-nftables.nix
@@ -56,6 +56,21 @@ in
           This option only works with the nftables based firewall.
         '';
       };
+
+      extraTableDefinitions = lib.mkOption {
+        type = lib.types.lines;
+        default = "";
+        example = ''
+          define link_wan = {
+            ppp0
+          }
+        '';
+        description = ''
+          Additional definitions prepended to the `nixos-fw` inet table.
+
+          This option only works with the nftables based firewall.
+        '';
+      };
     };
   };
 
@@ -83,6 +98,8 @@ in
 
     networking.nftables.tables."nixos-fw".family = "inet";
     networking.nftables.tables."nixos-fw".content = ''
+      ${cfg.extraTableDefinitions}
+
       set temp-ports {
         comment "Temporarily opened ports"
         type inet_proto . inet_service
