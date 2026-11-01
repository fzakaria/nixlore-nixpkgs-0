From: "Akira Komamura" <akira.komamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs/wrapper: fix compatibility with older versions
Date: Sun, 01 Nov 2026 20:18:35 +0000
Message-ID: <581915.patch.c5def0347f88@nixpkgs.nixlore.dev>
In-Reply-To: <581915@nixpkgs.nixlore.dev>
References: <581915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581915/commits/c5def0347f882f6e0ae9a24c2af87630f502ff23
X-GitHub-Login: akirak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/build-support/wrapper.nix   | 32 ++++++++++++-------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
index e5abc099d616..f3031425b3eb 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper.nix
@@ -172,15 +172,21 @@ let
         ;; so that the wrapper-added dir is not propagated to subprocesses.
         (let ((restore-path
                (lambda (path-env-var wrapper-dir-env-var)
-                 (when-let* ((wrapper-dir (getenv wrapper-dir-env-var)))
-                   (setenv wrapper-dir-env-var nil)
-                   (when-let* ((env-path (getenv path-env-var)))
-                     (let* ((env-path-list (split-string env-path path-separator))
-                            (restored-env-path-list (remove wrapper-dir env-path-list)))
-                       (setenv path-env-var
-                               (when restored-env-path-list
-                                 (string-join restored-env-path-list
-                                              path-separator)))))))))
+                 ;; Avoid when-let* to support older Emacs (for nix-emacs-ci).
+                 (let ((wrapper-dir (getenv wrapper-dir-env-var)))
+                   (when wrapper-dir
+                     (setenv wrapper-dir-env-var nil)
+                     (let ((env-path (getenv path-env-var)))
+                       (when env-path
+                         (let* ((env-path-list (split-string env-path path-separator))
+                                (restored-env-path-list (remove wrapper-dir env-path-list)))
+                           (setenv path-env-var
+                                   (when restored-env-path-list
+                                     ;; Inline string-join to support older Emacs
+                                     ;; (for nix-emacs-ci).
+                                     (mapconcat #'identity
+                                                restored-env-path-list
+                                                path-separator)))))))))))
           (funcall restore-path
                    "EMACSLOADPATH" "emacsWithPackages_siteLisp")
           (funcall restore-path
@@ -192,9 +198,11 @@ let
                    "XDG_DATA_DIRS" "emacsWithPackages_xdgDataDir"))
 
         (let ((set-from-env (lambda (symbol env-var &optional modify)
-                              (when-let* ((value (getenv env-var)))
-                                (set symbol (funcall (or modify #'identity) value))
-                                (setenv env-var nil)))))
+                              ;; Avoid when-let* to support older Emacs (for nix-emacs-ci).
+                              (let ((value (getenv env-var)))
+                                (when value
+                                  (set symbol (funcall (or modify #'identity) value))
+                                  (setenv env-var nil))))))
           (funcall set-from-env
                    'invocation-directory "emacsWithPackages_invocationDirectory"
                    #'file-name-as-directory)
