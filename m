From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] linuxPackages.hailo8: init at 4.24.0
Date: Fri, 20 Nov 2026 23:59:18 +0000
Message-ID: <591081.patch.6f3b5534db9e@nixpkgs.nixlore.dev>
In-Reply-To: <591081@nixpkgs.nixlore.dev>
References: <591081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591081/commits/6f3b5534db9e37a625641d90d22d23f0e18d2844
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PCIe kernel driver for the Hailo 8 family of AI accelerators.
---
 pkgs/os-specific/linux/hailo8/default.nix | 58 +++++++++++++++++++++++
 pkgs/top-level/linux-kernels.nix          |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/os-specific/linux/hailo8/default.nix

diff --git a/pkgs/os-specific/linux/hailo8/default.nix b/pkgs/os-specific/linux/hailo8/default.nix
new file mode 100644
index 000000000000..f4a8b5438a2d
--- /dev/null
+++ b/pkgs/os-specific/linux/hailo8/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  kernel,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hailo8";
+  version = "4.24.0";
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "hailo-ai";
+    repo = "hailort-drivers";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2yEKd6n/qReRXGIGMp3LjE0hM32qvaqOiIFxhT5h+yQ=";
+  };
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  buildPhase = ''
+    runHook preBuild
+
+    make -C linux/pcie all \
+      KERNEL_DIR="${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D \
+      $(find linux/pcie/build -name hailo_pci.ko -print -quit) \
+      $out/lib/modules/${kernel.modDirVersion}/extra/hailo_pci.ko
+
+    runHook postInstall
+  '';
+
+
+  passthru.updateScript = nix-update-script {
+     # 4.x versions track hailo8, later versions track newer hardware
+    extraArgs = [ "--version-regex '^4\\..*$'" ];
+  };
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
index a9a8f547c23e..aea5c4a904d8 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -320,6 +320,8 @@ in
 
         gtp5g = callPackage ../os-specific/linux/gtp5g { };
 
+        hailo8 = callPackage ../os-specific/linux/hailo8 { };
+
         hyperv-daemons = callPackage ../os-specific/linux/hyperv-daemons { };
 
         iio-utils =
