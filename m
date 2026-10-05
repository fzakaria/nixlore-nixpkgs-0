From: "Sophie D" <commits@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs-wrapper: use correct shell when cross-compiling
Date: Mon, 05 Oct 2026 11:12:15 +0000
Message-ID: <570466.patch.99d754d43682@nixpkgs.nixlore.dev>
In-Reply-To: <570466@nixpkgs.nixlore.dev>
References: <570466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570466/commits/99d754d436828cfc0858f8b057bbab2df5fabb11
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs/build-support/wrapper.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
index 1f9fbb240c5a..310d41d7a031 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper.nix
@@ -35,6 +35,7 @@
   lndir,
   makeBinaryWrapper,
   runCommand,
+  runtimeShell,
 }:
 self:
 let
@@ -207,7 +208,7 @@ runCommand (lib.appendToName "with-packages" emacs).name
       rm -f "$out/bin/$progname"
 
       substitute ${./wrapper.sh} $out/bin/$progname \
-        --subst-var-by bash ${emacs.stdenv.shell} \
+        --subst-var-by bash ${runtimeShell} \
         --subst-var-by wrapperSiteLisp "$deps/share/emacs/site-lisp" \
         --subst-var-by wrapperSiteLispNative "$deps/share/emacs/native-lisp" \
         --subst-var-by wrapperBinDir "$deps/bin" \
@@ -234,7 +235,7 @@ runCommand (lib.appendToName "with-packages" emacs).name
 
 
       substitute ${./wrapper.sh} $out/Applications/Emacs.app/Contents/MacOS/Emacs \
-        --subst-var-by bash ${emacs.stdenv.shell} \
+        --subst-var-by bash ${runtimeShell} \
         --subst-var-by wrapperSiteLisp "$deps/share/emacs/site-lisp" \
         --subst-var-by wrapperSiteLispNative "$deps/share/emacs/native-lisp" \
         --subst-var-by wrapperBinDir "$deps/bin" \
