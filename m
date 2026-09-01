From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] emacs: add comment for package-activate-all in withPackages test
Date: Tue, 01 Sep 2026 18:30:20 +0000
Message-ID: <558880.patch.734629e96804@nixpkgs.nixlore.dev>
In-Reply-To: <558880@nixpkgs.nixlore.dev>
References: <558880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558880/commits/734629e968048efb92b9de186ba00d328dea820b
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/build-support/wrapper-test/with-packages.el  | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
index af49aaa4b11f..fe0a9c270642 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
@@ -22,6 +22,9 @@
 
 (ert-deftest with-packages-info-manual-of-requested-packages-is-available ()
   "Test https://debbugs.gnu.org/cgi/bugreport.cgi?bug=81105."
+  ;; `package-activate-all' makes package info manuals available.
+  ;; It is called at startup normally, but not in batch mode.
+  ;; We call it if needed to emulate the "normal" case.
   (unless package--activated
     (package-activate-all))
   (should (Info-find-file "dash" t)))
