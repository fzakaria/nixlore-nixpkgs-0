From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] vimPlugins.notmuch-vim: move to non-generated
Date: Sun, 31 Aug 2025 13:36:57 +0000
Message-ID: <438906.patch.b0c6bd058e20@nixpkgs.nixlore.dev>
In-Reply-To: <438906@nixpkgs.nixlore.dev>
References: <438906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438906/commits/b0c6bd058e20cb516ae9d78a3b586b58891293e7
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/notmuch-vim/default.nix  | 1 +
 pkgs/applications/editors/vim/plugins/overrides.nix            | 3 ---
 2 files changed, 1 insertion(+), 3 deletions(-)
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/notmuch-vim/default.nix

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/notmuch-vim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/notmuch-vim/default.nix
new file mode 100644
index 000000000000..c9b44d89fa47
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/non-generated/notmuch-vim/default.nix
@@ -0,0 +1 @@
+{ notmuch }: notmuch.vim
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 98d793e52a10..839cfc178160 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -34,7 +34,6 @@
   neovim-unwrapped,
   nim1,
   nodejs,
-  notmuch,
   openscad,
   openssh,
   parinfer-rust,
@@ -2306,8 +2305,6 @@ in
   NotebookNavigator-nvim = super.NotebookNavigator-nvim.overrideAttrs {
   };
 
-  notmuch-vim = notmuch.vim;
-
   nterm-nvim = super.nterm-nvim.overrideAttrs {
     dependencies = [ self.aniseed ];
   };
