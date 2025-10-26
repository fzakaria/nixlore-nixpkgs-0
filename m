From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.overriding: buildPythonPackage: test `stdenv` customisation via `buildPythonPackage.override`
Date: Sun, 26 Oct 2025 08:15:02 +0000
Message-ID: <455462.c3448165963@nixpkgs.nixlore.dev>
In-Reply-To: <455462@nixpkgs.nixlore.dev>
References: <455462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455462#issuecomment-3448165963
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although I've approved, I would _ideally_ like to see these changes:
1. Use kebab-case names to for test cases
2. Simplify the test-case `expr`s
3. Add coverage for deprecated methods of overriding `stdenv`

```diff
diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
index a5acddde3fef..0dc85634eae4 100644
--- a/pkgs/test/overriding.nix
+++ b/pkgs/test/overriding.nix
@@ -300,14 +300,18 @@ let
         {
           buildPythonPackage,
           emptyDirectory,
+          extraAttrs,
         }:
-        buildPythonPackage {
-          pname = "package-stub";
-          version = "0.1.0";
-          pyproject = true;
-          src = emptyDirectory;
-        }
-      ) { };
+        buildPythonPackage (
+          {
+            pname = "package-stub";
+            version = "0.1.0";
+            pyproject = true;
+            src = emptyDirectory;
+          }
+          // extraAttrs
+        )
+      ) { extraAttrs = { }; };
 
       package-stub-gcc = package-stub.override (previousArgs: {
         buildPythonPackage = previousArgs.buildPythonPackage.override {
@@ -332,16 +336,36 @@ let
         });
     in
     {
-      buildPythonPackageOverrideStdenvGCC = {
-        expr = package-stub-gcc.stdenv.cc.cc.pname == pkgs.gccStdenv.cc.cc.pname;
+      buildPythonPackage-override-gccStdenv = {
+        expr = package-stub-gcc.stdenv == pkgs.gccStdenv;
         expected = true;
       };
-      buildPythonPackageOverrideStdenvClang = {
-        expr = package-stub-clang.stdenv.cc.cc.pname == pkgs.clangStdenv.cc.cc.pname;
+      buildPythonPackage-override-clangStdenv = {
+        expr = package-stub-clang.stdenv == pkgs.clangStdenv;
         expected = true;
       };
-      buildPythonPackageOverrideStdenvLibCXX = {
-        expr = package-stub-libcxx.stdenv.cc.libcxx.pname == pkgs.libcxxStdenv.cc.libcxx.pname;
+      buildPythonPackage-override-libcxxStdenv = {
+        expr = package-stub-libcxx.stdenv == pkgs.libcxxStdenv;
+        expected = true;
+      };
+      buildPythonPackage-override-clangStdenv-deprecated = {
+        expr =
+          let
+            p = package-stub.override {
+              extraAttrs.stdenv = pkgs.clangStdenv;
+            };
+          in
+          p.stdenv == pkgs.clangStdenv;
+        expected = true;
+      };
+      overridePythonAttrs-override-clangStdenv-deprecated = {
+        expr =
+          let
+            p = package-stub.overridePythonAttrs {
+              stdenv = pkgs.clangStdenv;
+            };
+          in
+          p.stdenv == pkgs.clangStdenv;
         expected = true;
       };
 
```

I also tried adding this test case:
```nix
overridePythonAttrs-override-clangStdenv-deprecated-nested = {
  expr =
    let
      p = package-stub-gcc.overridePythonAttrs {
        stdenv = pkgs.clangStdenv;
      };
    in
    p.stdenv == pkgs.clangStdenv;
  expected = true;
};
```

However, it fails because of:
> Intentionally drop the effect of overrideStdenvCompat when calling `buildPython*.override`.

In a separate PR, we'll need to find a better way to handle that scenario.
