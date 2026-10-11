From: "Sergio Idarraga Aguirre" <sergioidarraga2110@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins: fix ordering of two vim-plugin-names entries
Date: Sun, 11 Oct 2026 16:34:43 +0000
Message-ID: <572881.patch.dffe82f5b600@nixpkgs.nixlore.dev>
In-Reply-To: <572881@nixpkgs.nixlore.dev>
References: <572881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572881/commits/dffe82f5b6009334b1ff885e419e0235e9fc37ad
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vim-plugins-updater` orders vim-plugin-names by normalized plugin name
(case-sensitive, `.` replaced by `-`). Two entries on master are not in that
order, so a run of the updater relocates them together with their
`generated.nix` blocks:

- `anoopkcn/filemarks.nvim` is in the uppercase group, while `filemarks-nvim`
  sorts with the lowercase `f` entries
- `whatyouhide/vim-textobj-xmlattr` precedes
  `Julian/vim-textobj-variable-segment`

No entry is added, removed or modified: both files contain exactly the same
lines as before, only in a different position.

Split out of the vimPlugins.toggable-term-nvim update so that commit contains
only that package.

Assisted-by: Pi 0.86.1 (deepseek-flash)
---
 .../editors/vim/plugins/generated.nix         | 56 +++++++++----------
 .../editors/vim/plugins/vim-plugin-names      |  4 +-
 2 files changed, 30 insertions(+), 30 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index ceee2affd865..bb2528e9d39a 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -122,20 +122,6 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
-  filemarks-nvim = buildVimPlugin {
-    pname = "filemarks.nvim";
-    version = "1.6.0";
-    src = fetchFromGitHub {
-      owner = "anoopkcn";
-      repo = "filemarks.nvim";
-      tag = "1.6.0";
-      hash = "sha256-qSHHsBb7MAceNV3QnZiTFN4d1i2zH8CItlzQWsYNjno=";
-    };
-    meta.homepage = "https://github.com/anoopkcn/filemarks.nvim/";
-    meta.license = getLicenseFromSpdxId "MIT";
-    meta.hydraPlatforms = [ ];
-  };
-
   FTerm-nvim = buildVimPlugin {
     pname = "FTerm.nvim";
     version = "0-unstable-2022-11-13";
@@ -6063,6 +6049,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  filemarks-nvim = buildVimPlugin {
+    pname = "filemarks.nvim";
+    version = "1.6.0";
+    src = fetchFromGitHub {
+      owner = "anoopkcn";
+      repo = "filemarks.nvim";
+      tag = "1.6.0";
+      hash = "sha256-qSHHsBb7MAceNV3QnZiTFN4d1i2zH8CItlzQWsYNjno=";
+    };
+    meta.homepage = "https://github.com/anoopkcn/filemarks.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   filemention-nvim = buildVimPlugin {
     pname = "filemention.nvim";
     version = "0-unstable-2026-05-30";
@@ -24831,20 +24831,6 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
-  vim-textobj-xmlattr = buildVimPlugin {
-    pname = "vim-textobj-xmlattr";
-    version = "0.1.1";
-    src = fetchFromGitHub {
-      owner = "whatyouhide";
-      repo = "vim-textobj-xmlattr";
-      tag = "0.1.1";
-      hash = "sha256-EFn7Ql7SFWwcjR5WdQkl2/lJZY9qZN9ml6625lGtTzY=";
-    };
-    meta.homepage = "https://github.com/whatyouhide/vim-textobj-xmlattr/";
-    meta.license = getLicenseFromSpdxId "WTFPL";
-    meta.hydraPlatforms = [ ];
-  };
-
   vim-textobj-variable-segment = buildVimPlugin {
     pname = "vim-textobj-variable-segment";
     version = "0-unstable-2024-09-06";
@@ -24859,6 +24845,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  vim-textobj-xmlattr = buildVimPlugin {
+    pname = "vim-textobj-xmlattr";
+    version = "0.1.1";
+    src = fetchFromGitHub {
+      owner = "whatyouhide";
+      repo = "vim-textobj-xmlattr";
+      tag = "0.1.1";
+      hash = "sha256-EFn7Ql7SFWwcjR5WdQkl2/lJZY9qZN9ml6625lGtTzY=";
+    };
+    meta.homepage = "https://github.com/whatyouhide/vim-textobj-xmlattr/";
+    meta.license = getLicenseFromSpdxId "WTFPL";
+    meta.hydraPlatforms = [ ];
+  };
+
   vim-themis = buildVimPlugin {
     pname = "vim-themis";
     version = "1.7.0-unstable-2025-08-29";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 07a699ba53d5..df465e6d8104 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -7,7 +7,6 @@ https://github.com/vim-scripts/Colour-Sampler-Pack/,,
 https://github.com/CopilotC-Nvim/CopilotChat.nvim/,,
 https://github.com/whonore/Coqtail/,,
 https://github.com/vim-scripts/DoxygenToolkit.vim/,,
-https://github.com/anoopkcn/filemarks.nvim/,,
 https://github.com/numToStr/FTerm.nvim/,,
 https://github.com/antoinemadec/FixCursorHold.nvim/,,
 https://github.com/Aaronik/GPTModels.nvim/,,
@@ -431,6 +430,7 @@ https://github.com/micampe/fennel.vim/,,
 https://github.com/wincent/ferret/,,
 https://github.com/bogado/file-line/,,
 https://github.com/lewis6991/fileline.nvim/,,
+https://github.com/anoopkcn/filemarks.nvim/,,
 https://github.com/not-manu/filemention.nvim/,,
 https://github.com/VonHeikemen/fine-cmdline.nvim/,,
 https://github.com/glacambre/firenvim/,,
@@ -1771,8 +1771,8 @@ https://github.com/kana/vim-textobj-line/,,
 https://github.com/osyo-manga/vim-textobj-multiblock/,,
 https://github.com/preservim/vim-textobj-quote/,,
 https://github.com/kana/vim-textobj-user/,,
-https://github.com/whatyouhide/vim-textobj-xmlattr/,,
 https://github.com/Julian/vim-textobj-variable-segment/,,
+https://github.com/whatyouhide/vim-textobj-xmlattr/,,
 https://github.com/thinca/vim-themis/,,
 https://github.com/tmux-plugins/vim-tmux/,,
 https://github.com/roxma/vim-tmux-clipboard/,,
