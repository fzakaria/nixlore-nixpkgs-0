From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/31] emacs: move wrapper-related config to the wrapped site-start.el
Date: Mon, 28 Sep 2026 02:03:02 +0000
Message-ID: <567720.patch.4b5e570a2563@nixpkgs.nixlore.dev>
In-Reply-To: <567720@nixpkgs.nixlore.dev>
References: <567720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567720/commits/4b5e570a2563b57fa67feacac05cb1984fffec20
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also simplify it a bit.
---
 .../editors/emacs/build-support/wrapper.nix   | 31 ++++++++++++++++++
 pkgs/applications/editors/emacs/site-start.el | 32 -------------------
 2 files changed, 31 insertions(+), 32 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
index 310d41d7a031..2a27d2a3dbbb 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper.nix
@@ -175,6 +175,37 @@ runCommand (lib.appendToName "with-packages" emacs).name
           ${lib.optionalString withTreeSitter ''
             (add-to-list 'treesit-extra-load-path "$out/lib/")
           ''}
+
+          ;; Remove wrapper-added dir from EMACSLOADPATH so it's not propagated
+          ;; to any other Emacsen that might be started as subprocesses.
+          ;; Also do it for EMACSNATIVELOADPATH, which probably unnecessary.
+          (let ((restore-load-path
+                 (lambda (load-path-env-var wrapper-dir-env-var)
+                   (when-let* ((wrapper-dir (getenv wrapper-dir-env-var)))
+                     (setenv wrapper-dir-env-var nil)
+                     (when-let* ((env-load-path (getenv load-path-env-var)))
+                       (let* ((env-load-path-list (split-string env-load-path
+                                                                path-separator))
+                              (restored-env-load-path-list (remove wrapper-dir
+                                                                   env-load-path-list)))
+                         (setenv load-path-env-var
+                                 (when restored-env-load-path-list
+                                   (string-join restored-env-load-path-list
+                                                path-separator)))))))))
+            (funcall restore-load-path
+                     "EMACSLOADPATH" "emacsWithPackages_siteLisp")
+            (funcall restore-load-path
+                     "EMACSNATIVELOADPATH" "emacsWithPackages_siteLispNative"))
+
+          (let ((set-from-env (lambda (symbol env-var &optional modify)
+                                (when-let* ((value (getenv env-var)))
+                                  (set symbol (funcall (or modify #'identity) value))
+                                  (setenv env-var nil)))))
+            (funcall set-from-env
+                     'invocation-directory "emacsWithPackages_invocationDirectory"
+                     #'file-name-as-directory)
+            (funcall set-from-env
+                     'invocation-name "emacsWithPackages_invocationName"))
           EOF
 
           # Generate a subdirs.el that statically adds all subdirectories to load-path.
diff --git a/pkgs/applications/editors/emacs/site-start.el b/pkgs/applications/editors/emacs/site-start.el
index 06e13c756759..4fcaf182cca5 100644
--- a/pkgs/applications/editors/emacs/site-start.el
+++ b/pkgs/applications/editors/emacs/site-start.el
@@ -17,38 +17,6 @@ least specific (the system profile)"
       (setq load-path (cons default-directory load-path))
       (normal-top-level-add-subdirs-to-load-path))))
 
-;;; Remove wrapper site-lisp from EMACSLOADPATH so it's not propagated
-;;; to any other Emacsen that might be started as subprocesses.
-(let ((wrapper-site-lisp (getenv "emacsWithPackages_siteLisp"))
-      (env-load-path (getenv "EMACSLOADPATH")))
-  (when wrapper-site-lisp
-    (setenv "emacsWithPackages_siteLisp" nil))
-  (when (and wrapper-site-lisp env-load-path)
-    (let* ((env-list (split-string env-load-path ":"))
-           (new-env-list (delete wrapper-site-lisp env-list)))
-      (setenv "EMACSLOADPATH" (when new-env-list
-                                (mapconcat 'identity new-env-list ":"))))))
-
-(let ((wrapper-site-lisp (getenv "emacsWithPackages_siteLispNative"))
-      (env-load-path (getenv "EMACSNATIVELOADPATH")))
-  (when wrapper-site-lisp
-    (setenv "emacsWithPackages_siteLispNative" nil))
-  (when (and wrapper-site-lisp env-load-path)
-    (let* ((env-list (split-string env-load-path ":"))
-           (new-env-list (delete wrapper-site-lisp env-list)))
-      (setenv "EMACSNATIVELOADPATH" (when new-env-list
-                                (mapconcat 'identity new-env-list ":"))))))
-
-(let ((wrapper-invocation-directory (getenv "emacsWithPackages_invocationDirectory")))
-  (when wrapper-invocation-directory
-    (setq invocation-directory (file-name-as-directory wrapper-invocation-directory))
-    (setenv "emacsWithPackages_invocationDirectory" nil)))
-
-(let ((wrapper-invocation-name (getenv "emacsWithPackages_invocationName")))
-  (when wrapper-invocation-name
-    (setq invocation-name wrapper-invocation-name)
-    (setenv "emacsWithPackages_invocationName" nil)))
-
 ;;; Set up native-comp load path.
 (when (featurep 'native-compile)
   ;; Append native-comp subdirectories from `NIX_PROFILES'.
