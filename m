From: "PierreBorine" <git@thecakeis.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.lualine-so-fancy-nvim: init at 0-unstable-2025-01-09
Date: Fri, 07 Aug 2026 19:29:15 +0000
Message-ID: <550286.patch.e047767eae20@nixpkgs.nixlore.dev>
In-Reply-To: <550286@nixpkgs.nixlore.dev>
References: <550286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550286/commits/e047767eae20c24456b975d73d35ad3131053e65
X-GitHub-Login: PierreBorine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/meuter/lualine-so-fancy.nvim
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../applications/editors/vim/plugins/overrides.nix |  4 ++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 3 files changed, 19 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 0e23dc5ca10c..212d55d3afcd 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -9464,6 +9464,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  lualine-so-fancy-nvim = buildVimPlugin {
+    pname = "lualine-so-fancy.nvim";
+    version = "0-unstable-2025-01-09";
+    src = fetchFromGitHub {
+      owner = "meuter";
+      repo = "lualine-so-fancy.nvim";
+      rev = "6ba7b138f2ca435673eb04c2cf85f0757df69b07";
+      hash = "sha256-Ctdt8kCG+4ynpfEHpvUhFQpbhcaLg0hoPX+yPkUQGS0=";
+    };
+    meta.homepage = "https://github.com/meuter/lualine-so-fancy.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   luasnip-latex-snippets-nvim = buildVimPlugin {
     pname = "luasnip-latex-snippets.nvim";
     version = "1.0.1-unstable-2025-04-22";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index fe85c36f14fc..8b9f872da199 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -2419,6 +2419,10 @@ assertNoAdditions {
     dependencies = [ self.lualine-nvim ];
   };
 
+  lualine-so-fancy-nvim = super.lualine-so-fancy-nvim.overrideAttrs {
+    dependencies = [ self.lualine-nvim ];
+  };
+
   luasnip-latex-snippets-nvim = super.luasnip-latex-snippets-nvim.overrideAttrs {
     dependencies = [ self.luasnip ];
     # E5108: /luasnip-latex-snippets/luasnippets/tex/utils/init.lua:3: module 'luasnip-latex-snippets.luasnippets.utils.conditions' not found:
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 13a1053997e7..e3dbf4cb3c9d 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -674,6 +674,7 @@ https://github.com/nvimdev/lspsaga.nvim/,,
 https://github.com/barreiroleo/ltex_extra.nvim/,,
 https://github.com/nvim-java/lua-async/,,
 https://github.com/arkav/lualine-lsp-progress/,,
+https://github.com/meuter/lualine-so-fancy.nvim/,,
 https://github.com/evesdropper/luasnip-latex-snippets.nvim/,,
 https://github.com/alvarosevilla95/luatab.nvim/,,
 https://github.com/lopi-py/luau-lsp.nvim/,,
