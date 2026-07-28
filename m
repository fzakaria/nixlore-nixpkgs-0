From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] emacs: test non-batch withPackages test can (require 'with-packages)
Date: Tue, 28 Jul 2026 00:54:58 +0000
Message-ID: <546506.patch.7224b9a2d8fb@nixpkgs.nixlore.dev>
In-Reply-To: <546506@nixpkgs.nixlore.dev>
References: <546506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546506/commits/7224b9a2d8fbe750c77bc83841582be1b14e1edb
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/build-support/wrapper-test/with-packages.el    | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
index 37dc1cc219f1..319e32444b90 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
@@ -72,10 +72,11 @@ Return t if the test passes.  Otherwise, return nil."
   (cl-check-type test-name symbol)
   (cl-flet ((eval-in-non-batch-emacs (form)
               (server-eval-at with-packages-non-batch-emacs-socket form)))
-    ;; Test test-name is defined in with-packages so we load it in the non-batch Emacs.
-    (eval-in-non-batch-emacs '(require 'with-packages))
-    ;; Run the non-batch test.  Return non-nil if it passes.
-    (eval-in-non-batch-emacs `(,test-name))))
+    (and
+     ;; Test test-name is defined in with-packages so we load it in the non-batch Emacs.
+     (eval-in-non-batch-emacs '(require 'with-packages))
+     ;; Run the non-batch test.  Return non-nil if it passes.
+     (eval-in-non-batch-emacs `(,test-name)))))
 
 (defmacro define-with-packages-non-batch-ert-test (test-name)
   "See `with-packages--run-non-batch-test' for how the test is run."
