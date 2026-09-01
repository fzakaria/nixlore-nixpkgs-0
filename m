From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] emacs: slightly improve withPackages test
Date: Tue, 01 Sep 2026 18:30:15 +0000
Message-ID: <558880.patch.6b3bf457db74@nixpkgs.nixlore.dev>
In-Reply-To: <558880@nixpkgs.nixlore.dev>
References: <558880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558880/commits/6b3bf457db74f45e36475ea7ac2874d020dc3c58
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid evaluating item twice.
---
 .../editors/emacs/build-support/wrapper-test/with-packages.el   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
index fde746b0203c..e00b0e960944 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
@@ -90,7 +90,7 @@ Return test result, a list of values.  Each is non-nil if the test passes."
        ;; Make it easier to find out which condition fails in non-batch tests.
        (should (equal test-result
                       (cl-loop for item in test-result
-                               collect (if item item t)))))))
+                               collect (or item t)))))))
 
 (defmacro define-with-packages-non-batch-ert-tests (&rest test-names)
   "See also `define-with-packages-non-batch-ert-test'."
