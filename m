From: "NullCube" <nullcub3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/pelican-panel: add options for plugins
Date: Tue, 17 Nov 2026 18:30:22 +0000
Message-ID: <589604.patch.2270f0130fbc@nixpkgs.nixlore.dev>
In-Reply-To: <589604@nixpkgs.nixlore.dev>
References: <589604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589604/commits/2270f0130fbc56b71fda10be90b9cf80ae2b6876
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/pelican-panel.nix | 37 ++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
index ddef2fbd2c31..aaddfe805787 100644
--- a/nixos/modules/services/misc/pelican-panel.nix
+++ b/nixos/modules/services/misc/pelican-panel.nix
@@ -242,7 +242,42 @@ in
     };
 
     plugins = {
-      enable = mkEnableOption "pelican panel plugins";
+      enable = mkEnableOption "Pelican Panel plugin functionality.";
+      enablePluginBrowser = mkEnableOption "" // {
+        description = ''
+          Whether to enable Pelican's plugin browser.
+
+          ::: {.warning}
+          Imperatively installed plugins requires `pelican-setup.service` to be
+          restarted before plugins become functional.
+          :::
+        '';
+      };
+      plugins = mkOption {
+        description = "List of plugins to install to pelican panel.";
+        type =
+          with types;
+          listOf (submodule {
+            options = {
+              id = mkOption {
+                description = "The ID of the plugin. This is also the name of the directory the plugin is contained in.";
+                type = types.str;
+                example = "generic-oidc-providers";
+              };
+              path = mkOption {
+                type = types.path;
+                description = "The path to the plugin directory to be installed to Pelican Panel";
+                example = lib.literalExpression ''
+                  pkgs.fetchzip {
+                    # Generic OIDC Providers v1.2.0
+                    url = "https://hub.pelican.dev/plugins/generic-oidc-providers/download/276/generic-oidc-providers.zip";
+                    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+                  };
+                '';
+              };
+            };
+          });
+      };
     };
   };
 
