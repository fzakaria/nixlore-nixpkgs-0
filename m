From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/31] emacs: move test-related bash code to writeShellApplication
Date: Mon, 28 Sep 2026 02:03:03 +0000
Message-ID: <567720.patch.1c3f929e2d01@nixpkgs.nixlore.dev>
In-Reply-To: <567720@nixpkgs.nixlore.dev>
References: <567720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567720/commits/1c3f929e2d0198e73d23386fdcbda77c9f9feca8
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- writeShellApplication lints bash code while runCommand does not.
- It is easier to wrap the whole test.  For example, to test graphical
  stuff, such as font, we may want to wrap the whole test with
  xvfb-run.
---
 .../build-support/wrapper-test/default.nix    | 41 ++++++++++++-------
 1 file changed, 26 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
index 19e64974c7a0..f3eb9f558968 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
@@ -4,6 +4,7 @@
   hello,
   replaceVarsWith,
   lib,
+  writeShellApplication,
 }:
 
 let
@@ -65,10 +66,10 @@ let
                      (error "%s" "File indentation is wrong")))))'
       '';
     };
-in
-runCommand "test-emacs-withPackages-wrapper"
-  {
-    nativeBuildInputs = [
+
+  run-test = writeShellApplication {
+    name = "run-test";
+    runtimeInputs = [
       (emacs.pkgs.withPackages (epkgs: [
         epkgs.dash
         epkgs.flx-ido
@@ -97,23 +98,33 @@ runCommand "test-emacs-withPackages-wrapper"
         (epkgs.treesit-grammars.with-grammars (ps: [ ps.tree-sitter-nix ]))
       ]))
     ];
-    env = {
+    runtimeEnv = {
       # emulate a default NixOS env where INFOPATH is set like this (not ending with a ":")
       INFOPATH = "/fake-info-dir1:/fake-info-dir2";
       EMACS_TEST_VERBOSE = 1; # make ERT output verbose
     };
-  }
-  ''
-    # Give Emacs a HOME to emulate a real user environment.
-    HOME="$PWD"
+    text = ''
+      # Give Emacs a HOME to emulate a real user environment.
+      HOME="$PWD"
 
-    nonBatchEmacsSocket="$PWD/non-batch-emacs-socket"
-    emacs --daemon="$nonBatchEmacsSocket"
+      nonBatchEmacsSocket="$PWD/non-batch-emacs-socket"
+      emacs --daemon="$nonBatchEmacsSocket"
 
-    emacs --batch --load=with-packages \
-      --eval="(setq with-packages-non-batch-emacs-socket \"$nonBatchEmacsSocket\")" \
-      --eval='(setq with-packages-unwrapped-emacs-program "${lib.getExe emacs}")' \
-      --funcall=ert-run-tests-batch-and-exit
+      emacs --batch --load=with-packages \
+        --eval="(setq with-packages-non-batch-emacs-socket \"$nonBatchEmacsSocket\")" \
+        --eval='(setq with-packages-unwrapped-emacs-program "${lib.getExe emacs}")' \
+        --funcall=ert-run-tests-batch-and-exit
+    '';
+  };
+in
+runCommand "test-emacs-withPackages-wrapper"
+  {
+    nativeBuildInputs = [
+      run-test
+    ];
+  }
+  ''
+    run-test
 
     touch $out
   ''
