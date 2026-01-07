From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tests.eval: init python-overriding
Date: Wed, 07 Jan 2026 14:54:56 +0000
Message-ID: <477760.patch.0ad645e5ad16@nixpkgs.nixlore.dev>
In-Reply-To: <477760@nixpkgs.nixlore.dev>
References: <477760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477760/commits/0ad645e5ad1666eb4065aa358c36dc90cc1201e1
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restores the python deprecated stdenv override tests removed in
9667e939fa8d55fd49b360f15ffb73b45d116301 and adapts them to also
validate the emitted warning.
---
 pkgs/test/eval/python-overriding.nix | 109 +++++++++++++++++++++++++++
 1 file changed, 109 insertions(+)
 create mode 100644 pkgs/test/eval/python-overriding.nix

diff --git a/pkgs/test/eval/python-overriding.nix b/pkgs/test/eval/python-overriding.nix
new file mode 100644
index 000000000000..ce7e34941ca3
--- /dev/null
+++ b/pkgs/test/eval/python-overriding.nix
@@ -0,0 +1,109 @@
+{ pkgs, lib }:
+let
+  package-stub = pkgs.python3Packages.callPackage (
+    {
+      buildPythonPackage,
+      emptyDirectory,
+    }:
+    buildPythonPackage {
+      pname = "python-package-stub";
+      version = "0.1.0";
+      pyproject = true;
+      src = emptyDirectory;
+    }
+  ) { };
+
+  package-stub-gcc = pkgs.python3Packages.callPackage (
+    {
+      buildPythonPackage,
+      emptyDirectory,
+      gccStdenv,
+    }:
+    buildPythonPackage {
+      pname = "python-package-stub";
+      version = "0.1.0";
+      pyproject = true;
+      src = emptyDirectory;
+      stdenv = gccStdenv;
+    }
+  ) { };
+
+  package-stub-fp-args-gcc = pkgs.python3Packages.callPackage (
+    {
+      buildPythonPackage,
+      emptyDirectory,
+      gccStdenv,
+    }:
+    buildPythonPackage (_: {
+      pname = "python-package-stub";
+      version = "0.1.0";
+      pyproject = true;
+      src = emptyDirectory;
+      stdenv = gccStdenv;
+    })
+  ) { };
+
+  stdenvDeprecationWarningPattern =
+    lib.escapeRegex ''
+      evaluation warning: python-package-stub: Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication` is deprecated. You should use their `.override` function instead, e.g:
+                            buildPythonPackage.override { stdenv = customStdenv; } { }
+                          `stdenv` argument found at ${toString __curPos.file}:''
+    + "[0-9]+\n";
+
+  stdenvDeprecationWarning =
+    { stderrFile, ... }:
+    let
+      stderr = builtins.readFile stderrFile;
+      result = builtins.match stdenvDeprecationWarningPattern stderr;
+    in
+    lib.throwIf (result == null) "expected stdenv deprecation warning" true;
+in
+{
+  overridePythonAttrs-stdenv-correct = {
+    expr =
+      pkgs.clangStdenv == (package-stub.override (prev: {
+        buildPythonPackage = prev.buildPythonPackage.override {
+          stdenv = pkgs.clangStdenv;
+        };
+      })).stdenv;
+    stderr = "";
+  };
+
+  overridePythonAttrs-stdenv-deprecated = {
+    expr =
+      pkgs.clangStdenv == (package-stub.overridePythonAttrs (_: {
+        stdenv = pkgs.clangStdenv;
+      })).stdenv;
+    test = stdenvDeprecationWarning;
+  };
+
+  overridePythonAttrs-override-clangStdenv-deprecated-nested = {
+    expr =
+      pkgs.clangStdenv == (
+        (package-stub.overridePythonAttrs {
+          stdenv = pkgs.gccStdenv;
+        }).overridePythonAttrs
+        {
+          stdenv = pkgs.clangStdenv;
+        }
+      ).stdenv;
+    test =
+      { stderrFile, ... }:
+      let
+        stderr = builtins.readFile stderrFile;
+        pattern = stdenvDeprecationWarningPattern + stdenvDeprecationWarningPattern;
+        result = builtins.match pattern stderr;
+      in
+      lib.throwIf (result == null) "expected 2 stdenv deprecation warnings" true;
+  };
+
+  buildPythonPackage-stdenv-deprecated = {
+    expr = pkgs.gccStdenv == package-stub-gcc.stdenv;
+    test = stdenvDeprecationWarning;
+  };
+
+  buildPythonPackage-fp-args-stdenv-deprecated = {
+    expr = pkgs.gccStdenv == package-stub-fp-args-gcc.stdenv;
+    test = stdenvDeprecationWarning;
+  };
+}
