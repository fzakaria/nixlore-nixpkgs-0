From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] emacs: test withPackages adds bin/ of requested pkgs to exec-path
Date: Thu, 23 Jul 2026 02:26:21 +0000
Message-ID: <544747.patch.b8256c9a4f34@nixpkgs.nixlore.dev>
In-Reply-To: <544747@nixpkgs.nixlore.dev>
References: <544747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544747/commits/b8256c9a4f34adac7ebab2222e441866094eac22
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We also remove "with epkgs;" to make it clear that the cowsay is
pkgs.cowsay instead of epkgs.cowsay.
---
 .../build-support/wrapper-test/default.nix     | 18 +++++++++---------
 .../wrapper-test/with-packages.el              |  3 +++
 2 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
index f3eab9907be5..43425171f199 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
@@ -2,6 +2,7 @@
   runCommand,
   emacs,
   writeText,
+  cowsay,
 }:
 
 let
@@ -16,15 +17,14 @@ in
 runCommand "test-emacs-withPackages-wrapper"
   {
     nativeBuildInputs = [
-      (emacs.pkgs.withPackages (
-        epkgs: with epkgs; [
-          dash
-          flx-ido
-          (mkEpkg "with-packages" ./with-packages.el epkgs.melpaBuild)
-          (mkEpkg "early-default" ./early-default.el epkgs.melpaBuild)
-          (mkEpkg "default" ./default.el epkgs.melpaBuild)
-        ]
-      ))
+      (emacs.pkgs.withPackages (epkgs: [
+        epkgs.dash
+        epkgs.flx-ido
+        (mkEpkg "with-packages" ./with-packages.el epkgs.melpaBuild)
+        (mkEpkg "early-default" ./early-default.el epkgs.melpaBuild)
+        (mkEpkg "default" ./default.el epkgs.melpaBuild)
+        cowsay
+      ]))
     ];
     env = {
       # emulate a default NixOS env where INFOPATH is set like this (not ending with a ":")
diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
index bf2013bfcbf5..c323d64b26a1 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
@@ -34,6 +34,9 @@
 (ert-deftest with-packages-unwrapped-site-start-is-loaded ()
   (should (with-packages-unwrapped-site-start-is-loaded)))
 
+(ert-deftest with-packages-bin-dirs-of-requested-packages-are-added-to-exec-path ()
+  (should (executable-find "cowsay")))
+
 ;;;; Utils for non-batch tests
 
 (defmacro define-with-packages-non-batch-test-via-bound-and-true-p (test-name)
