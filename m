From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/31] emacs: factor out test lib mkEpkg into a separate file
Date: Mon, 28 Sep 2026 02:03:04 +0000
Message-ID: <567720.patch.2ce77ced1f4e@nixpkgs.nixlore.dev>
In-Reply-To: <567720@nixpkgs.nixlore.dev>
References: <567720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567720/commits/2ce77ced1f4ec886cc4610d3ba7e16fa2558ce05
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mkEpkg will be reused in an upcoming NixOS test.
---
 .../build-support/wrapper-test/default.nix    | 59 +-----------------
 .../build-support/wrapper-test/mk-epkg.nix    | 61 +++++++++++++++++++
 2 files changed, 62 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/applications/editors/emacs/build-support/wrapper-test/mk-epkg.nix

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
index f3eb9f558968..5125cce2e5b8 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
@@ -8,64 +8,7 @@
 }:
 
 let
-  mkEpkg =
-    {
-      pname,
-      version ? "0.1.0", # a dummy value
-      src ? lib.path.append ./. "${pname}.el",
-      doLint ? true,
-    }:
-
-    {
-      melpaBuild,
-      package-lint,
-    }:
-    melpaBuild {
-      inherit pname version src;
-      turnCompilationWarningToError = true;
-
-      packageRequires = lib.optional doLint package-lint;
-
-      doInstallCheck = doLint;
-      preInstallCheck = ''
-        lintEachFile() {
-          find $out/share/emacs \
-            -type f -name '*.el' \
-            -not -name "*-pkg.el" -not -name "*-autoloads.el" \
-            -print0 \
-          | xargs --verbose -0 -I {} -n 1 -P "$NIX_BUILD_CORES" "$@"
-        }
-
-        lintEachFile \
-          emacs --batch \
-            --funcall=package-activate-all \
-            --funcall=package-lint-batch-and-exit "{}"
-
-        lintEachFile \
-          emacs --batch \
-            "{}" \
-            --eval='(setopt checkdoc-arguments-in-order-flag t)' \
-            --funcall=checkdoc-batch
-
-        lintEachFile \
-          emacs --batch \
-            "{}" \
-            --eval='
-              (progn
-                ;; load indentation settings, if any, see (info "(emacs) Lisp Indent")
-                (eval-buffer)
-                (indent-region (point-min) (point-max))
-                (with-current-buffer
-                    (diff-no-select buffer-file-name (current-buffer) nil t)
-                  (goto-char (point-min))
-                  (condition-case nil
-                      (let ((case-fold-search nil))
-                        (search-forward "Diff finished (no differences)"))
-                    (search-failed
-                     (princ (buffer-string))
-                     (error "%s" "File indentation is wrong")))))'
-      '';
-    };
+  mkEpkg = import ./mk-epkg.nix { inherit lib; };
 
   run-test = writeShellApplication {
     name = "run-test";
diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/mk-epkg.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/mk-epkg.nix
new file mode 100644
index 000000000000..f3e5615724b3
--- /dev/null
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/mk-epkg.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+}:
+
+{
+  pname,
+  version ? "0.1.0", # a dummy value
+  src ? lib.path.append ./. "${pname}.el",
+  doLint ? true,
+}:
+
+{
+  melpaBuild,
+  package-lint,
+}:
+melpaBuild {
+  inherit pname version src;
+  turnCompilationWarningToError = true;
+
+  packageRequires = lib.optional doLint package-lint;
+
+  doInstallCheck = doLint;
+  preInstallCheck = ''
+    lintEachFile() {
+      find $out/share/emacs \
+        -type f -name '*.el' \
+        -not -name "*-pkg.el" -not -name "*-autoloads.el" \
+        -print0 \
+      | xargs --verbose -0 -I {} -n 1 -P "$NIX_BUILD_CORES" "$@"
+    }
+
+    lintEachFile \
+      emacs --batch \
+        --funcall=package-activate-all \
+        --funcall=package-lint-batch-and-exit "{}"
+
+    lintEachFile \
+      emacs --batch \
+        "{}" \
+        --eval='(setopt checkdoc-arguments-in-order-flag t)' \
+        --funcall=checkdoc-batch
+
+    lintEachFile \
+      emacs --batch \
+        "{}" \
+        --eval='
+          (progn
+            ;; load indentation settings, if any, see (info "(emacs) Lisp Indent")
+            (eval-buffer)
+            (indent-region (point-min) (point-max))
+            (with-current-buffer
+                (diff-no-select buffer-file-name (current-buffer) nil t)
+              (goto-char (point-min))
+              (condition-case nil
+                  (let ((case-fold-search nil))
+                    (search-forward "Diff finished (no differences)"))
+                (search-failed
+                 (princ (buffer-string))
+                 (error "%s" "File indentation is wrong")))))'
+  '';
+}
