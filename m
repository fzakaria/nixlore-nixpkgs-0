From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/31] emacs: refactor withPackages test to make mkEpkg easier to extend
Date: Mon, 28 Sep 2026 02:02:48 +0000
Message-ID: <567720.patch.fe9168243017@nixpkgs.nixlore.dev>
In-Reply-To: <567720@nixpkgs.nixlore.dev>
References: <567720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567720/commits/fe9168243017a67c1a67132ca2916fa8cbd9dc4a
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/wrapper-test/default.nix    | 25 +++++++++++++------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
index e1e989acf06c..a51a2ae23a31 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
@@ -3,14 +3,22 @@
   emacs,
   hello,
   replaceVars,
+  lib,
 }:
 
 let
   mkEpkg =
-    pname: src: melpaBuild:
+    {
+      pname,
+      version ? "0.1.0", # a dummy value
+      src ? lib.path.append ./. "${pname}.el",
+    }:
+
+    {
+      melpaBuild,
+    }:
     melpaBuild {
-      inherit pname src;
-      version = "0.1.0"; # a dummy value
+      inherit pname version src;
       turnCompilationWarningToError = true;
     };
 in
@@ -20,11 +28,12 @@ runCommand "test-emacs-withPackages-wrapper"
       (emacs.pkgs.withPackages (epkgs: [
         epkgs.dash
         epkgs.flx-ido
-        (mkEpkg "with-packages" (replaceVars ./with-packages.el {
-          inherit (builtins) storeDir;
-        }) epkgs.melpaBuild)
-        (mkEpkg "early-default" ./early-default.el epkgs.melpaBuild)
-        (mkEpkg "default" ./default.el epkgs.melpaBuild)
+        (epkgs.callPackage (mkEpkg {
+          pname = "with-packages";
+          src = replaceVars ./with-packages.el { inherit (builtins) storeDir; };
+        }) { })
+        (epkgs.callPackage (mkEpkg { pname = "early-default"; }) { })
+        (epkgs.callPackage (mkEpkg { pname = "default"; }) { })
         hello
         (epkgs.treesit-grammars.with-grammars (ps: [ ps.tree-sitter-nix ]))
       ]))
