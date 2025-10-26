From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] nixos/wgautomesh: filterAttrs -> //
Date: Sun, 26 Oct 2025 11:13:21 +0000
Message-ID: <455794.patch.911877ae7bfd@nixpkgs.nixlore.dev>
In-Reply-To: <455794@nixpkgs.nixlore.dev>
References: <455794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455794/commits/911877ae7bfd4ec7a1e6b580b13b98ec788c3518
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/wgautomesh.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/wgautomesh.nix b/nixos/modules/services/networking/wgautomesh.nix
index 4eb0d3ba418d..27aac311304a 100644
--- a/nixos/modules/services/networking/wgautomesh.nix
+++ b/nixos/modules/services/networking/wgautomesh.nix
@@ -13,7 +13,10 @@ let
     # if value is null
     settingsFormat.generate "wgautomesh-config.toml" (
       filterAttrs (k: v: v != null) (
-        mapAttrs (k: v: if k == "peers" then map (e: filterAttrs (k: v: v != null) e) v else v) cfg.settings
+        cfg.settings
+        // {
+          peers = map (filterAttrs (k: v: v != null)) cfg.settings.peers;
+        }
       )
     );
   runtimeConfigFile =
