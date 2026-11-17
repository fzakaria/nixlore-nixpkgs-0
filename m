From: "NullCube" <nullcub3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/pelican-panel: move directory creation to systemd.tmpfiles
Date: Tue, 17 Nov 2026 11:35:08 +0000
Message-ID: <589472.patch.ae6701ab45e4@nixpkgs.nixlore.dev>
In-Reply-To: <589472@nixpkgs.nixlore.dev>
References: <589472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589472/commits/ae6701ab45e480f6a814c6505366960e9a3dd4c8
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/pelican-panel.nix | 25 ++++++++++++++-----
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
index 7c6bf29a3f5e..a15a8d44b592 100644
--- a/nixos/modules/services/misc/pelican-panel.nix
+++ b/nixos/modules/services/misc/pelican-panel.nix
@@ -77,12 +77,6 @@ let
     WWW="$STATE/www"
     STORE="${cfg.package}"
 
-    # Create persistent state directories
-    mkdir -p \
-      $STATE/storage/{app/public,framework/{cache/data,sessions,views},logs/install} \
-      $STATE/plugins \
-      $STATE/bootstrap-cache
-
     # Rebuild the working webroot when the panel package changes
     if [ "$(cat $WWW/.nix-store-path 2>/dev/null || true)" != "$STORE" ]; then
       rm -rf "$WWW"
@@ -416,6 +410,25 @@ in
             Persistent = true;
           };
         };
+
+        # Create persistent state directories
+        tmpfiles.settings."10-pelican-panel" =
+          let
+            stateDirList =
+              list:
+              lib.attrsets.genAttrs' list (
+                dir: lib.nameValuePair (cfg.stateDir + "/" + dir) { d = { inherit (cfg) user group; }; }
+              );
+          in
+          stateDirList [
+            "plugins"
+            "bootstrap-cache"
+            "storage/app/public"
+            "storage/framework/cache/data"
+            "storage/framework/sessions"
+            "storage/framework/views"
+            "storage/logs/install"
+          ];
       };
 
     networking.firewall = mkIf cfg.openFirewall {
