From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/network-interfaces: type IP addresses for routes
Date: Sun, 07 Sep 2025 13:52:38 +0000
Message-ID: <440943.patch.d3e5f5a8d9c7@nixpkgs.nixlore.dev>
In-Reply-To: <440943@nixpkgs.nixlore.dev>
References: <440943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440943/commits/d3e5f5a8d9c7fac9a51b5b7892379ed7cdb15d6a
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 9089ae4e2fd9..2dc274bdca52 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -99,7 +99,7 @@ let
   routeOpts = v: {
     options = {
       address = mkOption {
-        type = types.str;
+        type = addrTypeDynamic v;
         description = "IPv${toString v} address of the network.";
       };
 
@@ -133,9 +133,9 @@ let
       };
 
       via = mkOption {
-        type = types.nullOr types.str;
+        type = types.nullOr (if v == 6 then lib.types.address.ipv6 else lib.types.address.ip);
         default = null;
-        description = "IPv${toString v} address of the next hop.";
+        description = "IP${if v == 4 then "v4" else ""} address of the next hop.";
       };
 
       options = mkOption {
