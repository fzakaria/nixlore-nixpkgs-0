From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] emacs: refactor withPackages test
Date: Tue, 01 Sep 2026 18:30:19 +0000
Message-ID: <558880.patch.9fb8a299677c@nixpkgs.nixlore.dev>
In-Reply-To: <558880@nixpkgs.nixlore.dev>
References: <558880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558880/commits/9fb8a299677ceb4da7c19fca6c39b410ab67b0be
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the code a bit more "normal".
---
 .../emacs/build-support/wrapper-test/with-packages.el        | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
index b000c835f147..af49aaa4b11f 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
@@ -5,6 +5,7 @@
 (require 'ert)
 (eval-when-compile (require 'cl-lib))
 (require 'server)
+(require 'info)
 
 ;; Try to make tests cause no side-effects.
 
@@ -23,10 +24,6 @@
   "Test https://debbugs.gnu.org/cgi/bugreport.cgi?bug=81105."
   (unless package--activated
     (package-activate-all))
-  ;; Also `require' info at compile time
-  ;; to suppress the compile warning about unknown function `Info-find-file'.
-  (eval-and-compile
-    (require 'info))
   (should (Info-find-file "dash" t)))
 
 (defun with-packages--nix-store-dir ()
