From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zigbee2mqtt: add AF_UNIX to RestrictAddressFamilies
Date: Sat, 20 Jun 2026 18:54:18 +0000
Message-ID: <533681.patch.f40beec906c6@nixpkgs.nixlore.dev>
In-Reply-To: <533681@nixpkgs.nixlore.dev>
References: <533681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533681/commits/f40beec906c6efe17bb7f6b689ed1dddf000b397
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zigbee2mqtt supports listening on unix domain sockets, if a path is
specified in the `frontend.host` config key.

This currently fails with the following log message:

> zigbee2mqtt[4551]: Error: listen EAFNOSUPPORT: address family not supported /path/to/zigbee2mqtt.sock

Listening on unix domain sockets is a reasonable thing to have enabled,
so let's add it to the list.

(cherry picked from commit 93c9f9cde4d5dce13cc3bc45c5d90d1b7b0a80cf)
---
 nixos/modules/services/home-automation/zigbee2mqtt.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/home-automation/zigbee2mqtt.nix b/nixos/modules/services/home-automation/zigbee2mqtt.nix
index 1372d2a8d097..5ec4d037073d 100644
--- a/nixos/modules/services/home-automation/zigbee2mqtt.nix
+++ b/nixos/modules/services/home-automation/zigbee2mqtt.nix
@@ -113,6 +113,7 @@ in
           "AF_INET"
           "AF_INET6"
           "AF_NETLINK"
+          "AF_UNIX"
         ];
         RestrictNamespaces = true;
         RestrictRealtime = true;
