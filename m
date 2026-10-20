From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: test indirectlly added fonts by withPackages
Date: Tue, 20 Oct 2026 00:07:46 +0000
Message-ID: <576168.patch.a184ddf21b44@nixpkgs.nixlore.dev>
In-Reply-To: <576168@nixpkgs.nixlore.dev>
References: <576168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576168/commits/a184ddf21b4440adc787ddd478814847a6e3cf03
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/tests/with-packages.el      | 19 ++++++++++---------
 .../build-support/tests/with-packages.nix     |  1 +
 2 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/tests/with-packages.el b/pkgs/applications/editors/emacs/build-support/tests/with-packages.el
index ae97562e15b0..3de65cb4ab62 100644
--- a/pkgs/applications/editors/emacs/build-support/tests/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/tests/with-packages.el
@@ -276,15 +276,16 @@ This is a regression test for URL `https://github.com/NixOS/nixpkgs/pull/538964'
                    (file-exists-p (file-name-parent-directory eln-dir)))))))
 
 (defun with-packages-fonts-of-requested-packages-are-available ()
-  (let ((font "Hack"))
-    (append
-     (let ((graphical-frame (make-frame-on-display (getenv "DISPLAY"))))
-       (unwind-protect
-           (list (display-graphic-p graphical-frame)
-                 (member font (font-family-list graphical-frame)))
-         (delete-frame graphical-frame)))
-     ;; Subprocess does not see wrapper-added fonts.
-     (list (equal 1 (call-process "fc-list" nil nil nil "--quiet" font))))))
+  (cl-loop
+   for font in '("Hack"                 ; Directly added by the wrapper.
+                 "all-the-icons")       ; Indirectly added by the wrapper.
+   append (let ((graphical-frame (make-frame-on-display (getenv "DISPLAY"))))
+            (unwind-protect
+                (list (display-graphic-p graphical-frame)
+                      (member font (font-family-list graphical-frame)))
+              (delete-frame graphical-frame)))
+   ;; Subprocess does not see wrapper-added fonts.
+   collect (equal 1 (call-process "fc-list" nil nil nil "--quiet" font))))
 
 (define-with-packages-non-batch-ert-tests
   with-packages-early-default-is-loaded
diff --git a/pkgs/applications/editors/emacs/build-support/tests/with-packages.nix b/pkgs/applications/editors/emacs/build-support/tests/with-packages.nix
index 81d19a0b11c8..ee34c37825fa 100644
--- a/pkgs/applications/editors/emacs/build-support/tests/with-packages.nix
+++ b/pkgs/applications/editors/emacs/build-support/tests/with-packages.nix
@@ -19,6 +19,7 @@ let
     runtimeInputs = [
       (emacs.pkgs.withPackages (epkgs: [
         hack-font
+        epkgs.all-the-icons
         epkgs.dash
         epkgs.flx-ido
         (epkgs.callPackage (mkEpkg {
