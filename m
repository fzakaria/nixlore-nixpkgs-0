From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/netbox: set settings.PLUGINS to enable added plugin packages
Date: Wed, 02 Dec 2026 19:25:08 +0000
Message-ID: <596772.patch.9dd19f5fe8cd@nixpkgs.nixlore.dev>
In-Reply-To: <596772@nixpkgs.nixlore.dev>
References: <596772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596772/commits/9dd19f5fe8cd01aeb68200f499b5f50edab24646
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/netbox.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
index 90c47fecbc2a..2b8f60277a5b 100644
--- a/nixos/modules/services/web-apps/netbox.nix
+++ b/nixos/modules/services/web-apps/netbox.nix
@@ -333,6 +333,22 @@ in
               [Logging configuration]: https://netboxlabs.com/docs/netbox/configuration/system/#logging
             '';
           };
+
+          PLUGINS = mkOption {
+            type = with types; listOf str;
+            # enable all added plugins by default
+            defaultText = lib.literalExpression ''
+              map (v: v.pluginName) (
+                builtins.filter (v: builtins.isAttrs v && builtins.hasAttr "pluginName" v) cfg.plugins
+              )
+            '';
+            default = map (v: v.pluginName) (
+              builtins.filter (v: builtins.isAttrs v && builtins.hasAttr "pluginName" v) cfg.plugins
+            );
+            description = ''
+              List of plugins to enable.
+            '';
+          };
         };
       };
     };
