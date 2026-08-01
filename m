From: "Michal Lach" <michal@0lock.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/syncthing-relay: add tokenFile setting
Date: Sat, 01 Aug 2026 15:58:25 +0000
Message-ID: <548118.patch.0ac382aa553d@nixpkgs.nixlore.dev>
In-Reply-To: <548118@nixpkgs.nixlore.dev>
References: <548118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548118/commits/0ac382aa553d8f87bd1524e67da8ccd0e1cfd6c8
X-GitHub-Login: oI0ck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Syncthing 1.22.1 added a -token command line option for specifying a
shared secret for private relay connections.
---
 nixos/modules/services/networking/syncthing-relay.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/networking/syncthing-relay.nix b/nixos/modules/services/networking/syncthing-relay.nix
index c6244e6aafcd..ee4d0fdbf6d5 100644
--- a/nixos/modules/services/networking/syncthing-relay.nix
+++ b/nixos/modules/services/networking/syncthing-relay.nix
@@ -21,6 +21,7 @@ let
   ++ optional (cfg.pools != null) "--pools=${escapeShellArg (concatStringsSep "," cfg.pools)}"
   ++ optional (cfg.globalRateBps != null) "--global-rate=${toString cfg.globalRateBps}"
   ++ optional (cfg.perSessionRateBps != null) "--per-session-rate=${toString cfg.perSessionRateBps}"
+  ++ optional (cfg.tokenFile != null) "--token=$(cat ${cfg.tokenFile})"
   ++ cfg.extraOptions;
 in
 {
@@ -97,6 +98,14 @@ in
       '';
     };
 
+    tokenFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = ''
+        Token to restrict access to the relay. Disables joining any pools.
+      '';
+    };
+
     extraOptions = mkOption {
       type = types.listOf types.str;
       default = [ ];
