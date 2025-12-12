From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] buildPython*: preserve overrideStdenvCompat on subsequent overrides
Date: Fri, 12 Dec 2025 17:09:52 +0000
Message-ID: <470197.patch.d56c0d1775fc@nixpkgs.nixlore.dev>
In-Reply-To: <470197@nixpkgs.nixlore.dev>
References: <470197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470197/commits/d56c0d1775fc6e1a96497e194fa34626baf27bdd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed to support the deprecated method of overriding `stdenv`
via `overridePythonAttrs`.

(cherry picked from commit 553a6c3d3a181a57dc87b250643bac59317ae9fc)
---
 .../python/python-packages-base.nix           | 31 ++++++++++---------
 pkgs/test/overriding.nix                      |  7 +++++
 2 files changed, 24 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index b6203ae0a0b0..c513561ce6fb 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -45,20 +45,23 @@ let
 
   overrideStdenvCompat =
     f:
-    lib.mirrorFunctionArgs f (
-      args:
-      if !(lib.isFunction args) && (args ? stdenv) then
-        lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2511) ''
-          Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication` is deprecated. You should use their `.override` function instead, e.g:
-            buildPythonPackage.override { stdenv = customStdenv; } { }
-        '' (f.override { inherit (args) stdenv; } (removeAttrs args [ "stdenv" ]))
-      else
-        f args
-    )
-    // {
-      # Intentionally drop the effect of overrideStdenvCompat when calling `buildPython*.override`.
-      inherit (f) override;
-    };
+    lib.fix (
+      f':
+      lib.mirrorFunctionArgs f (
+        args:
+        if !(lib.isFunction args) && (args ? stdenv) then
+          lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2511) ''
+            Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication` is deprecated. You should use their `.override` function instead, e.g:
+              buildPythonPackage.override { stdenv = customStdenv; } { }
+          '' (f'.override { inherit (args) stdenv; } (removeAttrs args [ "stdenv" ]))
+        else
+          f args
+      )
+      // {
+        # Preserve the effect of overrideStdenvCompat when calling `buildPython*.override`.
+        override = lib.mirrorFunctionArgs f.override (newArgs: overrideStdenvCompat (f.override newArgs));
+      }
+    );
 
   mkPythonDerivation =
     if python.isPy3k then ./mk-python-derivation.nix else ./python2/mk-python-derivation.nix;
diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
index 35d38691aea1..262f33bc18a1 100644
--- a/pkgs/test/overriding.nix
+++ b/pkgs/test/overriding.nix
@@ -355,6 +355,13 @@ let
           })).stdenv;
         expected = pkgs.clangStdenv;
       };
+      overridePythonAttrs-override-clangStdenv-deprecated-nested = {
+        expr =
+          (package-stub-gcc.overridePythonAttrs {
+            stdenv = pkgs.clangStdenv;
+          }).stdenv;
+        expected = pkgs.clangStdenv;
+      };
 
       overridePythonAttrs = {
         expr = (applyOverridePythonAttrs package-stub).overridePythonAttrsFlag;
