From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] tests.overriding: add basic test for meta.problems.unsupportedPython
Date: Mon, 05 Oct 2026 20:51:06 +0000
Message-ID: <570621.patch.6c2d68e46241@nixpkgs.nixlore.dev>
In-Reply-To: <570621@nixpkgs.nixlore.dev>
References: <570621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621/commits/6c2d68e4624128b67305ccd7e845414a844f5dd8
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/overriding.nix | 57 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
index 5d354bedc9c0..2c3153503121 100644
--- a/pkgs/test/overriding.nix
+++ b/pkgs/test/overriding.nix
@@ -462,6 +462,34 @@ let
         };
       });
 
+      package-stub-disabled = pkgs.python3Packages.callPackage (
+        {
+          buildPythonPackage,
+          emptyDirectory,
+        }:
+        buildPythonPackage {
+          pname = "python-package-stub";
+          version = "0.1.0";
+          pyproject = true;
+          src = emptyDirectory;
+          disabled = true;
+        }
+      ) { };
+
+      package-stub-unsupportedPython = pkgs.python3Packages.callPackage (
+        {
+          buildPythonPackage,
+          emptyDirectory,
+        }:
+        buildPythonPackage {
+          pname = "python-package-stub";
+          version = "0.1.0";
+          pyproject = true;
+          src = emptyDirectory;
+          meta.problems.unsupportedPython = { };
+        }
+      ) { };
+
       applyOverridePythonAttrs =
         p:
         p.overridePythonAttrs (previousAttrs: {
@@ -485,6 +513,35 @@ let
         );
     in
     {
+      buildPythonPackage-unsupportedPython =
+        let
+          package-stub = package-stub-unsupportedPython;
+        in
+        {
+          expr = lib.mapAttrs (n: f: f package-stub.meta.problems.unsupportedPython) {
+            kind = problems: problems.kind;
+            message-non-empty = problems: lib.isString problems.message && problems.message != "";
+          };
+          expected = {
+            kind = "broken";
+            message-non-empty = true;
+          };
+        };
+      buildPythonPackage-disabled-to-unsupportedPython =
+        let
+          package-stub = package-stub-disabled;
+        in
+        {
+          expr = lib.mapAttrs (n: f: f package-stub.meta.problems.unsupportedPython) {
+            kind = problem: problem.kind;
+            message-non-empty = problem: lib.isString problem.message && problem.message != "";
+          };
+          expected = {
+            kind = "broken";
+            message-non-empty = true;
+          };
+        };
+
       buildPythonPackage-override-gccStdenv = {
         expr = package-stub-gcc.stdenv;
         expected = pkgs.gccStdenv;
