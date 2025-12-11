From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wyoming/piper: allow netlink sockets
Date: Thu, 11 Dec 2025 00:13:19 +0000
Message-ID: <469755.patch.ccb137eba18b@nixpkgs.nixlore.dev>
In-Reply-To: <469755@nixpkgs.nixlore.dev>
References: <469755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469755/commits/ccb137eba18b76289c16b8348f12059533b2c4cb
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required when zeroconf is enabled to enumerate network interfaces
via the ifaddr library.
---
 nixos/modules/services/home-automation/wyoming/piper.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/home-automation/wyoming/piper.nix b/nixos/modules/services/home-automation/wyoming/piper.nix
index 247377eaeb31..2252772d9f68 100644
--- a/nixos/modules/services/home-automation/wyoming/piper.nix
+++ b/nixos/modules/services/home-automation/wyoming/piper.nix
@@ -205,6 +205,7 @@ in
             RestrictAddressFamilies = [
               "AF_INET"
               "AF_INET6"
+              "AF_NETLINK"
               "AF_UNIX"
             ];
             RestrictNamespaces = true;
