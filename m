From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] vimPlugins.llm-nvim: add llm-ls runtime dep
Date: Sun, 20 Sep 2026 03:50:14 +0000
Message-ID: <565123.patch.0360e7083b49@nixpkgs.nixlore.dev>
In-Reply-To: <565123@nixpkgs.nixlore.dev>
References: <565123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565123/commits/0360e7083b49e8a2763e9881c211a971b2bf4b70
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index c0658ec8b50f..84e6e9f6608f 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -32,6 +32,7 @@
   khard,
   kulala-core,
   languagetool,
+  llm-ls,
   libgit2,
   llvmPackages,
   neovim-unwrapped,
@@ -2366,6 +2367,10 @@ assertNoAdditions {
     '';
   };
 
+  llm-nvim = super.llm-nvim.overrideAttrs {
+    runtimeDeps = [ llm-ls ];
+  };
+
   lsp-format-modifications-nvim = super.lsp-format-modifications-nvim.overrideAttrs {
     dependencies = [ self.plenary-nvim ];
   };
