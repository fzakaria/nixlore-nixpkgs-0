From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] buildKernelModule: init
Date: Mon, 15 Sep 2025 10:53:51 +0000
Message-ID: <443122.patch.13061d0c58bc@nixpkgs.nixlore.dev>
In-Reply-To: <443122@nixpkgs.nixlore.dev>
References: <443122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443122/commits/13061d0c58bc3b6954e336bc035611082f626358
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This build helper allows easy building of a kernel module.
In particular this automatically adds `kernel.version` to the derivation name,
which has been a standard practice. Doing this in every kernel module manually is
tedius and breaks update scripts.

This structure allows update scripts to easily update the version attribute.

Additionally it sets some default values (like adding kernel.moduleBuildDependencies).
---
 .../kernel/build-kernel-module.nix            | 35 +++++++++++++++++++
 pkgs/top-level/linux-kernels.nix              |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/build-support/kernel/build-kernel-module.nix

diff --git a/pkgs/build-support/kernel/build-kernel-module.nix b/pkgs/build-support/kernel/build-kernel-module.nix
new file mode 100644
index 000000000000..4accc4c502dc
--- /dev/null
+++ b/pkgs/build-support/kernel/build-kernel-module.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  callPackage,
+  pkg-config,
+  stdenv,
+  kernel,
+}@topLevelArgs:
+
+lib.extendMkDerivation {
+  constructDrv = stdenv.mkDerivation;
+
+  extendDrvArgs =
+    finalAttrs:
+    {
+      pname,
+      version,
+      nativeBuildInputs ? [ ],
+      kernel ? topLevelArgs.kernel,
+      hardeningDisable ? [ ],
+      enableParallelBuilding ? true,
+      ...
+    }@args:
+
+    {
+      name = "${pname}-${kernel.version}-${version}";
+      nativeBuildInputs = nativeBuildInputs ++ kernel.moduleBuildDependencies;
+
+      hardeningDisable = hardeningDisable ++ [ "pic" ];
+      inherit enableParallelBuilding;
+
+      meta = args.meta // {
+        platforms = args.meta.platforms or lib.platforms.linux;
+      };
+    };
+}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index d64f7f282c8e..525b58cdff33 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -349,6 +349,8 @@ in
         kernelModuleMakeFlags = self.kernel.commonMakeFlags ++ [
           "KBUILD_OUTPUT=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
         ];
+        buildKernelModule = callPackage ../build-support/kernel/build-kernel-module.nix { };
+
         # Obsolete aliases (these packages do not depend on the kernel).
         inherit (pkgs) odp-dpdk pktgen; # added 2018-05
         inherit (pkgs) bcc bpftrace; # added 2021-12
