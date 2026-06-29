From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/containers: fix IPv4-mapped addresses
Date: Mon, 29 Jun 2026 12:26:19 +0000
Message-ID: <536638.patch.0d665774b30b@nixpkgs.nixlore.dev>
In-Reply-To: <536638@nixpkgs.nixlore.dev>
References: <536638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536638/commits/0d665774b30baedfbc11a785cd4eee25e556aae8
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lib.network.ipv6.fromString tries to parse the address and fails with
IPv4-mapped addresses, but we actually just want to extract the prefix,
so do this using string operations, as for IPv4.

Fixes issue #530543.
---
 nixos/modules/virtualisation/nixos-containers.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index dd9177a5bd21..a34b5075465a 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -524,8 +524,8 @@ let
     tmpfs = null;
   };
 
-  # Parses an IPv4 address with an optional prefix
-  ipv4FromString =
+  # Parses an IP address with an optional prefix
+  ipFromString =
     str:
     let
       segments = lib.splitString "/" str;
@@ -610,10 +610,10 @@ in
                                 networking.interfaces = lib.mkIf config.privateNetwork (
                                   lib.mkMerge [
                                     (lib.mkIf (config.localAddress != null) {
-                                      eth0.ipv4.addresses = [ (ipv4FromString config.localAddress) ];
+                                      eth0.ipv4.addresses = [ (ipFromString config.localAddress) ];
                                     })
                                     (lib.mkIf (config.localAddress6 != null) {
-                                      eth0.ipv6.addresses = [ (lib.network.ipv6.fromString config.localAddress6) ];
+                                      eth0.ipv6.addresses = [ (ipFromString config.localAddress6) ];
                                     })
                                   ]
                                 );
