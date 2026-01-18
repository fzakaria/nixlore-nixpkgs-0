From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.nidhogg-nvim: move to non-generated
Date: Sun, 18 Jan 2026 21:49:51 +0000
Message-ID: <481439.patch.2440293d8a69@nixpkgs.nixlore.dev>
In-Reply-To: <481439@nixpkgs.nixlore.dev>
References: <481439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481439/commits/2440293d8a6964f1105ff5b25628b1141c935ef4
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our new updater will support only GitHub plugins, so we move everything
else to `non-generated`
---
 .../editors/vim/plugins/generated.nix         | 12 --------
 .../non-generated/nidhogg-nvim/default.nix    | 29 +++++++++++++++++++
 .../editors/vim/plugins/vim-plugin-names      |  1 -
 3 files changed, 29 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/nidhogg-nvim/default.nix

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 32a439c65965..40c60c06225e 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -10503,18 +10503,6 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
-  nidhogg-nvim = buildVimPlugin {
-    pname = "nidhogg.nvim";
-    version = "0-unstable-2026-01-11";
-    src = fetchgit {
-      url = "https://codeberg.org/koibtw/nidhogg.nvim";
-      rev = "a8c72aa204f68d5bd79a2508fbbed7b0ad2290cf";
-      hash = "sha256-x8CryNcg3u5uCncCMTgK7yzCvk5MiomjKpdjNEoCQu4=";
-    };
-    meta.homepage = "https://codeberg.org/koibtw/nidhogg.nvim";
-    meta.hydraPlatforms = [ ];
-  };
-
   night-owl-nvim = buildVimPlugin {
     pname = "night-owl.nvim";
     version = "0.5-beta-unstable-2024-09-12";
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/nidhogg-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/nidhogg-nvim/default.nix
new file mode 100644
index 000000000000..164ef6623a4a
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/non-generated/nidhogg-nvim/default.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  vimUtils,
+  fetchFromGitea,
+  nix-update-script,
+}:
+vimUtils.buildVimPlugin {
+  pname = "nidhogg.nvim";
+  version = "0-unstable-2026-01-11";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "koibtw";
+    repo = "nidhogg.nvim";
+    rev = "a8c72aa204f68d5bd79a2508fbbed7b0ad2290cf";
+    hash = "sha256-x8CryNcg3u5uCncCMTgK7yzCvk5MiomjKpdjNEoCQu4=";
+  };
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "DMC ranks for Neovim";
+    homepage = "https://codeberg.org/koibtw/nidhogg.nvim";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index aad3e13cc25e..fb504c2e6c0c 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -806,7 +806,6 @@ https://github.com/fiatjaf/neuron.vim/,,
 https://github.com/Olical/nfnl/,main,
 https://github.com/joeveiga/ng.nvim/,HEAD,
 https://github.com/chr4/nginx.vim/,,
-https://codeberg.org/koibtw/nidhogg.nvim,HEAD,
 https://github.com/oxfist/night-owl.nvim/,,
 https://github.com/bluz71/vim-nightfly-colors/,,nightfly
 https://github.com/EdenEast/nightfox.nvim/,,
