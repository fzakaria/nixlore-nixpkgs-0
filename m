From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] vimPlugins.bitbake: preserve 6.0.2
Date: Mon, 17 Aug 2026 21:21:17 +0000
Message-ID: <553716.patch.33cf5de4ae3b@nixpkgs.nixlore.dev>
In-Reply-To: <553716@nixpkgs.nixlore.dev>
References: <553716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553716/commits/33cf5de4ae3bd4f9539631b4b24a5014d01f555f
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BitBake removed contrib/vim after 6.0.2 because Vim 9.0.0067
includes the syntax files. Keep packaging the last tag that provides the
standalone plugin.
---
 .../editors/vim/plugins/generated.nix         | 14 ----------
 .../plugins/non-generated/bitbake/default.nix | 27 +++++++++++++++++++
 .../editors/vim/plugins/overrides.nix         |  7 -----
 .../editors/vim/plugins/vim-plugin-names      |  1 -
 4 files changed, 27 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/bitbake/default.nix

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 0819cbf398c3..9b50198c28ea 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -1749,20 +1749,6 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
-  bitbake = buildVimPlugin {
-    pname = "bitbake";
-    version = "6.0.2";
-    src = fetchFromGitHub {
-      owner = "openembedded";
-      repo = "bitbake";
-      tag = "yocto-6.0.2";
-      hash = "sha256-Jho1X7udSvh413u8ueRqR8z1Q7E2qcotdkzl9azBu7g=";
-    };
-    meta.homepage = "https://github.com/openembedded/bitbake/";
-    meta.license = unfree;
-    meta.hydraPlatforms = [ ];
-  };
-
   black-metal-theme-neovim = buildVimPlugin {
     pname = "black-metal-theme-neovim";
     version = "2.0";
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/bitbake/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/bitbake/default.nix
new file mode 100644
index 000000000000..9ba1ec0e2d6f
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/non-generated/bitbake/default.nix
@@ -0,0 +1,27 @@
+{
+  fetchFromGitHub,
+  lib,
+  vimUtils,
+}:
+
+let
+  version = "6.0.2";
+in
+vimUtils.buildVimPlugin {
+  pname = "bitbake";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "openembedded";
+    repo = "bitbake";
+    tag = "yocto-${version}";
+    hash = "sha256-Jho1X7udSvh413u8ueRqR8z1Q7E2qcotdkzl9azBu7g=";
+  };
+
+  sourceRoot = "source/contrib/vim";
+
+  meta = {
+    homepage = "https://github.com/openembedded/bitbake";
+    license = lib.licenses.gpl2Only;
+  };
+}
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 48af9ac2aa28..2203a247b939 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -352,13 +352,6 @@ assertNoAdditions {
     };
   });
 
-  bitbake = super.bitbake.overrideAttrs (old: {
-    sourceRoot = "source/contrib/vim";
-    meta = old.meta // {
-      license = lib.licenses.gpl2Only;
-    };
-  });
-
   blink-calc = super.blink-calc.overrideAttrs {
     dependencies = [ self.blink-cmp ];
   };
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index aeec5935935b..880a78f90039 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -123,7 +123,6 @@ https://github.com/rbgrouleff/bclose.vim/,,
 https://github.com/sontungexpt/better-diagnostic-virtual-text/,,
 https://github.com/max397574/better-escape.nvim/,,
 https://github.com/LunarVim/bigfile.nvim/,,
-https://github.com/openembedded/bitbake/,,
 https://github.com/metalelf0/black-metal-theme-neovim/,,
 https://github.com/FabijanZulj/blame.nvim/,,
 https://github.com/z4p5a9/blamer.nvim/,,
