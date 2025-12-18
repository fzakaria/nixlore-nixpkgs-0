From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] neovim wrapper: throw if two versions of nvim-treesitter are present
Date: Thu, 18 Dec 2025 17:45:54 +0000
Message-ID: <472119.patch.31d10c15b582@nixpkgs.nixlore.dev>
In-Reply-To: <472119@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119/commits/31d10c15b58241a1b7c6c15864e899555308595b
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/utils/vim-utils.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix b/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
index 7a416a2b15df..4d9f11b9b937 100644
--- a/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
+++ b/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
@@ -216,6 +216,14 @@ let
             ln -s ${python3Env}/${python3Env.sitePackages} $out/pack/${packageName}/start/__python3_dependencies/python3
           '';
         in
+
+        assert
+          (
+            builtins.elem vimPlugins.nvim-treesitter (opt ++ allPlugins)
+            && builtins.elem vimPlugins.nvim-treesitter-legacy (opt ++ allPlugins)
+          )
+          -> throw "You cannot include two different versions of nvim-treesitter, perhaps you included a legacy plugin together with a new one?";
+
         [
           packdirStart
           packdirOpt
