From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacs: update vendored patch for Emacs bug#77143 and bug#80744
Date: Sun, 12 Apr 2026 19:39:11 +0000
Message-ID: <509349.patch.9720173123a2@nixpkgs.nixlore.dev>
In-Reply-To: <509349@nixpkgs.nixlore.dev>
References: <509349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509349/commits/9720173123a260bcb8b8f95e1d36f666669d2180
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update is not needed for elisp packages in Nixpkgs, but it may be
useful for user-defined elisp packages.
---
 pkgs/applications/editors/emacs/build-support/elpa2nix.el | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/elpa2nix.el b/pkgs/applications/editors/emacs/build-support/elpa2nix.el
index 40d822fdb6dc..7ab094793b63 100644
--- a/pkgs/applications/editors/emacs/build-support/elpa2nix.el
+++ b/pkgs/applications/editors/emacs/build-support/elpa2nix.el
@@ -1,13 +1,12 @@
 (require 'package)
 (package-initialize)
 
-;; TODO remove this patch when Emacs bug#77143 is fixed
-;; see that bug for more info
+;; TODO remove this patch when Emacs bug#77143 and bug#80744 are fixed
 (defun package--description-file (dir)
   "Return package description file name for package DIR."
   (concat (let ((subdir (file-name-nondirectory
                          (directory-file-name dir))))
-            (if (string-match "\\([^.].*?\\)-\\([0-9]+\\(?:[.][0-9]+\\|\\(?:pre\\|beta\\|alpha\\|snapshot\\)[0-9]+\\)*\\)\\'" subdir)
+            (if (string-match "\\([^.].*?\\)-\\([0-9]+\\(?:[.][0-9]+\\|\\(?:pre\\|beta\\|alpha\\|snapshot\\)[0-9]*\\)*\\)\\'" subdir)
                 (match-string 1 subdir) subdir))
           "-pkg.el"))
 
