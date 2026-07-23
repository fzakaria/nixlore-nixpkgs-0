From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] emacs: test withPackages loads the unwrapped site-start.el
Date: Thu, 23 Jul 2026 02:26:20 +0000
Message-ID: <544747.patch.c6c903633e66@nixpkgs.nixlore.dev>
In-Reply-To: <544747@nixpkgs.nixlore.dev>
References: <544747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544747/commits/c6c903633e66b2d8fa5c56ef21c0caaf7c414780
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/build-support/wrapper-test/with-packages.el       | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
index 344e07ae65a9..bf2013bfcbf5 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
@@ -28,6 +28,12 @@
     (require 'info))
   (should (Info-find-file "dash" t)))
 
+(defun with-packages-unwrapped-site-start-is-loaded ()
+  (fboundp 'nix--profile-paths))
+
+(ert-deftest with-packages-unwrapped-site-start-is-loaded ()
+  (should (with-packages-unwrapped-site-start-is-loaded)))
+
 ;;;; Utils for non-batch tests
 
 (defmacro define-with-packages-non-batch-test-via-bound-and-true-p (test-name)
