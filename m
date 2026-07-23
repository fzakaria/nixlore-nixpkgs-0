From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] emacs: refactor withPackages test to use ERT
Date: Thu, 23 Jul 2026 02:26:17 +0000
Message-ID: <544747.patch.f2929549d3e4@nixpkgs.nixlore.dev>
In-Reply-To: <544747@nixpkgs.nixlore.dev>
References: <544747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544747/commits/f2929549d3e431a961054605d2a1c00d853fa912
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- It is always good to have less bash code.
- It is easier to write tests using ERT.
- ERT has better output for failed tests.
---
 .../build-support/wrapper-test/default.nix    | 21 +++++++-----
 .../wrapper-test/with-packages.el             | 32 +++++++++++++++++++
 2 files changed, 45 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
index 74780f8f2a7a..c72b55761798 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
@@ -1,8 +1,18 @@
 {
   runCommand,
   emacs,
+  writeText,
 }:
 
+let
+  mkEpkg =
+    pname: src: melpaBuild:
+    melpaBuild {
+      inherit pname src;
+      version = "0.1.0"; # a dummy value
+      turnCompilationWarningToError = true;
+    };
+in
 runCommand "test-emacs-withPackages-wrapper"
   {
     nativeBuildInputs = [
@@ -10,23 +20,18 @@ runCommand "test-emacs-withPackages-wrapper"
         epkgs: with epkgs; [
           dash
           flx-ido
+          (mkEpkg "with-packages" ./with-packages.el epkgs.melpaBuild)
         ]
       ))
     ];
     env = {
       # emulate a default NixOS env where INFOPATH is set like this (not ending with a ":")
       INFOPATH = "/fake-info-dir1:/fake-info-dir2";
+      EMACS_TEST_VERBOSE = 1; # make ERT output verbose
     };
   }
   ''
-    emacs --batch --eval="(require 'flx-ido)"
-    # transitive dependencies should be made available
-    # https://github.com/NixOS/nixpkgs/issues/388829
-    emacs --batch --eval="(require 'flx)"
-
-    emacs --batch --eval="(require 'dash)"
-    # test that https://debbugs.gnu.org/cgi/bugreport.cgi?bug=81105 is fixed or worked around
-    emacs --batch --eval='(progn (package-activate-all) (info "(dash)Top"))'
+    emacs --batch --load=with-packages --funcall=ert-run-tests-batch-and-exit
 
     touch $out
   ''
diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
new file mode 100644
index 000000000000..9ac9278c67e5
--- /dev/null
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
@@ -0,0 +1,32 @@
+;;; with-packages.el --- Utils and ERT tests for withPackages  -*- lexical-binding: t; -*-
+
+;;; Code:
+
+(require 'ert)
+
+;; Try to make tests cause no side-effects.
+
+;;;; Tests that can be run in a batch Emacs
+
+(ert-deftest with-packages-requested-packages-are-available ()
+  (should (require 'dash nil t))
+  (should (require 'flx-ido nil t)))
+
+(ert-deftest with-packages-deps-of-requested-packages-are-available ()
+  "Test https://github.com/NixOS/nixpkgs/issues/388829."
+  (should (require 'flx nil t))
+  (should (require 'flx-ido nil t)))
+
+(ert-deftest with-packages-info-manual-of-requested-packages-is-available ()
+  "Test https://debbugs.gnu.org/cgi/bugreport.cgi?bug=81105."
+  (unless package--activated
+    (package-activate-all))
+  ;; Also `require' info at compile time
+  ;; to suppress the compile warning about unknown function `Info-find-file'.
+  (eval-and-compile
+    (require 'info))
+  (should (Info-find-file "dash" t)))
+
+(provide 'with-packages)
+
+;;; with-packages.el ends here
