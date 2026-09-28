From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/31] emacs: test C source is available in withPackages test
Date: Mon, 28 Sep 2026 02:03:05 +0000
Message-ID: <567720.patch.4a183d7eb259@nixpkgs.nixlore.dev>
In-Reply-To: <567720@nixpkgs.nixlore.dev>
References: <567720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567720/commits/4a183d7eb2598769b0fc4afe3c2b60b595d159ee
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test will also be part of unwrapped Emacs test.
---
 .../emacs/build-support/wrapper-test/with-packages.el    | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
index b9fd90fe2141..7b61d22692e2 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
@@ -161,6 +161,15 @@ Set this variable before running related tests.")
             (with-packages-eval-in-sub-emacs '(concat invocation-directory invocation-name)
                                              with-packages-unwrapped-emacs-program)))))
 
+(ert-deftest with-packages-c-source-is-available ()
+  :tags '(:shared-with-unwrapped)
+  (let ((function-to-find 'eval))
+    (ert-info ("this function is written in C")
+      (should (subr-primitive-p (symbol-function function-to-find))))
+    (ert-info ("C source code of this function can be found")
+      (should find-function-C-source-directory)
+      (should (cdr (find-function-noselect function-to-find))))))
+
 ;;;; Utils for non-batch tests
 
 (defmacro define-with-packages-non-batch-test-via-bound-and-true-p (test-name)
