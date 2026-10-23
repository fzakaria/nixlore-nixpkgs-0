From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/58] linuxPackages.kernelModuleInstallHook: add setup hook
Date: Fri, 23 Oct 2026 19:21:50 +0000
Message-ID: <578004.patch.19250af723a3@nixpkgs.nixlore.dev>
In-Reply-To: <578004@nixpkgs.nixlore.dev>
References: <578004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578004/commits/19250af723a3ff8431fc8258890ea372e5757761
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/packages/linux.section.md                 | 98 +++++++++++++++++++
 doc/redirects.json                            |  9 ++
 .../linux/kernel/module-install-hook.nix      | 23 +++++
 .../linux/kernel/module-install-hook.sh       | 52 ++++++++++
 pkgs/top-level/linux-kernels.nix              |  3 +
 5 files changed, 185 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/module-install-hook.nix
 create mode 100644 pkgs/os-specific/linux/kernel/module-install-hook.sh

diff --git a/doc/packages/linux.section.md b/doc/packages/linux.section.md
index 3b12b152c6a5..405eb2fe8e45 100644
--- a/doc/packages/linux.section.md
+++ b/doc/packages/linux.section.md
@@ -106,6 +106,104 @@ $ make -C $dev/lib/modules/*/build M=$(pwd)/drivers/net/ethernet/mellanox module
 
 :::
 
+## Out-of-tree kernel modules {#sec-linux-kernel-out-of-tree-modules}
+
+Kernel module packages in `linuxPackages` install their modules through the kernel's own `modules_install`.
+It strips, signs and compresses every module and emits the per-module certificate next to it.
+Manually copying `.ko` files leaves modules unsigned and without a certificate, which breaks machines that aggregate external module certificates.
+
+For module packages whose build system does not install the modules properly, use the `linuxPackages.kernelModuleInstallHook` setup hook.
+It installs the modules from the current build directory into `lib/modules/${kernel.modDirVersion}/updates`:
+
+```nix
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  kernel,
+  kernelModuleInstallHook,
+}:
+
+stdenv.mkDerivation {
+  pname = "bbswitch";
+  version = "unstable-2021-11-29";
+
+  src = fetchFromGitHub {
+    owner = "Bumblebee-Project";
+    repo = "bbswitch";
+    rev = "23891174a80ea79c7720bcc7048a5c2bfcde5cd9";
+    hash = "sha256-50v1Jxem5kaI1dHOKmgBbPLxI82QeYxiaRHhrHpWRzU=";
+  };
+
+  nativeBuildInputs = kernel.moduleBuildDependencies ++ [ kernelModuleInstallHook ];
+
+  kernelModuleInstallDir = "misc";
+}
+```
+
+The hook reads these derivation attributes:
+
+- `kernelModuleDirs` (list of strings, default: the build directory itself)
+
+  The kbuild directories (`M=`) to install, relative to the build directory.
+  Set this when the modules are built from a subdirectory, or when a package consists of several modules, e.g. `kernelModuleDirs = [ "ddcci" "ddcci-backlight" ];`.
+
+- `kernelModuleInstallDir` (string, default: `updates`)
+
+  Passed to kbuild as `INSTALL_MOD_DIR`, the directory below `lib/modules/${kernel.modDirVersion}/` into which the modules are installed.
+
+- `kernelModuleSkipMissingDirs` (boolean, default: `false`)
+
+  Skip `kernelModuleDirs` entries that do not exist instead of failing the build.
+  Useful when the set of modules differs between releases of the source.
+
+- `dontInstallKernelModules` (boolean, default: `false`)
+
+  Do not replace the default `installPhase`.
+  Set this when the derivation needs the standard `make install` or its own `installPhase`, and call the `installKernelModules` function manually instead, e.g. from `postInstall`.
+
+:::{.example #ex-out-of-tree-module-multiple-dirs}
+
+# Installing multiple kernel modules from subdirectories
+
+```nix
+stdenv.mkDerivation {
+  nativeBuildInputs = kernel.moduleBuildDependencies ++ [ kernelModuleInstallHook ];
+
+  kernelModuleDirs = [
+    "vmblock-only"
+    "vmmon-only"
+    "vmnet-only"
+  ];
+  kernelModuleInstallDir = "misc";
+  kernelModuleSkipMissingDirs = true;
+}
+```
+
+:::
+
+:::{.example #ex-out-of-tree-module-manual-call}
+
+# Installing a kernel module alongside `make install`
+
+Derivations that keep the standard install phase for their userspace parts call the `installKernelModules` function manually.
+Do not call `installKernelModulesPhase` from a hook such as `postInstall`: it runs the `preInstall` and `postInstall` hooks and would recurse.
+
+```nix
+stdenv.mkDerivation {
+  nativeBuildInputs = kernel.moduleBuildDependencies ++ [ kernelModuleInstallHook ];
+
+  dontInstallKernelModules = true;
+  kernelModuleDirs = [ "build/driver" ];
+
+  postInstall = ''
+    installKernelModules
+  '';
+}
+```
+
+:::
+
 ## Maintainer information {#sec-linux-kernel-maintainer-information}
 
 ### Updating kernels {#sec-linux-updates}
diff --git a/doc/redirects.json b/doc/redirects.json
index 817904ebb262..060604ba655d 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -4863,6 +4863,15 @@
   "sec-linux-kernel-developing-modules": [
     "index.html#sec-linux-kernel-developing-modules"
   ],
+  "sec-linux-kernel-out-of-tree-modules": [
+    "index.html#sec-linux-kernel-out-of-tree-modules"
+  ],
+  "ex-out-of-tree-module-multiple-dirs": [
+    "index.html#ex-out-of-tree-module-multiple-dirs"
+  ],
+  "ex-out-of-tree-module-manual-call": [
+    "index.html#ex-out-of-tree-module-manual-call"
+  ],
   "sec-linux-new-kernels": [
     "index.html#sec-linux-new-kernels"
   ],
diff --git a/pkgs/os-specific/linux/kernel/module-install-hook.nix b/pkgs/os-specific/linux/kernel/module-install-hook.nix
new file mode 100644
index 000000000000..e9a6050e9d09
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/module-install-hook.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  kernel,
+  kernelModuleMakeFlags,
+  makeSetupHook,
+}:
+
+makeSetupHook {
+  name = "kernel-module-install-hook-${kernel.version}";
+  substitutions = {
+    kernelBuildDir = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
+    # One shell-quoted array element per line, substituted directly into the
+    # flags array literal in the hook script. Unlike a space-joined string
+    # this keeps flags intact even if they contain literal spaces, and the
+    # single quotes keep make syntax like kbuild's `$(space)` unexpanded
+    # until make sees it.
+    moduleInstallFlags = lib.concatMapStringsSep "\n" lib.escapeShellArg kernelModuleMakeFlags;
+  };
+  meta = {
+    description = "Setup hook that installs out-of-tree kernel modules via the kernel's modules_install, so they are stripped, signed and compressed by the kernel build system";
+    platforms = lib.platforms.linux;
+  };
+} ./module-install-hook.sh
diff --git a/pkgs/os-specific/linux/kernel/module-install-hook.sh b/pkgs/os-specific/linux/kernel/module-install-hook.sh
new file mode 100644
index 000000000000..f727036117ab
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/module-install-hook.sh
@@ -0,0 +1,52 @@
+# shellcheck shell=bash
+
+installKernelModules() {
+  local -a dirs=()
+  concatTo dirs kernelModuleDirs
+  if [ ${#dirs[@]} -eq 0 ]; then
+    dirs=(.)
+  fi
+
+  # One shell-quoted element per line, generated by makeSetupHook from
+  # kernelModuleMakeFlags. The single quotes keep make syntax such as
+  # kbuild's `$(space)` unexpanded until make expands it.
+
+  # shellcheck disable=SC2154
+  local -a flags=(
+    @moduleInstallFlags@
+    "INSTALL_MOD_PATH=$out"
+    "INSTALL_MOD_DIR=${kernelModuleInstallDir:-updates}"
+    "DEPMOD=true"
+  )
+
+  local dir modDir
+  for dir in "${dirs[@]}"; do
+    if [ ! -d "$dir" ]; then
+      if [ "${kernelModuleSkipMissingDirs-}" != 1 ]; then
+        echo "installKernelModules: '$dir' does not exist (set kernelModuleSkipMissingDirs=1 to skip missing directories)" >&2
+        return 1
+      fi
+      echo "installKernelModules: skipping '$dir': no such directory" >&2
+      continue
+    fi
+    if [ "$dir" = "." ]; then
+      modDir=$PWD
+    else
+      modDir=$PWD/$dir
+    fi
+    echo "installKernelModules: installing modules from $modDir"
+    make -C '@kernelBuildDir@' "M=$modDir" "${flags[@]}" modules_install
+  done
+}
+
+installKernelModulesPhase() {
+  echo "Executing installKernelModulesPhase"
+
+  runHook preInstall
+  installKernelModules
+  runHook postInstall
+}
+
+if [ -z "${dontInstallKernelModules-}" ] && [ -z "${installPhase-}" ]; then
+    installPhase=installKernelModulesPhase
+fi
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index a91b74e41b09..189060d8d518 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -242,6 +242,9 @@ in
           "DEPMOD=true"
           "INSTALL_MOD_STRIP=1"
         ];
+        kernelModuleInstallHook = callPackage ../os-specific/linux/kernel/module-install-hook.nix {
+          inherit kernel kernelModuleMakeFlags;
+        };
         # Obsolete aliases (these packages do not depend on the kernel).
         inherit (pkgs) odp-dpdk pktgen; # added 2018-05
         inherit (pkgs) bcc bpftrace; # added 2021-12
