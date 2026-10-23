From: "Dominik Schrempf" <dominik.schrempf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.neogit: drop plenary-nvim dependency
Date: Fri, 23 Oct 2026 06:41:40 +0000
Message-ID: <577685.patch.cbee4f441706@nixpkgs.nixlore.dev>
In-Reply-To: <577685@nixpkgs.nixlore.dev>
References: <577685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577685/commits/cbee4f441706d0e93b4cf857b3d81fd13de4b566
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neogit replaced plenary.async with its own `lua/neogit/lib/async.lua`
(NeogitOrg/neogit@e6d220a). No scripts in `lua/` requires plenary any
more; only the test suite. The require check passes without.
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 7f8cd45eb4fe..5af4641071fd 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -2788,7 +2788,6 @@ assertNoAdditions {
   neogit = super.neogit.overrideAttrs {
     # Optional diffview integration
     checkInputs = [ self.diffview-nvim ];
-    dependencies = [ self.plenary-nvim ];
     nvimSkipModules = [
       # E5108: Error executing lua ...vim-2024-06-13/lua/diffview/api/views/diff/diff_view.lua:13: attempt to index global 'DiffviewGlobal' (a nil value)
       # Requires diffview-nvim's plugin script to be sourced.
