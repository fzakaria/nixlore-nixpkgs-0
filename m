From: "Frederic Ruget" <fred@atlant.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pybase91: init at 0.3.2
Date: Sat, 28 Mar 2026 22:48:57 +0000
Message-ID: <504526.patch.201e2f3d10ab@nixpkgs.nixlore.dev>
In-Reply-To: <504526@nixpkgs.nixlore.dev>
References: <504526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504526/commits/201e2f3d10ab0aeda41a984f12afec2350c46a23
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/douzebis/base91

Python bindings (PyO3) to base91-rs, the Rust library behind the base91
command: one-shot encode/decode and streaming Encoder/Decoder classes
for Joachim Henke's basE91 format.

It is built from base91's source and vendored crates (inherit version,
src and cargoDeps), so one nix-update of base91 moves both, with maturin
(rustPlatform.maturinBuildHook) in the rust/base91 crate.  The check
phase runs the package's Python tests and imports the extension.  As no
package uses the library yet, passthru.tests.matches-cli checks that it
encodes exactly as the base91 command, and decodes back.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/pybase91/default.nix       | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/pybase91/default.nix

diff --git a/pkgs/development/python-modules/pybase91/default.nix b/pkgs/development/python-modules/pybase91/default.nix
new file mode 100644
index 000000000000..3e4d59635eb0
--- /dev/null
+++ b/pkgs/development/python-modules/pybase91/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  base91,
+  rustPlatform,
+  pytestCheckHook,
+
+  # passthru
+  python,
+  runCommand,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pybase91";
+  __structuredAttrs = true;
+  # The same source and vendored crates as the base91 command-line tool:
+  # updating base91 updates both.
+  inherit (base91) version src cargoDeps;
+  pyproject = true;
+
+  cargoRoot = "rust";
+  buildAndTestSubdir = "rust/base91";
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+  enabledTestPaths = [ "rust/base91/python-tests" ];
+
+  pythonImportsCheck = [ "pybase91" ];
+
+  # A minimal test program, as nixpkgs has no package using this library:
+  # the bindings must encode exactly as the base91 command, and decode back.
+  passthru.tests.matches-cli =
+    runCommand "pybase91-matches-cli"
+      {
+        nativeBuildInputs = [
+          base91
+          (python.withPackages (_: [ finalAttrs.finalPackage ]))
+        ];
+      }
+      ''
+        python3 - <<'EOF'
+        import subprocess
+        import pybase91
+
+        data = bytes(range(256)) * 41 + b"basE91"
+        encoded = subprocess.run(
+            ["b91enc"], input=data, capture_output=True, check=True
+        ).stdout
+        assert pybase91.encode(data) == encoded
+        assert pybase91.decode(encoded) == data
+        EOF
+        touch $out
+      '';
+
+  meta = {
+    description = "Python bindings to base91-rs, a basE91 encoder and decoder";
+    homepage = "https://github.com/douzebis/base91";
+    changelog = "https://github.com/douzebis/base91/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ douzebis ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aa0726fd3d55..d55d791c28f6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14568,6 +14568,8 @@ self: super: with self; {
 
   pybase64 = callPackage ../development/python-modules/pybase64 { };
 
+  pybase91 = callPackage ../development/python-modules/pybase91 { };
+
   pybbox = callPackage ../development/python-modules/pybbox { };
 
   pybcj = callPackage ../development/python-modules/pybcj { };
