From: "Sebastian August Snoer" <ssnoer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.run-nvim: init at 2.0.0
Date: Sat, 02 May 2026 09:30:39 +0000
Message-ID: <515800.patch.d2e222439541@nixpkgs.nixlore.dev>
In-Reply-To: <515800@nixpkgs.nixlore.dev>
References: <515800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515800/commits/d2e22243954141a6680fc7eb4c631dcec19e2d9f
X-GitHub-Login: ssnoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 pkgs/applications/editors/vim/plugins/overrides.nix | 12 ++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 3 files changed, 26 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 335435b85d9a..17a92f2c1640 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -15539,6 +15539,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  run-nvim = buildVimPlugin {
+    pname = "run.nvim";
+    version = "2.0.0";
+    src = fetchgit {
+      url = "https://codeberg.org/ssnoer/run.nvim";
+      tag = "v2.0.0";
+      hash = "sha256-MTxhhcD6lHLJCfwaivKF9reeUrMog/8I2kJarNWz5Kk=";
+    };
+    meta.homepage = "https://codeberg.org/ssnoer/run.nvim";
+    meta.license = lib.licenses.unfree;
+    meta.hydraPlatforms = [ ];
+  };
+
   runner-nvim = buildVimPlugin {
     pname = "runner-nvim";
     version = "0-unstable-2026-02-11";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 6a9830ab6808..4093605bc22a 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3899,6 +3899,18 @@ assertNoAdditions {
     };
   });
 
+  run-nvim = super.run-nvim.overrideAttrs {
+    dependencies = [
+      self.telescope-nvim
+    ];
+
+    checkInputs = [
+      # Transitive depedency of telescope.nvim
+      # Issue: https://github.com/NixOS/nixpkgs/issues/394939
+      self.plenary-nvim
+    ];
+  };
+
   rust-tools-nvim = super.rust-tools-nvim.overrideAttrs {
     dependencies = [ self.nvim-lspconfig ];
   };
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index e13118523ecf..312dbb311486 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1108,6 +1108,7 @@ https://github.com/rose-pine/neovim/,main,rose-pine
 https://github.com/seblyng/roslyn.nvim/,,
 https://github.com/keith/rspec.vim/,,
 https://github.com/ccarpita/rtorrent-syntax-file/,,
+https://codeberg.org/ssnoer/run.nvim,,
 https://github.com/TheLazyCat00/runner-nvim/,,
 https://github.com/simrat39/rust-tools.nvim/,,
 https://github.com/rust-lang/rust.vim/,,
