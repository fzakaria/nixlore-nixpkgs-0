From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/network-interfaces-scripted: support IPv6 next-hop for IPv4 routes
Date: Sun, 07 Sep 2025 13:52:37 +0000
Message-ID: <440943.patch.73e36ecb53fc@nixpkgs.nixlore.dev>
In-Reply-To: <440943@nixpkgs.nixlore.dev>
References: <440943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440943/commits/73e36ecb53fcdf4cbab8280ed7cfdaca43a49c91
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this patch it worked under the networkd network-interface mode, but not under the scripted mode.
---
 nixos/modules/tasks/network-interfaces-scripted.nix | 4 +++-
 nixos/tests/networking/networkd-and-scripted.nix    | 8 +++++++-
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index 9e6529e487b4..69b9779466b5 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -267,7 +267,9 @@ let
                 route:
                 let
                   cidr = "${route.address}/${toString route.prefixLength}";
-                  via = optionalString (route.via != null) ''via "${route.via}"'';
+                  # Required for IPv6 next-hop for IPv4 route
+                  inet = "inet" + (if lib.types.address.ipv6.check route.via then "6" else "");
+                  via = optionalString (route.via != null) ''via ${inet} "${route.via}"'';
                   options = concatStrings (mapAttrsToList (name: val: "${name} ${val} ") route.options);
                   type = toString route.type;
                 in
diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
index b75f82218a69..099feb3e192b 100644
--- a/nixos/tests/networking/networkd-and-scripted.nix
+++ b/nixos/tests/networking/networkd-and-scripted.nix
@@ -1256,6 +1256,11 @@ let
               prefixLength = 24;
               via = "192.168.1.1";
             }
+            {
+              address = "192.168.3.0";
+              prefixLength = 24;
+              via = "2001:1470:fffd:2097::1";
+            }
           ];
         };
         virtualisation.vlans = [ ];
@@ -1266,6 +1271,7 @@ let
             "10.0.0.0/16 proto static scope link mtu 1500",
             "192.168.1.0/24 proto kernel scope link src 192.168.1.2",
             "192.168.2.0/24 via 192.168.1.1 proto static",
+            "192.168.3.0/24 via inet6 2001:1470:fffd:2097::1 proto static",
         ]
 
         targetIPv6Table = [
@@ -1278,7 +1284,7 @@ let
         machine.wait_for_unit("network.target")
 
         with subtest("test routing tables"):
-            ipv4Table = machine.succeed("ip -4 route list dev eth0 | head -n3").strip()
+            ipv4Table = machine.succeed("ip -4 route list dev eth0 | head -n4").strip()
             ipv6Table = machine.succeed("ip -6 route list dev eth0 | head -n3").strip()
             assert [
                 l.strip() for l in ipv4Table.splitlines()
