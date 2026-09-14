From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] emacs: set with-packages-unwrapped-emacs-program at build time
Date: Mon, 14 Sep 2026 11:26:13 +0000
Message-ID: <563175.patch.19082cece5d8@nixpkgs.nixlore.dev>
In-Reply-To: <563175@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175/commits/19082cece5d8b57b688be107300a2391cd18c4c7
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way, the non-batch Emacs can also get a correct value of this
variable.
---
 .../editors/emacs/build-support/tests/with-packages.el    | 8 +++-----
 .../editors/emacs/build-support/tests/with-packages.nix   | 6 ++++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/tests/with-packages.el b/pkgs/applications/editors/emacs/build-support/tests/with-packages.el
index 7b61d22692e2..2ed718875f41 100644
--- a/pkgs/applications/editors/emacs/build-support/tests/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/tests/with-packages.el
@@ -58,9 +58,9 @@ EMACS-PROGRAM specifies the subprocess Emacs to start."
                      "--eval" (format "(prin1 %S)" form))
     (`(,result) (read result))))
 
-(defvar with-packages-unwrapped-emacs-program nil
-  "Absoluate file of an unwrapped Emacs binary.
-Set this variable before running related tests.")
+(defconst with-packages-unwrapped-emacs-program
+  "@unwrappedEmacs@"
+  "Absoluate file of an unwrapped Emacs binary.")
 
 ;;;; Tests that can be run in a batch Emacs
 
@@ -69,7 +69,6 @@ Set this variable before running related tests.")
   (should (package-installed-p 'flx-ido))
   ;; Test 23d4bfb6661ca57a9e331a2cf4184232d38ac38b.
   (ert-info ("unwrapped subprocess Emacs does not have requested packages installed")
-    (should (file-name-absolute-p with-packages-unwrapped-emacs-program))
     (should-not (with-packages-eval-in-sub-emacs '(package-installed-p 'dash)
                                                  with-packages-unwrapped-emacs-program))
     (should-not (with-packages-eval-in-sub-emacs '(package-installed-p 'flx-ido)
@@ -155,7 +154,6 @@ Set this variable before running related tests.")
     (should (equal (file-truename (executable-find "emacs"))
                    (concat invocation-directory invocation-name))))
   (ert-info ("unwrapped subprocess Emacs has correct invocation-name and -directory")
-    (should (file-name-absolute-p with-packages-unwrapped-emacs-program))
     (should
      (equal with-packages-unwrapped-emacs-program
             (with-packages-eval-in-sub-emacs '(concat invocation-directory invocation-name)
diff --git a/pkgs/applications/editors/emacs/build-support/tests/with-packages.nix b/pkgs/applications/editors/emacs/build-support/tests/with-packages.nix
index 5125cce2e5b8..16d1f95fa583 100644
--- a/pkgs/applications/editors/emacs/build-support/tests/with-packages.nix
+++ b/pkgs/applications/editors/emacs/build-support/tests/with-packages.nix
@@ -20,7 +20,10 @@ let
           pname = "with-packages";
           src = replaceVarsWith {
             src = ./with-packages.el;
-            replacements = { inherit (builtins) storeDir; };
+            replacements = {
+              inherit (builtins) storeDir;
+              unwrappedEmacs = lib.getExe emacs;
+            };
 
             # generate a file in a store path dir
             #   /nix/store/hash-with-packages.el/with-packages.el
@@ -55,7 +58,6 @@ let
 
       emacs --batch --load=with-packages \
         --eval="(setq with-packages-non-batch-emacs-socket \"$nonBatchEmacsSocket\")" \
-        --eval='(setq with-packages-unwrapped-emacs-program "${lib.getExe emacs}")' \
         --funcall=ert-run-tests-batch-and-exit
     '';
   };
