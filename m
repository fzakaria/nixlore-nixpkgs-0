From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] emacs: test early-default and default are loaded in the right order
Date: Thu, 23 Jul 2026 02:26:18 +0000
Message-ID: <544747.patch.9ddeba427334@nixpkgs.nixlore.dev>
In-Reply-To: <544747@nixpkgs.nixlore.dev>
References: <544747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544747/commits/9ddeba427334323188601fac6fb08dd4aa827734
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/wrapper-test/default.el     | 13 ++++
 .../build-support/wrapper-test/default.nix    |  9 ++-
 .../wrapper-test/early-default.el             |  9 +++
 .../wrapper-test/with-packages.el             | 71 +++++++++++++++++++
 4 files changed, 101 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/editors/emacs/build-support/wrapper-test/default.el
 create mode 100644 pkgs/applications/editors/emacs/build-support/wrapper-test/early-default.el

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.el
new file mode 100644
index 000000000000..daa908e2f867
--- /dev/null
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.el
@@ -0,0 +1,13 @@
+;;; default.el --- Similar to init.el  -*- lexical-binding: t; -*-
+
+;;; Code:
+
+(defvar with-packages-default-is-loaded t)
+
+(defvar with-packages-early-default-is-loaded-before-default nil)
+(setq with-packages-early-default-is-loaded-before-default
+      (boundp 'with-packages-early-default-is-loaded))
+
+(provide 'default)
+
+;;; default.el ends here
diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
index c72b55761798..3be89d16695a 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
@@ -21,6 +21,8 @@ runCommand "test-emacs-withPackages-wrapper"
           dash
           flx-ido
           (mkEpkg "with-packages" ./with-packages.el epkgs.melpaBuild)
+          (mkEpkg "early-default" ./early-default.el epkgs.melpaBuild)
+          (mkEpkg "default" ./default.el epkgs.melpaBuild)
         ]
       ))
     ];
@@ -31,7 +33,12 @@ runCommand "test-emacs-withPackages-wrapper"
     };
   }
   ''
-    emacs --batch --load=with-packages --funcall=ert-run-tests-batch-and-exit
+    nonBatchEmacsSocket="$PWD/non-batch-emacs-socket"
+    emacs --daemon="$nonBatchEmacsSocket"
+
+    emacs --batch --load=with-packages \
+      --eval="(setq with-packages-non-batch-emacs-socket \"$nonBatchEmacsSocket\")" \
+      --funcall=ert-run-tests-batch-and-exit
 
     touch $out
   ''
diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/early-default.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/early-default.el
new file mode 100644
index 000000000000..0a2dd8606e57
--- /dev/null
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/early-default.el
@@ -0,0 +1,9 @@
+;;; early-default.el --- Similar to early-init.el  -*- lexical-binding: t; -*-
+
+;;; Code:
+
+(defvar with-packages-early-default-is-loaded t)
+
+(provide 'early-default)
+
+;;; early-default.el ends here
diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
index 9ac9278c67e5..e21fe2fff157 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
@@ -3,6 +3,7 @@
 ;;; Code:
 
 (require 'ert)
+(eval-when-compile (require 'cl-lib))
 
 ;; Try to make tests cause no side-effects.
 
@@ -27,6 +28,76 @@
     (require 'info))
   (should (Info-find-file "dash" t)))
 
+;;;; Utils for non-batch tests
+
+(defmacro define-with-packages-non-batch-test-via-bound-and-true-p (test-name)
+  (declare (indent 1) (debug (symbolp)))
+  (cl-check-type test-name symbol)
+  `(defun ,test-name ()
+     (bound-and-true-p ,test-name)))
+
+(defmacro define-with-packages-non-batch-tests-via-bound-and-true-p (&rest test-names)
+  "See also `define-with-packages-non-batch-test-via-bound-and-true-p'."
+  (declare (indent 0) (debug (&rest symbolp)))
+  `(progn
+     ,@(cl-loop
+        for test-name in test-names
+        collect `(define-with-packages-non-batch-test-via-bound-and-true-p ,test-name))))
+
+(defvar with-packages-non-batch-emacs-socket nil
+  "The server socket of a non-batch Emacs to run non-batch tests on.
+Set this variable before running non-batch tests.
+
+Emacs in batch mode has a special startup process.  To test things like the
+loading of early-default.el and default.el files, we launch a non-batch Emacs,
+run non-batch tests on it and collect test results from it.")
+
+(defun with-packages--run-non-batch-test (test-name)
+  "Run non-batch test named TEST-NAME.
+Return t if the test passes.  Otherwise, return nil."
+  (cl-flet* ((eval-in-non-batch-emacs (form)
+               (cl-check-type form string)
+               (with-temp-buffer
+                 (call-process "emacsclient" nil t nil
+                               "--socket-name" with-packages-non-batch-emacs-socket
+                               "--eval" form)
+                 (string-trim (buffer-substring-no-properties (point-min) (point-max)))))
+             (funcall-in-non-batch-emacs (function-name)
+               (eval-in-non-batch-emacs (format "(%s)" function-name))))
+    ;; Load with-packages in the non-batch Emacs in case needed.
+    (eval-in-non-batch-emacs "(require 'with-packages)")
+    (not (string= (format "%s" nil)
+                  ;; Run the non-batch test.  Return non-nil, as string, if it passes.
+                  (funcall-in-non-batch-emacs test-name)))))
+
+(defmacro define-with-packages-non-batch-ert-test (test-name)
+  "See `with-packages--run-non-batch-test' for how the test is run."
+  (declare (indent 1) (debug (symbolp)))
+  (cl-check-type test-name symbol)
+  `(ert-deftest ,test-name ()
+     (should (stringp with-packages-non-batch-emacs-socket))
+     (should (file-readable-p with-packages-non-batch-emacs-socket))
+     (should (with-packages--run-non-batch-test ,(symbol-name test-name)))))
+
+(defmacro define-with-packages-non-batch-ert-tests (&rest test-names)
+  "See also `define-with-packages-non-batch-ert-test'."
+  (declare (indent 0) (debug (&rest symbolp)))
+  `(progn
+     ,@(cl-loop for test-name in test-names
+                collect `(define-with-packages-non-batch-ert-test ,test-name))))
+
+;;;; Non-batch tests
+
+(define-with-packages-non-batch-tests-via-bound-and-true-p
+  with-packages-early-default-is-loaded
+  with-packages-default-is-loaded
+  with-packages-early-default-is-loaded-before-default)
+
+(define-with-packages-non-batch-ert-tests
+  with-packages-early-default-is-loaded
+  with-packages-default-is-loaded
+  with-packages-early-default-is-loaded-before-default)
+
 (provide 'with-packages)
 
 ;;; with-packages.el ends here
