From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs/wrapper: add font support on darwin
Date: Mon, 19 Oct 2026 05:38:19 +0000
Message-ID: <575847.patch.26f19fc0a5dc@nixpkgs.nixlore.dev>
In-Reply-To: <575847@nixpkgs.nixlore.dev>
References: <575847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575847/commits/26f19fc0a5dc49591bd587060aa749ec6715c173
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md          |  1 -
 .../build-support/tests/with-packages.el      |  1 +
 .../editors/emacs/build-support/wrapper.nix   | 41 ++++++++++++++++++-
 3 files changed, 40 insertions(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index dbbeee9e7f41..3b82bf57ee14 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -395,7 +395,6 @@
   set `inhibit-early-default-init` in `early-init.el`.
 
 - Emacs can now use fonts added via `emacs.pkgs.withPackages`.
-  This currently does not work on Darwin.
 
 - Ceph has a vulnerability in old generated CephX keys.
   The project recommends to rotate old keys.
diff --git a/pkgs/applications/editors/emacs/build-support/tests/with-packages.el b/pkgs/applications/editors/emacs/build-support/tests/with-packages.el
index ae97562e15b0..8facdc628d63 100644
--- a/pkgs/applications/editors/emacs/build-support/tests/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/tests/with-packages.el
@@ -298,6 +298,7 @@ This is a regression test for URL `https://github.com/NixOS/nixpkgs/pull/538964'
 
 (define-with-packages-non-batch-ert-test
     with-packages-fonts-of-requested-packages-are-available
+  ;; Darwin is supported, but the test currently needs X11 with xvfb-run
   :expected-result (if (eq system-type 'darwin) :failed :passed)
   :tags '(:font)
   ;; Skip if this Emacs cannot create graphical frames.
diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
index e5abc099d616..3dc8eb742337 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper.nix
@@ -37,6 +37,7 @@
   makeBinaryWrapper,
   runCommand,
   runtimeShell,
+  re-plistbuddy,
 }:
 self:
 let
@@ -243,7 +244,8 @@ runCommand (lib.appendToName "with-packages" emacs).name
       emacs
       lndir
       makeBinaryWrapper
-    ];
+    ]
+    ++ lib.optionals isDarwin [ re-plistbuddy ];
 
     preferLocalBuild = true;
     allowSubstitutes = false;
@@ -258,6 +260,16 @@ runCommand (lib.appendToName "with-packages" emacs).name
       local progname=$(basename "$prog")
       rm -f "$out/bin/$progname"
 
+      # Terminal launches must execute the binary in the new app bundle too,
+      # otherwise it will not find fonts.
+      if [ -d "$emacs/Applications/Emacs.app" ]; then
+        case "$progname" in
+          emacs|emacs-[0-9]*)
+            prog="$out/Applications/Emacs.app/Contents/MacOS/.Emacs-unwrapped"
+            ;;
+        esac
+      fi
+
       substitute ${./wrapper.sh} $out/bin/$progname \
         --subst-var-by bash ${runtimeShell} \
         --subst-var-by wrapperSiteLisp "$deps/share/emacs/site-lisp" \
@@ -287,6 +299,31 @@ runCommand (lib.appendToName "with-packages" emacs).name
             $emacs/Applications/Emacs.app/Contents/Resources \
             $out/Applications/Emacs.app/Contents
 
+      cp -L "$emacs/Applications/Emacs.app/Contents/MacOS/Emacs" \
+            "$out/Applications/Emacs.app/Contents/MacOS/.Emacs-unwrapped"
+
+      chmod u+w "$out/Applications/Emacs.app/Contents/Info.plist" \
+                "$out/Applications/Emacs.app/Contents/Resources"
+
+      fontDir="$out/Applications/Emacs.app/Contents/Resources/nix-fonts"
+      mkdir -p "$fontDir"
+      fontIndex=0
+      while IFS= read -r -d "" font; do
+        # Prefix names to avoid collisions when flattening the directory.
+        ln -s "$font" "$fontDir/$fontIndex-$(basename "$font")"
+        fontIndex=$((fontIndex + 1))
+      done < <(
+        # sort to make the order deterministic
+        find -L "$deps/share/fonts" -type f -print0 | LC_ALL=C sort -z
+      )
+
+      plist="$out/Applications/Emacs.app/Contents/Info.plist"
+      # Update the font path if it already exists; otherwise add it.
+      if plutil -type ATSApplicationFontsPath "$plist" > /dev/null 2>&1; then
+        plutil -replace ATSApplicationFontsPath -string "nix-fonts" "$plist"
+      else
+        plutil -insert ATSApplicationFontsPath -string "nix-fonts" "$plist"
+      fi
 
       substitute ${./wrapper.sh} $out/Applications/Emacs.app/Contents/MacOS/Emacs \
         --subst-var-by bash ${runtimeShell} \
@@ -298,7 +335,7 @@ runCommand (lib.appendToName "with-packages" emacs).name
         --subst-var-by wrapperXdgDataDir "$deps/share" \
         --subst-var-by wrapperInvocationDirectory "$out/Applications/Emacs.app/Contents/MacOS/" \
         --subst-var-by wrapperInvocationName "Emacs" \
-        --subst-var-by prog "$emacs/Applications/Emacs.app/Contents/MacOS/Emacs"
+        --subst-var-by prog "$out/Applications/Emacs.app/Contents/MacOS/.Emacs-unwrapped"
       chmod +x $out/Applications/Emacs.app/Contents/MacOS/Emacs
       wrapProgramBinary $out/Applications/Emacs.app/Contents/MacOS/Emacs
     fi
