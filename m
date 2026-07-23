From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] emacs: load unwrapped site-start.el quietly in a wrapped Emacs
Date: Thu, 23 Jul 2026 02:26:23 +0000
Message-ID: <544747.patch.1af17f1be6fd@nixpkgs.nixlore.dev>
In-Reply-To: <544747@nixpkgs.nixlore.dev>
References: <544747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544747/commits/1af17f1be6fd812b7b5b0130c71627f2743fdca0
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unwrapped Emacs does not print a message when loading
site-start.el.  Previously, the wrapped Emacs did.  This patch makes
them consistent.

One way to see the difference is to run the following command with
unwrapped and wrapped Emacs, before and after this patch:

  emacs --batch --funcall=ignore

A regression test is also added.
---
 .../build-support/wrapper-test/with-packages.el    | 14 ++++++++++++++
 .../editors/emacs/build-support/wrapper.nix        |  8 +-------
 2 files changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
index 83c24057be47..4dc18f605787 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
@@ -106,6 +106,19 @@ Return t if the test passes.  Otherwise, return nil."
   with-packages-default-is-loaded
   with-packages-early-default-is-loaded-before-default)
 
+(defun with-packages-unwrapped-site-start-is-loaded-quietly ()
+  (and (with-packages-unwrapped-site-start-is-loaded)
+       (not (save-excursion
+              (with-current-buffer "*Messages*"
+                (goto-char (point-min))
+                (save-match-data
+                  (re-search-forward (rx line-start
+                                         "Loading"
+                                         (zero-or-more not-newline)
+                                         "site-start")
+                                     nil
+                                     t)))))))
+
 (defun with-packages-no-jit-native-comp ()
   "Test no JIT native-comp is triggered during non-batch tests.
 This is a regression test for URL `https://github.com/NixOS/nixpkgs/pull/538964'."
@@ -123,6 +136,7 @@ This is a regression test for URL `https://github.com/NixOS/nixpkgs/pull/538964'
   with-packages-early-default-is-loaded
   with-packages-default-is-loaded
   with-packages-early-default-is-loaded-before-default
+  with-packages-unwrapped-site-start-is-loaded-quietly
   with-packages-no-jit-native-comp)
 
 (provide 'with-packages)
diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
index 8a36c507afff..782fa7681974 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper.nix
@@ -167,16 +167,10 @@ runCommand (lib.appendToName "with-packages" emacs).name
           # Begin the new site-start.el by loading the original, which sets some
           # NixOS-specific paths. Paths are searched in the reverse of the order
           # they are specified in, so user and system profile paths are searched last.
-          #
-          # NOTE: Avoid displaying messages early at startup by binding
-          # inhibit-message to t. This would prevent the Emacs GUI from showing up
-          # prematurely. The messages would still be logged to the *Messages*
-          # buffer.
           rm -f $siteStart $siteStartByteCompiled $subdirs $subdirsByteCompiled
           cat >"$siteStart" <<EOF
           ;;; -*- lexical-binding: t -*-
-          (let ((inhibit-message t))
-            (load "$emacs/share/emacs/site-lisp/site-start"))
+          (load "$emacs/share/emacs/site-lisp/site-start" nil t)
           ;; "$out/share/emacs/site-lisp" is added to load-path in wrapper.sh
           ;; "$out/share/emacs/native-lisp" is added to native-comp-eln-load-path in wrapper.sh
           (add-to-list 'exec-path "$out/bin")
