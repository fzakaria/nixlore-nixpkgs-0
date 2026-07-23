From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] emacs: move withPackages test file into a dir
Date: Thu, 23 Jul 2026 02:26:15 +0000
Message-ID: <544747.patch.a1f4109bfc9d@nixpkgs.nixlore.dev>
In-Reply-To: <544747@nixpkgs.nixlore.dev>
References: <544747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544747/commits/a1f4109bfc9dd61f48072c3a76b807c40e11814b
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To prepare for refactoring and adding more tests
---
 .../emacs/build-support/wrapper-test.nix      | 35 -------------------
 .../build-support/wrapper-test/default.nix    | 35 +++++++++++++++++++
 .../applications/editors/emacs/make-emacs.nix |  2 +-
 3 files changed, 36 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/applications/editors/emacs/build-support/wrapper-test.nix
 create mode 100644 pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test.nix
deleted file mode 100644
index 6ba33006ce64..000000000000
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  runCommand,
-  emacs,
-  git,
-}:
-
-runCommand "test-emacs-withPackages-wrapper"
-  {
-    nativeBuildInputs = [
-      (emacs.pkgs.withPackages (
-        epkgs: with epkgs; [
-          magit
-          flx-ido
-        ]
-      ))
-      git # needed by magit
-    ];
-    env = {
-      # emulate a default NixOS env where INFOPATH is set like this (not ending with a ":")
-      INFOPATH = "/fake-info-dir1:/fake-info-dir2";
-    };
-  }
-  ''
-    emacs --batch --eval="(require 'magit)"
-
-    emacs --batch --eval="(require 'flx-ido)"
-    # transitive dependencies should be made available
-    # https://github.com/NixOS/nixpkgs/issues/388829
-    emacs --batch --eval="(require 'flx)"
-
-    # test that https://debbugs.gnu.org/cgi/bugreport.cgi?bug=81105 is fixed or worked around
-    emacs --batch --eval='(progn (package-activate-all) (info "(magit)Top"))'
-
-    touch $out
-  ''
diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
new file mode 100644
index 000000000000..6ba33006ce64
--- /dev/null
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
@@ -0,0 +1,35 @@
+{
+  runCommand,
+  emacs,
+  git,
+}:
+
+runCommand "test-emacs-withPackages-wrapper"
+  {
+    nativeBuildInputs = [
+      (emacs.pkgs.withPackages (
+        epkgs: with epkgs; [
+          magit
+          flx-ido
+        ]
+      ))
+      git # needed by magit
+    ];
+    env = {
+      # emulate a default NixOS env where INFOPATH is set like this (not ending with a ":")
+      INFOPATH = "/fake-info-dir1:/fake-info-dir2";
+    };
+  }
+  ''
+    emacs --batch --eval="(require 'magit)"
+
+    emacs --batch --eval="(require 'flx-ido)"
+    # transitive dependencies should be made available
+    # https://github.com/NixOS/nixpkgs/issues/388829
+    emacs --batch --eval="(require 'flx)"
+
+    # test that https://debbugs.gnu.org/cgi/bugreport.cgi?bug=81105 is fixed or worked around
+    emacs --batch --eval='(progn (package-activate-all) (info "(magit)Top"))'
+
+    touch $out
+  ''
diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index ce8cd1d2b9ba..f98925d26ccb 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -496,7 +496,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkgs = lib.recurseIntoAttrs (emacsPackagesFor finalAttrs.finalPackage);
     tests = {
       inherit (nixosTests) emacs-daemon;
-      withPackages = callPackage ./build-support/wrapper-test.nix {
+      withPackages = callPackage ./build-support/wrapper-test {
         emacs = finalAttrs.finalPackage;
       };
     };
