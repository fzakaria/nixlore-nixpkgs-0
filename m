From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nvidia-cutlass-dsl-libs-base: don't add base_dsl to sys.path
Date: Wed, 14 Oct 2026 03:04:47 +0000
Message-ID: <573858.patch.48a4e47f71cd@nixpkgs.nixlore.dev>
In-Reply-To: <573858@nixpkgs.nixlore.dev>
References: <573858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573858/commits/48a4e47f71cdaa629e441df6376f0d68949704f4
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cutlass/base_dsl/compiler.py` appends its own directory to `sys.path`, a leftover from before `base_dsl` moved into
the `cutlass` package (NVIDIA/cutlass@8825e8b). Every module there is imported through the package, but the append
also makes them importable as top-level modules, so `base_dsl/torch.py` is found as `torch` when torch isn't
installed. `cutlass.operators` checks for torch with `importlib.util.find_spec("torch")`, so it then imports the
DSL's `torch.py`, which fails.

Remove the append with the commit of NVIDIA/cutlass#3743 (d29ad98f), vendored with `git format-patch` since it
isn't merged, and test that importing `cutlass` no longer makes `torch` findable.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../cutedsl-no-base-dsl-sys-path.patch        | 47 +++++++++++++++++++
 .../nvidia-cutlass-dsl-libs-base/default.nix  | 38 ++++++++++++++-
 2 files changed, 83 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/cutedsl-no-base-dsl-sys-path.patch

diff --git a/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/cutedsl-no-base-dsl-sys-path.patch b/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/cutedsl-no-base-dsl-sys-path.patch
new file mode 100644
index 000000000000..36d010ed9a98
--- /dev/null
+++ b/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/cutedsl-no-base-dsl-sys-path.patch
@@ -0,0 +1,47 @@
+From d29ad98fca812b8b25f87cc682dde5ea85ef8e2c Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Tue, 13 Oct 2026 20:11:19 -0700
+Subject: [PATCH] [CuTeDSL] Don't add base_dsl to sys.path
+
+base_dsl/compiler.py appends its own directory to sys.path. This dates from
+v4.0.0, when base_dsl was a top-level directory (python/CuTeDSL/base_dsl);
+since 8825e8b moved it into the cutlass package, every module there is
+imported through the package, and dynamic imports are package-qualified.
+
+The append now only makes base_dsl's modules importable as top-level
+modules too. In particular, without torch installed,
+importlib.util.find_spec("torch") finds base_dsl/torch.py, so packages that
+check for torch that way (e.g. cutlass.operators' is_torch_available()) go
+on to import the DSL's torch.py, which fails.
+
+Remove the append and the now-unused _SCRIPT_PATH.
+
+Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
+---
+ python/CuTeDSL/cutlass/base_dsl/compiler.py | 3 ---
+ 1 file changed, 3 deletions(-)
+
+diff --git a/python/CuTeDSL/cutlass/base_dsl/compiler.py b/python/CuTeDSL/cutlass/base_dsl/compiler.py
+index 62e447d..c65821e 100644
+--- a/python/CuTeDSL/cutlass/base_dsl/compiler.py
++++ b/python/CuTeDSL/cutlass/base_dsl/compiler.py
+@@ -30,7 +30,6 @@ from .common import DSLBaseError, DSLUserCodeError
+ from . import diagnostics as _diagnostics
+ from .utils.logger import log
+ from .env_manager import EnvironmentVarManager
+-_SCRIPT_PATH = os.path.dirname(os.path.abspath(__file__))
+ 
+ 
+ def _split_options(text: str) -> list:
+@@ -99,8 +98,6 @@ def _unbuffer_jit_c_stdout() -> None:
+         log().warning(f"could not unbuffer the JIT's C stdout: {e}")
+ 
+ 
+-sys.path.append(_SCRIPT_PATH)
+-
+ from .._mlir import ir
+ 
+ 
+-- 
+2.43.0
+
diff --git a/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix b/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix
index 6a9da432e017..5953c48ada14 100644
--- a/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix
+++ b/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix
@@ -5,6 +5,7 @@
   fetchPypi,
   python,
   cudaPackages,
+  runCommand,
 
   # nativeBuildInputs
   autoAddDriverRunpath,
@@ -107,7 +108,7 @@ let
     hash = hashes.core;
   };
 in
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "nvidia-cutlass-dsl-libs-base";
   inherit version;
   format = "wheel";
@@ -163,6 +164,16 @@ buildPythonPackage {
           "    nvidia_root = None" \
           "    nvidia_root = Path(\"$out/${python.sitePackages}/nvidia_cutlass_dsl\")"
     ''
+    # `base_dsl/compiler.py` appends its own directory to `sys.path`, making every `base_dsl` module importable as a
+    # top-level module: e.g., when torch isn't installed, `importlib.util.find_spec("torch")` finds `base_dsl/torch.py`,
+    # and importing it fails.
+    # cutedsl-no-base-dsl-sys-path.patch is the commit (d29ad98f) of https://github.com/NVIDIA/cutlass/pull/3743,
+    # generated with `git format-patch`; the wheel installs python/CuTeDSL/cutlass as dsl_packages/cutlass.
+    # TODO: Drop once the fix is in a release.
+    + ''
+      patch -p3 -d "$out/${python.sitePackages}/nvidia_cutlass_dsl/dsl_packages" \
+        -i ${./cutedsl-no-base-dsl-sys-path.patch}
+    ''
     # The wheels ship `cutlass` and `iket` nested under `nvidia_cutlass_dsl/dsl_packages/`, exposed
     # at the top level via `nvidia_cutlass_dsl_packages.pth`.
     # Python only processes `.pth` files in directories registered as site dirs by `site.py`, not in
@@ -182,6 +193,29 @@ buildPythonPackage {
   # No tests in the Pypi archive
   doCheck = false;
 
+  passthru.tests.no-top-level-base-dsl-modules =
+    runCommand "${finalAttrs.finalPackage.name}-no-top-level-base-dsl-modules"
+      {
+        nativeBuildInputs = [ (python.withPackages (_: [ finalAttrs.finalPackage ])) ];
+      }
+      ''
+        python3 - <<'EOF'
+        import importlib.util
+        import os
+        import sys
+
+        import cutlass.base_dsl.compiler
+
+        base_dsl = [p for p in sys.path if os.path.basename(p) == "base_dsl"]
+        assert not base_dsl, f"base_dsl is on sys.path: {base_dsl}"
+
+        # torch isn't a dependency, so it must not be found, in particular not as base_dsl/torch.py.
+        spec = importlib.util.find_spec("torch")
+        assert spec is None, f"found torch at {spec.origin}"
+        EOF
+        touch "$out"
+      '';
+
   meta = {
     description = "Bundled MLIR/CUDA runtime libraries and Python sources for the NVIDIA CUTLASS DSL";
     homepage = "https://github.com/NVIDIA/cutlass";
@@ -191,4 +225,4 @@ buildPythonPackage {
     maintainers = with lib.maintainers; [ GaetanLepage ];
     platforms = lib.platforms.linux;
   };
-}
+})
