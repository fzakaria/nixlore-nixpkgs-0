From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/48] nixos/modules/services/networking/networkmanager: refactor networkManagerPluginPackage
Date: Tue, 30 Sep 2025 17:03:07 +0000
Message-ID: <447536.patch.a367f02e2da0@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/a367f02e2da0db533124fbd9b4514f59aaf4afed
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/networkmanager.nix       | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index b6253a129e80..0f4f4fe0e0dc 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -225,17 +225,17 @@ in
       plugins = mkOption {
         type =
           let
-            networkManagerPluginPackage = types.package // {
-              description = "NetworkManager plugin package";
-              check =
-                p:
-                lib.assertMsg
-                  (types.package.check p && p ? networkManagerPlugin && lib.isString p.networkManagerPlugin)
-                  ''
+            networkManagerPluginPackage = types.package.extend (
+              final: prev: {
+                description = "NetworkManager plugin package";
+                check =
+                  p:
+                  lib.assertMsg (prev.check p && p ? networkManagerPlugin && lib.isString p.networkManagerPlugin) ''
                     Package ‘${p.name}’, is not a NetworkManager plugin.
                     Those need to have a ‘networkManagerPlugin’ attribute.
                   '';
-            };
+              }
+            );
           in
           types.listOf networkManagerPluginPackage;
         default = [ ];
