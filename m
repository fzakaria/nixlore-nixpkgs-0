From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] linuxPackages.kernelModuleHook: init
Date: Thu, 22 Oct 2026 08:09:11 +0000
Message-ID: <577224.patch.c8c6a5f4abd0@nixpkgs.nixlore.dev>
In-Reply-To: <577224@nixpkgs.nixlore.dev>
References: <577224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577224/commits/c8c6a5f4abd0e094acaf99818fb569365c91b876
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify the makeScopeWithSplicing' comment: It really ought to call
your function for each platform splice so it can just use those returned
values rather than requiring you to acquire them from some other package
set. But that's hard because that means each scope is actually several
scopes, which would already multiply with how many different pkgs* there
were just to cover the multiple platforms in a cross compiled nixpkgs,
and would multiply further with every nested scope. Ideally it could
just somehow memoize to flatten it all out to just one per
build/host/target platform group regardless.
---
 pkgs/top-level/kernel-module-hook.sh | 79 ++++++++++++++++++++++++++++
 pkgs/top-level/linux-kernels.nix     | 16 ++++++
 2 files changed, 95 insertions(+)
 create mode 100644 pkgs/top-level/kernel-module-hook.sh

diff --git a/pkgs/top-level/kernel-module-hook.sh b/pkgs/top-level/kernel-module-hook.sh
new file mode 100644
index 000000000000..2e9d714a0fbf
--- /dev/null
+++ b/pkgs/top-level/kernel-module-hook.sh
@@ -0,0 +1,79 @@
+kernelModuleBuildPhase() {
+    runHook preBuild
+    local buildCores=1
+
+    if [ "${enableParallelBuilding-1}" ]; then
+        buildCores="$NIX_BUILD_CORES"
+    fi
+
+    local flagsArray=(
+        "-j$buildCores"
+        @kernelModuleMakeFlags@
+        "KERNELRELEASE=@modDirVersion@"
+        "-C"
+        "@kernel_dev@/lib/modules/@modDirVersion@/build"
+    )
+    concatTo flagsArray makeFlags makeFlagsArray
+
+    local kbuildDirsArray=()
+    concatTo kbuildDirsArray kbuildDirectories kbuildDirectoriesArray
+    local kbuildDirsArgs=()
+    if [ ${#kbuildDirsArray[@]} -eq 0 ]; then
+        kbuildDirsArgs=("M=$(pwd)")
+    else
+        for dir in "${kbuildDirsArray[@]}"; do
+            kbuildDirsArgs+=("M=$(pwd)/$dir")
+        done
+    fi
+
+    for dirArg in "${kbuildDirsArgs[@]}"; do
+        echoCmd 'build flags' "$dirArg" "${flagsArray[@]}"
+        make modules "$dirArg" "${flagsArray[@]}"
+    done
+
+    runHook postBuild
+}
+
+kernelModuleInstallPhase() {
+    runHook preInstall
+    local buildCores=1
+
+    if [ "${enableParallelInstalling-1}" ]; then
+        buildCores="$NIX_BUILD_CORES"
+    fi
+
+    local flagsArray=(
+        "-j$buildCores"
+        @kernelModuleMakeFlags@
+        "KERNELRELEASE=@modDirVersion@"
+        "INSTALL_MOD_PATH=${!outputLib}"
+        "-C"
+        "@kernel_dev@/lib/modules/@modDirVersion@/build"
+    )
+    concatTo flagsArray makeFlags makeFlagsArray installFlags installFlagsArray
+
+    local kbuildDirsArray=()
+    concatTo kbuildDirsArray kbuildDirectories kbuildDirectoriesArray
+    local kbuildDirsArgs=()
+    if [ ${#kbuildDirsArray[@]} -eq 0 ]; then
+        kbuildDirsArgs=("M=$(pwd)")
+    else
+        for dir in "${kbuildDirsArray[@]}"; do
+            kbuildDirsArgs+=("M=$(pwd)/$dir")
+        done
+    fi
+
+    for dirArg in "${kbuildDirsArgs[@]}"; do
+        echoCmd 'install flags' "$dirArg" "${flagsArray[@]}"
+        make modules_install "$dirArg" "${flagsArray[@]}"
+    done
+
+    runHook postInstall
+}
+
+if [ -z "${dontUseKernelModuleBuild-}" ] && [ -z "${buildPhase-}" ]; then
+    buildPhase=kernelModuleBuildPhase
+fi
+if [ -z "${dontUseKernelModuleInstall-}" ] && [ -z "${installPhase-}" ]; then
+    installPhase=kernelModuleInstallPhase
+fi
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index a91b74e41b09..89787874185c 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -215,6 +215,22 @@ in
         inherit callPackage;
         kernel = kernel_;
 
+        kernelModuleHook = buildPackages.makeSetupHook {
+          name = "kernel-module-hook-${kernel.modDirVersion}";
+          # Splicing for this with something like
+          # makeScopeWithSplicing' is hard because packagesFor is
+          # supposed to take an arbitrary kernel build, so we don't
+          # really have an attribute to point
+          # generateSplicesForMkScope at. Really this is indicative of
+          # the broader design problem with makeScopeWithSplicing'
+          propagatedBuildInputs = map (p: p.__spliced.buildHost or p) kernel.moduleBuildDependencies;
+          substitutions = {
+            kernel_dev = kernel.dev;
+            inherit (kernel) modDirVersion;
+            kernelModuleMakeFlags = lib.escapeShellArgs kernelModuleMakeFlags;
+          };
+        } ./kernel-module-hook.sh;
+
         # vmlinux.h derived from this kernel's BTF, for BPF consumers such as
         # systemd's nsresourced/mountfsd.
         # This derivation requires CONFIG_DEBUG_INFO_BTF-built kernel (this is
