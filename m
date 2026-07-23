From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] emacs: test withPackages adds tree-sitter to treesit-extra-load-path
Date: Thu, 23 Jul 2026 02:26:22 +0000
Message-ID: <544747.patch.1ff7813af2a5@nixpkgs.nixlore.dev>
In-Reply-To: <544747@nixpkgs.nixlore.dev>
References: <544747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544747/commits/1ff7813af2a5ae475e5129d10fbe059c0aee619f
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/build-support/wrapper-test/default.nix      | 1 +
 .../editors/emacs/build-support/wrapper-test/with-packages.el | 4 ++++
 2 files changed, 5 insertions(+)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
index 43425171f199..96d56379bf93 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
@@ -24,6 +24,7 @@ runCommand "test-emacs-withPackages-wrapper"
         (mkEpkg "early-default" ./early-default.el epkgs.melpaBuild)
         (mkEpkg "default" ./default.el epkgs.melpaBuild)
         cowsay
+        (epkgs.treesit-grammars.with-grammars (ps: [ ps.tree-sitter-nix ]))
       ]))
     ];
     env = {
diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
index c323d64b26a1..83c24057be47 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
@@ -37,6 +37,10 @@
 (ert-deftest with-packages-bin-dirs-of-requested-packages-are-added-to-exec-path ()
   (should (executable-find "cowsay")))
 
+(ert-deftest with-packages-tree-sitter-dir-is-added-to-treesit-extra-load-path ()
+  (skip-unless (treesit-available-p))
+  (should (treesit-language-available-p 'nix)))
+
 ;;;; Utils for non-batch tests
 
 (defmacro define-with-packages-non-batch-test-via-bound-and-true-p (test-name)
