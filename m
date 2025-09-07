From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/network-interfaces: type IP addresses for gatewayOpts
Date: Sun, 07 Sep 2025 13:52:36 +0000
Message-ID: <440943.patch.8dfdc4453e9f@nixpkgs.nixlore.dev>
In-Reply-To: <440943@nixpkgs.nixlore.dev>
References: <440943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440943/commits/8dfdc4453e9f8adad48c0ac75414a128bdb86ff9
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 3ba3de14e47a..9089ae4e2fd9 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -162,7 +162,9 @@ let
   gatewayCoerce = address: { inherit address; };
 
   gatewayOpts =
+    v:
     { ... }:
+    assert v == 4 || v == 6;
     {
 
       options = {
@@ -670,7 +672,7 @@ in
         interface = "enp3s0";
         source = "131.211.84.2";
       };
-      type = types.nullOr (types.coercedTo types.str gatewayCoerce (types.submodule gatewayOpts));
+      type = types.nullOr (types.coercedTo types.str gatewayCoerce (types.submodule (gatewayOpts 4)));
       description = ''
         The default gateway. It can be left empty if it is auto-detected through DHCP.
         It can be specified as a string or an option set along with a network interface.
@@ -684,7 +686,7 @@ in
         interface = "enp3s0";
         source = "2001:4d0:1e04:895::2";
       };
-      type = types.nullOr (types.coercedTo types.str gatewayCoerce (types.submodule gatewayOpts));
+      type = types.nullOr (types.coercedTo types.str gatewayCoerce (types.submodule (gatewayOpts 6)));
       description = ''
         The default ipv6 gateway. It can be left empty if it is auto-detected through DHCP.
         It can be specified as a string or an option set along with a network interface.
