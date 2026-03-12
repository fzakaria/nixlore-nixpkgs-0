From: "Simon Gardling" <titaniumtown@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qbittorrent: use tmpfiles to write config instead of symlinking to nix store
Date: Thu, 12 Mar 2026 01:11:44 +0000
Message-ID: <499106.patch.4150c1344a2f@nixpkgs.nixlore.dev>
In-Reply-To: <499106@nixpkgs.nixlore.dev>
References: <499106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499106/commits/4150c1344a2f4286d19c4b39eb2ac33215398a09
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cfd371b383d465f87e2f62e81363f52696fea85e)
---
 nixos/modules/services/torrent/qbittorrent.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
index 4bfcf309a16a..c3baaa798b4b 100644
--- a/nixos/modules/services/torrent/qbittorrent.nix
+++ b/nixos/modules/services/torrent/qbittorrent.nix
@@ -53,7 +53,7 @@ let
       else
         mkKeyValueDefault { } sep k v;
   };
-  configFile = pkgs.writeText "qBittorrent.conf" (gendeepINI cfg.serverConfig);
+  configContent = gendeepINI cfg.serverConfig;
 in
 {
   options.services.qbittorrent = {
@@ -154,10 +154,10 @@ in
             mode = "755";
             inherit (cfg) user group;
           };
-          "${cfg.profileDir}/qBittorrent/config/qBittorrent.conf"."L+" = mkIf (cfg.serverConfig != { }) {
-            mode = "1400";
+          "${cfg.profileDir}/qBittorrent/config/qBittorrent.conf"."f+" = mkIf (cfg.serverConfig != { }) {
+            mode = "600";
             inherit (cfg) user group;
-            argument = "${configFile}";
+            argument = configContent;
           };
         };
       };
@@ -170,7 +170,7 @@ in
           "nss-lookup.target"
         ];
         wantedBy = [ "multi-user.target" ];
-        restartTriggers = optionals (cfg.serverConfig != { }) [ configFile ];
+        restartTriggers = optionals (cfg.serverConfig != { }) [ configContent ];
 
         serviceConfig = {
           Type = "simple";
