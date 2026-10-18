From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Sun, 18 Oct 2026 23:24:38 +0000
Message-ID: <563175.c6256468534@nixpkgs.nixlore.dev>
In-Reply-To: <563175@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#issuecomment-6256468534
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added 3 new commits: one at the beginning and two at the end.

I also modified commit "emacs/wrapper: add support for fonts in Linux" a bit.  Except for one error (`if [[ ! -v FONTCONFIG_FILE ]]`), most modifications are about style or doc.  Click "Compare" to see the diff.  For less noise, click here to see the diff without the last 2 newly-added commits.

@HeitorAugustoLN Does the diff looks good to you?

diff
```diff
diff --git a/pkgs/applications/editors/emacs/build-support/tests/with-packages.el b/pkgs/applications/editors/emacs/build-support/tests/with-packages.el
index 468366fc388b..44876ebbd1e8 100644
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
@@ -206,11 +204,8 @@ Return test result, a list of values.  Each is non-nil if the test passes."
     (and
      ;; Test test-name is defined in with-packages so we load it in the non-batch Emacs.
      (eval-in-non-batch-emacs '(require 'with-packages))
-     ;; Run the non-batch test with the ERT runner's unwrapped binary.
-     (eval-in-non-batch-emacs
-      `(let ((with-packages-unwrapped-emacs-program
-              ,with-packages-unwrapped-emacs-program))
-         (,test-name))))))
+     ;; Run the non-batch test and return test result.
+     (eval-in-non-batch-emacs `(,test-name)))))
 
 (defmacro define-with-packages-non-batch-ert-test (test-name &rest ert-forms)
   "Define an ERT test named TEST-NAME.
@@ -263,32 +258,6 @@ Each of them is passed to `define-with-packages-non-batch-ert-test'."
                                       nil
                                       t)))))))
 
-(defun with-packages-fonts-of-requested-packages-are-available ()
-  "Test that requested fonts are visible only to the wrapped Emacs."
-  (let* ((display (getenv "DISPLAY"))
-         (graphical-frame (make-frame-on-display display)))
-    (unwind-protect
-        (list
-         (display-graphic-p graphical-frame)
-         (member "Hack" (font-family-list graphical-frame))
-         (equal 1 (call-process "fc-list" nil nil nil "--quiet" "Hack"))
-         (equal 0
-                (call-process
-                 with-packages-unwrapped-emacs-program nil nil nil
-                 "--no-init-file"
-                 "--no-splash"
-                 "--display" display
-                 "--eval"
-                 (format "%S"
-                         '(kill-emacs
-                           (condition-case nil
-                               (if (and (display-graphic-p)
-                                        (not (member "Hack" (font-family-list))))
-                                   0
-                                 1)
-                             (error 2)))))))
-      (delete-frame graphical-frame))))
-
 (defun with-packages-no-jit-native-comp ()
   "Test no JIT native-comp is triggered during non-batch tests.
 This is a regression test for URL `https://github.com/NixOS/nixpkgs/pull/538964'."
@@ -306,6 +275,17 @@ This is a regression test for URL `https://github.com/NixOS/nixpkgs/pull/538964'
               (and (not (file-exists-p eln-dir))
                    (file-exists-p (file-name-parent-directory eln-dir)))))))
 
+(defun with-packages-fonts-of-requested-packages-are-available ()
+  (let ((font "Hack"))
+    (append
+     (let ((graphical-frame (make-frame-on-display (getenv "DISPLAY"))))
+       (unwind-protect
+           (list (display-graphic-p graphical-frame)
+                 (member font (font-family-list graphical-frame)))
+         (delete-frame graphical-frame)))
+     ;; Subprocess does not see wrapper-added fonts.
+     (list (equal 1 (call-process "fc-list" nil nil nil "--quiet" font))))))
+
 (define-with-packages-non-batch-ert-tests
   with-packages-early-default-is-loaded
   with-packages-default-is-loaded
@@ -319,8 +299,8 @@ This is a regression test for URL `https://github.com/NixOS/nixpkgs/pull/538964'
 (define-with-packages-non-batch-ert-test
     with-packages-fonts-of-requested-packages-are-available
   :expected-result (if (eq system-type 'darwin) :failed :passed)
-  (skip-unless (fboundp 'x-create-frame))
-  (should (file-name-absolute-p with-packages-unwrapped-emacs-program)))
+  ;; Skip if this Emacs cannot create graphical frames.
+  (skip-unless (fboundp 'x-create-frame)))
 
 (provide 'with-packages)
 
diff --git a/pkgs/applications/editors/emacs/build-support/tests/with-packages.nix b/pkgs/applications/editors/emacs/build-support/tests/with-packages.nix
index 327e1a5b9d18..b59f8d26ecfd 100644
--- a/pkgs/applications/editors/emacs/build-support/tests/with-packages.nix
+++ b/pkgs/applications/editors/emacs/build-support/tests/with-packages.nix
@@ -24,7 +24,10 @@ let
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
@@ -60,7 +63,6 @@ let
 
       emacs --batch --load=with-packages \
         --eval="(setq with-packages-non-batch-emacs-socket \"$nonBatchEmacsSocket\")" \
-        --eval='(setq with-packages-unwrapped-emacs-program "${lib.getExe emacs}")' \
         --funcall=ert-run-tests-batch-and-exit
     '';
   };
@@ -73,6 +75,7 @@ runCommand "test-emacs-withPackages-wrapper"
     ];
   }
   ''
-    xvfb-run -- env -u FONTCONFIG_FILE run-test
+    xvfb-run -- env --unset=FONTCONFIG_FILE run-test
+
     touch $out
   ''
diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
index 22bf84969120..e5abc099d616 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper.nix
@@ -98,13 +98,13 @@ let
         }
         mkdir -p $out/bin
         mkdir -p $out/share/emacs/site-lisp
-        mkdir -p $out/share/fonts
         ${lib.optionalString withNativeCompilation ''
           mkdir -p $out/share/emacs/native-lisp
         ''}
         ${lib.optionalString withTreeSitter ''
           mkdir -p $out/lib
         ''}
+        mkdir -p $out/share/fonts
 
         local requires
         for pkg in $explicitRequires; do
@@ -136,13 +136,13 @@ let
         linkEmacsPackage() {
           linkPath "$1" "bin" "bin"
           linkPath "$1" "share/emacs/site-lisp" "share/emacs/site-lisp"
-          linkPath "$1" "share/fonts" "share/fonts"
           ${lib.optionalString withNativeCompilation ''
             linkPath "$1" "share/emacs/native-lisp" "share/emacs/native-lisp"
           ''}
           ${lib.optionalString withTreeSitter ''
             linkPath "$1" "lib" "lib"
           ''}
+          linkPath "$1" "share/fonts" "share/fonts"
         }
 
         # Iterate over the array of inputs (avoiding nix's own interpolation)
@@ -168,7 +168,8 @@ let
           (add-to-list 'treesit-extra-load-path "$out/lib/")
         ''}
 
-        ;; Remove wrapper-added paths so they are not propagated to subprocesses.
+        ;; Remove wrapper-added dir from PATH-like environment variable
+        ;; so that the wrapper-added dir is not propagated to subprocesses.
         (let ((restore-path
                (lambda (path-env-var wrapper-dir-env-var)
                  (when-let* ((wrapper-dir (getenv wrapper-dir-env-var)))
@@ -184,10 +185,11 @@ let
                    "EMACSLOADPATH" "emacsWithPackages_siteLisp")
           (funcall restore-path
                    "EMACSNATIVELOADPATH" "emacsWithPackages_nativeLisp")
+          ;; Abuse restore-path for single-item PATH-like variable FONTCONFIG_FILE.
           (funcall restore-path
-                   "XDG_DATA_DIRS" "emacsWithPackages_xdgDataDir")
+                   "FONTCONFIG_FILE" "emacsWithPackages_fontconfigFile")
           (funcall restore-path
-                   "FONTCONFIG_FILE" "emacsWithPackages_fontconfigFile"))
+                   "XDG_DATA_DIRS" "emacsWithPackages_xdgDataDir"))
 
         (let ((set-from-env (lambda (symbol env-var &optional modify)
                               (when-let* ((value (getenv env-var)))
@@ -222,7 +224,7 @@ let
 
   fontconfigFile =
     if withFontconfig then
-      writeText "emacs-with-packages-fontconfig" ''
+      writeText "emacs-with-packages-fonts.conf" ''
         <?xml version="1.0"?>
         <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
         <fontconfig>
@@ -260,10 +262,10 @@ runCommand (lib.appendToName "with-packages" emacs).name
         --subst-var-by bash ${runtimeShell} \
         --subst-var-by wrapperSiteLisp "$deps/share/emacs/site-lisp" \
         --subst-var-by wrapperNativeLisp "$deps/share/emacs/native-lisp" \
-        --subst-var-by wrapperXdgDataDir "$deps/share" \
+        --subst-var-by wrapperBinDir "$deps/bin" \
         --subst-var-by withFontconfig "${lib.boolToString withFontconfig}" \
         --subst-var-by wrapperFontconfigFile "${fontconfigFile}" \
-        --subst-var-by wrapperBinDir "$deps/bin" \
+        --subst-var-by wrapperXdgDataDir "$deps/share" \
         --subst-var-by wrapperInvocationDirectory "$out/bin/" \
         --subst-var-by wrapperInvocationName "$progname" \
         --subst-var prog
@@ -290,10 +292,10 @@ runCommand (lib.appendToName "with-packages" emacs).name
         --subst-var-by bash ${runtimeShell} \
         --subst-var-by wrapperSiteLisp "$deps/share/emacs/site-lisp" \
         --subst-var-by wrapperNativeLisp "$deps/share/emacs/native-lisp" \
-        --subst-var-by wrapperXdgDataDir "$deps/share" \
+        --subst-var-by wrapperBinDir "$deps/bin" \
         --subst-var-by withFontconfig "${lib.boolToString withFontconfig}" \
         --subst-var-by wrapperFontconfigFile "${fontconfigFile}" \
-        --subst-var-by wrapperBinDir "$deps/bin" \
+        --subst-var-by wrapperXdgDataDir "$deps/share" \
         --subst-var-by wrapperInvocationDirectory "$out/Applications/Emacs.app/Contents/MacOS/" \
         --subst-var-by wrapperInvocationName "Emacs" \
         --subst-var-by prog "$emacs/Applications/Emacs.app/Contents/MacOS/Emacs"
diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.sh b/pkgs/applications/editors/emacs/build-support/wrapper.sh
index 19d354c6b27e..3130e4fc9227 100755
--- a/pkgs/applications/editors/emacs/build-support/wrapper.sh
+++ b/pkgs/applications/editors/emacs/build-support/wrapper.sh
@@ -55,16 +55,17 @@ export emacsWithPackages_invocationName=@wrapperInvocationName@
 
 if [[ @withFontconfig@ == true ]]
 then
-    # Make sure that Emacs can find fonts when a user-provided FONTCONFIG_FILE
-    # has <dir prefix="xdg">fonts</dir> in it.
-    export XDG_DATA_DIRS="@wrapperXdgDataDir@${XDG_DATA_DIRS:+:$XDG_DATA_DIRS}"
-    export emacsWithPackages_xdgDataDir=@wrapperXdgDataDir@
-
-    # If no FONTCONFIG_FILE is set, set it to the wrapper's fontconfig file.
-    if [[ ! -v $FONTCONFIG_FILE ]]
+    if [[ ! -v FONTCONFIG_FILE ]]
     then
-      export FONTCONFIG_FILE=@wrapperFontconfigFile@
-      export emacsWithPackages_fontconfigFile=@wrapperFontconfigFile@
+        # If no FONTCONFIG_FILE is set, set it to the wrapper's fontconfig file.
+        export FONTCONFIG_FILE=@wrapperFontconfigFile@
+        export emacsWithPackages_fontconfigFile=@wrapperFontconfigFile@
+    else
+        # If FONTCONFIG_FILE is set by the user, respect that and do not change it.
+        # Instead, extend XDG_DATA_DIRS so that Emacs can find wrapper-added fonts
+        # when the user-provided FONTCONFIG_FILE has <dir prefix="xdg">fonts</dir>.
+        export XDG_DATA_DIRS="@wrapperXdgDataDir@${XDG_DATA_DIRS:+:$XDG_DATA_DIRS}"
+        export emacsWithPackages_xdgDataDir=@wrapperXdgDataDir@
     fi
 fi
```
