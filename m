From: "max" <max@p2502.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networking/firewall-nftables: add extraInputRulesEarly to enable drop rules
Date: Sun, 10 Aug 2025 10:39:43 +0000
Message-ID: <432491.patch.60074b67c3a6@nixpkgs.nixlore.dev>
In-Reply-To: <432491@nixpkgs.nixlore.dev>
References: <432491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432491/commits/60074b67c3a638ea5ac2d848403958b83b6fa0d0
X-GitHub-Login: pr2502
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this change introduces option `networking.firewall.extraInputRulesEarly`
for the NFT based firewall configuration. the purpose of this function is
to allow adding `drop` rules into the input chain while using the existing
`networking.firewall.allowed{TCP,UDP}Port{,Range}s`. this is necessary
because the `accept` rules generated but allowedPorts are terminal and rules
added via the existing `networking.firewall.extraInputRules` cannot affect
packets matching them.
---
 .../services/networking/firewall-nftables.nix    | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/modules/services/networking/firewall-nftables.nix b/nixos/modules/services/networking/firewall-nftables.nix
index d9695c0e4d27..1e3266a13558 100644
--- a/nixos/modules/services/networking/firewall-nftables.nix
+++ b/nixos/modules/services/networking/firewall-nftables.nix
@@ -35,6 +35,20 @@ in
         '';
       };
 
+      extraInputRulesEarly = lib.mkOption {
+        type = lib.types.lines;
+        default = "";
+        example = "ip saddr { 192.0.2.0/24, 2001:db8::/32 } counter drop";
+        description = ''
+          Additional nftables rules to be added at the beginning of
+          input-allow chain. This precedes all the rules produced by
+          `networking.firewall.allowed{TCP,UDP}Port{s,Ranges}` so you can use it
+          to drop packets which would be allowed by those options.
+
+          This option only works with the nftables based firewall.
+        '';
+      };
+
       extraForwardRules = lib.mkOption {
         type = lib.types.lines;
         default = "";
@@ -148,6 +162,8 @@ in
 
       chain input-allow {
 
+        ${cfg.extraInputRulesEarly}
+
         ${lib.concatStrings (
           lib.mapAttrsToList (
             iface: cfg:
