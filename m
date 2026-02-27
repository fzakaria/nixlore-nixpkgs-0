From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] linuxPackages.xrt: init
Date: Fri, 27 Feb 2026 19:00:16 +0000
Message-ID: <494907.patch.072a929336f5@nixpkgs.nixlore.dev>
In-Reply-To: <494907@nixpkgs.nixlore.dev>
References: <494907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494907/commits/072a929336f54967ca91ea34f5c4ba12732c4341
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/xrt/default.nix | 55 ++++++++++++++++++++++++++
 pkgs/top-level/linux-kernels.nix       |  4 ++
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/os-specific/linux/xrt/default.nix

diff --git a/pkgs/os-specific/linux/xrt/default.nix b/pkgs/os-specific/linux/xrt/default.nix
new file mode 100644
index 000000000000..414192994c8f
--- /dev/null
+++ b/pkgs/os-specific/linux/xrt/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  xrt,
+  kernel,
+}:
+
+stdenv.mkDerivation {
+  pname = "xrt";
+  version = "${kernel.version}-${xrt.version}";
+
+  src = xrt.dkms;
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  buildPhase = ''
+    runHook preBuild
+
+    pushd xrt-2.*/driver/xocl
+      make -j $NIX_BUILD_CORES
+    popd
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    pushd xrt-2.*/driver/xocl/mgmtpf
+      make -C $KERNEL_SRC M=$(pwd) INSTALL_MOD_PATH=$out modules_install
+      install -Dm644 99-xclmgmt.rules -t $out/lib/udev/rules.d
+    popd
+
+    pushd xrt-2.*/driver/xocl/userpf
+      make -C $KERNEL_SRC M=$(pwd) INSTALL_MOD_PATH=$out modules_install
+      install -Dm644 99-xocl.rules -t $out/lib/udev/rules.d
+    popd
+
+    runHook postInstall
+  '';
+
+  env.KERNEL_SRC = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
+
+  meta = {
+    description = "Kernel module for Xilinx Runtime";
+    longDescription = ''
+      Note that you don't have to install this module if
+      you are trying to get Ryzen AI (aka. XDNA2) working.
+      You only need `amdxdna` kernel module which should be
+      included in latest kernels.
+    '';
+    homepage = "https://xilinx.github.io/XRT";
+    inherit (xrt.meta) license maintainers platforms;
+  };
+}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 1c65a10f26ef..7261510a89f9 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -599,6 +599,10 @@ in
 
         xpadneo = callPackage ../os-specific/linux/xpadneo { };
 
+        xrt = callPackage ../os-specific/linux/xrt {
+          xrt = pkgs.xrt;
+        };
+
         yt6801 = callPackage ../os-specific/linux/yt6801 { };
 
         ithc = callPackage ../os-specific/linux/ithc { };
