From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.telescope-hierarchy-nvim: init at 2025-12-19
Date: Fri, 19 Dec 2025 23:56:35 +0000
Message-ID: <472541.c3677038655@nixpkgs.nixlore.dev>
In-Reply-To: <472541@nixpkgs.nixlore.dev>
References: <472541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472541#issuecomment-3677038655
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think those instructions mean it will go off whatever version is in the channel you're fetching from. Would you be willing to redo it with the version from master? 

```bash
nix run .#vimPluginsUpdater -- add jmacadie/telescope-hierarchy.nvim                                                                                                                                            these 2 paths will be fetched (0.04 MiB download, 0.17 MiB unpacked):
  /nix/store/vvqxpfnq9dyfzs111k3izihgfqz5m24p-python3.13-nixpkgs-plugin-update-0.1.0
  /nix/store/xmndswfb7ijlyy445989dvnfkznylcy3-vim-plugins-updater-0.1
copying path '/nix/store/vvqxpfnq9dyfzs111k3izihgfqz5m24p-python3.13-nixpkgs-plugin-update-0.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/xmndswfb7ijlyy445989dvnfkznylcy3-vim-plugins-updater-0.1' from 'https://cache.nixos.org'...
path is '/nix/store/gxz1ggvqwx8b8np5a2rh2s10y4wkvh0s-85fb67112daf99f3918531558ee85a36c1891f91.tar.gz'
path is '/nix/store/gxz1ggvqwx8b8np5a2rh2s10y4wkvh0s-85fb67112daf99f3918531558ee85a36c1891f91.tar.gz'
1 of 1763 were checked
updated pkgs/applications/editors/vim/plugins/generated.nix
committing to nixpkgs "vimPlugins.telescope-hierarchy-nvim: init at 0-unstable-2025-12-19"
```

```diff
diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index ee587083d0ec..5de3b2ddba4c 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -15128,6 +15128,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  telescope-hierarchy-nvim = buildVimPlugin {
+    pname = "telescope-hierarchy.nvim";
+    version = "0-unstable-2025-12-19";
+    src = fetchFromGitHub {
+      owner = "jmacadie";
+      repo = "telescope-hierarchy.nvim";
+      rev = "85fb67112daf99f3918531558ee85a36c1891f91";
+      hash = "sha256-Ck7xM+m8sRkkviXdXpeDYrxr3MNpavkW4/UCih0Ohc8=";
+    };
+    meta.homepage = "https://github.com/jmacadie/telescope-hierarchy.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   telescope-live-grep-args-nvim = buildVimPlugin {
     pname = "telescope-live-grep-args.nvim";
     version = "1.1.0-unstable-2025-02-24";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 0f354e6b5181..0d8fa5f8e1e8 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1161,6 +1161,7 @@ https://github.com/nvim-telescope/telescope-fzy-native.nvim/,,
 https://github.com/Snikimonkd/telescope-git-conflicts.nvim/,HEAD,
 https://github.com/nvim-telescope/telescope-github.nvim/,,
 https://github.com/alduraibi/telescope-glyph.nvim/,HEAD,
+https://github.com/jmacadie/telescope-hierarchy.nvim/,HEAD,
 https://github.com/nvim-telescope/telescope-live-grep-args.nvim/,HEAD,
 https://github.com/gbrlsnchs/telescope-lsp-handlers.nvim/,,
 https://github.com/nvim-telescope/telescope-media-files.nvim/,HEAD,
```
