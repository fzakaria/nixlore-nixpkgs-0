From: "Victor Nova" <lostfreeman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dxgkrnl: init at 6.6.123.2
Date: Mon, 23 Mar 2026 15:46:10 +0000
Message-ID: <502687.patch.f75b6024c3ab@nixpkgs.nixlore.dev>
In-Reply-To: <502687@nixpkgs.nixlore.dev>
References: <502687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502687/commits/f75b6024c3ab6bd6700fc16d420406ce67c81de0
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out-of-tree kernel module for Hyper-V GPU paravirtualization (GPU-PV).
Built from Microsoft's WSL2-Linux-Kernel source with compatibility
patches from staralt/dxgkrnl-dkms that add GPU-PV VMBus channel GUIDs
and fix API changes for kernels >= 6.6.

The module exposes /dev/dxg, which is the userspace interface to the
host GPU via VMBus, enabling GPU compute (e.g., CUDA) in Hyper-V guests.

Co-Authored-By: Claude Sonnet 4.6 <noreply@anthropic.com>
---
 pkgs/os-specific/linux/dxgkrnl/default.nix | 99 ++++++++++++++++++++++
 pkgs/top-level/linux-kernels.nix           |  2 +
 2 files changed, 101 insertions(+)
 create mode 100644 pkgs/os-specific/linux/dxgkrnl/default.nix

diff --git a/pkgs/os-specific/linux/dxgkrnl/default.nix b/pkgs/os-specific/linux/dxgkrnl/default.nix
new file mode 100644
index 000000000000..433e30fee6a8
--- /dev/null
+++ b/pkgs/os-specific/linux/dxgkrnl/default.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  kernel,
+  kernelModuleMakeFlags,
+}:
+
+let
+  # WSL2 kernel source — contains the dxgkrnl driver under drivers/hv/dxgkrnl/
+  # Sparse checkout to avoid cloning the full ~1GB kernel repo.
+  wsl2KernelSrc = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "WSL2-Linux-Kernel";
+    rev = "a07f9ea8a99139913acbcc1c160b132cb2a49c81"; # linux-msft-wsl-6.6.y @ 6.6.123.2
+    sparseCheckout = [
+      "drivers/hv/dxgkrnl"
+      "include/uapi/misc/d3dkmthk.h"
+    ];
+    nonConeMode = true;
+    hash = "sha256-Km0MvRJ3RdoYlsL0XJSaRdBp/bRx/hE7Pbjr7uf+xxI=";
+  };
+
+  # Compatibility patches: adds GPU-PV VMBus channel GUIDs and fixes for
+  # host kernels >= 6.6 (eventfd_signal, get_task_comm, timer API changes).
+  patchSrc = fetchFromGitHub {
+    owner = "staralt";
+    repo = "dxgkrnl-dkms";
+    rev = "a7ce5afa85954e5fa308a17c9aa54d565f9ef453"; # v1.0
+    hash = "sha256-QUiU8BJMrEpT5z/xb1i189mV7ZI/7f4z/fnctSkl/yk=";
+  };
+
+  ksrc = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build/source";
+in
+stdenv.mkDerivation {
+  pname = "dxgkrnl";
+  version = "6.6.123.2-${kernel.version}";
+
+  src = wsl2KernelSrc;
+
+  hardeningDisable = [ "pic" ];
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  patches = [
+    "${patchSrc}/linux-msft-wsl-5.15.y/0001-Add-a-gpu-pv-support.patch"
+    "${patchSrc}/linux-msft-wsl-6.6.y/0002-Fix-eventfd_signal.patch"
+    "${patchSrc}/linux-msft-wsl-6.6.y/0003-Update-get_task_comm-function.patch"
+    "${patchSrc}/linux-msft-wsl-6.6.y/0004-Fix-timer-related-error.patch"
+    "${patchSrc}/linux-msft-wsl-6.6.y/0005-Fix-pointer-casting-error-in-dxgsyncfile.c.patch"
+  ];
+
+  postPatch = ''
+    # Flatten sources into a standalone build directory
+    mkdir -p $TMPDIR/build/include/uapi/misc
+    cp drivers/hv/dxgkrnl/*.c drivers/hv/dxgkrnl/*.h $TMPDIR/build/
+    cp include/uapi/misc/d3dkmthk.h $TMPDIR/build/include/uapi/misc/
+    cat > $TMPDIR/build/Makefile << 'MAKEFILE'
+    obj-m := dxgkrnl.o
+    dxgkrnl-y := dxgmodule.o hmgr.o misc.o dxgadapter.o ioctl.o dxgvmbus.o dxgprocess.o dxgsyncfile.o
+    EXTRA_CFLAGS += -I$(PWD)/include -D_MAIN_KERNEL_
+    EXTRA_CFLAGS += -I${ksrc}/include/linux
+    EXTRA_CFLAGS += -include ${ksrc}/include/linux/vmalloc.h
+    ccflags-y += $(EXTRA_CFLAGS)
+    MAKEFILE
+  '';
+
+  makeFlags = kernelModuleMakeFlags;
+
+  preBuild = ''
+    cd $TMPDIR/build
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    make -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build \
+      M=$(pwd) \
+      $makeFlags \
+      modules
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -D $TMPDIR/build/dxgkrnl.ko \
+      $out/lib/modules/${kernel.modDirVersion}/extra/dxgkrnl.ko
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Microsoft dxgkrnl - Hyper-V GPU paravirtualization (GPU-PV) kernel module";
+    homepage = "https://github.com/microsoft/WSL2-Linux-Kernel";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [
+      lostmsu
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 68824bbc5eb8..f68e75765370 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -387,6 +387,8 @@ in
 
         dpdk-kmods = callPackage ../os-specific/linux/dpdk-kmods { };
 
+        dxgkrnl = callPackage ../os-specific/linux/dxgkrnl { };
+
         ecapture = callPackage ../by-name/ec/ecapture/package.nix {
           withNonBTF = true;
           inherit kernel;
