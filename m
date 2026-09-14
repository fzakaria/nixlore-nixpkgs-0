From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] emacs: rename restore-load-path of wrapper site-start.el
Date: Mon, 14 Sep 2026 11:26:14 +0000
Message-ID: <563175.patch.43ea13a9e5f0@nixpkgs.nixlore.dev>
In-Reply-To: <563175@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175/commits/43ea13a9e5f08af5aa1436f8d017af9302c93373
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It actually works for all PATH-like variables, not just EMACSLOADPATH
and EMACSNATIVELOADPATH.  So we give it a more general name.
---
 .../editors/emacs/build-support/wrapper.nix   | 27 +++++++++----------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
index ff31835edc9c..ca46c95623b3 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper.nix
@@ -163,25 +163,22 @@ let
           (add-to-list 'treesit-extra-load-path "$out/lib/")
         ''}
 
-        ;; Remove wrapper-added dir from EMACSLOADPATH so it's not propagated
-        ;; to any other Emacsen that might be started as subprocesses.
-        ;; Also do it for EMACSNATIVELOADPATH, which probably unnecessary.
-        (let ((restore-load-path
-               (lambda (load-path-env-var wrapper-dir-env-var)
+        ;; Remove wrapper-added dir from PATH-like environment variable
+        ;; so that the wrapper-added dir is not propagated to subprocesses.
+        (let ((restore-path
+               (lambda (path-env-var wrapper-dir-env-var)
                  (when-let* ((wrapper-dir (getenv wrapper-dir-env-var)))
                    (setenv wrapper-dir-env-var nil)
-                   (when-let* ((env-load-path (getenv load-path-env-var)))
-                     (let* ((env-load-path-list (split-string env-load-path
-                                                              path-separator))
-                            (restored-env-load-path-list (remove wrapper-dir
-                                                                 env-load-path-list)))
-                       (setenv load-path-env-var
-                               (when restored-env-load-path-list
-                                 (string-join restored-env-load-path-list
+                   (when-let* ((env-path (getenv path-env-var)))
+                     (let* ((env-path-list (split-string env-path path-separator))
+                            (restored-env-path-list (remove wrapper-dir env-path-list)))
+                       (setenv path-env-var
+                               (when restored-env-path-list
+                                 (string-join restored-env-path-list
                                               path-separator)))))))))
-          (funcall restore-load-path
+          (funcall restore-path
                    "EMACSLOADPATH" "emacsWithPackages_siteLisp")
-          (funcall restore-load-path
+          (funcall restore-path
                    "EMACSNATIVELOADPATH" "emacsWithPackages_siteLispNative"))
 
         (let ((set-from-env (lambda (symbol env-var &optional modify)
