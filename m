From: =?utf-8?q?Moritz_B=C3=B6hme?= <git-207b3e3a@moritz.place>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.tiny-code-action-nvim: init at 2026-04-25
Date: Thu, 17 Sep 2026 12:48:20 +0000
Message-ID: <564205.patch.d2f47c5f7cc9@nixpkgs.nixlore.dev>
In-Reply-To: <564205@nixpkgs.nixlore.dev>
References: <564205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564205/commits/d2f47c5f7cc93ceb7953692a3a71010354b1d109
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../applications/editors/vim/plugins/overrides.nix |  7 +++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 3 files changed, 22 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 14a78fd0e267..34604269d087 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -18233,6 +18233,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  tiny-code-action-nvim = buildVimPlugin {
+    pname = "tiny-code-action.nvim";
+    version = "0-unstable-2026-04-25";
+    src = fetchFromGitHub {
+      owner = "rachartier";
+      repo = "tiny-code-action.nvim";
+      rev = "0d040ed81f7953118b81cd12681fcdfcac069803";
+      hash = "sha256-UF9zeO5Uujdt2MEwy2d2Lhk6JRnEN4vrEvYslv0/zaA=";
+    };
+    meta.homepage = "https://github.com/rachartier/tiny-code-action.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   tiny-devicons-auto-colors-nvim = buildVimPlugin {
     pname = "tiny-devicons-auto-colors.nvim";
     version = "0-unstable-2026-05-29";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index c0e301bfcbe1..c0658ec8b50f 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -4655,6 +4655,13 @@ assertNoAdditions {
     };
   });
 
+  tiny-code-action-nvim = super.tiny-code-action-nvim.overrideAttrs {
+    nvimSkipModules = [
+      # test for optional previewer
+      "tiny-code-action.previewers.snacks"
+    ];
+  };
+
   tmux-complete-vim = super.tmux-complete-vim.overrideAttrs {
     # Vim plugin with optional nvim-compe lua module
     nvimSkipModules = [ "compe_tmux" ];
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 0547218c3f45..041b12d5e4ac 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1300,6 +1300,7 @@ https://github.com/levouh/tint.nvim/,,
 https://github.com/tinted-theming/tinted-nvim/,,
 https://github.com/tinted-theming/tinted-vim/,,
 https://github.com/rachartier/tiny-cmdline.nvim/,,
+https://github.com/rachartier/tiny-code-action.nvim/,,
 https://github.com/rachartier/tiny-devicons-auto-colors.nvim/,,
 https://github.com/rachartier/tiny-glimmer.nvim/,,
 https://github.com/rachartier/tiny-inline-diagnostic.nvim/,,
