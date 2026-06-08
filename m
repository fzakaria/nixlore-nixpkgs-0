From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.vim-matchup: run tests
Date: Mon, 08 Jun 2026 14:16:42 +0000
Message-ID: <529543.patch.433a1d63b3cc@nixpkgs.nixlore.dev>
In-Reply-To: <529543@nixpkgs.nixlore.dev>
References: <529543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529543/commits/433a1d63b3cc3314cf36e56304f7a6b6ea97cdb6
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally we would test nvim-treesitter as well but dont want to get into
it right now
---
 .../editors/vim/plugins/overrides.nix         | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 93d5479dd182..cbda808399a8 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -134,6 +134,7 @@
   tree-sitter,
   # fugit2-nvim
   gpgme,
+  writableTmpDirAsHomeHook,
 }:
 self: super:
 let
@@ -5316,6 +5317,32 @@ assertNoAdditions {
     };
   });
 
+  vim-matchup = super.vim-matchup.overrideAttrs {
+    doCheck = true;
+
+    nativeCheckInputs = [
+      neovim-unwrapped
+    ];
+
+    checkInputs = [
+      self.vader-vim
+      writableTmpDirAsHomeHook
+    ];
+
+    checkPhase = ''
+      runHook preCheck
+
+      export TESTS_ENABLE_TREESITTER=1
+      ln -s ${self.vader-vim} test/vader/vader.vim
+
+      for testdir in test/new/test-*; do
+        make -C "$testdir" MYVIM="nvim --headless"
+      done
+
+      runHook postCheck
+    '';
+  };
+
   vim-mediawiki-editor = super.vim-mediawiki-editor.overrideAttrs (old: {
     passthru = old.passthru // {
       python3Dependencies = ps: [ ps.mwclient ];
