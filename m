From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] generic-sycl-components: init at unstable-2025-08-04
Date: Wed, 29 Apr 2026 04:41:46 +0000
Message-ID: <514640.patch.b1b884f2b289@nixpkgs.nixlore.dev>
In-Reply-To: <514640@nixpkgs.nixlore.dev>
References: <514640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514640/commits/b1b884f2b28928829dfcd8193dedfec9ade79cb9
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ge/generic-sycl-components/package.nix    | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ge/generic-sycl-components/package.nix

diff --git a/pkgs/by-name/ge/generic-sycl-components/package.nix b/pkgs/by-name/ge/generic-sycl-components/package.nix
new file mode 100644
index 000000000000..9d82ba1d5da0
--- /dev/null
+++ b/pkgs/by-name/ge/generic-sycl-components/package.nix
@@ -0,0 +1,52 @@
+{
+  fetchFromGitHub,
+  intelLlvmStdenv,
+  cmake,
+  ninja,
+  lib,
+  # The GPU to tune for. Does not affect dependencies pulled in.
+  # Must be one of:
+  #  DEFAULT, INTEL_GPU, NVIDIA_GPU, AMD_GPU
+  gpuTuningTarget ? "DEFAULT",
+}:
+assert lib.assertOneOf "gpuTuningTarget" gpuTuningTarget [
+  "DEFAULT"
+  "INTEL_GPU"
+  "NVIDIA_GPU"
+  "AMD_GPU"
+];
+intelLlvmStdenv.mkDerivation (finalAttrs: {
+  pname = "generic-sycl-components";
+  version = "unstable-2025-08-04";
+
+  src = fetchFromGitHub {
+    owner = "uxlfoundation";
+    repo = "generic-sycl-components";
+    # There are currently no tagged releases, see this issue:
+    # https://github.com/uxlfoundation/generic-sycl-components/issues/16
+    rev = "99241128f64b700392e4cfdd047caada024bf7dd";
+    hash = "sha256-JIyWclCJVqrllP5zYFv8T9wurCLixAetLVzQYt27pGY=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  sourceRoot = "${finalAttrs.src.name}/onemath/sycl/blas";
+
+  cmakeFlags = [
+    (lib.cmakeFeature "TUNING_TARGET" gpuTuningTarget)
+  ];
+
+  meta = {
+    description = "SYCL-based BLAS kernels used as the generic BLAS backend for oneMath";
+    homepage = "https://github.com/uxlfoundation/generic-sycl-components";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kilyanni ];
+    platforms = lib.platforms.linux;
+  };
+})
