From: "Michal Lach" <michal@0lock.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/syncthing-relay: make statusPort option nullable
Date: Sat, 01 Aug 2026 15:58:26 +0000
Message-ID: <548118.patch.d48359087e21@nixpkgs.nixlore.dev>
In-Reply-To: <548118@nixpkgs.nixlore.dev>
References: <548118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548118/commits/d48359087e21dc3a4ddeb1da2b3645095b7c24ba
X-GitHub-Login: oI0ck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

--status-srv is not a required parameter and might be unnecessary for
running a private relay.
---
 nixos/modules/services/networking/syncthing-relay.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/syncthing-relay.nix b/nixos/modules/services/networking/syncthing-relay.nix
index ee4d0fdbf6d5..2a7c5dc2589a 100644
--- a/nixos/modules/services/networking/syncthing-relay.nix
+++ b/nixos/modules/services/networking/syncthing-relay.nix
@@ -15,9 +15,9 @@ let
   relayOptions = [
     "--keys=${dataDirectory}"
     "--listen=${cfg.listenAddress}:${toString cfg.port}"
-    "--status-srv=${cfg.statusListenAddress}:${toString cfg.statusPort}"
     "--provided-by=${escapeShellArg cfg.providedBy}"
   ]
+  ++ optional (cfg.statusPort != null) "--status-srv=${cfg.statusListenAddress}:${toString cfg.statusPort}"
   ++ optional (cfg.pools != null) "--pools=${escapeShellArg (concatStringsSep "," cfg.pools)}"
   ++ optional (cfg.globalRateBps != null) "--global-rate=${toString cfg.globalRateBps}"
   ++ optional (cfg.perSessionRateBps != null) "--per-session-rate=${toString cfg.perSessionRateBps}"
@@ -58,7 +58,7 @@ in
     };
 
     statusPort = mkOption {
-      type = types.port;
+      type = types.nullOr types.port;
       default = 22070;
       description = ''
         Port to listen on for serving the relay status API. This port should be
