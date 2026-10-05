From: "user" <17591696+sand4rt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.atlas-nvim: init at 0.7.13
Date: Mon, 05 Oct 2026 19:06:15 +0000
Message-ID: <570585.patch.1bf2d507767b@nixpkgs.nixlore.dev>
In-Reply-To: <570585@nixpkgs.nixlore.dev>
References: <570585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570585/commits/1bf2d507767b3bebef99dd8975f4cd13c6a9b8e8
X-GitHub-Login: sand4rt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/emrearmagan/atlas.nvim

Assisted-by: OpenCode gpt-5.6-terra

Co-authored-by: Perchun Pak <github@perchun.it>

Co-authored-by: Gaétan Lepage <gaetan@glepage.com>
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../applications/editors/vim/plugins/overrides.nix | 12 ++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 3 files changed, 27 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index f96ce7b19b8a..4add47939c70 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -1287,6 +1287,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  atlas-nvim = buildVimPlugin {
+    pname = "atlas.nvim";
+    version = "0.7.13";
+    src = fetchFromGitHub {
+      owner = "emrearmagan";
+      repo = "atlas.nvim";
+      tag = "0.7.13";
+      hash = "sha256-oZY6EQmtfp6bH04CjAdoQwJOyD5ikTLFX2bl7hnCOcE=";
+    };
+    meta.homepage = "https://github.com/emrearmagan/atlas.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   ats-vim = buildVimPlugin {
     pname = "ats-vim";
     version = "0.1-unstable-2020-09-04";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index d408eca5e25e..93768c6eebdb 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -27,6 +27,7 @@
   fzy,
   gawk,
   git,
+  gh,
   glow,
   helm-ls,
   himalaya,
@@ -260,6 +261,17 @@ assertNoAdditions {
     checkInputs = [ self.toggleterm-nvim ];
   };
 
+  atlas-nvim = super.atlas-nvim.overrideAttrs {
+    runtimeDeps = [
+      curl
+      gitMinimal
+    ];
+    checkInputs = with self; [
+      fzf-lua
+      snacks-nvim
+    ];
+  };
+
   augment-vim = super.augment-vim.overrideAttrs (old: {
     meta = old.meta // {
       license = with lib.licenses; [
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 2e756d412a75..e5e95bebe405 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -90,6 +90,7 @@ https://github.com/prabirshrestha/asyncomplete-ultisnips.vim/,,
 https://github.com/prabirshrestha/asyncomplete.vim/,,
 https://github.com/skywind3000/asyncrun.vim/,,
 https://github.com/skywind3000/asynctasks.vim/,,
+https://github.com/emrearmagan/atlas.nvim/,,
 https://github.com/vmchale/ats-vim/,,
 https://github.com/augmentcode/augment.vim/,prerelease,
 https://github.com/ray-x/aurora/,,
