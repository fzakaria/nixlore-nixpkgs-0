From: "ErmitaVulpe" <tymon.wilczek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.oil-lsp-diagnostics-nvim: init at 2025-01-22
Date: Thu, 04 Dec 2025 17:05:35 +0000
Message-ID: <467877.patch.6b91c6993749@nixpkgs.nixlore.dev>
In-Reply-To: <467877@nixpkgs.nixlore.dev>
References: <467877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467877/commits/6b91c6993749ccd0f77b0f0fed1f33faca52cbfd
X-GitHub-Login: ErmitaVulpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 pkgs/applications/editors/vim/plugins/overrides.nix |  4 ++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 3 files changed, 18 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index e85cb6b94c3a..4a29c98f085f 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -12323,6 +12323,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  oil-lsp-diagnostics-nvim = buildVimPlugin {
+    pname = "oil-lsp-diagnostics.nvim";
+    version = "2025-01-22";
+    src = fetchFromGitHub {
+      owner = "JezerM";
+      repo = "oil-lsp-diagnostics.nvim";
+      rev = "e04e3c387262b958fee75382f8ff66eae9d037f4";
+      sha256 = "1l87cs6ffd1rlsw7sb9cimnqa2zlm1q5rf5ihbfp1wf8gn8fxj0k";
+    };
+    meta.homepage = "https://github.com/JezerM/oil-lsp-diagnostics.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   oklch-color-picker-nvim = buildVimPlugin {
     pname = "oklch-color-picker.nvim";
     version = "2025-11-11";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 72a524e91049..438080dc73fe 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -2832,6 +2832,10 @@ assertNoAdditions {
     dependencies = [ self.oil-nvim ];
   };
 
+  oil-lsp-diagnostics-nvim = super.oil-lsp-diagnostics-nvim.overrideAttrs {
+    dependencies = [ self.oil-nvim ];
+  };
+
   ollama-nvim = super.ollama-nvim.overrideAttrs {
     dependencies = [ self.plenary-nvim ];
   };
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 53ab0e1e2a34..c35bc0a7e08c 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -946,6 +946,7 @@ https://github.com/mhartington/oceanic-next/,,
 https://github.com/pwntester/octo.nvim/,,
 https://github.com/refractalize/oil-git-status.nvim/,HEAD,
 https://github.com/benomahony/oil-git.nvim/,HEAD,
+https://github.com/JezerM/oil-lsp-diagnostics.nvim/,HEAD,
 https://github.com/eero-lehtinen/oklch-color-picker.nvim/,HEAD,
 https://github.com/nomnivore/ollama.nvim/,HEAD,
 https://github.com/yonlu/omni.vim/,,
