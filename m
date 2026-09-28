From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/31] emacs: test epkgs added by withPackages do not expose to sub Emacs
Date: Mon, 28 Sep 2026 02:02:59 +0000
Message-ID: <567720.patch.e4409bbe4524@nixpkgs.nixlore.dev>
In-Reply-To: <567720@nixpkgs.nixlore.dev>
References: <567720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567720/commits/e4409bbe4524dbcd35ec253070125edbaed71ab2
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/build-support/wrapper-test/with-packages.el    | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
index f891c7ee6613..5216f0fd1f28 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
@@ -66,7 +66,14 @@ Set this variable before running related tests.")
 
 (ert-deftest with-packages-requested-packages-are-available ()
   (should (package-installed-p 'dash))
-  (should (package-installed-p 'flx-ido)))
+  (should (package-installed-p 'flx-ido))
+  ;; Test 23d4bfb6661ca57a9e331a2cf4184232d38ac38b.
+  (ert-info ("unwrapped subprocess Emacs does not have requested packages installed")
+    (should (file-name-absolute-p with-packages-unwrapped-emacs-program))
+    (should-not (with-packages-eval-in-sub-emacs '(package-installed-p 'dash)
+                                                 with-packages-unwrapped-emacs-program))
+    (should-not (with-packages-eval-in-sub-emacs '(package-installed-p 'flx-ido)
+                                                 with-packages-unwrapped-emacs-program))))
 
 (ert-deftest with-packages-deps-of-requested-packages-are-available ()
   "Test https://github.com/NixOS/nixpkgs/issues/388829."
