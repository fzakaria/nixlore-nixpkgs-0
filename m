From: "Yury Shvedov" <mestofel13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.lsp-format-modifications-nvim: init at 2025-07-05
Date: Thu, 11 Dec 2025 06:28:14 +0000
Message-ID: <469822.patch.f06b022214e4@nixpkgs.nixlore.dev>
In-Reply-To: <469822@nixpkgs.nixlore.dev>
References: <469822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469822/commits/f06b022214e4a5233a8233c5c20623fd36104547
X-GitHub-Login: ein-shved
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 pkgs/applications/editors/vim/plugins/overrides.nix |  4 ++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 3 files changed, 18 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 55462b830b32..26799cb66a24 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -7769,6 +7769,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  lsp-format-modifications-nvim = buildVimPlugin {
+    pname = "lsp-format-modifications.nvim";
+    version = "2025-07-05";
+    src = fetchFromGitHub {
+      owner = "joechrisellis";
+      repo = "lsp-format-modifications.nvim";
+      rev = "fd2b0de0afa42bea1d310af8337a4a95ebd27260";
+      sha256 = "1wmahg6dmjv1m64pr65fg912ma6dcnsnb34cdpk40jmdc6szl7pz";
+    };
+    meta.homepage = "https://github.com/joechrisellis/lsp-format-modifications.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   lsp-format-nvim = buildVimPlugin {
     pname = "lsp-format.nvim";
     version = "2025-05-08";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 191c99694774..be7dc0664a37 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1801,6 +1801,10 @@ assertNoAdditions {
     };
   });
 
+  lsp-format-modifications-nvim = super.lsp-format-modifications-nvim.overrideAttrs {
+    dependencies = [ self.plenary-nvim ];
+  };
+
   lspcontainers-nvim = super.lspcontainers-nvim.overrideAttrs {
     dependencies = [ self.nvim-lspconfig ];
   };
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 65593dd83c55..743c50ad3320 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -596,6 +596,7 @@ https://github.com/azratul/live-share.nvim/,HEAD,
 https://github.com/ggml-org/llama.vim/,HEAD,
 https://github.com/huggingface/llm.nvim/,HEAD,
 https://github.com/folke/lsp-colors.nvim/,,
+https://github.com/joechrisellis/lsp-format-modifications.nvim/,HEAD,
 https://github.com/lukas-reineke/lsp-format.nvim/,HEAD,
 https://github.com/lvimuser/lsp-inlayhints.nvim/,HEAD,
 https://github.com/Issafalcon/lsp-overloads.nvim/,main,
