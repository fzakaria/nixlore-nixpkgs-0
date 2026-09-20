From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/{nat,firewall}: translate legacy interface wildcards for nftables
Date: Sun, 20 Sep 2026 16:50:01 +0000
Message-ID: <565287.patch.01b989ed4f52@nixpkgs.nixlore.dev>
In-Reply-To: <565287@nixpkgs.nixlore.dev>
References: <565287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565287/commits/01b989ed4f5234a05e6a5778883d938d32d7be6b
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Translate the iptables-style trailing plus to an nftables asterisk in
NAT postrouting and forwarding, and in trusted firewall input. Keep
exact interface names and prefixes in the same set.

Treat a bare plus as a match on any input interface. Require an input
interface for NAT so locally generated traffic keeps its source address.

Assisted-by: OpenCode (Grok 4.6)
Assisted-by: ChatGPT (GPT-6)
Assisted-by: Codex (GPT-6.2-sol)
---
 .../services/networking/firewall-nftables.nix | 13 ++++++++---
 .../services/networking/nat-nftables.nix      | 22 ++++++++++++++-----
 2 files changed, 27 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/firewall-nftables.nix b/nixos/modules/services/networking/firewall-nftables.nix
index 093160e78dbf..f7e8c31c4e6a 100644
--- a/nixos/modules/services/networking/firewall-nftables.nix
+++ b/nixos/modules/services/networking/firewall-nftables.nix
@@ -8,7 +8,14 @@ let
 
   cfg = config.networking.firewall;
 
-  ifaceSet = lib.concatStringsSep ", " (map (x: ''"${x}"'') cfg.trustedInterfaces);
+  # iptables uses a trailing "+" for interface prefixes, while nftables uses "*".
+  ifaceSet = lib.concatMapStringsSep ", " (
+    iface: ''"${if lib.hasSuffix "+" iface then lib.removeSuffix "+" iface + "*" else iface}"''
+  ) cfg.trustedInterfaces;
+  # A bare "+" already matches every input interface, including loopback.
+  trustedIfaceMatch = lib.optionalString (
+    !(lib.elem "+" cfg.trustedInterfaces)
+  ) "iifname { ${ifaceSet} } ";
 
   portsToNftSet =
     ports: portRanges:
@@ -114,8 +121,8 @@ in
         type filter hook input priority filter; policy drop;
 
         ${lib.optionalString (
-          ifaceSet != ""
-        ) ''iifname { ${ifaceSet} } accept comment "trusted interfaces"''}
+          cfg.trustedInterfaces != [ ]
+        ) ''${trustedIfaceMatch}accept comment "trusted interfaces"''}
 
         # Multicast ICMPv6 echo replies get marked as invalid by conntrack.
         # Accept them before conntrack to avoid dropped replies.
diff --git a/nixos/modules/services/networking/nat-nftables.nix b/nixos/modules/services/networking/nat-nftables.nix
index 891559071c9e..512808909f8c 100644
--- a/nixos/modules/services/networking/nat-nftables.nix
+++ b/nixos/modules/services/networking/nat-nftables.nix
@@ -12,7 +12,19 @@ let
   toNftSet = list: concatStringsSep ", " list;
   toNftRange = ports: replaceStrings [ ":" ] [ "-" ] (toString ports);
 
-  ifaceSet = toNftSet (map (x: ''"${x}"'') cfg.internalInterfaces);
+  # iptables uses a trailing "+" for interface prefixes, while nftables uses "*".
+  ifaceSet = toNftSet (
+    map (
+      iface: ''"${if hasSuffix "+" iface then removeSuffix "+" iface + "*" else iface}"''
+    ) cfg.internalInterfaces
+  );
+  ifaceMatch =
+    if elem "+" cfg.internalInterfaces then
+      # A bare "+" matches forwarded traffic with any input interface.
+      "meta iif != 0"
+    else
+      "iifname { ${ifaceSet} }";
+
   ipSet = toNftSet cfg.internalIPs;
   ipv6Set = toNftSet cfg.internalIPv6s;
   oifExpr = optionalString (cfg.externalInterface != null) ''oifname "${cfg.externalInterface}"'';
@@ -94,8 +106,8 @@ let
       chain post {
         type nat hook postrouting priority srcnat;
 
-        ${optionalString (ifaceSet != "") ''
-          iifname { ${ifaceSet} } ${oifExpr} ${dest} comment "from internal interfaces"
+        ${optionalString (cfg.internalInterfaces != [ ]) ''
+          ${ifaceMatch} ${oifExpr} ${dest} comment "from internal interfaces"
         ''}
         ${optionalString (ipSet != "") ''
           ${ipVer} saddr { ${ipSet} } ${oifExpr} ${dest} comment "from internal IPs"
@@ -161,8 +173,8 @@ in
     };
 
     networking.firewall.extraForwardRules = optionalString config.networking.firewall.filterForward ''
-      ${optionalString (ifaceSet != "") ''
-        iifname { ${ifaceSet} } ${oifExpr} accept comment "from internal interfaces"
+      ${optionalString (cfg.internalInterfaces != [ ]) ''
+        ${ifaceMatch} ${oifExpr} accept comment "from internal interfaces"
       ''}
       ${optionalString (ipSet != "") ''
         ip saddr { ${ipSet} } ${oifExpr} accept comment "from internal IPs"
