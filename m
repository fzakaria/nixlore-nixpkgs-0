From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/31] emacs: rename test dir in preparation for more tests
Date: Mon, 28 Sep 2026 02:03:06 +0000
Message-ID: <567720.patch.84dd9be79bde@nixpkgs.nixlore.dev>
In-Reply-To: <567720@nixpkgs.nixlore.dev>
References: <567720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567720/commits/84dd9be79bdecca04ea65aa2b6bc166840682b03
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/build-support/tests/default.el      |  13 +
 .../emacs/build-support/tests/default.nix     |  73 +++++
 .../build-support/tests/early-default.el      |   9 +
 .../emacs/build-support/tests/mk-epkg.nix     |  61 ++++
 .../build-support/tests/with-packages.el      | 296 ++++++++++++++++++
 .../build-support/wrapper-test/default.el     |  13 -
 .../build-support/wrapper-test/default.nix    |  73 -----
 .../wrapper-test/early-default.el             |   9 -
 .../build-support/wrapper-test/mk-epkg.nix    |  61 ----
 .../wrapper-test/with-packages.el             | 296 ------------------
 .../applications/editors/emacs/make-emacs.nix |   2 +-
 11 files changed, 453 insertions(+), 453 deletions(-)
 create mode 100644 pkgs/applications/editors/emacs/build-support/tests/default.el
 create mode 100644 pkgs/applications/editors/emacs/build-support/tests/default.nix
 create mode 100644 pkgs/applications/editors/emacs/build-support/tests/early-default.el
 create mode 100644 pkgs/applications/editors/emacs/build-support/tests/mk-epkg.nix
 create mode 100644 pkgs/applications/editors/emacs/build-support/tests/with-packages.el
 delete mode 100644 pkgs/applications/editors/emacs/build-support/wrapper-test/default.el
 delete mode 100644 pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
 delete mode 100644 pkgs/applications/editors/emacs/build-support/wrapper-test/early-default.el
 delete mode 100644 pkgs/applications/editors/emacs/build-support/wrapper-test/mk-epkg.nix
 delete mode 100644 pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el

diff --git a/pkgs/applications/editors/emacs/build-support/tests/default.el b/pkgs/applications/editors/emacs/build-support/tests/default.el
new file mode 100644
index 000000000000..daa908e2f867
--- /dev/null
+++ b/pkgs/applications/editors/emacs/build-support/tests/default.el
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
diff --git a/pkgs/applications/editors/emacs/build-support/tests/default.nix b/pkgs/applications/editors/emacs/build-support/tests/default.nix
new file mode 100644
index 000000000000..5125cce2e5b8
--- /dev/null
+++ b/pkgs/applications/editors/emacs/build-support/tests/default.nix
@@ -0,0 +1,73 @@
+{
+  runCommand,
+  emacs,
+  hello,
+  replaceVarsWith,
+  lib,
+  writeShellApplication,
+}:
+
+let
+  mkEpkg = import ./mk-epkg.nix { inherit lib; };
+
+  run-test = writeShellApplication {
+    name = "run-test";
+    runtimeInputs = [
+      (emacs.pkgs.withPackages (epkgs: [
+        epkgs.dash
+        epkgs.flx-ido
+        (epkgs.callPackage (mkEpkg {
+          pname = "with-packages";
+          src = replaceVarsWith {
+            src = ./with-packages.el;
+            replacements = { inherit (builtins) storeDir; };
+
+            # generate a file in a store path dir
+            #   /nix/store/hash-with-packages.el/with-packages.el
+            # instead of a store path file, which checkdoc doesn't like
+            #   /nix/store/hash-with-packages.el
+            dir = "/";
+          };
+        }) { })
+        (epkgs.callPackage (mkEpkg {
+          pname = "early-default";
+          doLint = false; # no need to lint this simple file
+        }) { })
+        (epkgs.callPackage (mkEpkg {
+          pname = "default";
+          doLint = false; # no need to lint this simple file
+        }) { })
+        hello
+        (epkgs.treesit-grammars.with-grammars (ps: [ ps.tree-sitter-nix ]))
+      ]))
+    ];
+    runtimeEnv = {
+      # emulate a default NixOS env where INFOPATH is set like this (not ending with a ":")
+      INFOPATH = "/fake-info-dir1:/fake-info-dir2";
+      EMACS_TEST_VERBOSE = 1; # make ERT output verbose
+    };
+    text = ''
+      # Give Emacs a HOME to emulate a real user environment.
+      HOME="$PWD"
+
+      nonBatchEmacsSocket="$PWD/non-batch-emacs-socket"
+      emacs --daemon="$nonBatchEmacsSocket"
+
+      emacs --batch --load=with-packages \
+        --eval="(setq with-packages-non-batch-emacs-socket \"$nonBatchEmacsSocket\")" \
+        --eval='(setq with-packages-unwrapped-emacs-program "${lib.getExe emacs}")' \
+        --funcall=ert-run-tests-batch-and-exit
+    '';
+  };
+in
+runCommand "test-emacs-withPackages-wrapper"
+  {
+    nativeBuildInputs = [
+      run-test
+    ];
+  }
+  ''
+    run-test
+
+    touch $out
+  ''
diff --git a/pkgs/applications/editors/emacs/build-support/tests/early-default.el b/pkgs/applications/editors/emacs/build-support/tests/early-default.el
new file mode 100644
index 000000000000..0a2dd8606e57
--- /dev/null
+++ b/pkgs/applications/editors/emacs/build-support/tests/early-default.el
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
diff --git a/pkgs/applications/editors/emacs/build-support/tests/mk-epkg.nix b/pkgs/applications/editors/emacs/build-support/tests/mk-epkg.nix
new file mode 100644
index 000000000000..f3e5615724b3
--- /dev/null
+++ b/pkgs/applications/editors/emacs/build-support/tests/mk-epkg.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+}:
+
+{
+  pname,
+  version ? "0.1.0", # a dummy value
+  src ? lib.path.append ./. "${pname}.el",
+  doLint ? true,
+}:
+
+{
+  melpaBuild,
+  package-lint,
+}:
+melpaBuild {
+  inherit pname version src;
+  turnCompilationWarningToError = true;
+
+  packageRequires = lib.optional doLint package-lint;
+
+  doInstallCheck = doLint;
+  preInstallCheck = ''
+    lintEachFile() {
+      find $out/share/emacs \
+        -type f -name '*.el' \
+        -not -name "*-pkg.el" -not -name "*-autoloads.el" \
+        -print0 \
+      | xargs --verbose -0 -I {} -n 1 -P "$NIX_BUILD_CORES" "$@"
+    }
+
+    lintEachFile \
+      emacs --batch \
+        --funcall=package-activate-all \
+        --funcall=package-lint-batch-and-exit "{}"
+
+    lintEachFile \
+      emacs --batch \
+        "{}" \
+        --eval='(setopt checkdoc-arguments-in-order-flag t)' \
+        --funcall=checkdoc-batch
+
+    lintEachFile \
+      emacs --batch \
+        "{}" \
+        --eval='
+          (progn
+            ;; load indentation settings, if any, see (info "(emacs) Lisp Indent")
+            (eval-buffer)
+            (indent-region (point-min) (point-max))
+            (with-current-buffer
+                (diff-no-select buffer-file-name (current-buffer) nil t)
+              (goto-char (point-min))
+              (condition-case nil
+                  (let ((case-fold-search nil))
+                    (search-forward "Diff finished (no differences)"))
+                (search-failed
+                 (princ (buffer-string))
+                 (error "%s" "File indentation is wrong")))))'
+  '';
+}
diff --git a/pkgs/applications/editors/emacs/build-support/tests/with-packages.el b/pkgs/applications/editors/emacs/build-support/tests/with-packages.el
new file mode 100644
index 000000000000..7b61d22692e2
--- /dev/null
+++ b/pkgs/applications/editors/emacs/build-support/tests/with-packages.el
@@ -0,0 +1,296 @@
+;;; with-packages.el --- Utils and ERT tests for withPackages  -*- lexical-binding: t; -*-
+
+;; Version: 0.1.0
+;; Package-Requires: ((emacs "29.1"))
+;; URL: https://example.com
+
+;;; Commentary:
+
+;; Utils and ERT tests for emacs.pkgs.withPackages.
+
+;;; Code:
+
+(require 'ert)
+(require 'cl-lib)
+(require 'server)
+(require 'info)
+
+;; Try to make tests cause no side-effects.
+
+;;;; Utils
+
+(defun with-packages--nix-store-dir ()
+  "Return nix store dir.
+
+We ask nix interpreter first.  If that fails,
+e.g., we're in nix build, we fallback to a hardcoded value,
+which is generated by nix when building this elisp package."
+  (file-name-as-directory
+   (condition-case nil
+       (pcase-exhaustive
+           (process-lines "nix-instantiate"
+                          "--eval" "--raw"
+                          "--expr" "builtins.storeDir")
+         (`(,store-dir) store-dir))
+     (error "@storeDir@"))))
+
+(defun with-packages--in-nix-store-p (file-or-dir)
+  "Return t if FILE-OR-DIR is in nix store."
+  (cl-loop
+   with store-dir = (with-packages--nix-store-dir)
+   for parent = (file-name-parent-directory file-or-dir) then (file-name-parent-directory parent)
+   while parent
+   thereis (string= parent store-dir)))
+
+(defun with-packages--locate-eln-file (library)
+  "Locate the natively-compiled LIBRARY file."
+  (declare-function comp-el-to-eln-rel-filename "comp.c")
+  (locate-eln-file (comp-el-to-eln-rel-filename (find-library-name library))))
+
+(defun with-packages-unwrapped-site-start-is-loaded ()
+  (fboundp 'nix--profile-paths))
+
+(cl-defun with-packages-eval-in-sub-emacs (form &optional (emacs-program "emacs"))
+  "Evaluate FORM in a subprocess Emacs and return its result.
+EMACS-PROGRAM specifies the subprocess Emacs to start."
+  (pcase-exhaustive
+      (process-lines emacs-program "--batch"
+                     "--eval" (format "(prin1 %S)" form))
+    (`(,result) (read result))))
+
+(defvar with-packages-unwrapped-emacs-program nil
+  "Absoluate file of an unwrapped Emacs binary.
+Set this variable before running related tests.")
+
+;;;; Tests that can be run in a batch Emacs
+
+(ert-deftest with-packages-requested-packages-are-available ()
+  (should (package-installed-p 'dash))
+  (should (package-installed-p 'flx-ido))
+  ;; Test 23d4bfb6661ca57a9e331a2cf4184232d38ac38b.
+  (ert-info ("unwrapped subprocess Emacs does not have requested packages installed")
+    (should (file-name-absolute-p with-packages-unwrapped-emacs-program))
+    (should-not (with-packages-eval-in-sub-emacs '(package-installed-p 'dash)
+                                                 with-packages-unwrapped-emacs-program))
+    (should-not (with-packages-eval-in-sub-emacs '(package-installed-p 'flx-ido)
+                                                 with-packages-unwrapped-emacs-program))))
+
+(ert-deftest with-packages-deps-of-requested-packages-are-available ()
+  "Test https://github.com/NixOS/nixpkgs/issues/388829."
+  (should (package-installed-p 'flx))
+  (should (package-installed-p 'flx-ido)))
+
+(ert-deftest with-packages-info-manual-of-requested-packages-is-available ()
+  "Test https://debbugs.gnu.org/cgi/bugreport.cgi?bug=81105."
+  ;; `package-activate-all' makes package info manuals available.
+  ;; It is called at startup normally, but not in batch mode.
+  ;; We call it if needed to emulate the "normal" case.
+  (unless package--activated
+    (package-activate-all))
+  (should (Info-find-file "dash" t)))
+
+(ert-deftest with-packages-aot-native-comp-eln-files-are-available ()
+  (skip-unless (native-comp-available-p))
+  (ert-info ("search eln files of Emacs proper")
+    (should (with-packages--in-nix-store-p (with-packages--locate-eln-file "files"))))
+  (ert-info ("search eln files of requested packages")
+    (should (with-packages--in-nix-store-p (with-packages--locate-eln-file "dash"))))
+  ;; `load' does not try to find .eln files if it cannot find .elc or .el files.
+  ;; Assuming unwrapped subprocess Emacs cannot find .elc or .el files of requested packages,
+  ;; which is tested in `with-packages-requested-packages-are-available',
+  ;; probably, the tested code in our site-start.el and this test are unnecessary.
+  ;; In addition, what we really want to test is that unwrapped subprocess Emacs does not
+  ;; see eln files of requested packages, which is not easy to test.
+  ;; So we test an easier-to-test proxy, which unfortunately can be seen as
+  ;; implementation detail of the wrapper.
+  (ert-info ("subprocess does not see wrapper-modified EMACSNATIVELOADPATH")
+    (let ((eln-dirs-added-by-wrapper
+           (cl-set-difference
+            (parse-colon-path (getenv-internal "EMACSNATIVELOADPATH" initial-environment))
+            (parse-colon-path (getenv "EMACSNATIVELOADPATH"))
+            :test #'string=)))
+      (should (equal (length eln-dirs-added-by-wrapper) 1))
+      (let ((eln-dir-added-by-wrapper (car eln-dirs-added-by-wrapper)))
+        (should (with-packages--in-nix-store-p eln-dir-added-by-wrapper))
+        (cl-flet ((ancestor-dir-of-file-p (dir file)
+                    (locate-dominating-file file
+                                            (lambda (current-dir)
+                                              (string= current-dir dir)))))
+          (should (ancestor-dir-of-file-p eln-dir-added-by-wrapper
+                                          (with-packages--locate-eln-file "dash"))))))))
+
+(ert-deftest with-packages-unwrapped-site-start-is-loaded ()
+  (should (with-packages-unwrapped-site-start-is-loaded)))
+
+(ert-deftest with-packages-binaries-of-requested-packages-are-available ()
+  (ert-info ("find binary via PATH")
+    (should (equal (call-process-shell-command "hello") 0)))
+  (ert-info ("find binary via exec-path")
+    (should (executable-find "hello")))
+  (ert-info ("each item is unique")
+    (cl-flet ((item-should-be-unique (items)
+                (should (equal items
+                               (cl-remove-duplicates items :test #'string=)))))
+      (ert-info ("PATH of this Emacs")
+        (item-should-be-unique (parse-colon-path (getenv "PATH"))))
+      (ert-info ("PATH of sub-Emacs")
+        (item-should-be-unique
+         (parse-colon-path (with-packages-eval-in-sub-emacs '(getenv "PATH")))))
+      (ert-info ("exec-path of this Emacs")
+        (item-should-be-unique exec-path))
+      (ert-info ("exec-path of sub-Emacs")
+        (item-should-be-unique (with-packages-eval-in-sub-emacs 'exec-path))))))
+
+(ert-deftest with-packages-tree-sitter-dir-is-added-to-treesit-extra-load-path ()
+  (skip-unless (treesit-available-p))
+  (should (treesit-language-available-p 'nix)))
+
+(ert-deftest with-packages-invocation-name-and-directory-are-wrapped ()
+  "Test https://github.com/NixOS/nixpkgs/pull/361145."
+  ;; Generally, to a build filename, `expand-file-name' is better than `concat',
+  ;; because `expand-file-name' accepts a dir not ending with "/".
+  ;; We use `concat' because we want to support existing `concat' usages, such as esup.el:
+  ;; https://github.com/jschaf/esup/blob/4b49c8d599d4cc0fbf994e9e54a9c78e5ab62a5f/esup.el#L161
+  (ert-info ("wrapped Emacs has correct invocation-name and -directory")
+    (should (equal (file-truename (executable-find "emacs"))
+                   (concat invocation-directory invocation-name))))
+  (ert-info ("unwrapped subprocess Emacs has correct invocation-name and -directory")
+    (should (file-name-absolute-p with-packages-unwrapped-emacs-program))
+    (should
+     (equal with-packages-unwrapped-emacs-program
+            (with-packages-eval-in-sub-emacs '(concat invocation-directory invocation-name)
+                                             with-packages-unwrapped-emacs-program)))))
+
+(ert-deftest with-packages-c-source-is-available ()
+  :tags '(:shared-with-unwrapped)
+  (let ((function-to-find 'eval))
+    (ert-info ("this function is written in C")
+      (should (subr-primitive-p (symbol-function function-to-find))))
+    (ert-info ("C source code of this function can be found")
+      (should find-function-C-source-directory)
+      (should (cdr (find-function-noselect function-to-find))))))
+
+;;;; Utils for non-batch tests
+
+(defmacro define-with-packages-non-batch-test-via-bound-and-true-p (test-name)
+  "Define a function named TEST-NAME which tests symbol TEST-NAME."
+  (declare (indent 1) (debug (symbolp)))
+  (cl-check-type test-name symbol)
+  `(defun ,test-name ()
+     (list (bound-and-true-p ,test-name))))
+
+(defmacro define-with-packages-non-batch-tests-via-bound-and-true-p (&rest test-names)
+  "TEST-NAMES is a list of symbols.
+Each of them is passed to
+`define-with-packages-non-batch-test-via-bound-and-true-p'."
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
+  "Run non-batch test named TEST-NAME, a symbol.
+Return test result, a list of values.  Each is non-nil if the test passes."
+  (cl-check-type test-name symbol)
+  (cl-flet ((eval-in-non-batch-emacs (form)
+              (server-eval-at with-packages-non-batch-emacs-socket form)))
+    (and
+     ;; Test test-name is defined in with-packages so we load it in the non-batch Emacs.
+     (eval-in-non-batch-emacs '(require 'with-packages))
+     ;; Run the non-batch test and return test result.
+     (eval-in-non-batch-emacs `(,test-name)))))
+
+(defmacro define-with-packages-non-batch-ert-test (test-name &rest ert-forms)
+  "Define an ERT test named TEST-NAME.
+
+That test first asks a non-batch Emacs to run function TEST-NAME.
+See `with-packages--run-non-batch-test' for how function TEST-NAME is run.
+The test then retrieves the result of function TEST-NAME.
+Depending on the result, the test passes or fails.
+
+ERT-FORMS are placed at the start of the ERT test,
+which can be used to add skip condition and :expected-result."
+  (declare (indent 1) (debug (symbolp &rest sexp)))
+  (cl-check-type test-name symbol)
+  `(ert-deftest ,test-name ()
+     ,@ert-forms
+     (should (stringp with-packages-non-batch-emacs-socket))
+     (should (file-readable-p with-packages-non-batch-emacs-socket))
+     (let ((test-result (with-packages--run-non-batch-test (quote ,test-name))))
+       (should (consp test-result))
+       ;; Make it easier to find out which condition fails in non-batch tests.
+       (should (equal test-result
+                      (cl-loop for item in test-result
+                               collect (or item t)))))))
+
+(defmacro define-with-packages-non-batch-ert-tests (&rest test-names)
+  "TEST-NAMES is a list of symbols.
+Each of them is passed to `define-with-packages-non-batch-ert-test'."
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
+(defun with-packages-unwrapped-site-start-is-loaded-quietly ()
+  (list (with-packages-unwrapped-site-start-is-loaded)
+        (not (save-excursion
+               (with-current-buffer (messages-buffer)
+                 (goto-char (point-min))
+                 (save-match-data
+                   (re-search-forward (rx line-start
+                                          "Loading"
+                                          (zero-or-more not-newline)
+                                          "site-start")
+                                      nil
+                                      t)))))))
+
+(defun with-packages-no-jit-native-comp ()
+  "Test no JIT native-comp is triggered during non-batch tests.
+This is a regression test for URL `https://github.com/NixOS/nixpkgs/pull/538964'."
+  ;; Give Emacs some time to generate JIT native-comp results.
+  ;; It is possible that this test passes even if there is JIT native-comp
+  ;; because we use a hardcoded time span as the synchronization point.
+  ;; Ideally, we should use a more robust synchronization point.
+  (sleep-for 2.5)
+  (defvar native-comp-eln-load-path)
+  (defvar comp-async-buffer-name)
+  (list (not (cl-loop for buffer being each buffer
+                      thereis (string= (buffer-name buffer) comp-async-buffer-name)))
+        (let ((eln-dir (car native-comp-eln-load-path)))
+          (or (directory-empty-p eln-dir)
+              (and (not (file-exists-p eln-dir))
+                   (file-exists-p (file-name-parent-directory eln-dir)))))))
+
+(define-with-packages-non-batch-ert-tests
+  with-packages-early-default-is-loaded
+  with-packages-default-is-loaded
+  with-packages-early-default-is-loaded-before-default
+  with-packages-unwrapped-site-start-is-loaded-quietly)
+
+(define-with-packages-non-batch-ert-test
+    with-packages-no-jit-native-comp
+  (skip-unless (native-comp-available-p)))
+
+(provide 'with-packages)
+
+;;; with-packages.el ends here
+
+;; Local Variables:
+;; checkdoc-force-docstrings-flag: nil
+;; End:
diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.el
deleted file mode 100644
index daa908e2f867..000000000000
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.el
+++ /dev/null
@@ -1,13 +0,0 @@
-;;; default.el --- Similar to init.el  -*- lexical-binding: t; -*-
-
-;;; Code:
-
-(defvar with-packages-default-is-loaded t)
-
-(defvar with-packages-early-default-is-loaded-before-default nil)
-(setq with-packages-early-default-is-loaded-before-default
-      (boundp 'with-packages-early-default-is-loaded))
-
-(provide 'default)
-
-;;; default.el ends here
diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
deleted file mode 100644
index 5125cce2e5b8..000000000000
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  runCommand,
-  emacs,
-  hello,
-  replaceVarsWith,
-  lib,
-  writeShellApplication,
-}:
-
-let
-  mkEpkg = import ./mk-epkg.nix { inherit lib; };
-
-  run-test = writeShellApplication {
-    name = "run-test";
-    runtimeInputs = [
-      (emacs.pkgs.withPackages (epkgs: [
-        epkgs.dash
-        epkgs.flx-ido
-        (epkgs.callPackage (mkEpkg {
-          pname = "with-packages";
-          src = replaceVarsWith {
-            src = ./with-packages.el;
-            replacements = { inherit (builtins) storeDir; };
-
-            # generate a file in a store path dir
-            #   /nix/store/hash-with-packages.el/with-packages.el
-            # instead of a store path file, which checkdoc doesn't like
-            #   /nix/store/hash-with-packages.el
-            dir = "/";
-          };
-        }) { })
-        (epkgs.callPackage (mkEpkg {
-          pname = "early-default";
-          doLint = false; # no need to lint this simple file
-        }) { })
-        (epkgs.callPackage (mkEpkg {
-          pname = "default";
-          doLint = false; # no need to lint this simple file
-        }) { })
-        hello
-        (epkgs.treesit-grammars.with-grammars (ps: [ ps.tree-sitter-nix ]))
-      ]))
-    ];
-    runtimeEnv = {
-      # emulate a default NixOS env where INFOPATH is set like this (not ending with a ":")
-      INFOPATH = "/fake-info-dir1:/fake-info-dir2";
-      EMACS_TEST_VERBOSE = 1; # make ERT output verbose
-    };
-    text = ''
-      # Give Emacs a HOME to emulate a real user environment.
-      HOME="$PWD"
-
-      nonBatchEmacsSocket="$PWD/non-batch-emacs-socket"
-      emacs --daemon="$nonBatchEmacsSocket"
-
-      emacs --batch --load=with-packages \
-        --eval="(setq with-packages-non-batch-emacs-socket \"$nonBatchEmacsSocket\")" \
-        --eval='(setq with-packages-unwrapped-emacs-program "${lib.getExe emacs}")' \
-        --funcall=ert-run-tests-batch-and-exit
-    '';
-  };
-in
-runCommand "test-emacs-withPackages-wrapper"
-  {
-    nativeBuildInputs = [
-      run-test
-    ];
-  }
-  ''
-    run-test
-
-    touch $out
-  ''
diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/early-default.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/early-default.el
deleted file mode 100644
index 0a2dd8606e57..000000000000
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/early-default.el
+++ /dev/null
@@ -1,9 +0,0 @@
-;;; early-default.el --- Similar to early-init.el  -*- lexical-binding: t; -*-
-
-;;; Code:
-
-(defvar with-packages-early-default-is-loaded t)
-
-(provide 'early-default)
-
-;;; early-default.el ends here
diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/mk-epkg.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/mk-epkg.nix
deleted file mode 100644
index f3e5615724b3..000000000000
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/mk-epkg.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-}:
-
-{
-  pname,
-  version ? "0.1.0", # a dummy value
-  src ? lib.path.append ./. "${pname}.el",
-  doLint ? true,
-}:
-
-{
-  melpaBuild,
-  package-lint,
-}:
-melpaBuild {
-  inherit pname version src;
-  turnCompilationWarningToError = true;
-
-  packageRequires = lib.optional doLint package-lint;
-
-  doInstallCheck = doLint;
-  preInstallCheck = ''
-    lintEachFile() {
-      find $out/share/emacs \
-        -type f -name '*.el' \
-        -not -name "*-pkg.el" -not -name "*-autoloads.el" \
-        -print0 \
-      | xargs --verbose -0 -I {} -n 1 -P "$NIX_BUILD_CORES" "$@"
-    }
-
-    lintEachFile \
-      emacs --batch \
-        --funcall=package-activate-all \
-        --funcall=package-lint-batch-and-exit "{}"
-
-    lintEachFile \
-      emacs --batch \
-        "{}" \
-        --eval='(setopt checkdoc-arguments-in-order-flag t)' \
-        --funcall=checkdoc-batch
-
-    lintEachFile \
-      emacs --batch \
-        "{}" \
-        --eval='
-          (progn
-            ;; load indentation settings, if any, see (info "(emacs) Lisp Indent")
-            (eval-buffer)
-            (indent-region (point-min) (point-max))
-            (with-current-buffer
-                (diff-no-select buffer-file-name (current-buffer) nil t)
-              (goto-char (point-min))
-              (condition-case nil
-                  (let ((case-fold-search nil))
-                    (search-forward "Diff finished (no differences)"))
-                (search-failed
-                 (princ (buffer-string))
-                 (error "%s" "File indentation is wrong")))))'
-  '';
-}
diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
deleted file mode 100644
index 7b61d22692e2..000000000000
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
+++ /dev/null
@@ -1,296 +0,0 @@
-;;; with-packages.el --- Utils and ERT tests for withPackages  -*- lexical-binding: t; -*-
-
-;; Version: 0.1.0
-;; Package-Requires: ((emacs "29.1"))
-;; URL: https://example.com
-
-;;; Commentary:
-
-;; Utils and ERT tests for emacs.pkgs.withPackages.
-
-;;; Code:
-
-(require 'ert)
-(require 'cl-lib)
-(require 'server)
-(require 'info)
-
-;; Try to make tests cause no side-effects.
-
-;;;; Utils
-
-(defun with-packages--nix-store-dir ()
-  "Return nix store dir.
-
-We ask nix interpreter first.  If that fails,
-e.g., we're in nix build, we fallback to a hardcoded value,
-which is generated by nix when building this elisp package."
-  (file-name-as-directory
-   (condition-case nil
-       (pcase-exhaustive
-           (process-lines "nix-instantiate"
-                          "--eval" "--raw"
-                          "--expr" "builtins.storeDir")
-         (`(,store-dir) store-dir))
-     (error "@storeDir@"))))
-
-(defun with-packages--in-nix-store-p (file-or-dir)
-  "Return t if FILE-OR-DIR is in nix store."
-  (cl-loop
-   with store-dir = (with-packages--nix-store-dir)
-   for parent = (file-name-parent-directory file-or-dir) then (file-name-parent-directory parent)
-   while parent
-   thereis (string= parent store-dir)))
-
-(defun with-packages--locate-eln-file (library)
-  "Locate the natively-compiled LIBRARY file."
-  (declare-function comp-el-to-eln-rel-filename "comp.c")
-  (locate-eln-file (comp-el-to-eln-rel-filename (find-library-name library))))
-
-(defun with-packages-unwrapped-site-start-is-loaded ()
-  (fboundp 'nix--profile-paths))
-
-(cl-defun with-packages-eval-in-sub-emacs (form &optional (emacs-program "emacs"))
-  "Evaluate FORM in a subprocess Emacs and return its result.
-EMACS-PROGRAM specifies the subprocess Emacs to start."
-  (pcase-exhaustive
-      (process-lines emacs-program "--batch"
-                     "--eval" (format "(prin1 %S)" form))
-    (`(,result) (read result))))
-
-(defvar with-packages-unwrapped-emacs-program nil
-  "Absoluate file of an unwrapped Emacs binary.
-Set this variable before running related tests.")
-
-;;;; Tests that can be run in a batch Emacs
-
-(ert-deftest with-packages-requested-packages-are-available ()
-  (should (package-installed-p 'dash))
-  (should (package-installed-p 'flx-ido))
-  ;; Test 23d4bfb6661ca57a9e331a2cf4184232d38ac38b.
-  (ert-info ("unwrapped subprocess Emacs does not have requested packages installed")
-    (should (file-name-absolute-p with-packages-unwrapped-emacs-program))
-    (should-not (with-packages-eval-in-sub-emacs '(package-installed-p 'dash)
-                                                 with-packages-unwrapped-emacs-program))
-    (should-not (with-packages-eval-in-sub-emacs '(package-installed-p 'flx-ido)
-                                                 with-packages-unwrapped-emacs-program))))
-
-(ert-deftest with-packages-deps-of-requested-packages-are-available ()
-  "Test https://github.com/NixOS/nixpkgs/issues/388829."
-  (should (package-installed-p 'flx))
-  (should (package-installed-p 'flx-ido)))
-
-(ert-deftest with-packages-info-manual-of-requested-packages-is-available ()
-  "Test https://debbugs.gnu.org/cgi/bugreport.cgi?bug=81105."
-  ;; `package-activate-all' makes package info manuals available.
-  ;; It is called at startup normally, but not in batch mode.
-  ;; We call it if needed to emulate the "normal" case.
-  (unless package--activated
-    (package-activate-all))
-  (should (Info-find-file "dash" t)))
-
-(ert-deftest with-packages-aot-native-comp-eln-files-are-available ()
-  (skip-unless (native-comp-available-p))
-  (ert-info ("search eln files of Emacs proper")
-    (should (with-packages--in-nix-store-p (with-packages--locate-eln-file "files"))))
-  (ert-info ("search eln files of requested packages")
-    (should (with-packages--in-nix-store-p (with-packages--locate-eln-file "dash"))))
-  ;; `load' does not try to find .eln files if it cannot find .elc or .el files.
-  ;; Assuming unwrapped subprocess Emacs cannot find .elc or .el files of requested packages,
-  ;; which is tested in `with-packages-requested-packages-are-available',
-  ;; probably, the tested code in our site-start.el and this test are unnecessary.
-  ;; In addition, what we really want to test is that unwrapped subprocess Emacs does not
-  ;; see eln files of requested packages, which is not easy to test.
-  ;; So we test an easier-to-test proxy, which unfortunately can be seen as
-  ;; implementation detail of the wrapper.
-  (ert-info ("subprocess does not see wrapper-modified EMACSNATIVELOADPATH")
-    (let ((eln-dirs-added-by-wrapper
-           (cl-set-difference
-            (parse-colon-path (getenv-internal "EMACSNATIVELOADPATH" initial-environment))
-            (parse-colon-path (getenv "EMACSNATIVELOADPATH"))
-            :test #'string=)))
-      (should (equal (length eln-dirs-added-by-wrapper) 1))
-      (let ((eln-dir-added-by-wrapper (car eln-dirs-added-by-wrapper)))
-        (should (with-packages--in-nix-store-p eln-dir-added-by-wrapper))
-        (cl-flet ((ancestor-dir-of-file-p (dir file)
-                    (locate-dominating-file file
-                                            (lambda (current-dir)
-                                              (string= current-dir dir)))))
-          (should (ancestor-dir-of-file-p eln-dir-added-by-wrapper
-                                          (with-packages--locate-eln-file "dash"))))))))
-
-(ert-deftest with-packages-unwrapped-site-start-is-loaded ()
-  (should (with-packages-unwrapped-site-start-is-loaded)))
-
-(ert-deftest with-packages-binaries-of-requested-packages-are-available ()
-  (ert-info ("find binary via PATH")
-    (should (equal (call-process-shell-command "hello") 0)))
-  (ert-info ("find binary via exec-path")
-    (should (executable-find "hello")))
-  (ert-info ("each item is unique")
-    (cl-flet ((item-should-be-unique (items)
-                (should (equal items
-                               (cl-remove-duplicates items :test #'string=)))))
-      (ert-info ("PATH of this Emacs")
-        (item-should-be-unique (parse-colon-path (getenv "PATH"))))
-      (ert-info ("PATH of sub-Emacs")
-        (item-should-be-unique
-         (parse-colon-path (with-packages-eval-in-sub-emacs '(getenv "PATH")))))
-      (ert-info ("exec-path of this Emacs")
-        (item-should-be-unique exec-path))
-      (ert-info ("exec-path of sub-Emacs")
-        (item-should-be-unique (with-packages-eval-in-sub-emacs 'exec-path))))))
-
-(ert-deftest with-packages-tree-sitter-dir-is-added-to-treesit-extra-load-path ()
-  (skip-unless (treesit-available-p))
-  (should (treesit-language-available-p 'nix)))
-
-(ert-deftest with-packages-invocation-name-and-directory-are-wrapped ()
-  "Test https://github.com/NixOS/nixpkgs/pull/361145."
-  ;; Generally, to a build filename, `expand-file-name' is better than `concat',
-  ;; because `expand-file-name' accepts a dir not ending with "/".
-  ;; We use `concat' because we want to support existing `concat' usages, such as esup.el:
-  ;; https://github.com/jschaf/esup/blob/4b49c8d599d4cc0fbf994e9e54a9c78e5ab62a5f/esup.el#L161
-  (ert-info ("wrapped Emacs has correct invocation-name and -directory")
-    (should (equal (file-truename (executable-find "emacs"))
-                   (concat invocation-directory invocation-name))))
-  (ert-info ("unwrapped subprocess Emacs has correct invocation-name and -directory")
-    (should (file-name-absolute-p with-packages-unwrapped-emacs-program))
-    (should
-     (equal with-packages-unwrapped-emacs-program
-            (with-packages-eval-in-sub-emacs '(concat invocation-directory invocation-name)
-                                             with-packages-unwrapped-emacs-program)))))
-
-(ert-deftest with-packages-c-source-is-available ()
-  :tags '(:shared-with-unwrapped)
-  (let ((function-to-find 'eval))
-    (ert-info ("this function is written in C")
-      (should (subr-primitive-p (symbol-function function-to-find))))
-    (ert-info ("C source code of this function can be found")
-      (should find-function-C-source-directory)
-      (should (cdr (find-function-noselect function-to-find))))))
-
-;;;; Utils for non-batch tests
-
-(defmacro define-with-packages-non-batch-test-via-bound-and-true-p (test-name)
-  "Define a function named TEST-NAME which tests symbol TEST-NAME."
-  (declare (indent 1) (debug (symbolp)))
-  (cl-check-type test-name symbol)
-  `(defun ,test-name ()
-     (list (bound-and-true-p ,test-name))))
-
-(defmacro define-with-packages-non-batch-tests-via-bound-and-true-p (&rest test-names)
-  "TEST-NAMES is a list of symbols.
-Each of them is passed to
-`define-with-packages-non-batch-test-via-bound-and-true-p'."
-  (declare (indent 0) (debug (&rest symbolp)))
-  `(progn
-     ,@(cl-loop
-        for test-name in test-names
-        collect `(define-with-packages-non-batch-test-via-bound-and-true-p ,test-name))))
-
-(defvar with-packages-non-batch-emacs-socket nil
-  "The server socket of a non-batch Emacs to run non-batch tests on.
-Set this variable before running non-batch tests.
-
-Emacs in batch mode has a special startup process.  To test things like the
-loading of early-default.el and default.el files, we launch a non-batch Emacs,
-run non-batch tests on it and collect test results from it.")
-
-(defun with-packages--run-non-batch-test (test-name)
-  "Run non-batch test named TEST-NAME, a symbol.
-Return test result, a list of values.  Each is non-nil if the test passes."
-  (cl-check-type test-name symbol)
-  (cl-flet ((eval-in-non-batch-emacs (form)
-              (server-eval-at with-packages-non-batch-emacs-socket form)))
-    (and
-     ;; Test test-name is defined in with-packages so we load it in the non-batch Emacs.
-     (eval-in-non-batch-emacs '(require 'with-packages))
-     ;; Run the non-batch test and return test result.
-     (eval-in-non-batch-emacs `(,test-name)))))
-
-(defmacro define-with-packages-non-batch-ert-test (test-name &rest ert-forms)
-  "Define an ERT test named TEST-NAME.
-
-That test first asks a non-batch Emacs to run function TEST-NAME.
-See `with-packages--run-non-batch-test' for how function TEST-NAME is run.
-The test then retrieves the result of function TEST-NAME.
-Depending on the result, the test passes or fails.
-
-ERT-FORMS are placed at the start of the ERT test,
-which can be used to add skip condition and :expected-result."
-  (declare (indent 1) (debug (symbolp &rest sexp)))
-  (cl-check-type test-name symbol)
-  `(ert-deftest ,test-name ()
-     ,@ert-forms
-     (should (stringp with-packages-non-batch-emacs-socket))
-     (should (file-readable-p with-packages-non-batch-emacs-socket))
-     (let ((test-result (with-packages--run-non-batch-test (quote ,test-name))))
-       (should (consp test-result))
-       ;; Make it easier to find out which condition fails in non-batch tests.
-       (should (equal test-result
-                      (cl-loop for item in test-result
-                               collect (or item t)))))))
-
-(defmacro define-with-packages-non-batch-ert-tests (&rest test-names)
-  "TEST-NAMES is a list of symbols.
-Each of them is passed to `define-with-packages-non-batch-ert-test'."
-  (declare (indent 0) (debug (&rest symbolp)))
-  `(progn
-     ,@(cl-loop for test-name in test-names
-                collect `(define-with-packages-non-batch-ert-test ,test-name))))
-
-;;;; Non-batch tests
-
-(define-with-packages-non-batch-tests-via-bound-and-true-p
-  with-packages-early-default-is-loaded
-  with-packages-default-is-loaded
-  with-packages-early-default-is-loaded-before-default)
-
-(defun with-packages-unwrapped-site-start-is-loaded-quietly ()
-  (list (with-packages-unwrapped-site-start-is-loaded)
-        (not (save-excursion
-               (with-current-buffer (messages-buffer)
-                 (goto-char (point-min))
-                 (save-match-data
-                   (re-search-forward (rx line-start
-                                          "Loading"
-                                          (zero-or-more not-newline)
-                                          "site-start")
-                                      nil
-                                      t)))))))
-
-(defun with-packages-no-jit-native-comp ()
-  "Test no JIT native-comp is triggered during non-batch tests.
-This is a regression test for URL `https://github.com/NixOS/nixpkgs/pull/538964'."
-  ;; Give Emacs some time to generate JIT native-comp results.
-  ;; It is possible that this test passes even if there is JIT native-comp
-  ;; because we use a hardcoded time span as the synchronization point.
-  ;; Ideally, we should use a more robust synchronization point.
-  (sleep-for 2.5)
-  (defvar native-comp-eln-load-path)
-  (defvar comp-async-buffer-name)
-  (list (not (cl-loop for buffer being each buffer
-                      thereis (string= (buffer-name buffer) comp-async-buffer-name)))
-        (let ((eln-dir (car native-comp-eln-load-path)))
-          (or (directory-empty-p eln-dir)
-              (and (not (file-exists-p eln-dir))
-                   (file-exists-p (file-name-parent-directory eln-dir)))))))
-
-(define-with-packages-non-batch-ert-tests
-  with-packages-early-default-is-loaded
-  with-packages-default-is-loaded
-  with-packages-early-default-is-loaded-before-default
-  with-packages-unwrapped-site-start-is-loaded-quietly)
-
-(define-with-packages-non-batch-ert-test
-    with-packages-no-jit-native-comp
-  (skip-unless (native-comp-available-p)))
-
-(provide 'with-packages)
-
-;;; with-packages.el ends here
-
-;; Local Variables:
-;; checkdoc-force-docstrings-flag: nil
-;; End:
diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 0f7e1f71879c..148ecb2d315f 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -485,7 +485,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkgs = lib.recurseIntoAttrs (emacsPackagesFor finalAttrs.finalPackage);
     tests = {
       inherit (nixosTests) emacs-daemon;
-      withPackages = callPackage ./build-support/wrapper-test {
+      withPackages = callPackage ./build-support/tests {
         emacs = finalAttrs.finalPackage;
       };
     };
