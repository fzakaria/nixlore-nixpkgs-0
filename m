From: "Felix Zieger" <67903933+felixzieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nostr-rs-relay: merge settings instead of overwriting network and database
Date: Mon, 09 Nov 2026 14:38:22 +0000
Message-ID: <585505.patch.407ddcd5a76f@nixpkgs.nixlore.dev>
In-Reply-To: <585505@nixpkgs.nixlore.dev>
References: <585505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585505/commits/407ddcd5a76f64a008a4cf1f554b7daa7a35b58c
X-GitHub-Login: felixzieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #584313
---
 .../services/web-apps/nostr-rs-relay.nix      | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/web-apps/nostr-rs-relay.nix b/nixos/modules/services/web-apps/nostr-rs-relay.nix
index 7fb4a59ae893..3eb2d9f29af0 100644
--- a/nixos/modules/services/web-apps/nostr-rs-relay.nix
+++ b/nixos/modules/services/web-apps/nostr-rs-relay.nix
@@ -7,17 +7,7 @@
 let
   cfg = config.services.nostr-rs-relay;
   settingsFormat = pkgs.formats.toml { };
-  configFile = settingsFormat.generate "config.toml" (
-    cfg.settings
-    // {
-      database = {
-        data_directory = config.services.nostr-rs-relay.dataDir;
-      };
-      network = {
-        port = config.services.nostr-rs-relay.port;
-      };
-    }
-  );
+  configFile = settingsFormat.generate "config.toml" cfg.settings;
 in
 {
   options.services.nostr-rs-relay = {
@@ -45,6 +35,11 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    services.nostr-rs-relay.settings = {
+      database.data_directory = lib.mkDefault cfg.dataDir;
+      network.port = lib.mkDefault cfg.port;
+    };
+
     systemd.services.nostr-rs-relay = {
       description = "nostr-rs-relay";
       wants = [ "network.target" ];
@@ -56,7 +51,7 @@ in
         Restart = "on-failure";
         Type = "simple";
 
-        ReadWritePaths = [ cfg.dataDir ];
+        ReadWritePaths = [ cfg.settings.database.data_directory ];
 
         RuntimeDirectory = "nostr-rs-relay";
         StateDirectory = "nostr-rs-relay";
