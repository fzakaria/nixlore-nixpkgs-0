From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] nixos/test-driver: fix corrupt hosts files
Date: Thu, 30 Jul 2026 22:43:01 +0000
Message-ID: <547574.patch.c42c1ee1e706@nixpkgs.nixlore.dev>
In-Reply-To: <547574@nixpkgs.nixlore.dev>
References: <547574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547574/commits/c42c1ee1e7068b15d924d755df7af4065becfce3
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

primaryIPAddress is defined using lib.optionalString.  If it is the
empty string (because there are no assigned IP addresses), and the
machine has a hostname, we don't want to generate an invalid hosts
file with that empty string as the first (IP address) field.

(cherry picked from commit beeb739e480b9a375201e380006f697e23e60892)
---
 nixos/lib/testing/network.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/testing/network.nix b/nixos/lib/testing/network.nix
index 86d65faf21ad..635e5ebebf05 100644
--- a/nixos/lib/testing/network.nix
+++ b/nixos/lib/testing/network.nix
@@ -93,7 +93,7 @@ let
               # We also want to test router protocols that enable connections
               # between nodes even if they don't share a VLAN, so we include
               # the primary IPs of all machines in the hosts file.
-              primaryIPs = [
+              primaryIPs = lib.remove "" [
                 remoteConfig.networking.primaryIPAddress
                 remoteConfig.networking.primaryIPv6Address
               ];
