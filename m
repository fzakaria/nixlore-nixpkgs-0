From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] emacs/wrapper: add support for fonts in Linux
Date: Mon, 14 Sep 2026 11:26:15 +0000
Message-ID: <563175.patch.db190c809445@nixpkgs.nixlore.dev>
In-Reply-To: <563175@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175/commits/db190c80944547a9962d049d9aad5ec7abb0f1d6
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Lin Jian <me@linj.tech>
---
 doc/release-notes/rl-2611.section.md          |  3 ++
 .../build-support/tests/with-packages.el      | 17 ++++++++++
 .../build-support/tests/with-packages.nix     |  8 ++++-
 .../editors/emacs/build-support/wrapper.nix   | 32 ++++++++++++++++++-
 .../editors/emacs/build-support/wrapper.sh    | 16 ++++++++++
 5 files changed, 74 insertions(+), 2 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index f008a92af215..b42a203bfd9f 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -387,6 +387,9 @@
   To prevent loading the `early-default` library,
   set `inhibit-early-default-init` in `early-init.el`.
 
+- Emacs can now use fonts added via `emacs.pkgs.withPackages`.
+  This currently does not work on Darwin.
+
 - Ceph has a vulnerability in old generated CephX keys.
   The project recommends to rotate old keys.
   This is a manual process, see https://ceph.io/en/news/blog/2026/v20-2-4-v19-2-6-combo-released
diff --git a/pkgs/applications/editors/emacs/build-support/tests/with-packages.el b/pkgs/applications/editors/emacs/build-support/tests/with-packages.el
index 2ed718875f41..44876ebbd1e8 100644
--- a/pkgs/applications/editors/emacs/build-support/tests/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/tests/with-packages.el
@@ -275,6 +275,17 @@ This is a regression test for URL `https://github.com/NixOS/nixpkgs/pull/538964'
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
@@ -285,6 +296,12 @@ This is a regression test for URL `https://github.com/NixOS/nixpkgs/pull/538964'
     with-packages-no-jit-native-comp
   (skip-unless (native-comp-available-p)))
 
+(define-with-packages-non-batch-ert-test
+    with-packages-fonts-of-requested-packages-are-available
+  :expected-result (if (eq system-type 'darwin) :failed :passed)
+  ;; Skip if this Emacs cannot create graphical frames.
+  (skip-unless (fboundp 'x-create-frame)))
+
 (provide 'with-packages)
 
 ;;; with-packages.el ends here
diff --git a/pkgs/applications/editors/emacs/build-support/tests/with-packages.nix b/pkgs/applications/editors/emacs/build-support/tests/with-packages.nix
index 16d1f95fa583..b59f8d26ecfd 100644
--- a/pkgs/applications/editors/emacs/build-support/tests/with-packages.nix
+++ b/pkgs/applications/editors/emacs/build-support/tests/with-packages.nix
@@ -1,10 +1,13 @@
 {
   runCommand,
   emacs,
+  fontconfig,
   hello,
   replaceVarsWith,
   lib,
   writeShellApplication,
+  hack-font,
+  xvfb-run,
 }:
 
 let
@@ -14,6 +17,7 @@ let
     name = "run-test";
     runtimeInputs = [
       (emacs.pkgs.withPackages (epkgs: [
+        hack-font
         epkgs.dash
         epkgs.flx-ido
         (epkgs.callPackage (mkEpkg {
@@ -43,6 +47,7 @@ let
         hello
         (epkgs.treesit-grammars.with-grammars (ps: [ ps.tree-sitter-nix ]))
       ]))
+      fontconfig
     ];
     runtimeEnv = {
       # emulate a default NixOS env where INFOPATH is set like this (not ending with a ":")
@@ -66,10 +71,11 @@ runCommand "test-emacs-withPackages-wrapper"
   {
     nativeBuildInputs = [
       run-test
+      xvfb-run
     ];
   }
   ''
-    run-test
+    xvfb-run -- env --unset=FONTCONFIG_FILE run-test
 
     touch $out
   ''
diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
index ca46c95623b3..6c29e4e41d9a 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper.nix
@@ -33,6 +33,7 @@
 {
   lib,
   lndir,
+  writeText,
   makeBinaryWrapper,
   runCommand,
   runtimeShell,
@@ -42,6 +43,8 @@ let
   inherit (self) emacs;
   withNativeCompilation = emacs.withNativeCompilation or false;
   withTreeSitter = emacs.withTreeSitter or false;
+  inherit (emacs.stdenv.hostPlatform) isDarwin;
+  withFontconfig = !isDarwin;
 in
 packagesFun: # packages explicitly requested by the user
 let
@@ -101,6 +104,7 @@ let
         ${lib.optionalString withTreeSitter ''
           mkdir -p $out/lib
         ''}
+        mkdir -p $out/share/fonts
 
         local requires
         for pkg in $explicitRequires; do
@@ -138,6 +142,7 @@ let
           ${lib.optionalString withTreeSitter ''
             linkPath "$1" "lib" "lib"
           ''}
+          linkPath "$1" "share/fonts" "share/fonts"
         }
 
         # Iterate over the array of inputs (avoiding nix's own interpolation)
@@ -179,7 +184,12 @@ let
           (funcall restore-path
                    "EMACSLOADPATH" "emacsWithPackages_siteLisp")
           (funcall restore-path
-                   "EMACSNATIVELOADPATH" "emacsWithPackages_siteLispNative"))
+                   "EMACSNATIVELOADPATH" "emacsWithPackages_siteLispNative")
+          ;; Abuse restore-path for single-item PATH-like variable FONTCONFIG_FILE.
+          (funcall restore-path
+                   "FONTCONFIG_FILE" "emacsWithPackages_fontconfigFile")
+          (funcall restore-path
+                   "XDG_DATA_DIRS" "emacsWithPackages_xdgDataDir"))
 
         (let ((set-from-env (lambda (symbol env-var &optional modify)
                               (when-let* ((value (getenv env-var)))
@@ -211,6 +221,20 @@ let
             -f batch-native-compile "$siteStart" "$subdirs"
         ''}
       '';
+
+  fontconfigFile =
+    if withFontconfig then
+      writeText "emacs-with-packages-fonts.conf" ''
+        <?xml version="1.0"?>
+        <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+        <fontconfig>
+          <description>Extend the standard config with fonts from the Emacs withPackages wrapper</description>
+          <dir>${deps}/share/fonts</dir>
+          <include ignore_missing="yes">/etc/fonts/fonts.conf</include>
+        </fontconfig>
+      ''
+    else
+      "notUsed";
 in
 runCommand (lib.appendToName "with-packages" emacs).name
   {
@@ -239,6 +263,9 @@ runCommand (lib.appendToName "with-packages" emacs).name
         --subst-var-by wrapperSiteLisp "$deps/share/emacs/site-lisp" \
         --subst-var-by wrapperSiteLispNative "$deps/share/emacs/native-lisp" \
         --subst-var-by wrapperBinDir "$deps/bin" \
+        --subst-var-by withFontconfig "${lib.boolToString withFontconfig}" \
+        --subst-var-by wrapperFontconfigFile "${fontconfigFile}" \
+        --subst-var-by wrapperXdgDataDir "$deps/share" \
         --subst-var-by wrapperInvocationDirectory "$out/bin/" \
         --subst-var-by wrapperInvocationName "$progname" \
         --subst-var prog
@@ -266,6 +293,9 @@ runCommand (lib.appendToName "with-packages" emacs).name
         --subst-var-by wrapperSiteLisp "$deps/share/emacs/site-lisp" \
         --subst-var-by wrapperSiteLispNative "$deps/share/emacs/native-lisp" \
         --subst-var-by wrapperBinDir "$deps/bin" \
+        --subst-var-by withFontconfig "${lib.boolToString withFontconfig}" \
+        --subst-var-by wrapperFontconfigFile "${fontconfigFile}" \
+        --subst-var-by wrapperXdgDataDir "$deps/share" \
         --subst-var-by wrapperInvocationDirectory "$out/Applications/Emacs.app/Contents/MacOS/" \
         --subst-var-by wrapperInvocationName "Emacs" \
         --subst-var-by prog "$emacs/Applications/Emacs.app/Contents/MacOS/Emacs"
diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.sh b/pkgs/applications/editors/emacs/build-support/wrapper.sh
index fb334eaf32e4..352bebed3945 100755
--- a/pkgs/applications/editors/emacs/build-support/wrapper.sh
+++ b/pkgs/applications/editors/emacs/build-support/wrapper.sh
@@ -53,6 +53,22 @@ export emacsWithPackages_siteLispNative=@wrapperSiteLispNative@
 export emacsWithPackages_invocationDirectory=@wrapperInvocationDirectory@
 export emacsWithPackages_invocationName=@wrapperInvocationName@
 
+if [[ @withFontconfig@ == true ]]
+then
+    if [[ ! -v FONTCONFIG_FILE ]]
+    then
+        # If no FONTCONFIG_FILE is set, set it to the wrapper's fontconfig file.
+        export FONTCONFIG_FILE=@wrapperFontconfigFile@
+        export emacsWithPackages_fontconfigFile=@wrapperFontconfigFile@
+    else
+        # If FONTCONFIG_FILE is set by the user, respect that and do not change it.
+        # Instead, extend XDG_DATA_DIRS so that Emacs can find wrapper-added fonts
+        # when the user-provided FONTCONFIG_FILE has <dir prefix="xdg">fonts</dir>.
+        export XDG_DATA_DIRS="@wrapperXdgDataDir@${XDG_DATA_DIRS:+:$XDG_DATA_DIRS}"
+        export emacsWithPackages_xdgDataDir=@wrapperXdgDataDir@
+    fi
+fi
+
 if [[ ${PATH-} != *"@wrapperBinDir@":* ]]
 then
     export PATH="@wrapperBinDir@${PATH:+:$PATH}"
