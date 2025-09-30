From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] emacsPackages.cask: let cask use its own native compiled results
Date: Tue, 30 Sep 2025 19:00:56 +0000
Message-ID: <447561.patch.d912ecbe2286@nixpkgs.nixlore.dev>
In-Reply-To: <447561@nixpkgs.nixlore.dev>
References: <447561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447561/commits/d912ecbe2286704f91173e98dccd2cca66b33a79
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d9734a731a16f59f44877de378008e4f17ea7f98)
---
 .../manual-packages/cask/package.nix               | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
index 27a93c3fb898..17b3cabb837d 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
@@ -31,7 +31,9 @@ melpaBuild (
   let
     nixpkgDependencies = getAllDependenciesOfPkg finalAttrs.finalPackage;
     loadPaths = builtins.concatStringsSep " " (map formatLoadPath nixpkgDependencies);
-    nativeLoadPaths = builtins.concatStringsSep " " (map formatNativeLoadPath nixpkgDependencies);
+    nativeLoadPaths = builtins.concatStringsSep " " (
+      map formatNativeLoadPath (nixpkgDependencies ++ [ (placeholder "out") ])
+    );
     emacsBuiltinDeps = [
       "cl-lib"
       "eieio"
@@ -56,9 +58,7 @@ melpaBuild (
       # Uses LISPDIR substitution var
       ./0000-cask-lispdir.diff
       # Use Nix provided dependencies instead of letting Cask bootstrap itself
-      (replaceVars ./0001-cask-bootstrap.diff {
-        inherit depsMod loadPaths nativeLoadPaths;
-      })
+      ./0001-cask-bootstrap.diff
     ];
 
     packageRequires = [
@@ -78,6 +78,12 @@ melpaBuild (
       # use melpaVersion so that it works for unstable releases too
       substituteInPlace bin/cask \
         --replace-fail @lispdir@ $out/share/emacs/site-lisp/elpa/$ename-$melpaVersion
+
+      # using `replaceVars` results in wrong result of `placeholder "out"`
+      substituteInPlace cask-bootstrap.el \
+        --replace-fail @depsMod@ '${depsMod}' \
+        --replace-fail @loadPaths@ '${loadPaths}' \
+        --replace-fail @nativeLoadPaths@ '${nativeLoadPaths}'
     '';
 
     postInstall = ''
