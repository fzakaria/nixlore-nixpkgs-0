From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] vimPlugins.nvim-treesitter updater: compare tag-aware refs
Date: Thu, 16 Apr 2026 02:42:15 +0000
Message-ID: <510468.patch.d29c1dced165@nixpkgs.nixlore.dev>
In-Reply-To: <510468@nixpkgs.nixlore.dev>
References: <510468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510468/commits/d29c1dced165189053e618cdd8f363a961f74a47
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare the current source ref using src.tag when present and fall back to
src.rev otherwise.

nvim-treesitter can now be represented by either a tag or a commit depending on
how the updater selected its target. Comparing only rev makes the special-case
skip logic treat equivalent tagged sources as mismatches.
---
 pkgs/applications/editors/vim/plugins/utils/update.py | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/utils/update.py b/pkgs/applications/editors/vim/plugins/utils/update.py
index 3590a0f1c3cd..5dd551b4f0cf 100755
--- a/pkgs/applications/editors/vim/plugins/utils/update.py
+++ b/pkgs/applications/editors/vim/plugins/utils/update.py
@@ -50,9 +50,9 @@ class VimEditor(nixpkgs_plugin_update.Editor):
         self, plugins: List[Tuple[PluginDesc, nixpkgs_plugin_update.Plugin]], outfile: str
     ):
         log.info("Generating nix code")
-        log.debug("Loading nvim-treesitter revision from nix...")
-        nvim_treesitter_rev = nixpkgs_plugin_update.run_nix_expr(
-            "(import <localpkgs> { }).vimPlugins.nvim-treesitter.src.rev",
+        log.debug("Loading nvim-treesitter source reference from nix...")
+        nvim_treesitter_ref = nixpkgs_plugin_update.run_nix_expr(
+            "(let src = (import <localpkgs> { }).vimPlugins.nvim-treesitter.src; in if src.tag != null then src.tag else src.rev)",
             self.nixpkgs,
             timeout=10,
         )
@@ -93,10 +93,7 @@ class VimEditor(nixpkgs_plugin_update.Editor):
             for pdesc, plugin in plugins:
                 content = self.plugin2nix(pdesc, plugin, _isNeovimPlugin(plugin))
                 f.write(content)
-                if (
-                    plugin.name == "nvim-treesitter"
-                    and plugin.commit != nvim_treesitter_rev
-                ):
+                if plugin.name == "nvim-treesitter" and (plugin.tag or plugin.commit) != nvim_treesitter_ref:
                     self.nvim_treesitter_updated = True
             f.write("}\n")
         print(f"updated {outfile}")
