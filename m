From: "fluxoz" <john@coyote.technology>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.codesettings-nvim: init at 1.5.3-unstable-2025-12-21
Date: Sun, 21 Dec 2025 06:07:46 +0000
Message-ID: <472890.patch.0e6a3886e39c@nixpkgs.nixlore.dev>
In-Reply-To: <472890@nixpkgs.nixlore.dev>
References: <472890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472890/commits/0e6a3886e39c31d2a8a516a79f3694ffb7606cb3
X-GitHub-Login: fluxoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added codesettings.nvim
---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 pkgs/applications/editors/vim/plugins/overrides.nix |  5 +++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 3 files changed, 19 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index dc81f5271e61..d0b125430794 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -3182,6 +3182,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  codesettings-nvim = buildVimPlugin {
+    pname = "codesettings.nvim";
+    version = "1.5.3-unstable-2025-12-21";
+    src = fetchFromGitHub {
+      owner = "mrjones2014";
+      repo = "codesettings.nvim";
+      rev = "67d59b4a5735477817a9cd34fe94a01d386da272";
+      hash = "sha256-XbcSAZbTc19NEtP2bW7ULEV0QJpghGY4Kt7KRjSqjsk=";
+    };
+    meta.homepage = "https://github.com/mrjones2014/codesettings.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   codewindow-nvim = buildVimPlugin {
     pname = "codewindow.nvim";
     version = "0-unstable-2025-05-22";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 22c15c7981d0..b8b1f495a534 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -694,6 +694,11 @@ assertNoAdditions {
     ];
   };
 
+  codesettings-nvim = super.codesettings-nvim.overrideAttrs {
+    # This module is a build CLI and should not be `require`d directly!
+    nvimSkipModules = [ "codesettings.build.cli" ];
+  };
+
   windsurf-nvim =
     let
       # Update according to https://github.com/Exafunction/codeium.nvim/blob/main/lua/codeium/versions.json
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 4fd45f2659e2..2ef41ddd6ae8 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -243,6 +243,7 @@ https://github.com/ravitemer/codecompanion-history.nvim/,HEAD,
 https://github.com/franco-ruggeri/codecompanion-lualine.nvim/,HEAD,
 https://github.com/franco-ruggeri/codecompanion-spinner.nvim/,HEAD,
 https://github.com/olimorris/codecompanion.nvim/,HEAD,
+https://github.com/mrjones2014/codesettings.nvim/,HEAD,
 https://github.com/gorbit99/codewindow.nvim/,HEAD,
 https://github.com/metakirby5/codi.vim/,,
 https://github.com/archseer/colibri.vim/,HEAD,
