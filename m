From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] vimPlugins.neovim-fuzzy: add search runtimes
Date: Sun, 20 Sep 2026 03:50:15 +0000
Message-ID: <565123.patch.e89021fb868e@nixpkgs.nixlore.dev>
In-Reply-To: <565123@nixpkgs.nixlore.dev>
References: <565123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565123/commits/e89021fb868e0d8e91b5649b8d588cca60959519
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 84e6e9f6608f..121108697392 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -23,6 +23,7 @@
   deno,
   direnv,
   fzf,
+  fzy,
   gawk,
   git,
   helm-ls,
@@ -3075,6 +3076,13 @@ assertNoAdditions {
     ];
   };
 
+  neovim-fuzzy = super.neovim-fuzzy.overrideAttrs {
+    runtimeDeps = [
+      fzy
+      ripgrep
+    ];
+  };
+
   neovim-project = super.neovim-project.overrideAttrs {
     dependencies = with self; [
       plenary-nvim
