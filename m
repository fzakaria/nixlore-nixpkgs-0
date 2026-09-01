From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] emacs: skip with-packages-no-jit-native-comp if not applicable
Date: Tue, 01 Sep 2026 18:30:16 +0000
Message-ID: <558880.patch.36e2f99d815f@nixpkgs.nixlore.dev>
In-Reply-To: <558880@nixpkgs.nixlore.dev>
References: <558880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558880/commits/36e2f99d815feb465e8390da983cfae5a6f701c9
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wrapper-test/with-packages.el             | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
index e00b0e960944..08e227715109 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
@@ -122,15 +122,17 @@ Return test result, a list of values.  Each is non-nil if the test passes."
 (defun with-packages-no-jit-native-comp ()
   "Test no JIT native-comp is triggered during non-batch tests.
 This is a regression test for URL `https://github.com/NixOS/nixpkgs/pull/538964'."
-  ;; Give Emacs some time to generate JIT native-comp results.
-  (sleep-for 2.5)
-  (list (not (cl-loop for buffer being each buffer
-                      thereis (string= (buffer-name buffer)
-                                       "*Async-native-compile-log*")))
-        (let ((eln-dir (car native-comp-eln-load-path)))
-          (or (directory-empty-p eln-dir)
-              (and (not (file-exists-p eln-dir))
-                   (file-exists-p (file-name-parent-directory eln-dir)))))))
+  (if (not (native-comp-available-p))
+      (list t)
+    ;; Give Emacs some time to generate JIT native-comp results.
+    (sleep-for 2.5)
+    (list (not (cl-loop for buffer being each buffer
+                        thereis (string= (buffer-name buffer)
+                                         "*Async-native-compile-log*")))
+          (let ((eln-dir (car native-comp-eln-load-path)))
+            (or (directory-empty-p eln-dir)
+                (and (not (file-exists-p eln-dir))
+                     (file-exists-p (file-name-parent-directory eln-dir))))))))
 
 (define-with-packages-non-batch-ert-tests
   with-packages-early-default-is-loaded
