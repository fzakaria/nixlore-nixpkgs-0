From: "Francesco Pompo" <deade1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] Add description text regarding the dropping of IPv6 packets
Date: Sat, 02 May 2026 15:54:44 +0000
Message-ID: <515902.patch.8923b2808335@nixpkgs.nixlore.dev>
In-Reply-To: <515902@nixpkgs.nixlore.dev>
References: <515902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515902/commits/8923b2808335e0e0eb9001833334bffbded44a62
X-GitHub-Login: deade1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tor.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/tor.nix b/nixos/modules/services/networking/tor.nix
index 3445d72fb037..2d9c4a406a90 100644
--- a/nixos/modules/services/networking/tor.nix
+++ b/nixos/modules/services/networking/tor.nix
@@ -59,7 +59,7 @@ in
       };
 
       client = {
-        enable = lib.mkEnableOption "the routing of all traffic of the current machine through Tor. Does not act as a router for other machines.";
+        enable = lib.mkEnableOption "the routing of all traffic of the current machine through Tor. Does not act as a router for other machines. IPv6 traffic is not routed and it is dropped.";
 
         clearnetProxy = {
           enable = lib.mkEnableOption "a squid instance that can perform requests without being routed through Tor.";
@@ -97,7 +97,7 @@ in
       };
 
       router = {
-        enable = lib.mkEnableOption "the routing of all received traffic through Tor. Does not act as a router for the current machine.";
+        enable = lib.mkEnableOption "the routing of all received traffic through Tor. Does not act as a router for the current machine. IPv6 traffic is not routed and it is dropped.";
 
         allowedDestinations = lib.mkOption {
           type = lib.types.listOf lib.types.str;
