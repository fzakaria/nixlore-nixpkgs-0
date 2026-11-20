From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] linuxPackages.hailo1x: init at 5.5.0
Date: Fri, 20 Nov 2026 23:59:20 +0000
Message-ID: <591081.patch.73f8962985cf@nixpkgs.nixlore.dev>
In-Reply-To: <591081@nixpkgs.nixlore.dev>
References: <591081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591081/commits/73f8962985cfb76a09062759d00ff1b04c0e6d40
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PCIe kernel driver for the Hailo 10/15 family of AI accelerators.
---
 pkgs/os-specific/linux/hailo1x/default.nix | 46 ++++++++++++++++++++++
 pkgs/top-level/linux-kernels.nix           |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/os-specific/linux/hailo1x/default.nix

diff --git a/pkgs/os-specific/linux/hailo1x/default.nix b/pkgs/os-specific/linux/hailo1x/default.nix
new file mode 100644
index 000000000000..c24b87cd1b15
--- /dev/null
+++ b/pkgs/os-specific/linux/hailo1x/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  kernel,
+  kernelModuleMakeFlags,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hailo1x";
+  version = "5.5.0";
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "hailo-ai";
+    repo = "hailort-drivers";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6G7mrxR/8SC5AV00NDvwc3fLBJiXn+68bUv+rFcJjdo=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "INSTALL_MOD_DIR=" "INSTALL_MOD_PATH=${placeholder "out"} INSTALL_MOD_DIR="
+  '';
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  makeFlags = kernelModuleMakeFlags ++ [
+    "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "pcie"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Hailo 10/15 PCIe driver";
+    homepage = "https://github.com/hailo-ai/hailort-drivers";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ hexa ];
+    mainProgram = "hailort-drivers";
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index aea5c4a904d8..d93b3ee61e3c 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -320,6 +320,8 @@ in
 
         gtp5g = callPackage ../os-specific/linux/gtp5g { };
 
+        hailo1x = callPackage ../os-specific/linux/hailo1x { };
+
         hailo8 = callPackage ../os-specific/linux/hailo8 { };
 
         hyperv-daemons = callPackage ../os-specific/linux/hyperv-daemons { };
