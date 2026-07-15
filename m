From: "aoli-al" <aoli.al@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ipu7-drivers: init at 0-unstable-2026-08-12
Date: Wed, 15 Jul 2026 05:37:21 +0000
Message-ID: <542085.patch.5834faad7a54@nixpkgs.nixlore.dev>
In-Reply-To: <542085@nixpkgs.nixlore.dev>
References: <542085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542085/commits/5834faad7a545847d7148f2c600a75fb2707ca97
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out-of-tree IPU7 PSys kernel module. On kernels >= 6.17 the IPU7 core
and ISys ship in mainline (drivers/staging/media/ipu7) but PSys does
not, so upstream's Makefile builds only PSys and links it against the
in-tree core and ISys.

Co-Authored-By: Ao Li <aoli.al@hotmail.com>
Co-Authored-By: Atlas Yu <pseudoc@163.com>
---
 .../linux/ipu7-drivers/default.nix            | 49 +++++++++++++++++++
 pkgs/top-level/linux-kernels.nix              |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/os-specific/linux/ipu7-drivers/default.nix

diff --git a/pkgs/os-specific/linux/ipu7-drivers/default.nix b/pkgs/os-specific/linux/ipu7-drivers/default.nix
new file mode 100644
index 000000000000..e754db5fbd69
--- /dev/null
+++ b/pkgs/os-specific/linux/ipu7-drivers/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  kernel,
+  kernelModuleMakeFlags,
+}:
+
+stdenv.mkDerivation {
+  pname = "ipu7-drivers";
+  version = "0-unstable-2026-08-12";
+
+  src = fetchFromGitHub {
+    owner = "intel";
+    repo = "ipu7-drivers";
+    rev = "495acc90feb09d8008c0a6228fb8bb4c6415ca62";
+    hash = "sha256-a2hIJ4wMCHQeDb4gp+5pjLizJ/CCfA0JivVDWeqB4vY=";
+  };
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  makeFlags = kernelModuleMakeFlags ++ [
+    "KERNELRELEASE=${kernel.modDirVersion}"
+    "KERNEL_SRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+  ];
+
+  enableParallelBuilding = true;
+
+  preInstall = ''
+    substituteInPlace Makefile \
+      --replace-fail "INSTALL_MOD_DIR=" "INSTALL_MOD_PATH=$out INSTALL_MOD_DIR="
+  '';
+
+  installTargets = [
+    "modules_install"
+  ];
+
+  meta = {
+    homepage = "https://github.com/intel/ipu7-drivers";
+    description = "IPU7 kernel driver";
+    license = lib.licenses.gpl2Only;
+    maintainers = [
+      lib.maintainers.aoli-al
+      lib.maintainers.pseudocc
+    ];
+    platforms = [ "x86_64-linux" ];
+    broken = kernel.kernelOlder "6.12";
+  };
+}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 4d01ae53eb59..abc07458da6d 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -371,6 +371,8 @@ in
 
         ipu6-drivers = callPackage ../os-specific/linux/ipu6-drivers { };
 
+        ipu7-drivers = callPackage ../os-specific/linux/ipu7-drivers { };
+
         ivsc-driver = callPackage ../os-specific/linux/ivsc-driver { };
 
         ixgbevf = callPackage ../os-specific/linux/ixgbevf { };
