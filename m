From: =?utf-8?q?Edward_Tj=C3=B6rnhammar?= <ed@cflags.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linuxPackages.mft: init at 4.33.0
Date: Sun, 07 Sep 2025 06:24:29 +0000
Message-ID: <440834.patch.88298dc1c649@nixpkgs.nixlore.dev>
In-Reply-To: <440834@nixpkgs.nixlore.dev>
References: <440834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440834/commits/88298dc1c649e27911ec4e0b89a421d65d47c8b4
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/mft/default.nix | 53 ++++++++++++++++++++++++++
 pkgs/top-level/linux-kernels.nix       |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/os-specific/linux/mft/default.nix

diff --git a/pkgs/os-specific/linux/mft/default.nix b/pkgs/os-specific/linux/mft/default.nix
new file mode 100644
index 000000000000..740688af6d2d
--- /dev/null
+++ b/pkgs/os-specific/linux/mft/default.nix
@@ -0,0 +1,53 @@
+{
+  stdenv,
+  lib,
+  kernel,
+  mft-pkg
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mft";
+
+  inherit (mft-pkg) src version;
+
+  postUnpack = ''
+    mv mft-*-deb/SDEBS/kernel-mft-dkms*.deb .
+    rm -rf mft-*-deb/*
+    ar x kernel-mft-dkms*.deb
+    (cd mft-*-deb; tar xvf ../data.tar.xz --strip-components=4;cat Makefile;cd -)
+    ls -l $src
+  '';
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+  makeFlags = [
+    "KPVER=${kernel.modDirVersion}"
+    "KSRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+  ];
+  installPhase =
+    let
+      destDir = "$out/lib/modules/${kernel.modDirVersion}/mst";
+    in
+    ''
+      runHook preInstall
+
+      mkdir -p ${destDir}
+
+      mv ./mst_backward_compatibility/mst_pciconf/mst_pciconf.ko ${destDir}/.
+      xz -f ${destDir}/mst_pciconf.ko
+      mv ./mst_backward_compatibility/mst_pci/mst_pci.ko ${destDir}/.
+      xz -f ${destDir}/mst_pci.ko
+
+      runHook postInstall
+    '';
+
+  meta = {
+    homepage = "https://network.nvidia.com/products/adapter-software/firmware-tools";
+    description = "NVIDIA Firmware Tools, kernel package (mst_pci & mst_pciconf)";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ edwtjo ];
+    platforms = [
+      "x86_64-linux"
+    ];
+  };
+})
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 26829450d243..e0c1d43eeef7 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -460,6 +460,8 @@ in
 
         lttng-modules = callPackage ../os-specific/linux/lttng-modules { };
 
+        mft = callPackage ../os-specific/linux/mft { mft-pkg = pkgs.mft; };
+
         mstflint_access = callPackage ../os-specific/linux/mstflint_access { };
 
         broadcom_sta = callPackage ../os-specific/linux/broadcom-sta { };
