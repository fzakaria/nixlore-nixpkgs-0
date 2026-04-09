From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] vimPlugins.gitlab-vim: move back to generated.nix
Date: Thu, 09 Apr 2026 13:00:49 +0000
Message-ID: <508321.patch.849ce4126e0f@nixpkgs.nixlore.dev>
In-Reply-To: <508321@nixpkgs.nixlore.dev>
References: <508321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508321/commits/849ce4126e0fd38812179528fab59191a9181004
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 12 ++++++++
 .../non-generated/gitlab-vim/default.nix      | 29 -------------------
 .../editors/vim/plugins/vim-plugin-names      |  1 +
 3 files changed, 13 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/applications/editors/vim/plugins/non-generated/gitlab-vim/default.nix

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 4a85724bf730..da2fdca96a9d 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -6058,6 +6058,18 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  gitlab-vim = buildVimPlugin {
+    pname = "gitlab.vim";
+    version = "1.1.0-unstable-2026-03-17";
+    src = fetchgit {
+      url = "https://gitlab.com/gitlab-org/editor-extensions/gitlab.vim";
+      rev = "cb750761acf8dc17f4f1051d1b4ade6c0aaeb432";
+      hash = "sha256-rhYz3Z1Dcffvo8E3390gOBcqfFclWJ19wTKwp6L/874=";
+    };
+    meta.homepage = "https://gitlab.com/gitlab-org/editor-extensions/gitlab.vim";
+    meta.hydraPlatforms = [ ];
+  };
+
   gitlineage-nvim = buildVimPlugin {
     pname = "gitlineage.nvim";
     version = "0-unstable-2026-02-14";
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/gitlab-vim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/gitlab-vim/default.nix
deleted file mode 100644
index 824190179389..000000000000
--- a/pkgs/applications/editors/vim/plugins/non-generated/gitlab-vim/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  vimUtils,
-  fetchFromGitLab,
-  nix-update-script,
-}:
-let
-  version = "0.1.1";
-in
-vimUtils.buildVimPlugin {
-  pname = "gitlab.vim";
-  inherit version;
-
-  src = fetchFromGitLab {
-    owner = "gitlab-org/editor-extensions";
-    repo = "gitlab.vim";
-    rev = "v${version}";
-    hash = "sha256-W/FV+i/QJYX6A8uyxAQN4ov1kMd9UFCghFmSQp1kbnM=";
-  };
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Integrate GitLab Duo with Neovim";
-    homepage = "https://gitlab.com/gitlab-org/editor-extensions/gitlab.vim";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 89fe2f079d2d..55a332a74e42 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -464,6 +464,7 @@ https://github.com/polarmutex/git-worktree.nvim/,HEAD,
 https://github.com/projekt0n/github-nvim-theme/,HEAD,
 https://github.com/wintermute-cell/gitignore.nvim/,HEAD,
 https://github.com/vim-scripts/gitignore.vim/,,
+https://gitlab.com/gitlab-org/editor-extensions/gitlab.vim,HEAD,
 https://github.com/LionyxML/gitlineage.nvim/,HEAD,
 https://github.com/ruifm/gitlinker.nvim/,,
 https://github.com/trevorhauter/gitportal.nvim/,,
