From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] emacs: test no JIT native-comp is triggered during withPackages test
Date: Thu, 23 Jul 2026 02:26:19 +0000
Message-ID: <544747.patch.7fb2ff349acd@nixpkgs.nixlore.dev>
In-Reply-To: <544747@nixpkgs.nixlore.dev>
References: <544747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544747/commits/7fb2ff349acd1ef4fa84607a02d35d512eb36715
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/build-support/wrapper-test/default.nix |  3 +++
 .../build-support/wrapper-test/with-packages.el  | 16 +++++++++++++++-
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
index 3be89d16695a..f3eab9907be5 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
@@ -33,6 +33,9 @@ runCommand "test-emacs-withPackages-wrapper"
     };
   }
   ''
+    # Give Emacs a HOME to emulate a real user environment.
+    HOME="$PWD"
+
     nonBatchEmacsSocket="$PWD/non-batch-emacs-socket"
     emacs --daemon="$nonBatchEmacsSocket"
 
diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
index e21fe2fff157..344e07ae65a9 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
@@ -93,10 +93,24 @@ Return t if the test passes.  Otherwise, return nil."
   with-packages-default-is-loaded
   with-packages-early-default-is-loaded-before-default)
 
+(defun with-packages-no-jit-native-comp ()
+  "Test no JIT native-comp is triggered during non-batch tests.
+This is a regression test for URL `https://github.com/NixOS/nixpkgs/pull/538964'."
+  ;; Give Emacs some time to generate JIT native-comp results.
+  (sleep-for 2.5)
+  (and (not (cl-loop for buffer being each buffer
+                     thereis (string= (buffer-name buffer)
+                                      "*Async-native-compile-log*")))
+       (let ((eln-dir (car native-comp-eln-load-path)))
+         (or (directory-empty-p eln-dir)
+             (and (not (file-exists-p eln-dir))
+                  (file-exists-p (file-name-parent-directory eln-dir)))))))
+
 (define-with-packages-non-batch-ert-tests
   with-packages-early-default-is-loaded
   with-packages-default-is-loaded
-  with-packages-early-default-is-loaded-before-default)
+  with-packages-early-default-is-loaded-before-default
+  with-packages-no-jit-native-comp)
 
 (provide 'with-packages)
 
