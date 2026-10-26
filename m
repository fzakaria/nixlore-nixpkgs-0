From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3.tests.wasi: init
Date: Mon, 26 Oct 2026 08:09:48 +0000
Message-ID: <579118.patch.555863a60318@nixpkgs.nixlore.dev>
In-Reply-To: <579118@nixpkgs.nixlore.dev>
References: <579118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579118/commits/555863a60318ec87e5386e104cf3e511b9fee405
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-compile the interpreter and `tabulate` for WASI, and run them with `wasmtime`. The test sets `PYTHONPATH`, because `withPackages` makes wrapper scripts, and these cannot run on WASI.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk
---
 .../development/interpreters/python/tests.nix | 13 ++++++++++++
 .../python/tests/test_wasi/default.nix        | 21 +++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/interpreters/python/tests/test_wasi/default.nix

diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
index 7d28ccc1a6eb..0bc5379392d0 100644
--- a/pkgs/development/interpreters/python/tests.nix
+++ b/pkgs/development/interpreters/python/tests.nix
@@ -143,6 +143,19 @@ let
         interpreter = python;
       };
     }
+    //
+      lib.optionalAttrs
+        (
+          python.implementation == "cpython"
+          && python.pythonAtLeast "3.13"
+          && builtins.match "python3[0-9]+" (python.pythonAttr or "") != null
+          && stdenv.hostPlatform.isLinux
+        )
+        {
+          wasi = callPackage ./tests/test_wasi {
+            inherit (python) pythonAttr;
+          };
+        }
   );
 
   # Test editable package support
diff --git a/pkgs/development/interpreters/python/tests/test_wasi/default.nix b/pkgs/development/interpreters/python/tests/test_wasi/default.nix
new file mode 100644
index 000000000000..52fe29196757
--- /dev/null
+++ b/pkgs/development/interpreters/python/tests/test_wasi/default.nix
@@ -0,0 +1,21 @@
+# Cross-compile the interpreter and a pure Python package for WASI, and run them with wasmtime.
+# The wrapper scripts of the Python package set cannot run on WASI. Thus the test sets `PYTHONPATH`.
+{
+  pkgsCross,
+  runCommand,
+  wasmtime,
+  pythonAttr,
+}:
+
+let
+  python = pkgsCross.wasi32.${pythonAttr};
+  inherit (python.pkgs) tabulate;
+in
+runCommand "${python.name}-wasi-tabulate" { nativeBuildInputs = [ wasmtime ]; } ''
+  export HOME=$TMPDIR
+  wasmtime run --dir /nix/store \
+    --env PYTHONPATH=${tabulate}/${python.sitePackages} \
+    ${python.interpreter} -c 'from tabulate import tabulate; print(tabulate([["wasi", 1]]))' \
+    | tee $out
+  grep -q '^wasi  1$' $out
+''
