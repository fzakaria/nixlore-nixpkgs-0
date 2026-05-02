From: "Francesco Pompo" <deade1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] VirtualAddrNetworkIPv4 -> virtualAddrNetworkIPv4
Date: Sat, 02 May 2026 15:54:47 +0000
Message-ID: <515902.patch.764b75ba4848@nixpkgs.nixlore.dev>
In-Reply-To: <515902@nixpkgs.nixlore.dev>
References: <515902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515902/commits/764b75ba4848bfcbefb692afafdaf3ac05b1b933
X-GitHub-Login: deade1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tor.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/tor.nix b/nixos/modules/services/networking/tor.nix
index a7c9a0414924..f2536c46c342 100644
--- a/nixos/modules/services/networking/tor.nix
+++ b/nixos/modules/services/networking/tor.nix
@@ -40,7 +40,7 @@ in
 
     networking.tor = {
 
-      VirtualAddrNetworkIPv4 = lib.mkOption {
+      virtualAddrNetworkIPv4 = lib.mkOption {
         type = lib.types.str;
         default = "10.64.0.0/10";
         description = "The virtual address space used by Tor.";
@@ -151,7 +151,7 @@ in
               ]
             );
 
-            VirtualAddrNetworkIPv4 = config.networking.tor.VirtualAddrNetworkIPv4;
+            VirtualAddrNetworkIPv4 = config.networking.tor.virtualAddrNetworkIPv4;
           };
 
         };
@@ -232,7 +232,7 @@ in
             # most network configurations have local IP addresses as DNS servers.
             ip daddr @excluded_destinations return
             ip protocol udp udp dport 53 dnat to 127.0.0.1:9053 # route dns before allowing local addresses
-            ip daddr @reserved_subnets ip daddr != ${config.networking.tor.VirtualAddrNetworkIPv4} return
+            ip daddr @reserved_subnets ip daddr != ${config.networking.tor.virtualAddrNetworkIPv4} return
 
             ip protocol tcp dnat to 127.0.0.1:9040 # this rewrites the dest addr but not the interface!
           }
@@ -275,7 +275,7 @@ in
           chain tor_nat_prerouting {
             type nat hook prerouting priority ${toString config.networking.tor.natPriority}
 
-            ip daddr @reserved_subnets ip daddr != ${config.networking.tor.VirtualAddrNetworkIPv4} return
+            ip daddr @reserved_subnets ip daddr != ${config.networking.tor.virtualAddrNetworkIPv4} return
             ip saddr @excluded_sources return
             ip daddr @excluded_destinations return
 
