From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] vimPlugins.rainbow-delimiters-nvim: move back to generated.nix
Date: Thu, 09 Apr 2026 13:00:54 +0000
Message-ID: <508321.patch.18e85dca8b49@nixpkgs.nixlore.dev>
In-Reply-To: <508321@nixpkgs.nixlore.dev>
References: <508321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508321/commits/18e85dca8b49bbcc55565cb763f7f6b5a82d61d3
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 12 +++++++
 .../rainbow-delimiters-nvim/default.nix       | 33 -------------------
 .../editors/vim/plugins/overrides.nix         |  9 +++++
 .../editors/vim/plugins/vim-plugin-names      |  1 +
 4 files changed, 22 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/applications/editors/vim/plugins/non-generated/rainbow-delimiters-nvim/default.nix

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 8ea24bcace40..48bfe3bb0132 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -13910,6 +13910,18 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  rainbow-delimiters-nvim = buildVimPlugin {
+    pname = "rainbow-delimiters.nvim";
+    version = "0.12.0-unstable-2026-04-06";
+    src = fetchgit {
+      url = "https://gitlab.com/HiPhish/rainbow-delimiters.nvim";
+      rev = "aab6caaffd79b8def22ec4320a5344f7c42f58d2";
+      hash = "sha256-aQM0Ay5GZZwcTnZ2PV4iucyBmoik98EAeIPIIJSxuYk=";
+    };
+    meta.homepage = "https://gitlab.com/HiPhish/rainbow-delimiters.nvim";
+    meta.hydraPlatforms = [ ];
+  };
+
   rainbow_csv = buildVimPlugin {
     pname = "rainbow_csv";
     version = "4.3.0-unstable-2024-07-05";
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/rainbow-delimiters-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/rainbow-delimiters-nvim/default.nix
deleted file mode 100644
index 436518afa33c..000000000000
--- a/pkgs/applications/editors/vim/plugins/non-generated/rainbow-delimiters-nvim/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  vimUtils,
-  fetchFromGitLab,
-  nix-update-script,
-}:
-vimUtils.buildVimPlugin rec {
-  pname = "rainbow-delimiters.nvim";
-  version = "0.12.0";
-
-  src = fetchFromGitLab {
-    owner = "HiPhish";
-    repo = "rainbow-delimiters.nvim";
-    tag = "v${version}";
-    hash = "sha256-q4cBvF8d5h+BM1LTm5aq02OBVmwSUb9rC1smHlxbRzg=";
-  };
-
-  nvimSkipModules = [
-    # rainbow-delimiters.types.lua
-    "rainbow-delimiters.types"
-    # Test that requires an unpackaged dependency
-    "rainbow-delimiters._test.highlight"
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Rainbow delimiters for Neovim with Tree-sitter";
-    homepage = "https://gitlab.com/HiPhish/rainbow-delimiters.nvim";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index a70b5a657271..bb02ee75cad2 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3179,6 +3179,15 @@ assertNoAdditions {
     ];
   };
 
+  rainbow-delimiters-nvim = super.rainbow-delimiters-nvim.overrideAttrs {
+    nvimSkipModules = [
+      # rainbow-delimiters.types.lua
+      "rainbow-delimiters.types"
+      # Test that requires an unpackaged dependency
+      "rainbow-delimiters._test.highlight"
+    ];
+  };
+
   range-highlight-nvim = super.range-highlight-nvim.overrideAttrs {
     dependencies = [ self.cmd-parser-nvim ];
   };
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 047366ed2de2..173fa9445e4a 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1069,6 +1069,7 @@ https://github.com/stefandtw/quickfix-reflector.vim/,,
 https://github.com/dannyob/quickfixstatus/,,
 https://github.com/jbyuki/quickmath.nvim/,HEAD,
 https://github.com/luochen1990/rainbow/,,
+https://gitlab.com/HiPhish/rainbow-delimiters.nvim,HEAD,
 https://github.com/mechatroner/rainbow_csv/,HEAD,
 https://github.com/kien/rainbow_parentheses.vim/,,
 https://github.com/vim-scripts/random.vim/,,
