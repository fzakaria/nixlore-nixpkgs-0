From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/75] nixos/neovim: clean up environment.etc expression
Date: Mon, 22 Sep 2025 23:30:44 +0000
Message-ID: <445357.patch.d8ba39479dc4@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357/commits/d8ba39479dc41135ecafff8a98b3f5c805b50e9e
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/neovim.nix | 22 +++++++++-------------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/programs/neovim.nix b/nixos/modules/programs/neovim.nix
index ce549b14ef7a..e2d2e9063ada 100644
--- a/nixos/modules/programs/neovim.nix
+++ b/nixos/modules/programs/neovim.nix
@@ -167,19 +167,15 @@ in
     # from other packages will be used by neovim.
     environment.pathsToLink = [ "/share/nvim" ];
 
-    environment.etc = builtins.listToAttrs (
-      builtins.attrValues (
-        builtins.mapAttrs (name: value: {
-          name = "xdg/nvim/${name}";
-          value = builtins.removeAttrs (
-            value
-            // {
-              target = "xdg/nvim/${value.target}";
-            }
-          ) (lib.optionals (builtins.isNull value.source) [ "source" ]);
-        }) cfg.runtime
-      )
-    );
+    environment.etc = lib.mapAttrs' (name: value: {
+      name = "xdg/nvim/${name}";
+      value = lib.removeAttrs (
+        value
+        // {
+          target = "xdg/nvim/${value.target}";
+        }
+      ) (lib.optionals (builtins.isNull value.source) [ "source" ]);
+    }) cfg.runtime;
 
     programs.neovim.finalPackage = pkgs.wrapNeovim cfg.package {
       inherit (cfg)
