From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/31] emacs: rename withPackages test file in preparation for more tests
Date: Mon, 28 Sep 2026 02:03:07 +0000
Message-ID: <567720.patch.5e6a4363881b@nixpkgs.nixlore.dev>
In-Reply-To: <567720@nixpkgs.nixlore.dev>
References: <567720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567720/commits/5e6a4363881ba45df512f83c76670bf59560f2c6
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/build-support/tests/default.nix     | 73 -------------------
 .../build-support/tests/with-packages.nix     | 73 +++++++++++++++++++
 .../applications/editors/emacs/make-emacs.nix |  2 +-
 3 files changed, 74 insertions(+), 74 deletions(-)
 delete mode 100644 pkgs/applications/editors/emacs/build-support/tests/default.nix
 create mode 100644 pkgs/applications/editors/emacs/build-support/tests/with-packages.nix

diff --git a/pkgs/applications/editors/emacs/build-support/tests/default.nix b/pkgs/applications/editors/emacs/build-support/tests/default.nix
deleted file mode 100644
index 5125cce2e5b8..000000000000
--- a/pkgs/applications/editors/emacs/build-support/tests/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  runCommand,
-  emacs,
-  hello,
-  replaceVarsWith,
-  lib,
-  writeShellApplication,
-}:
-
-let
-  mkEpkg = import ./mk-epkg.nix { inherit lib; };
-
-  run-test = writeShellApplication {
-    name = "run-test";
-    runtimeInputs = [
-      (emacs.pkgs.withPackages (epkgs: [
-        epkgs.dash
-        epkgs.flx-ido
-        (epkgs.callPackage (mkEpkg {
-          pname = "with-packages";
-          src = replaceVarsWith {
-            src = ./with-packages.el;
-            replacements = { inherit (builtins) storeDir; };
-
-            # generate a file in a store path dir
-            #   /nix/store/hash-with-packages.el/with-packages.el
-            # instead of a store path file, which checkdoc doesn't like
-            #   /nix/store/hash-with-packages.el
-            dir = "/";
-          };
-        }) { })
-        (epkgs.callPackage (mkEpkg {
-          pname = "early-default";
-          doLint = false; # no need to lint this simple file
-        }) { })
-        (epkgs.callPackage (mkEpkg {
-          pname = "default";
-          doLint = false; # no need to lint this simple file
-        }) { })
-        hello
-        (epkgs.treesit-grammars.with-grammars (ps: [ ps.tree-sitter-nix ]))
-      ]))
-    ];
-    runtimeEnv = {
-      # emulate a default NixOS env where INFOPATH is set like this (not ending with a ":")
-      INFOPATH = "/fake-info-dir1:/fake-info-dir2";
-      EMACS_TEST_VERBOSE = 1; # make ERT output verbose
-    };
-    text = ''
-      # Give Emacs a HOME to emulate a real user environment.
-      HOME="$PWD"
-
-      nonBatchEmacsSocket="$PWD/non-batch-emacs-socket"
-      emacs --daemon="$nonBatchEmacsSocket"
-
-      emacs --batch --load=with-packages \
-        --eval="(setq with-packages-non-batch-emacs-socket \"$nonBatchEmacsSocket\")" \
-        --eval='(setq with-packages-unwrapped-emacs-program "${lib.getExe emacs}")' \
-        --funcall=ert-run-tests-batch-and-exit
-    '';
-  };
-in
-runCommand "test-emacs-withPackages-wrapper"
-  {
-    nativeBuildInputs = [
-      run-test
-    ];
-  }
-  ''
-    run-test
-
-    touch $out
-  ''
diff --git a/pkgs/applications/editors/emacs/build-support/tests/with-packages.nix b/pkgs/applications/editors/emacs/build-support/tests/with-packages.nix
new file mode 100644
index 000000000000..5125cce2e5b8
--- /dev/null
+++ b/pkgs/applications/editors/emacs/build-support/tests/with-packages.nix
@@ -0,0 +1,73 @@
+{
+  runCommand,
+  emacs,
+  hello,
+  replaceVarsWith,
+  lib,
+  writeShellApplication,
+}:
+
+let
+  mkEpkg = import ./mk-epkg.nix { inherit lib; };
+
+  run-test = writeShellApplication {
+    name = "run-test";
+    runtimeInputs = [
+      (emacs.pkgs.withPackages (epkgs: [
+        epkgs.dash
+        epkgs.flx-ido
+        (epkgs.callPackage (mkEpkg {
+          pname = "with-packages";
+          src = replaceVarsWith {
+            src = ./with-packages.el;
+            replacements = { inherit (builtins) storeDir; };
+
+            # generate a file in a store path dir
+            #   /nix/store/hash-with-packages.el/with-packages.el
+            # instead of a store path file, which checkdoc doesn't like
+            #   /nix/store/hash-with-packages.el
+            dir = "/";
+          };
+        }) { })
+        (epkgs.callPackage (mkEpkg {
+          pname = "early-default";
+          doLint = false; # no need to lint this simple file
+        }) { })
+        (epkgs.callPackage (mkEpkg {
+          pname = "default";
+          doLint = false; # no need to lint this simple file
+        }) { })
+        hello
+        (epkgs.treesit-grammars.with-grammars (ps: [ ps.tree-sitter-nix ]))
+      ]))
+    ];
+    runtimeEnv = {
+      # emulate a default NixOS env where INFOPATH is set like this (not ending with a ":")
+      INFOPATH = "/fake-info-dir1:/fake-info-dir2";
+      EMACS_TEST_VERBOSE = 1; # make ERT output verbose
+    };
+    text = ''
+      # Give Emacs a HOME to emulate a real user environment.
+      HOME="$PWD"
+
+      nonBatchEmacsSocket="$PWD/non-batch-emacs-socket"
+      emacs --daemon="$nonBatchEmacsSocket"
+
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
+
+    touch $out
+  ''
diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 148ecb2d315f..fc7017769db0 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -485,7 +485,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkgs = lib.recurseIntoAttrs (emacsPackagesFor finalAttrs.finalPackage);
     tests = {
       inherit (nixosTests) emacs-daemon;
-      withPackages = callPackage ./build-support/tests {
+      withPackages = callPackage ./build-support/tests/with-packages.nix {
         emacs = finalAttrs.finalPackage;
       };
     };
