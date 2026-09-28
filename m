From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/31] emacs: test invocation-name and -directory point to wrapped Emacs
Date: Mon, 28 Sep 2026 02:02:58 +0000
Message-ID: <567720.patch.254d697d7daf@nixpkgs.nixlore.dev>
In-Reply-To: <567720@nixpkgs.nixlore.dev>
References: <567720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567720/commits/254d697d7daf264366d5823f6514760354c30a8f
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/wrapper-test/default.nix    |  1 +
 .../wrapper-test/with-packages.el             | 20 +++++++++++++++++++
 2 files changed, 21 insertions(+)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
index 5fd1fcf9fcab..19e64974c7a0 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
@@ -112,6 +112,7 @@ runCommand "test-emacs-withPackages-wrapper"
 
     emacs --batch --load=with-packages \
       --eval="(setq with-packages-non-batch-emacs-socket \"$nonBatchEmacsSocket\")" \
+      --eval='(setq with-packages-unwrapped-emacs-program "${lib.getExe emacs}")' \
       --funcall=ert-run-tests-batch-and-exit
 
     touch $out
diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
index dd489d927d84..f891c7ee6613 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
@@ -58,6 +58,10 @@ EMACS-PROGRAM specifies the subprocess Emacs to start."
                      "--eval" (format "(prin1 %S)" form))
     (`(,result) (read result))))
 
+(defvar with-packages-unwrapped-emacs-program nil
+  "Absoluate file of an unwrapped Emacs binary.
+Set this variable before running related tests.")
+
 ;;;; Tests that can be run in a batch Emacs
 
 (ert-deftest with-packages-requested-packages-are-available ()
@@ -111,6 +115,22 @@ EMACS-PROGRAM specifies the subprocess Emacs to start."
   (skip-unless (treesit-available-p))
   (should (treesit-language-available-p 'nix)))
 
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
 ;;;; Utils for non-batch tests
 
 (defmacro define-with-packages-non-batch-test-via-bound-and-true-p (test-name)
