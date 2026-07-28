From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] emacs: return a list of values in non-batch withPackages test
Date: Tue, 28 Jul 2026 00:54:59 +0000
Message-ID: <546506.patch.ad21a5727c05@nixpkgs.nixlore.dev>
In-Reply-To: <546506@nixpkgs.nixlore.dev>
References: <546506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546506/commits/ad21a5727c0547534760975fd52a357451eb0e5a
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch makes it easier to find out which condition fails.
---
 .../wrapper-test/with-packages.el             | 49 ++++++++++---------
 1 file changed, 27 insertions(+), 22 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
index 319e32444b90..fde746b0203c 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
@@ -48,7 +48,7 @@
   (declare (indent 1) (debug (symbolp)))
   (cl-check-type test-name symbol)
   `(defun ,test-name ()
-     (bound-and-true-p ,test-name)))
+     (list (bound-and-true-p ,test-name))))
 
 (defmacro define-with-packages-non-batch-tests-via-bound-and-true-p (&rest test-names)
   "See also `define-with-packages-non-batch-test-via-bound-and-true-p'."
@@ -68,14 +68,14 @@ run non-batch tests on it and collect test results from it.")
 
 (defun with-packages--run-non-batch-test (test-name)
   "Run non-batch test named TEST-NAME, a symbol.
-Return t if the test passes.  Otherwise, return nil."
+Return test result, a list of values.  Each is non-nil if the test passes."
   (cl-check-type test-name symbol)
   (cl-flet ((eval-in-non-batch-emacs (form)
               (server-eval-at with-packages-non-batch-emacs-socket form)))
     (and
      ;; Test test-name is defined in with-packages so we load it in the non-batch Emacs.
      (eval-in-non-batch-emacs '(require 'with-packages))
-     ;; Run the non-batch test.  Return non-nil if it passes.
+     ;; Run the non-batch test and return test result.
      (eval-in-non-batch-emacs `(,test-name)))))
 
 (defmacro define-with-packages-non-batch-ert-test (test-name)
@@ -85,7 +85,12 @@ Return t if the test passes.  Otherwise, return nil."
   `(ert-deftest ,test-name ()
      (should (stringp with-packages-non-batch-emacs-socket))
      (should (file-readable-p with-packages-non-batch-emacs-socket))
-     (should (with-packages--run-non-batch-test (quote ,test-name)))))
+     (let ((test-result (with-packages--run-non-batch-test (quote ,test-name))))
+       (should (consp test-result))
+       ;; Make it easier to find out which condition fails in non-batch tests.
+       (should (equal test-result
+                      (cl-loop for item in test-result
+                               collect (if item item t)))))))
 
 (defmacro define-with-packages-non-batch-ert-tests (&rest test-names)
   "See also `define-with-packages-non-batch-ert-test'."
@@ -102,30 +107,30 @@ Return t if the test passes.  Otherwise, return nil."
   with-packages-early-default-is-loaded-before-default)
 
 (defun with-packages-unwrapped-site-start-is-loaded-quietly ()
-  (and (with-packages-unwrapped-site-start-is-loaded)
-       (not (save-excursion
-              (with-current-buffer "*Messages*"
-                (goto-char (point-min))
-                (save-match-data
-                  (re-search-forward (rx line-start
-                                         "Loading"
-                                         (zero-or-more not-newline)
-                                         "site-start")
-                                     nil
-                                     t)))))))
+  (list (with-packages-unwrapped-site-start-is-loaded)
+        (not (save-excursion
+               (with-current-buffer "*Messages*"
+                 (goto-char (point-min))
+                 (save-match-data
+                   (re-search-forward (rx line-start
+                                          "Loading"
+                                          (zero-or-more not-newline)
+                                          "site-start")
+                                      nil
+                                      t)))))))
 
 (defun with-packages-no-jit-native-comp ()
   "Test no JIT native-comp is triggered during non-batch tests.
 This is a regression test for URL `https://github.com/NixOS/nixpkgs/pull/538964'."
   ;; Give Emacs some time to generate JIT native-comp results.
   (sleep-for 2.5)
-  (and (not (cl-loop for buffer being each buffer
-                     thereis (string= (buffer-name buffer)
-                                      "*Async-native-compile-log*")))
-       (let ((eln-dir (car native-comp-eln-load-path)))
-         (or (directory-empty-p eln-dir)
-             (and (not (file-exists-p eln-dir))
-                  (file-exists-p (file-name-parent-directory eln-dir)))))))
+  (list (not (cl-loop for buffer being each buffer
+                      thereis (string= (buffer-name buffer)
+                                       "*Async-native-compile-log*")))
+        (let ((eln-dir (car native-comp-eln-load-path)))
+          (or (directory-empty-p eln-dir)
+              (and (not (file-exists-p eln-dir))
+                   (file-exists-p (file-name-parent-directory eln-dir)))))))
 
 (define-with-packages-non-batch-ert-tests
   with-packages-early-default-is-loaded
