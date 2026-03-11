From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocmPackages.clr: add impureTest that runs openctl-cts test_basic
Date: Wed, 11 Mar 2026 18:37:50 +0000
Message-ID: <498984.patch.4f3546d64b63@nixpkgs.nixlore.dev>
In-Reply-To: <498984@nixpkgs.nixlore.dev>
References: <498984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498984/commits/4f3546d64b63daac7eb153d15a8baff7a46e4991
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replacement for AMD app samples opencl tests
---
 pkgs/development/rocm-modules/clr/default.nix |  6 +++-
 .../rocm-modules/clr/test-opencl-cts.nix      | 28 +++++++++++++++++++
 2 files changed, 33 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/rocm-modules/clr/test-opencl-cts.nix

diff --git a/pkgs/development/rocm-modules/clr/default.nix b/pkgs/development/rocm-modules/clr/default.nix
index 8b76a12d9351..8592f361199b 100644
--- a/pkgs/development/rocm-modules/clr/default.nix
+++ b/pkgs/development/rocm-modules/clr/default.nix
@@ -263,11 +263,15 @@ stdenv.mkDerivation (finalAttrs: {
     };
 
     impureTests = {
+      # bash $(nix-build -A rocmPackages.clr.impureTests.rocm-smi)
       rocm-smi = callPackage ./test-rocm-smi.nix {
         inherit rocm-smi;
         clr = finalAttrs.finalPackage;
       };
-      # TODO(@LunNova): add OpenCL test with opencl-cts
+      # Simple subset of opencl-cts test_basic
+      opencl-cts = callPackage ./test-opencl-cts.nix {
+        clr = finalAttrs.finalPackage;
+      };
       generic-arch = callPackage ./test-isa-compat.nix {
         clr = finalAttrs.finalPackage;
         name = "generic-arch";
diff --git a/pkgs/development/rocm-modules/clr/test-opencl-cts.nix b/pkgs/development/rocm-modules/clr/test-opencl-cts.nix
new file mode 100644
index 000000000000..77929531f900
--- /dev/null
+++ b/pkgs/development/rocm-modules/clr/test-opencl-cts.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  makeImpureTest,
+  opencl-cts,
+  clr,
+}:
+
+makeImpureTest {
+  name = "opencl-cts";
+  testedPackage = "rocmPackages.clr";
+
+  sandboxPaths = [
+    "/sys"
+    "/dev/dri"
+    "/dev/kfd"
+  ];
+
+  nativeBuildInputs = [ opencl-cts ];
+  OCL_ICD_VENDORS = "${clr.icd}/etc/OpenCL/vendors";
+
+  testScript = ''
+    test_basic arraycopy arrayreadwrite astype barrier vector_swizzle work_item_functions
+  '';
+
+  meta = {
+    teams = [ lib.teams.rocm ];
+  };
+}
