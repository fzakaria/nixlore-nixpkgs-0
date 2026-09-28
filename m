From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/31] emacs: skip non-batch tests in withPackages using a standard ERT way
Date: Mon, 28 Sep 2026 02:02:46 +0000
Message-ID: <567720.patch.d72db33862aa@nixpkgs.nixlore.dev>
In-Reply-To: <567720@nixpkgs.nixlore.dev>
References: <567720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567720/commits/d72db33862aa2af88381b15634c14aa0e19d0fa4
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wrapper-test/with-packages.el             | 35 ++++++++++---------
 1 file changed, 18 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
index eb6459628095..b17616eaeabd 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
@@ -185,28 +185,29 @@ which can be used to add skip condition and :expected-result."
 (defun with-packages-no-jit-native-comp ()
   "Test no JIT native-comp is triggered during non-batch tests.
 This is a regression test for URL `https://github.com/NixOS/nixpkgs/pull/538964'."
-  (if (not (native-comp-available-p))
-      (list t)
-    ;; Give Emacs some time to generate JIT native-comp results.
-    ;; It is possible that this test passes even if there is JIT native-comp
-    ;; because we use a hardcoded time span as the synchronization point.
-    ;; Ideally, we should use a more robust synchronization point.
-    (sleep-for 2.5)
-    (defvar native-comp-eln-load-path)
-    (list (not (cl-loop for buffer being each buffer
-                        thereis (string= (buffer-name buffer)
-                                         "*Async-native-compile-log*")))
-          (let ((eln-dir (car native-comp-eln-load-path)))
-            (or (directory-empty-p eln-dir)
-                (and (not (file-exists-p eln-dir))
-                     (file-exists-p (file-name-parent-directory eln-dir))))))))
+  ;; Give Emacs some time to generate JIT native-comp results.
+  ;; It is possible that this test passes even if there is JIT native-comp
+  ;; because we use a hardcoded time span as the synchronization point.
+  ;; Ideally, we should use a more robust synchronization point.
+  (sleep-for 2.5)
+  (defvar native-comp-eln-load-path)
+  (list (not (cl-loop for buffer being each buffer
+                      thereis (string= (buffer-name buffer)
+                                       "*Async-native-compile-log*")))
+        (let ((eln-dir (car native-comp-eln-load-path)))
+          (or (directory-empty-p eln-dir)
+              (and (not (file-exists-p eln-dir))
+                   (file-exists-p (file-name-parent-directory eln-dir)))))))
 
 (define-with-packages-non-batch-ert-tests
   with-packages-early-default-is-loaded
   with-packages-default-is-loaded
   with-packages-early-default-is-loaded-before-default
-  with-packages-unwrapped-site-start-is-loaded-quietly
-  with-packages-no-jit-native-comp)
+  with-packages-unwrapped-site-start-is-loaded-quietly)
+
+(define-with-packages-non-batch-ert-test
+    with-packages-no-jit-native-comp
+  (skip-unless (native-comp-available-p)))
 
 (provide 'with-packages)
 
