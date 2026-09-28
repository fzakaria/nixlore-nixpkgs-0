From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/31] emacs: use comp-async-buffer-name instead of its value in test
Date: Mon, 28 Sep 2026 02:02:56 +0000
Message-ID: <567720.patch.5dfc78e8d4ba@nixpkgs.nixlore.dev>
In-Reply-To: <567720@nixpkgs.nixlore.dev>
References: <567720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567720/commits/5dfc78e8d4ba4d934eec436def90964d46157dc6
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/build-support/wrapper-test/with-packages.el | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
index 2791abe0c8ee..40b80bd5407a 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
@@ -209,9 +209,9 @@ This is a regression test for URL `https://github.com/NixOS/nixpkgs/pull/538964'
   ;; Ideally, we should use a more robust synchronization point.
   (sleep-for 2.5)
   (defvar native-comp-eln-load-path)
+  (defvar comp-async-buffer-name)
   (list (not (cl-loop for buffer being each buffer
-                      thereis (string= (buffer-name buffer)
-                                       "*Async-native-compile-log*")))
+                      thereis (string= (buffer-name buffer) comp-async-buffer-name)))
         (let ((eln-dir (car native-comp-eln-load-path)))
           (or (directory-empty-p eln-dir)
               (and (not (file-exists-p eln-dir))
