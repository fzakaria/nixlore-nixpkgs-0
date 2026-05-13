From: "Robbie Buxton" <138501839+rbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] python3Packages.triton: hardcode CC for runtime JIT compilation
Date: Wed, 13 May 2026 21:23:46 +0000
Message-ID: <519925.patch.7cea6e1e70fc@nixpkgs.nixlore.dev>
In-Reply-To: <519925@nixpkgs.nixlore.dev>
References: <519925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519925/commits/7cea6e1e70fc725c894af656d638140c9854a29e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Triton JIT-compiles cuda_utils.c at runtime using whatever `cc`/`gcc`
is on PATH. In environments without a compiler in PATH (e.g. deployed
Nix environments), this fails with linker errors (cannot find crti.o,
-lc, -lgcc_s).

Hardcode the Nix cc-wrapper path as the default fallback for the CC
lookup in build.py, matching the pattern already used in the test's
axpy-cuda derivation.

Assisted-by: Claude Code (claude-opus-4-6)

Originally submitted at https://github.com/NixOS/nixpkgs/pull/526003
---
 pkgs/development/python-modules/triton/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
index 747f2baae44e..ee789827b3e9 100644
--- a/pkgs/development/python-modules/triton/default.nix
+++ b/pkgs/development/python-modules/triton/default.nix
@@ -99,6 +99,17 @@ buildPythonPackage (finalAttrs: {
         --replace-fail "include(GoogleTest)" "find_package(GTest REQUIRED)"
     ''
 
+    # Hardcode the CC path so Triton's runtime JIT compilation doesn't break
+    # in environments without a compiler in PATH.
+    + ''
+      substituteInPlace python/triton/runtime/build.py \
+        --replace-fail \
+          'cc = os.environ.get("CC")' \
+          'cc = os.environ.get("CC", "${
+            lib.getExe' (if cudaSupport then cudaPackages.backendStdenv.cc else stdenv.cc) "cc"
+          }")'
+    ''
+
     # triton will try dlopening libcublas.so at runtime
     + lib.optionalString cudaSupport ''
       substituteInPlace third_party/nvidia/include/cublas_instance.h \
