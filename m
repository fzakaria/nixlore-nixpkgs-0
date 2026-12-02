From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cuda: select compatible drivers at first lookup
Date: Wed, 02 Dec 2026 22:09:30 +0000
Message-ID: <596826.patch.e2f94761f8d2@nixpkgs.nixlore.dev>
In-Reply-To: <596826@nixpkgs.nixlore.dev>
References: <596826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596826/commits/e2f94761f8d20703d38ef33aad02d60b8381b8b7
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bind CUDA redistributables, static CUDART and the Python loaders to their toolkit. Attach the namespace auditor to participating executables. This lets the same packages use an eligible compatibility library or the host driver without a host-specific configuration switch.

Assisted-by: Codex
---
 doc/languages-frameworks/cuda.section.md      |   8 +
 pkgs/by-name/ad/addDriverRunpath/package.nix  |  15 +-
 pkgs/by-name/on/onnxruntime/package.nix       |   5 -
 pkgs/development/cuda-modules/README.md       |  51 ++---
 .../cuda-modules/buildRedist/default.nix      |  24 ++-
 .../cuda-modules/driver-compatibility.md      |  36 ++++
 .../auto-add-cuda-compat-runpath.sh           |  54 +++---
 .../autoAddCudaCompatRunpath/package.nix      |  54 ++++--
 .../cuda-modules/packages/cuco.nix            |   8 +-
 .../packages/cudaDriverSelector/elf/fixup.py  | 174 ++++++++++++++++++
 .../cuda-modules/packages/cuda_compat.nix     |   7 -
 .../cuda-modules/packages/cuda_cudart.nix     |  97 +++++-----
 .../packages/cuda_nvcc/gpu-check.nix          |   2 +-
 .../cuda-modules/packages/cutlass.nix         |   8 +-
 .../cuda-modules/packages/cuvs/package.nix    |   8 +-
 .../cuda-modules/packages/mathdx.nix          |   2 +-
 .../cuda-modules/packages/nvcomp/package.nix  |   2 +-
 .../pythonDriverLookup/load-driver.py         |  21 +++
 .../packages/pythonDriverLookup/package.nix   |  36 ++++
 .../cuda-modules/packages/raft.nix            |   8 +-
 .../development/cuda-modules/packages/rmm.nix |   8 +-
 .../tests/driver-selection/auditor.rs         |  68 +++++++
 .../packages/tests/driver-selection/check.sh  | 119 ++++++++++++
 .../tests/driver-selection/consumer.rs        |  37 ++++
 .../packages/tests/driver-selection/dl.rs     |  42 +++++
 .../tests/driver-selection/forward.rs         |  12 ++
 .../tests/driver-selection/package.nix        | 173 +++++++++++++++++
 .../packages/tests/driver-selection/panic.rs  |   9 +
 .../packages/tests/driver-selection/probe.rs  |  58 ++++++
 .../tests/driver-selection/provider.rs        |  64 +++++++
 .../tests/driver-selection/retained_path.rs   |  20 ++
 .../python-modules/cuda-bindings/13_4.nix     |   1 -
 .../python-modules/cuda-bindings/13_5.nix     |   1 -
 .../python-modules/cuda-bindings/default.nix  |  30 +--
 .../cuda-bindings/driver-wrap.rs              |  62 +++++++
 .../patch-nvidia-libs-paths_13_4.patch        |  26 +--
 .../patch-nvidia-libs-paths_13_5.patch        |  26 +--
 .../python-modules/cuda-tile/default.nix      |  19 +-
 .../python-modules/numba-cuda/default.nix     |  19 +-
 .../numba-cuda/nvidia-libs-paths.patch        |  15 ++
 .../python-modules/numba/default.nix          |  13 +-
 .../numba/nvidia-libs-paths.patch             |  18 +-
 .../python-modules/torch/source/default.nix   |   3 -
 .../python-modules/vllm/default.nix           |   5 -
 pkgs/top-level/config.nix                     |  11 --
 45 files changed, 1154 insertions(+), 325 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/driver-compatibility.md
 create mode 100644 pkgs/development/cuda-modules/packages/cudaDriverSelector/elf/fixup.py
 create mode 100644 pkgs/development/cuda-modules/packages/pythonDriverLookup/load-driver.py
 create mode 100644 pkgs/development/cuda-modules/packages/pythonDriverLookup/package.nix
 create mode 100644 pkgs/development/cuda-modules/packages/tests/driver-selection/auditor.rs
 create mode 100644 pkgs/development/cuda-modules/packages/tests/driver-selection/check.sh
 create mode 100644 pkgs/development/cuda-modules/packages/tests/driver-selection/consumer.rs
 create mode 100644 pkgs/development/cuda-modules/packages/tests/driver-selection/dl.rs
 create mode 100644 pkgs/development/cuda-modules/packages/tests/driver-selection/forward.rs
 create mode 100644 pkgs/development/cuda-modules/packages/tests/driver-selection/package.nix
 create mode 100644 pkgs/development/cuda-modules/packages/tests/driver-selection/panic.rs
 create mode 100644 pkgs/development/cuda-modules/packages/tests/driver-selection/probe.rs
 create mode 100644 pkgs/development/cuda-modules/packages/tests/driver-selection/provider.rs
 create mode 100644 pkgs/development/cuda-modules/packages/tests/driver-selection/retained_path.rs
 create mode 100644 pkgs/development/python-modules/cuda-bindings/driver-wrap.rs

diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
index 36a8ba5d6926..3cb4154d4030 100644
--- a/doc/languages-frameworks/cuda.section.md
+++ b/doc/languages-frameworks/cuda.section.md
@@ -47,6 +47,14 @@ Certain CUDA capabilities are not targeted by default, including capabilities be
 
 The `cudaForwardCompat` boolean configuration option determines whether PTX support for future hardware is enabled.
 
+### Running against the host driver {#cuda-host-driver}
+
+On x86-64 and AArch64 Linux with glibc, packaged CUDA libraries can use NVIDIA's user-space `libcuda.so.1` and matching compiler libraries from `cudaPackages.cuda_compat` when the toolkit provides a supported archive. The host supplies the kernel driver. Selection happens at runtime without an option or a launch wrapper.
+
+When a packaged CUDA library first opens `libcuda.so.1` inside a stock host process, it can select its toolkit's forward-compatibility library if its release is newer and NVIDIA lists the host kernel branch. This includes plugins that link the packaged CUDA runtime statically. Executables built with the normal `cuda_cudart` development input consider the newest eligible `libcuda` from all participating CUDA outputs already loaded. This also covers a direct ELF dependency on the Driver API. Further lookups by that name reuse the library while it remains loaded in the same namespace.
+
+The host must expose the GPU to the process. NVIDIA restricts forward compatibility to supported hardware. A stock process loading a plugin linked directly to `libcuda.so.1` resolves that dependency before the plugin runs. A stock library making its own `dlopen` also follows the host search. Once either binds the host driver, subsequent SONAME lookups reuse it in that namespace. [NVIDIA's forward-compatibility guide](https://docs.nvidia.com/deploy/cuda-compatibility/latest/forward-compatibility.html)
+
 ### Modifying CUDA package sets {#cuda-modifying-cuda-package-sets}
 
 CUDA package sets are defined in `pkgs/top-level/cuda-packages.nix`. A CUDA package set is created by `callPackage`-ing `pkgs/development/cuda-modules/default.nix` with an attribute set `manifests`, containing NVIDIA manifests for each redistributable. The manifests for supported redistributables are available through `_cuda.manifests` and live in `pkgs/development/cuda-modules/_cuda/manifests`.
diff --git a/pkgs/by-name/ad/addDriverRunpath/package.nix b/pkgs/by-name/ad/addDriverRunpath/package.nix
index 670bc075db62..9be98f01b2e8 100644
--- a/pkgs/by-name/ad/addDriverRunpath/package.nix
+++ b/pkgs/by-name/ad/addDriverRunpath/package.nix
@@ -3,14 +3,19 @@
   stdenv,
   makeSetupHook,
 }:
+let
+  # Named "opengl-driver" for legacy reasons, but it contains hardware drivers installed by NixOS.
+  driverLink = "/run/opengl-driver" + lib.optionalString stdenv.hostPlatform.isi686 "-32";
+in
 makeSetupHook {
   name = "add-driver-runpath-hook";
+  substitutions = { inherit driverLink; };
 
-  substitutions = {
-    # Named "opengl-driver" for legacy reasons, but it is the path to
-    # hardware drivers installed by NixOS
-    driverLink = "/run/opengl-driver" + lib.optionalString stdenv.hostPlatform.isi686 "-32";
-  };
+  # Test binaries may run before the fixup phase adds a driver RUNPATH.
+  passthru.addDriverToLibraryPath = ''
+    export LD_LIBRARY_PATH
+    addToSearchPath LD_LIBRARY_PATH "${driverLink}/lib"
+  '';
 
   meta.license = lib.licenses.mit;
 } ./setup-hook.sh
diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index 28c3e21cc775..d6cdbbde3b37 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -107,8 +107,6 @@ let
     rev = "072586a71b55b7f8c584153d223e95687148a900";
     hash = "sha256-lV+VZi2b4SQlRYrhKx9Dxc6HlDEFz3newvcBjTekupo=";
   };
-
-  isCudaJetson = cudaSupport && cudaPackages.flags.isJetsonBuild;
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "onnxruntime";
@@ -179,9 +177,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   )
   ++ lib.optionals cudaSupport [
     cudaPackages.cuda_nvcc
-  ]
-  ++ lib.optionals isCudaJetson [
-    cudaPackages.autoAddCudaCompatRunpath
   ];
 
   buildInputs = [
diff --git a/pkgs/development/cuda-modules/README.md b/pkgs/development/cuda-modules/README.md
index 3ed5a5ffb3d4..4d6cfd78836a 100644
--- a/pkgs/development/cuda-modules/README.md
+++ b/pkgs/development/cuda-modules/README.md
@@ -49,13 +49,11 @@ not straightforward to include. These packages are:
 
 ### CUDA Compatibility
 
-[CUDA Compatibility](https://docs.nvidia.com/deploy/cuda-compatibility/),
-available as `cudaPackages.cuda_compat`, is a component which makes it possible
-to run applications built against a newer CUDA toolkit (for example CUDA 12) on
-a machine with an older CUDA driver (for example CUDA 11), which isn't possible
-out of the box. It is available on `linux-x86_64` and `linux-sbsa` (datacenter
-GPUs only), and on Jetson. It must be enabled with
-`config.enableCudaDriverCompat = true`.
+NVIDIA's forward-compatibility package supplies user-space `libcuda.so.1` and
+matching compiler components for supported older host drivers. The CUDA package
+set includes `cudaPackages.cuda_compat` when NVIDIA publishes the archive. At
+first lookup, the selector compares its user-space release with the running
+host kernel driver's release and checks the supported kernel branches. [NVIDIA forward compatibility](https://docs.nvidia.com/deploy/cuda-compatibility/latest/forward-compatibility.html)
 
 #### Source
 
@@ -76,35 +74,10 @@ uses it when the CUDA manifest has no `cuda_compat` entry. We pick the latest
 driver release built for each CUDA release (e.g. 615.71.10 for CUDA 13.4 and
 620.70.06 for CUDA 13.5).
 
-#### Functioning
-
-`cuda_compat` simply provides a new `libcuda.so` (and associated variants) that
-needs to be used in place of the default CUDA driver's `libcuda.so`. However,
-the other shared libraries of the default driver must still be accessible:
-`cuda_compat` isn't a complete drop-in replacement for the driver (and that's
-the point, otherwise, it would just be a newer driver).
-
-Nvidia's recommendation is to set `LD_LIBRARY_PATH` to point to `cuda_compat`'s
-driver. This is fine for a manual, one-shot usage, but in general setting
-`LD_LIBRARY_PATH` is a red flag. This is global state which short-circuits most
-of other dynamic library resolution mechanisms and can break things in
-non-obvious ways, especially with other Nix-built software.
-
-#### CUDA Compat with Nix
-
-Since `cuda_compat` is a known derivation, the easy way to do this in Nix would
-be to add `cuda_compat` as a dependency of CUDA libraries and applications and
-let Nix do its magic by filling the `DT_RUNPATH` fields. However,
-`cuda_compat` itself depends on `libnvrm_mem` and `libnvrm_gpu` which are loaded
-dynamically at runtime from `/run/opengl-driver`. This doesn't please the Nix
-sandbox when building, which can't find those (a second minor issue is that
-`addOpenGLRunpathHook` prepends the `/run/opengl-driver` path, so that would
-still take precedence).
-
-The current solution is to do something similar to `addOpenGLRunpathHook`: the
-`addCudaCompatRunpathHook` prepends the path to `cuda_compat`'s `libcuda.so`
-to the `DT_RUNPATH` of whichever package includes the hook as a dependency, and
-we include the hook by default for packages in `cudaPackages` (by adding it as an
-input in `genericManifestBuilder`). We also make sure it's included after
-`addOpenGLRunpathHook`, so that it appears _before_ in the `DT_RUNPATH` and
-takes precedence.
+#### Runtime selection
+
+The shared CUDA runtime propagates the packaging hook to its consumers. CUDA
+redistributables also receive the hook directly. It handles ordinary driver
+opens inside vendor libraries and eager dependencies in participating glibc
+executables. A stock process loading a directly linked plugin can bind the
+host driver before any Nix selection code runs. [Implementation, experiments and limits](driver-compatibility.md)
diff --git a/pkgs/development/cuda-modules/buildRedist/default.nix b/pkgs/development/cuda-modules/buildRedist/default.nix
index ad41a8a1c03b..e320836fc081 100644
--- a/pkgs/development/cuda-modules/buildRedist/default.nix
+++ b/pkgs/development/cuda-modules/buildRedist/default.nix
@@ -180,7 +180,7 @@ extendMkDerivation {
       # NOTE: The nil LSP gets angry if we do not parenthesize the default attrset.
       outputToPatterns ? {
         bin = [ "bin" ];
-        dev = [
+        dev = lib.optionals (finalAttrs.moveToDev or true) [
           "**/*.pc"
           "**/*.cmake"
         ];
@@ -222,6 +222,10 @@ extendMkDerivation {
       },
       ...
     }:
+    let
+      # The selector references cuda_compat. Applying it to the driver would create a cycle.
+      wrapDriverLookup = finalAttrs.pname != "cuda_compat" && autoAddCudaCompatRunpath.enableHook;
+    in
     {
       __structuredAttrs = true;
       strictDeps = true;
@@ -291,26 +295,20 @@ extendMkDerivation {
           }
         ))
         autoPatchelfHook
-        # This hook will make sure libcuda can be found
-        # in typically /lib/opengl-driver by adding that
-        # directory to the rpath of all ELF binaries.
-        # Check e.g. with `patchelf --print-rpath path/to/my/binary
+        # Keep host driver libraries discoverable, typically through /run/opengl-driver/lib.
         # TODO(@connorbaker): Given we'll have stubs available, we can switch from autoPatchelfIgnoreMissingDeps to
         # allowing autoPatchelf to find and link against the stub files and rely on removeStubsFromRunpathHook to
         # automatically find and replace those references with ones to the driver link lib directory.
         autoAddDriverRunpath
         markForCudatoolkitRootHook
       ]
-      # autoAddCudaCompatRunpath depends on cuda_compat and would cause
-      # infinite recursion if applied to `cuda_compat` itself (beside the fact
-      # that it doesn't make sense in the first place)
-      ++ lib.optionals (finalAttrs.pname != "cuda_compat" && autoAddCudaCompatRunpath.enableHook) [
-        # autoAddCudaCompatRunpath must appear AFTER autoAddDriverRunpath.
-        # See its documentation in ./setup-hooks/extension.nix.
-        autoAddCudaCompatRunpath
-      ]
+      ++ lib.optional wrapDriverLookup autoAddCudaCompatRunpath
       ++ nativeBuildInputs;
 
+      # Vendor libraries can be the first loader even in a non-Nix executable.
+      # Their ordinary dlopen imports are the entry point for library-only selection.
+      cudaCompatWrapDlopen = optionalString wrapDriverLookup autoAddCudaCompatRunpath.manifest;
+
       buildInputs = [
         # autoPatchelfHook will search for a libstdc++ and we're giving it
         # one that is compatible with the rest of nixpkgs, even when
diff --git a/pkgs/development/cuda-modules/driver-compatibility.md b/pkgs/development/cuda-modules/driver-compatibility.md
new file mode 100644
index 000000000000..fcd04086fbcc
--- /dev/null
+++ b/pkgs/development/cuda-modules/driver-compatibility.md
@@ -0,0 +1,36 @@
+# CUDA driver selection
+
+On `feat/cuda-compat-driver-shim`, a packaged CUDA consumer selects a real `libcuda.so.1` at its first lookup. NVIDIA’s `cuda_compat` backports user-space driver components, including the PTX and NVVM compilers, to supported older kernel drivers. The running kernel driver comes from the host, including inside a container. The user can build once and run on different hosts. The application controls CUDA initialization and device visibility. [NVIDIA forward compatibility](https://docs.nvidia.com/deploy/cuda-compatibility/latest/forward-compatibility.html)
+
+## Which driver loads
+
+An existing binding to the SONAME wins in its loader namespace. For a new binding, an upgrade requires an openable `/dev/nvidiactl` character device, a readable kernel release, a strictly newer candidate, and a matching kernel branch in NVIDIA’s format-1 ELF note. Missing evidence leaves the usual driver search in effect. The comparison uses the kernel release. An eligible candidate can therefore precede a newer, still-unloaded library on `LD_LIBRARY_PATH`. Explicit paths remain under the caller’s control and can load another provider. NVIDIA’s branch test cannot guarantee hardware eligibility or graphics interoperability. [NVIDIA’s container policy](https://github.com/NVIDIA/nvidia-container-toolkit/blob/v1.20.2/cmd/nvidia-cdi-hook/cudacompat/cuda-elf-header.go)
+
+| First lookup | Source of candidates |
+| --- | --- |
+| A CUDA redistributable calls `dlopen` in a stock process | The toolkit that supplied that library |
+| A participating executable or one of its plugins requests the driver, including through `DT_NEEDED` | The newest eligible candidate registered by a participating output in that loader namespace |
+| An unmodified stock process first loads a plugin directly linked to `libcuda.so.1` | The process’s ordinary loader search |
+| An unmodified library makes the first request in a stock process | The requesting library’s ordinary loader search |
+
+For example, with both 13.3 and 13.5 runtimes mapped on kernel 615, the first call through 13.3 used host 615 and the first call through 13.5 used `cuda_compat` 620. With the auditor active, either caller used 620. Importing the runtimes in either order left the decision open. Each subsequent bare-name lookup reused the bound library.
+
+## How the package set implements it
+
+- **Toolkit libraries.** Each supported `cuda_compat` output installs a manifest and a private helper. A redistributable’s glibc `dlopen` import binds to a symbol unique to that toolkit. For an eligible driver lookup the helper calls glibc with the SONAME and a private `DT_RPATH` containing only the chosen driver link. This lets glibc reuse an existing binding under its loader lock. Pass-through tail calls preserve the original namespace, RUNPATH and `$ORIGIN`. Static CUDART carries a small Rust object that temporarily opens the same helper when needed. The final executable or plugin can use it without acquiring a shared CUDART dependency.
+- **Companions.** The compatibility driver opens an archived companion by its absolute path even if an older compiler with the same SONAME is already loaded. The installer embeds the archive’s aliases and canonical paths as NUL-terminated data. Other names follow ordinary lookup. Video, display and OptiX components come from the host. [Archive contents](https://docs.nvidia.com/deploy/cuda-compatibility/latest/forward-compatibility.html#installing-the-cuda-forward-compatibility-package)
+- **Participating executables.** The propagated hook appends the auditor to the final ELF’s effective `DT_AUDIT` list, preserving existing auditors. Intermediate DSOs do not reliably propagate audit metadata. Each participating output records its manifests in `nix-support/cuda-driver-selection`. The auditor verifies mapped device and inode through `/proc/self/maps`, registers that output on open, and withdraws it when its last object in that namespace closes. It retains paths previously returned to glibc because another auditor can still hold their addresses. Overlapping callbacks or a fork inheriting a busy registry disable further audit substitutions. The independent toolkit helper remains usable. [glibc audit callbacks](https://snapshots.sourceware.org/glibc/trunk/latest/manual/html_node/Audit-API-Callbacks.html)
+- **Host discovery.** After Nix glibc exhausts its ordinary search, the auditor can search host driver directories on NixOS, distributions and container images. A host compiler receives this fallback only for a verified host driver or companion. CUDA Tile, Numba and numba-cuda previously hard-coded driver paths. They now call the toolkit helper on first use. The cuda-bindings extension intercepts its own calls at link time. These packages have a final host-directory retry using a small ELF dependency with inherited RPATH, which also lets the host driver locate its JIT libraries. In that retry a host compiler can precede an unbound compiler on `LD_LIBRARY_PATH`.
+- **Packaging.** `buildInputs = [ cudaPackages.cuda_cudart ];` brings the consumer hook through the development output. An explicit `cuda_cudart.out` retains the SDK layout and bypasses executable tagging. Compiler and ELF editing tools are build-time dependencies. GPU checks running before fixup append the available NixOS driver directory to the exported library search path.
+
+The auditor and the helper share a `no_std` Rust policy archive. The auditor exports four eagerly bound glibc callbacks and uses the invoking loader’s libc. Rustix handles file descriptors and fallible reads. glibc supplies the startup auxiliary vector. Rust’s explicit `become` tail calls preserve the return address glibc uses to identify a `dlopen` caller, even without optimization. The cuda-bindings adapter also checks that address before applying its extension-specific retry. The pinned Rust compilers require crate-scoped unstable features for those operations. [glibc dlopen](https://codebrowser.dev/glibc/glibc/dlfcn/dlopen.c.html) · [Rust explicit tail calls](https://doc.rust-lang.org/unstable-book/language-features/explicit-tail-calls.html)
+
+## Boundaries and evidence
+
+A stock host resolves a plugin’s eager relocations and imported data before any plugin constructor runs. Adding CUDART to that plugin’s dependencies or installing a public forwarding stub cannot interpose this decision transparently. A participating plugin manager can open the chosen real driver before opening a known plugin. The original public shim also missed newer driver exports and initialized device visibility too early. [glibc dependency loading](https://codebrowser.dev/glibc/glibc/elf/dl-open.c.html) · [Original forwarding prototype](https://github.com/ConnorBaker/nixpkgs/tree/52acfcbd12cb3184257cf6cd16aa4fbfaa499e63/pkgs/development/cuda-modules/prototypes/cuda-compat-shim)
+
+The auditor requires glibc audit ABI 2 and declines secure execution. On Ubuntu 20.04 AArch64 an ABI 1 auditor crashed during `dlmopen` even with no-op callbacks. The per-library helper worked with glibc 2.31. Fully static glibc executables encountered CUDA error 304 with both versions of the CUDART archive. [glibc audit ABI change](https://sourceware.org/pipermail/libc-stable/2022-April/001467.html)
+
+Legacy Tegra and dedicated Orin configurations keep host lookup. Visible nvgpu devices or modules also suppress the SBSA upgrade on generic AArch64 and can affect a mixed IGX host. Orin upgrades require the appropriate JetPack compatibility library, which an operator can explicitly put first on the application’s library search path. The former `enableCudaDriverCompat` option has no effect. WSL uses its Windows-provided driver. Mounted WSL and Jetson layouts have been exercised. Hardware execution on both remains unverified. [JetPack upgrade matrix](https://docs.nvidia.com/cuda/cuda-for-tegra-appnote/index.html#cuda-upgrade-package-supported-jetpack-versions) · [CUDA on WSL](https://docs.nvidia.com/cuda/wsl-user-guide/)
+
+Run `nix-build -A cudaPackages_13_5.tests.driver-selection` for the real-loader fixtures. They cover direct linkage, shared and static CUDART, first binding, namespaces, multiple toolkits, chained auditors and lazy Python requests. Native and cross-built fixtures ran on AArch64, and native x86-64 fixtures ran through Tribuchet. Hardware runs on Ubuntu GB10, NixOS RTX 4090 and an NVIDIA CDI container returned zero SAXPY error, cuBLAS sum 9, and JIT kernel result 42. An occasional GB10 context allocation returned error 2 and passed in fresh processes. Its cause remains open. The earlier experiment log records the individual controls, including PTX error 222 with a mismatched compiler. [SAXPY source](packages/saxpy/src/saxpy.cu) · [Detailed experiments](https://github.com/ConnorBaker/nixpkgs/blob/234a5bca4ad4697db2a8efb73ad7b94368233e7d/pkgs/development/cuda-modules/driver-compatibility.md)
diff --git a/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/auto-add-cuda-compat-runpath.sh b/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/auto-add-cuda-compat-runpath.sh
index 000c911887a5..6cdd4fc9c128 100644
--- a/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/auto-add-cuda-compat-runpath.sh
+++ b/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/auto-add-cuda-compat-runpath.sh
@@ -1,33 +1,33 @@
 # shellcheck shell=bash
-# Patch all dynamically linked, ELF files with the CUDA driver (libcuda.so)
-# coming from the cuda_compat package by adding it to the RUNPATH.
-echo "Sourcing auto-add-cuda-compat-runpath-hook"
-
-# shellcheck disable=SC2157
-if [[ -z "@libcudaPath@" ]]; then
-  echo "auto-add-cuda-compat-runpath-hook: cuda_compat not available, skipping hook"
-  return
+# Only process the outputs of derivations that acquired this as a native build input.
+if [[ ${hostOffset:--1} != -1 || ${targetOffset:-0} != 0 ]]; then
+    return 0
 fi
 
-addCudaCompatRunpath() {
-  local libPath
-  local origRpath
-
-  if [[ $# -eq 0 ]]; then
-    nixLog "no library path provided" >&2
-    exit 1
-  elif [[ $# -gt 1 ]]; then
-    nixLog "too many arguments" >&2
-    exit 1
-  elif [[ $1 == "" ]]; then
-    nixLog "empty library path" >&2
-    exit 1
-  else
-    libPath="$1"
-  fi
+if [[ ! -v cudaCompatPolicies ]]; then
+    # Wait until setup hooks (including autoPatchelf) have registered their
+    # post-fixups. Explicit phase lists may omit prePhases.
+    preFixupHooks+=(registerCudaCompatFixup)
+    declare -ag cudaCompatPolicies=()
+fi
+cudaCompatPolicies+=(--policy '@marker@' '@auditor@' '@lookup@' '@symbol@' '@interpreter@')
 
-  origRpath="$(patchelf --print-rpath "$libPath")"
-  patchelf --set-rpath "@libcudaPath@:$origRpath" "$libPath"
+registerCudaCompatFixup() {
+    if [[ -z ${cudaCompatFixupRegistered:-} ]]; then
+        postFixupHooks+=(fixupCudaCompat)
+        cudaCompatFixupRegistered=1
+    fi
 }
 
-postFixupHooks+=("autoFixElfFiles addCudaCompatRunpath")
+fixupCudaCompat() {
+    local output
+    local -a paths=() flags=()
+    for output in $(getAllOutputNames); do
+        [[ $output == stubs ]] || paths+=("${!output}")
+    done
+    (( ${#paths[@]} )) || return 0
+    if [[ -n ${cudaCompatWrapDlopen:-} ]]; then
+        flags+=(--wrap-dlopen "$cudaCompatWrapDlopen")
+    fi
+    '@python@' -B '@fixup@' --patchelf '@patchelf@' "${cudaCompatPolicies[@]}" "${flags[@]}" -- "${paths[@]}"
+}
diff --git a/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/package.nix b/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/package.nix
index af6e43657eb7..8ed3eb1ce9dc 100644
--- a/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/package.nix
+++ b/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/package.nix
@@ -1,31 +1,45 @@
-# autoAddCudaCompatRunpath hook must be added AFTER `setupCudaHook`. Both
-# hooks prepend a path with `libcuda.so` to the `DT_RUNPATH` section of
-# patched elf files, but `cuda_compat` path must take precedence (otherwise,
-# it doesn't have any effect) and thus appear first. Meaning this hook must be
-# executed last.
 {
-  autoFixElfFiles,
+  backendStdenv,
+  buildPackages,
   cuda_compat,
+  cudaDriverSelector,
   lib,
   makeSetupHook,
+  stdenv,
 }:
 let
-  # cuda_compat can be null or broken, depending on the platform, CUDA release, and compute capability.
-  # To avoid requiring all consumers of this hook to do these checks, we do them here; the hook is a no-op if
-  # cuda_compat is not available.
-  enableHook = cuda_compat.meta.available or false;
+  # Orin's nvgpu compute driver has its own upgrade package and BSP matrix.
+  # CUDA 13.2 also uses the generic SBSA package set for Orin targets.
+  enableHook =
+    stdenv.hostPlatform.libc == "glibc"
+    && (cuda_compat.meta.available or false)
+    && backendStdenv.hostRedistSystem != "linux-aarch64"
+    && !(stdenv.hostPlatform.isAarch64 && backendStdenv.cudaCapabilities == [ "8.7" ]);
+  manifest = lib.optionalString enableHook "${cuda_compat}/nix-support/nix-cuda-compat";
+  script =
+    if enableHook then
+      ./auto-add-cuda-compat-runpath.sh
+    else
+      builtins.toFile "no-cuda-driver-hook.sh" "";
+  driverLookup = lib.optionalAttrs enableHook {
+    path = "${cuda_compat}/libexec/libnix-cuda-driver-lookup.so";
+    staticObject = "${cuda_compat}/libexec/nix-cuda-static-lookup.o";
+    symbol = "nix_cuda_dlopen_${builtins.substring 0 32 (baseNameOf cuda_compat.outPath)}";
+  };
+  python = buildPackages.python3.withPackages (ps: [ ps.pyelftools ]);
 in
 makeSetupHook {
   name = "auto-add-cuda-compat-runpath-hook";
-  propagatedBuildInputs = lib.optionals enableHook [ autoFixElfFiles ];
-
-  substitutions = {
-    libcudaPath = lib.optionalString enableHook "${cuda_compat}/compat";
-  };
-
-  passthru = {
-    inherit enableHook;
+  substitutions = lib.optionalAttrs enableHook {
+    marker = manifest;
+    auditor = "${cudaDriverSelector}/lib/libnix-cuda-audit.so";
+    lookup = driverLookup.path;
+    inherit (driverLookup) symbol;
+    interpreter = baseNameOf stdenv.cc.bintools.dynamicLinker;
+    python = python.interpreter;
+    fixup = "${../cudaDriverSelector/elf}/fixup.py";
+    patchelf = lib.getExe buildPackages.patchelfUnstable;
   };
-
+  passthru = { inherit enableHook manifest driverLookup; };
   meta.license = lib.licenses.mit;
-} ./auto-add-cuda-compat-runpath.sh
+} script
diff --git a/pkgs/development/cuda-modules/packages/cuco.nix b/pkgs/development/cuda-modules/packages/cuco.nix
index 78e98661143e..b30d802b1c14 100644
--- a/pkgs/development/cuda-modules/packages/cuco.nix
+++ b/pkgs/development/cuda-modules/packages/cuco.nix
@@ -61,13 +61,7 @@ backendStdenv.mkDerivation (finalAttrs: {
 
   doCheck = false; # needs gpu
 
-  # stolen from cutlass
-  # NOTE: Because the test cases immediately create and try to run the binaries, we don't have an opportunity
-  # to patch them with autoAddDriverRunpath. To get around this, we add the driver runpath to the environment.
-  # TODO: This would break Jetson when using cuda_compat, as it must come first.
-  preCheck = lib.optionalString finalAttrs.finalPackage.doCheck ''
-    export LD_LIBRARY_PATH="$(readlink -mnv "${addDriverRunpath.driverLink}/lib")"
-  '';
+  preCheck = addDriverRunpath.addDriverToLibraryPath;
 
   passthru = {
     gpuCheck = finalAttrs.finalPackage.overrideAttrs {
diff --git a/pkgs/development/cuda-modules/packages/cudaDriverSelector/elf/fixup.py b/pkgs/development/cuda-modules/packages/cudaDriverSelector/elf/fixup.py
new file mode 100644
index 000000000000..9f640422a5ee
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cudaDriverSelector/elf/fixup.py
@@ -0,0 +1,174 @@
+"""Attach the CUDA lookup policy only to ELF objects that can use it."""
+
+import argparse
+import os
+import stat
+import subprocess
+import sys
+import tempfile
+from pathlib import Path
+from typing import NamedTuple
+
+from elftools.common.exceptions import ELFError
+from elftools.elf.elffile import ELFFile
+
+from elf_edit import edit_elf, imports_glibc_dlopen, wrap_lookup
+
+
+class Policy(NamedTuple):
+    manifest: str
+    auditor: str
+    lookup: str
+    symbol: str
+    interpreter: str
+
+
+def abi(elf):
+    return elf["e_machine"], elf.elfclass, elf.little_endian
+
+
+def write_candidates(output, candidates):
+    # buildEnv leaves nix-support out of profiles. Keep each output's policy
+    # with that output, even when many packages contribute to the same bin/.
+    support = output / "nix-support"
+    if support.is_symlink():
+        raise ValueError(f"cannot write CUDA policy through symlink {support}")
+    support.mkdir(exist_ok=True)
+    destination = support / "cuda-driver-selection"
+    previous = destination.read_text() if destination.is_file() else ""
+    paths = set(previous.splitlines()).union(map(os.path.realpath, candidates))
+    content = "".join(path + "\n" for path in sorted(paths) if path)
+    if content != previous or destination.is_symlink():
+        with tempfile.TemporaryDirectory(dir=support) as tmp:
+            new = Path(tmp) / "candidates"
+            new.write_text(content)
+            new.replace(destination)
+
+
+def dynamic_bytes(dynamic, offset, size):
+    _, table = dynamic.get_table_offset("DT_STRTAB")
+    dynamic.stream.seek(table + offset)
+    return dynamic.stream.read(size)
+
+
+def add_audit(path, auditor, patchelf, dynamic, tags):
+    """Append to glibc's effective (last) DT_AUDIT list, if present."""
+    auditor = os.fsencode(auditor)
+    audits = [tag.entry.d_val for tag in tags if tag.entry.d_tag == "DT_AUDIT"]
+    old_size = next(tag.entry.d_val for tag in tags if tag.entry.d_tag == "DT_STRSZ")
+    previous = b""
+    if audits:
+        value = audits[-1]
+        data = dynamic_bytes(dynamic, value, max(0, old_size - value))
+        previous = data[: data.index(b"\0")]
+    if auditor in previous.split(b":"):
+        return
+
+    combined = previous + b":" + auditor if previous else auditor
+    with edit_elf(path) as candidate:
+        # patchelf prepends a DT_NEEDED and appends its name to .dynstr, even
+        # when a dependency with this name already exists.
+        # Supply literal bytes even if an existing auditor name begins with @.
+        argument = candidate.parent / "audit-list"
+        argument.write_bytes(combined)
+        subprocess.run([patchelf, "--add-needed", f"@{argument}", candidate], check=True)
+        with candidate.open("r+b") as stream:
+            elf = ELFFile(stream)
+            dynamic = next(elf.iter_segments(type="PT_DYNAMIC"))
+            entry = dynamic.get_tag(0).entry
+            if (
+                entry.d_tag != "DT_NEEDED"
+                or entry.d_val < old_size
+                or dynamic_bytes(dynamic, entry.d_val, len(combined) + 1) != combined + b"\0"
+            ):
+                raise ValueError(f"{path}: patchelf did not prepend the requested dynamic entry")
+            entry.d_tag = "DT_AUDIT"
+            replacement = elf.structs.Elf_Dyn.build(entry)
+            if audits:
+                # Drop the temporary first slot and replace the effective old
+                # audit entry. Preserve every other byte through DT_NULL.
+                last = max(i for i, tag in enumerate(dynamic.iter_tags()) if tag.entry.d_tag == "DT_AUDIT")
+                size = len(replacement)
+                table = dynamic.data()
+                replacement = table[size : last * size] + replacement + table[(last + 1) * size :]
+            stream.seek(dynamic["p_offset"])
+            stream.write(replacement)
+
+
+def fix_file(path, policies, patchelf, owner):
+    if not stat.S_ISREG(path.lstat().st_mode):
+        return
+    with path.open("rb") as f:
+        if f.read(4) != b"\x7fELF":
+            return
+        elf = ELFFile(f)
+        choices = policies.get(abi(elf))
+        if not choices or elf["e_type"] not in ("ET_EXEC", "ET_DYN"):
+            return
+        if elf["e_ident"]["EI_OSABI"] not in ("ELFOSABI_SYSV", "ELFOSABI_LINUX"):
+            return
+        own_policy = choices.get(owner)
+        policy = own_policy or next(iter(choices.values()))
+        segments = list(elf.iter_segments())
+        dynamic = next((s for s in segments if s["p_type"] == "PT_DYNAMIC" and s["p_filesz"]), None)
+        if dynamic is None:
+            return
+        tags = list(dynamic.iter_tags())
+        needed = {t.needed for t in tags if t.entry.d_tag == "DT_NEEDED"}
+        sonames = {t.soname for t in tags if t.entry.d_tag == "DT_SONAME"}
+        runtime_names = {"libcuda.so", "libcuda.so.1", "libc.so.6", "libdl.so.2", policy.interpreter}
+        if sonames & runtime_names or path.name in runtime_names:
+            return
+        interp = next((s.get_interp_name() for s in segments if s["p_type"] == "PT_INTERP"), None)
+        if interp and os.path.basename(interp) != policy.interpreter:
+            return
+        pie = any(t.entry.d_tag == "DT_FLAGS_1" and t.entry.d_val & 0x08000000 for t in tags)
+        executable = bool(interp and (elf["e_type"] == "ET_EXEC" or pie or not sonames))
+        if executable and not elf.num_sections():
+            print(f"CUDA compatibility: cannot add DT_AUDIT to sectionless executable {path}", file=sys.stderr)
+            executable = False
+        # Bind vendor imports to that redistributable's own toolkit wrapper.
+        # Propagated inputs add choices for the auditor, not a new import ABI.
+        lazy = own_policy and policy.lookup not in needed and imports_glibc_dlopen(elf)
+        already_wrapped = any(candidate.lookup in needed for candidate in choices.values())
+        shared_runtime = any(name == "libcudart.so" or name.startswith("libcudart.so.") for name in sonames)
+        if executable:
+            add_audit(path, policy.auditor, patchelf, dynamic, tags)
+    if lazy:
+        wrap_lookup(path, patchelf, policy.lookup, policy.symbol)
+    if executable or lazy or shared_runtime or already_wrapped or "libcuda.so.1" in needed:
+        return choices
+
+
+def main():
+    parser = argparse.ArgumentParser()
+    parser.add_argument("--policy", action="append", nargs=5, required=True)
+    parser.add_argument("--patchelf", required=True)
+    parser.add_argument("--wrap-dlopen", metavar="OWNER_MANIFEST")
+    parser.add_argument("outputs", nargs="+", type=Path)
+    args = parser.parse_args()
+    policies = {}
+    for fields in sorted(args.policy):
+        policy = Policy(*fields)
+        with open(policy.auditor, "rb") as auditor:
+            policies.setdefault(abi(ELFFile(auditor)), {})[policy.manifest] = policy
+    for output in args.outputs:
+        if output.is_symlink():
+            continue
+        candidates = set()
+        for directory, _, filenames in os.walk(output):
+            for name in filenames:
+                path = Path(directory) / name
+                try:
+                    found = fix_file(path, policies, args.patchelf, args.wrap_dlopen)
+                except ELFError as error:
+                    print(f"CUDA compatibility: skipping {path}: {error}", file=sys.stderr)
+                    continue
+                if found:
+                    candidates.update(found)
+        if candidates:
+            write_candidates(output, candidates)
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/development/cuda-modules/packages/cuda_compat.nix b/pkgs/development/cuda-modules/packages/cuda_compat.nix
index 5cc2c3b71a20..d091a48af461 100644
--- a/pkgs/development/cuda-modules/packages/cuda_compat.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_compat.nix
@@ -3,7 +3,6 @@
   backendStdenv,
   callPackage,
   buildRedist,
-  config,
   lib,
   manifests,
   openssl,
@@ -53,11 +52,5 @@ buildRedist {
     homepage = "https://docs.nvidia.com/deploy/cuda-compatibility";
     # Keep the license independent of where the archive is fetched from.
     license = lib.licenses.nvidiaCudaRedist;
-    problems = lib.optionalAttrs (!config.enableCudaDriverCompat) {
-      cuda-compat-disabled = {
-        kind = "broken";
-        message = "cuda_compat must be explicitly enabled using config.enableCudaDriverCompat.";
-      };
-    };
   };
 }
diff --git a/pkgs/development/cuda-modules/packages/cuda_cudart.nix b/pkgs/development/cuda-modules/packages/cuda_cudart.nix
index a186f5a7f59d..9f314e68ad56 100644
--- a/pkgs/development/cuda-modules/packages/cuda_cudart.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_cudart.nix
@@ -1,40 +1,39 @@
 # TODO(@connorbaker): cuda_cudart.dev depends on crt/host_config.h, which is from
 # (getDev cuda_nvcc). It would be nice to be able to encode that.
 {
-  _cuda,
   addDriverRunpath,
+  autoAddCudaCompatRunpath,
   buildRedist,
   cccl,
-  cuda_compat,
   cuda_crt,
   cuda_nvcc,
   cudaAtLeast,
   lib,
   pkg-config,
+  removeStubsFromRunpathHook,
 }:
 buildRedist (finalAttrs: {
   redistName = "cuda";
   pname = "cuda_cudart";
 
-  # NOTE: A number of packages expect cuda_cudart to be in a single directory. We restrict the package to a single
-  # output to avoid breaking these assumptions. As an example, CMake expects the static libraries to exist alongside
-  # the dynamic libraries.
-  outputs = [
-    "out"
-  ];
+  # Keep the full SDK in one directory: CMake looks for static and shared
+  # libraries together. Only development consumers need the native fixup tools.
+  outputs = [ "out" ] ++ lib.optional autoAddCudaCompatRunpath.enableHook "dev";
+  moveToDev = false;
 
   # We have stubs but we don't have an explicit stubs output.
   includeRemoveStubsFromRunpathHook = true;
 
-  propagatedBuildOutputs =
-    # required by CMake
-    lib.optionals (lib.elem "static" finalAttrs.outputs) [ "static" ]
-    # always propagate, even when cuda_compat is used, to avoid symbol linking errors
-    ++ lib.optionals (lib.elem "stubs" finalAttrs.outputs) [ "stubs" ];
+  # CMake and the linker need these when callers split them into separate outputs.
+  propagatedBuildOutputs = lib.intersectLists finalAttrs.outputs [
+    "static"
+    "stubs"
+  ];
+
+  # The hook runs on the build machine and writes paths for the host. Keep this
+  # package set's hook when mkDerivation splices propagated native inputs.
+  propagatedNativeBuildInputs = lib.optional autoAddCudaCompatRunpath.enableHook autoAddCudaCompatRunpath.outPath;
 
-  # When cuda_compat is available, propagate it.
-  # NOTE: `cuda_compat` can be disabled by setting the package to `null`. This is useful in cases where
-  # the host OS has a recent enough CUDA driver that the compatibility library isn't needed.
   propagatedBuildInputs =
     # TODO(@SomeoneSerge): Consider propagating `crt/host_config.h`, but only
     # once we managed to split out `cuda_nvcc`'s headers into a separate output
@@ -48,40 +47,26 @@ buildRedist (finalAttrs: {
     # Add the dependency on CCCL's include directory.
     # - nv/target
     # TODO(@connorbaker): Check that the dependency offset for this is correct.
-    ++ [ (lib.getOutput "include" cccl) ]
-    # NOTE: cuda_compat may be null or unavailable
-    ++ lib.optionals (cuda_compat.meta.available or false) [ cuda_compat ];
+    ++ [ (lib.getOutput "include" cccl) ];
 
   allowFHSReferences = false;
 
-  # Patch the `cudart` package config files so they reference lib
+  # buildRedist has collected the vendor's .pc files in share/pkgconfig.
   postPatch = ''
-    local path=""
-    while IFS= read -r -d $'\0' path; do
-      nixLog "patching $path"
+    local pc
+    for pc in share/pkgconfig/{cuda,cudart}-*.pc; do
+      [[ -f $pc ]] || continue
       sed -i \
-        -e "s|^cudaroot\s*=.*\$||" \
-        -e "s|^Libs\s*:\(.*\)\$|Libs: \1 -Wl,-rpath,${addDriverRunpath.driverLink}/lib|" \
-        "$path"
-    done < <(find -iname 'cudart-*.pc' -print0)
-    unset -v path
-  ''
-  # Patch the `cuda` package config files so they reference stubs
-  # NOTE: Before CUDA 13.4, libdir pointed at lib and Libs used -L${libdir}, though libcuda.so is only in lib/stubs.
-  # CUDA 13.4 changed Libs to -L${libdir}/stubs. Since libdir is set to the stubs directory here, drop the extra /stubs.
-  # TODO: Will this always pull in the stubs output and cause its setup hook to be executed?
-  + ''
-    local path=""
-    while IFS= read -r -d $'\0' path; do
-      nixLog "patching $path"
-      sed -i \
-        -e "s|^cudaroot\s*=.*\$||" \
-        -e "s|^libdir\s*=.*/lib\$|libdir=''${!outputStubs:?}/lib/stubs|" \
-        -e "s|-L\''${libdir}/stubs\b|-L\''${libdir}|" \
-        -e "s|^Libs\s*:\(.*\)\$|Libs: \1 -Wl,-rpath,${addDriverRunpath.driverLink}/lib|" \
-        "$path"
-    done < <(find -iname 'cuda-*.pc' -print0)
-    unset -v path
+        -e '/^cudaroot\s*=/d' \
+        -e "s|''${!outputDev:?}|$out|g" \
+        -e '/^Libs\s*:/s|$| -Wl,-rpath,${addDriverRunpath.driverLink}/lib|' "$pc"
+      if [[ $pc == share/pkgconfig/cuda-* ]]; then
+        # Since 13.4 NVIDIA includes /stubs in Libs. Point both layouts to the stub output.
+        sed -i \
+          -e "s|^libdir\s*=.*/lib\$|libdir=''${!outputStubs:?}/lib/stubs|" \
+          -e 's|-L''${libdir}/stubs\b|-L''${libdir}|' "$pc"
+      fi
+    done
   '';
 
   # Namelink may not be enough, add a soname.
@@ -96,6 +81,28 @@ buildRedist (finalAttrs: {
     popd >/dev/null
   '';
 
+  postFixup =
+    lib.optionalString autoAddCudaCompatRunpath.enableHook ''
+      local archive="''${!outputStatic:?}/lib/libcudart_static.a"
+      if [[ -f $archive ]]; then
+        "$OBJCOPY" --redefine-sym "dlopen=${autoAddCudaCompatRunpath.driverLookup.symbol}_archive" "$archive" "$archive.new"
+        "$AR" rDs "$archive.new" "${autoAddCudaCompatRunpath.driverLookup.staticObject}"
+        mv "$archive.new" "$archive"
+      fi
+    ''
+    + lib.optionalString (lib.elem "dev" finalAttrs.outputs) ''
+      # Expose the SDK to getDev callers. Only out/lib has the runtime SONAME,
+      # so ordinary linkers and RPATH shrinking drop dev (and its build tools).
+      mkdir -p "$dev/lib" "$out/nix-support"
+      # SDK joins merge directories and link individual files from each component.
+      cp -rs "$out/include" "$out/share" "$dev/"
+      cp -rs "''${!outputStubs:?}/lib/stubs" "$dev/lib/"
+      ln -s "''${!outputLib:?}"/lib/*.so "''${!outputStatic:?}"/lib/*.a "$dev/lib/"
+      # Keep the CRT and CCCL headers available to consumers of the explicit out output.
+      cat "$dev/nix-support/propagated-build-inputs" >> "$out/nix-support/propagated-build-inputs"
+      echo "$out ${lib.getDev removeStubsFromRunpathHook}" >> "$dev/nix-support/propagated-build-inputs"
+    '';
+
   # Link through the installed package config files, which fails if their library paths are wrong.
   nativeInstallCheckInputs = [ pkg-config ];
   postInstallCheck = ''
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc/gpu-check.nix b/pkgs/development/cuda-modules/packages/cuda_nvcc/gpu-check.nix
index 8dc49ba19616..de33f411f2a9 100644
--- a/pkgs/development/cuda-modules/packages/cuda_nvcc/gpu-check.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_nvcc/gpu-check.nix
@@ -38,7 +38,7 @@ backendStdenv.mkDerivation {
   doCheck = true;
   checkPhase = ''
     runHook preCheck
-    export LD_LIBRARY_PATH="$(readlink -mnv "${addDriverRunpath.driverLink}/lib")"
+    ${addDriverRunpath.addDriverToLibraryPath}
     for i in "''${!variants[@]}"; do
       nixLog "running the program built with ''${variants[$i]}"
       status=0
diff --git a/pkgs/development/cuda-modules/packages/cutlass.nix b/pkgs/development/cuda-modules/packages/cutlass.nix
index 52d99e99c7eb..c408a184ff20 100644
--- a/pkgs/development/cuda-modules/packages/cutlass.nix
+++ b/pkgs/development/cuda-modules/packages/cutlass.nix
@@ -32,7 +32,6 @@ let
   inherit (lib.strings)
     cmakeBool
     cmakeFeature
-    optionalString
     versionAtLeast
     ;
   inherit (lib.trivial) flip;
@@ -189,12 +188,7 @@ backendStdenv.mkDerivation (finalAttrs: {
 
   checkInputs = [ gtest ];
 
-  # NOTE: Because the test cases immediately create and try to run the binaries, we don't have an opportunity
-  # to patch them with autoAddDriverRunpath. To get around this, we add the driver runpath to the environment.
-  # TODO: This would break Jetson when using cuda_compat, as it must come first.
-  preCheck = optionalString finalAttrs.finalPackage.doCheck ''
-    export LD_LIBRARY_PATH="$(readlink -mnv "${addDriverRunpath.driverLink}/lib")"
-  '';
+  preCheck = addDriverRunpath.addDriverToLibraryPath;
 
   # This is *not* a derivation you want to build on a small machine.
   requiredSystemFeatures = optionals finalAttrs.finalPackage.doCheck [
diff --git a/pkgs/development/cuda-modules/packages/cuvs/package.nix b/pkgs/development/cuda-modules/packages/cuvs/package.nix
index d21db1cfcff9..6710fd093188 100644
--- a/pkgs/development/cuda-modules/packages/cuvs/package.nix
+++ b/pkgs/development/cuda-modules/packages/cuvs/package.nix
@@ -115,13 +115,7 @@ backendStdenv.mkDerivation (finalAttrs: {
     "NEIGHBORS_ANN_VAMANA_TEST"
   ];
 
-  # stolen from cutlass
-  # NOTE: Because the test cases immediately create and try to run the binaries, we don't have an opportunity
-  # to patch them with autoAddDriverRunpath. To get around this, we add the driver runpath to the environment.
-  # TODO: This would break Jetson when using cuda_compat, as it must come first.
-  preCheck = lib.optionalString finalAttrs.finalPackage.doCheck ''
-    export LD_LIBRARY_PATH="$(readlink -mnv "${addDriverRunpath.driverLink}/lib")"
-  '';
+  preCheck = addDriverRunpath.addDriverToLibraryPath;
 
   passthru = {
     tests.cmake-config = testers.hasCmakeConfigModules {
diff --git a/pkgs/development/cuda-modules/packages/mathdx.nix b/pkgs/development/cuda-modules/packages/mathdx.nix
index 96c69d1675f0..912e20418957 100644
--- a/pkgs/development/cuda-modules/packages/mathdx.nix
+++ b/pkgs/development/cuda-modules/packages/mathdx.nix
@@ -138,7 +138,7 @@ buildRedist (finalAttrs: {
     checkPhase = ''
       runHook preCheck
 
-      export LD_LIBRARY_PATH="$(readlink -mnv "${addDriverRunpath.driverLink}/lib")"
+      ${addDriverRunpath.addDriverToLibraryPath}
       for example in ${
         lib.escapeShellArgs (
           lib.concatLists (lib.mapAttrsToList (project: map (target: "build-${project}/${target}")) examples)
diff --git a/pkgs/development/cuda-modules/packages/nvcomp/package.nix b/pkgs/development/cuda-modules/packages/nvcomp/package.nix
index 7a874146024d..f803233e946e 100644
--- a/pkgs/development/cuda-modules/packages/nvcomp/package.nix
+++ b/pkgs/development/cuda-modules/packages/nvcomp/package.nix
@@ -54,7 +54,7 @@ buildRedist (finalAttrs: {
     doCheck = true;
     checkPhase = ''
       runHook preCheck
-      export LD_LIBRARY_PATH="$(readlink -mnv "${addDriverRunpath.driverLink}/lib")"
+      ${addDriverRunpath.addDriverToLibraryPath}
       ./roundtrip
       runHook postCheck
     '';
diff --git a/pkgs/development/cuda-modules/packages/pythonDriverLookup/load-driver.py b/pkgs/development/cuda-modules/packages/pythonDriverLookup/load-driver.py
new file mode 100644
index 000000000000..8cfdc39031d6
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/pythonDriverLookup/load-driver.py
@@ -0,0 +1,21 @@
+"""Resolve a Nix-packaged consumer's CUDA driver at its first request."""
+
+import ctypes
+import os
+
+
+def load_driver(name="libcuda.so.1", mode=ctypes.DEFAULT_MODE):
+    if name != "libcuda.so.1":
+        return ctypes.CDLL(name, mode)
+    if "@lookup@":
+        lookup = getattr(ctypes.cdll["@lookup@"], "@symbol@")
+        lookup.argtypes = (ctypes.c_char_p, ctypes.c_int)
+        lookup.restype = ctypes.c_void_p
+        handle = lookup(b"libcuda.so.1", mode | os.RTLD_NOW)
+        if handle:
+            return ctypes.CDLL(name, mode, handle=handle)
+    try:
+        return ctypes.CDLL(name, mode)
+    except OSError:
+        ctypes.CDLL("@host@", mode)
+        return ctypes.CDLL(name, mode)
diff --git a/pkgs/development/cuda-modules/packages/pythonDriverLookup/package.nix b/pkgs/development/cuda-modules/packages/pythonDriverLookup/package.nix
new file mode 100644
index 000000000000..295d2cfa2d30
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/pythonDriverLookup/package.nix
@@ -0,0 +1,36 @@
+{
+  autoAddCudaCompatRunpath,
+  lib,
+  patchelf,
+  replaceVarsWith,
+  runCommandCC,
+  stdenv,
+}:
+
+let
+  hostDirs = import ../cudaDriverSelector/host-directories.nix { inherit lib stdenv; };
+  # A DT_NEEDED edge gives the host driver an inherited search path for its
+  # companions. Keep this last-resort binding alive for the namespace.
+  host = runCommandCC "nix-cuda-python-host.so" { nativeBuildInputs = [ patchelf ]; } ''
+    $CC -nostdlib -shared -Wl,-z,nodelete,-z,noexecstack -x assembler /dev/null -o "$out"
+    patchelf --add-needed libcuda.so.1 --force-rpath --set-rpath "${lib.concatStringsSep ":" hostDirs}" "$out"
+  '';
+in
+replaceVarsWith {
+  src = ./load-driver.py;
+  replacements = {
+    inherit host;
+    lookup = autoAddCudaCompatRunpath.driverLookup.path or "";
+    symbol = autoAddCudaCompatRunpath.driverLookup.symbol or "";
+  };
+  passthru = { inherit host; };
+  meta = {
+    description = "Lazy CUDA driver lookup for Python packages with a Nix-patched loader";
+    platforms = lib.optionals (stdenv.hostPlatform.libc == "glibc") [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    license = lib.licenses.mit;
+    teams = [ lib.teams.cuda ];
+  };
+}
diff --git a/pkgs/development/cuda-modules/packages/raft.nix b/pkgs/development/cuda-modules/packages/raft.nix
index fcf8c1480dd6..c91c35cd397d 100644
--- a/pkgs/development/cuda-modules/packages/raft.nix
+++ b/pkgs/development/cuda-modules/packages/raft.nix
@@ -91,13 +91,7 @@ backendStdenv.mkDerivation (finalAttrs: {
 
   checkInputs = [ cuda_profiler_api ];
 
-  # stolen from cutlass
-  # NOTE: Because the test cases immediately create and try to run the binaries, we don't have an opportunity
-  # to patch them with autoAddDriverRunpath. To get around this, we add the driver runpath to the environment.
-  # TODO: This would break Jetson when using cuda_compat, as it must come first.
-  preCheck = lib.optionalString finalAttrs.finalPackage.doCheck ''
-    export LD_LIBRARY_PATH="$(readlink -mnv "${addDriverRunpath.driverLink}/lib")"
-  '';
+  preCheck = addDriverRunpath.addDriverToLibraryPath;
 
   passthru = {
     tests.cmake-config = testers.hasCmakeConfigModules {
diff --git a/pkgs/development/cuda-modules/packages/rmm.nix b/pkgs/development/cuda-modules/packages/rmm.nix
index 1393310913f2..6692cceec678 100644
--- a/pkgs/development/cuda-modules/packages/rmm.nix
+++ b/pkgs/development/cuda-modules/packages/rmm.nix
@@ -69,13 +69,7 @@ backendStdenv.mkDerivation (finalAttrs: {
 
   doCheck = false; # needs gpu
 
-  # stolen from cutlass
-  # NOTE: Because the test cases immediately create and try to run the binaries, we don't have an opportunity
-  # to patch them with autoAddDriverRunpath. To get around this, we add the driver runpath to the environment.
-  # TODO: This would break Jetson when using cuda_compat, as it must come first.
-  preCheck = lib.optionalString finalAttrs.finalPackage.doCheck ''
-    export LD_LIBRARY_PATH="$(readlink -mnv "${addDriverRunpath.driverLink}/lib")"
-  '';
+  preCheck = addDriverRunpath.addDriverToLibraryPath;
 
   passthru = {
     tests.cmake-config = testers.hasCmakeConfigModules {
diff --git a/pkgs/development/cuda-modules/packages/tests/driver-selection/auditor.rs b/pkgs/development/cuda-modules/packages/tests/driver-selection/auditor.rs
new file mode 100644
index 000000000000..068a9cbb0b15
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/tests/driver-selection/auditor.rs
@@ -0,0 +1,68 @@
+#![no_std]
+mod panic;
+
+#[unsafe(no_mangle)]
+pub extern "C" fn la_version(version: u32) -> u32 {
+    if cfg!(retain_paths) && version < 2 {
+        0
+    } else {
+        version
+    }
+}
+
+#[cfg(retain_paths)]
+mod retain {
+    use core::ffi::{CStr, c_char};
+
+    // glibc serializes these search callbacks. Keep its original pointer so
+    // later requests and object unloads exercise the returned name's lifetime.
+    static mut FIRST: *const c_char = core::ptr::null();
+    static mut SNAPSHOT: *const c_char = core::ptr::null();
+    static mut REDIRECTS: usize = 0;
+
+    unsafe extern "C" {
+        fn strdup(s: *const c_char) -> *mut c_char;
+    }
+
+    unsafe fn unchanged() -> bool {
+        unsafe { !SNAPSHOT.is_null() && CStr::from_ptr(FIRST) == CStr::from_ptr(SNAPSHOT) }
+    }
+
+    #[unsafe(no_mangle)]
+    pub unsafe extern "C" fn la_objsearch(
+        name: *const c_char,
+        _: *mut usize,
+        flag: u32,
+    ) -> *const c_char {
+        const LA_SER_ORIG: u32 = 1;
+        if flag != LA_SER_ORIG {
+            return name;
+        }
+        let request = unsafe { CStr::from_ptr(name) };
+        let driver = b"/compat/libcuda.so.";
+        if request
+            .to_bytes()
+            .windows(driver.len())
+            .any(|prefix| prefix == driver)
+        {
+            unsafe {
+                if FIRST.is_null() {
+                    FIRST = name;
+                    SNAPSHOT = strdup(name);
+                }
+                if !unchanged() {
+                    return core::ptr::null();
+                }
+                REDIRECTS += 1;
+            }
+        }
+        if request == c"verify-retained-audit-path.so" {
+            return if unsafe { REDIRECTS == 2 && unchanged() } {
+                c"libc.so.6".as_ptr()
+            } else {
+                core::ptr::null()
+            };
+        }
+        name
+    }
+}
diff --git a/pkgs/development/cuda-modules/packages/tests/driver-selection/check.sh b/pkgs/development/cuda-modules/packages/tests/driver-selection/check.sh
new file mode 100644
index 000000000000..70b42d53e498
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/tests/driver-selection/check.sh
@@ -0,0 +1,119 @@
+set -eu
+output=$1
+mocks=$2
+auditor=$3
+profile=$4
+loader=$5
+nvgpuProvider=$6
+probe=$mocks/control/probe
+foreign=$mocks/control/observer.so
+runtime=$output/runtime/libcudart.so.13
+linked=$output/linked/plugin.so
+driver=libcuda.so.1
+export LD_LIBRARY_PATH="$mocks/host"
+
+expect() {
+    local expected=$1 actual status=0
+    shift
+    actual=$("$@") || status=$?
+    if ((status)) || [[ $actual != "$expected" ]]; then
+        printf 'expected %q, got %q (exit %d) from %s\n' "$expected" "$actual" "$status" "$*" >&2
+        exit 1
+    fi
+}
+
+mkdir -p dev sys/module/nvidia
+
+# A container can see the running kernel version without injected device nodes.
+echo 615.71.09 > sys/module/nvidia/version
+expect 615 "$output/bin/direct"
+touch dev/nvidiactl
+expect 615 "$probe" call "$runtime" "$driver"
+rm dev/nvidiactl
+ln -s /dev/null dev/nvidiactl
+rm sys/module/nvidia/version
+expect 615 "$output/bin/direct"
+for entry in 615.71.09:620 620.70.05:620 620.70.06:615 625.1:615 590.1:615 unknown:615; do
+    printf '%s\n' "${entry%:*}" > sys/module/nvidia/version
+    expect "${entry#*:}" "$output/bin/direct"
+    expect "${entry#*:}" "$probe" call "$runtime" "$driver"
+    expect "${entry#*:}" "$probe" call "$mocks/control/static-runtime.so" "$driver"
+done
+echo 615.71.09 > sys/module/nvidia/version
+# An Arm system with the Orin compute driver needs its separate provider.
+mkdir dev/nvgpu
+expect "$nvgpuProvider" "$output/bin/direct"
+rmdir dev/nvgpu
+mkdir sys/module/nvgpu
+expect "$nvgpuProvider" "$probe" call "$runtime" "$driver"
+rmdir sys/module/nvgpu
+expect 0 "$probe" noload "$runtime" "$driver" absent "$driver"
+expect 0 "$probe" noload "$mocks/control/static-runtime.so" "$driver" absent "$driver"
+expect 615 "$probe" call "$mocks/control/static-runtime.so" '$ORIGIN/../host/libcuda.so'
+# A tail call through the extension must preserve the outer requester's search.
+expect 615 env -u LD_LIBRARY_PATH "$probe" call "$mocks/control/requester.so" "$driver"
+expect 615 "$probe" call "$mocks/control/requester.so" '$ORIGIN/../host/libcuda.so'
+expect 615 "$probe" open "$mocks/host/$driver" call "$runtime" "$driver"
+expect 615 "$probe" open "$mocks/host/$driver" noload "$runtime" "$driver"
+expect 615 "$probe" call "$runtime" libcuda.so
+expect 7 "$probe" call "$runtime" libcaller-path.so
+expect 615 "$probe" call "$linked" unused
+
+# The selected driver needs its own compiler even when another object loaded the host's first.
+compiler=libnvidia-ptxjitcompiler.so.1
+expect 620 "$probe" open "$mocks/host/$compiler" call "$mocks/compat/$driver" "$compiler"
+expect 615 "$probe" open "$mocks/host/$compiler" call "$mocks/compat/$driver" "$mocks/host/$compiler"
+
+# The same foreign executable with an auditor, without a marker of its own.
+expect 620 env LD_AUDIT="$auditor" "$probe" call "$linked" unused
+expect 620 env LD_AUDIT="$auditor" "$probe" open "$runtime" call "$foreign" "$driver"
+# A relative library name still represents the original mapping after chdir.
+mkdir changed
+ln -s ../dev ../sys changed/
+ln -s "$output" indexed
+expect 620 env LD_AUDIT="$auditor" "$probe" open ./indexed/runtime/libcudart.so.13 chdir changed call "$foreign" "$driver"
+expect 620 env LD_AUDIT="$auditor" "$probe" open "$output/runtime/private/libcaller-path.so" call "$foreign" "$driver"
+expect 615 env LD_AUDIT="$auditor" "$probe" close "$runtime" call "$foreign" "$driver"
+expect 615 env LD_AUDIT="$auditor" "$probe" separate "$runtime" call "$foreign" "$driver"
+expect 615 env LD_AUDIT="$auditor" "$probe" open "$mocks/host/$driver" call "$linked" unused
+
+# An unmodified library can issue the request on behalf of a packaged executable.
+expect 620 "$output/bin/late" call "$foreign" "$driver"
+expect 620 "$loader" "$output/bin/late" call "$foreign" "$driver"
+
+# Both candidates apply only to their supported kernel branches. A driver
+# already bound remains the provider when another toolkit loads later.
+new=$profile/lib/libcudart.so.13
+old=$profile/lib/libcudart.so.12
+expect 619 "$profile/bin/consumer-12" call "$foreign" "$driver"
+expect 620 "$profile/bin/consumer-13" call "$foreign" "$driver"
+expect 620 env LD_AUDIT="$auditor" "$probe" open "$old" open "$new" call "$foreign" "$driver"
+expect 620 env LD_AUDIT="$auditor" "$probe" open "$new" open "$old" call "$foreign" "$driver"
+expect $'619\n619' env LD_AUDIT="$auditor" "$probe" open "$old" call "$foreign" "$driver" open "$new" call "$foreign" "$driver"
+# In stock processes only the library that opens the driver supplies policy.
+# Both libraries can already be mapped, in either order, without binding it.
+oldClient=$profile/lib/libclient-12.so
+newClient=$profile/lib/libclient-13.so
+echo 620.70.05 > sys/module/nvidia/version
+expect $'615\n615' "$probe" open "$oldClient" open "$newClient" absent "$driver" call "$oldClient" "$driver" call "$newClient" "$driver"
+expect $'620\n620' "$probe" open "$oldClient" open "$newClient" absent "$driver" call "$newClient" "$driver" call "$oldClient" "$driver"
+echo 610.1 > sys/module/nvidia/version
+expect 619 "$output/bin/direct"
+expect 619 env LD_AUDIT="$auditor" "$probe" open "$runtime" call "$foreign" "$driver"
+expect 615 env LD_AUDIT="$auditor" "$probe" open "$new" call "$foreign" "$driver"
+expect 615 "$probe" call "$runtime" "$driver"
+
+# Importing the Python adapter leaves the provider unbound until its first call.
+for entry in 615.71.09:620 625.1:615; do
+    printf '%s\n' "${entry%:*}" > sys/module/nvidia/version
+    expect "${entry#*:}" "${PYTHON:-python3}" -I -c '
+import ctypes, runpy, sys
+from pathlib import Path
+load = runpy.run_path(sys.argv[1])["load_driver"]
+assert "libcuda.so." not in Path("/proc/self/maps").read_text()
+print(ctypes.c_int.in_dll(load(), "fixture_id").value)' "$output/driver.py"
+done
+
+# A later auditor can retain the selected name after both drivers have unloaded.
+expect '' env -u LD_LIBRARY_PATH LD_AUDIT="$auditor:$mocks/control/retaining-auditor.so" \
+    "$mocks/control/retained-path" "$runtime"
diff --git a/pkgs/development/cuda-modules/packages/tests/driver-selection/consumer.rs b/pkgs/development/cuda-modules/packages/tests/driver-selection/consumer.rs
new file mode 100644
index 000000000000..78e96ebe0ea0
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/tests/driver-selection/consumer.rs
@@ -0,0 +1,37 @@
+#![cfg_attr(not(any(executable, downstream)), no_std)]
+
+#[cfg(by_name)]
+mod dl;
+#[cfg(not(any(executable, downstream)))]
+mod panic;
+
+#[cfg(not(any(empty, by_name)))]
+use core::ffi::{c_char, c_int};
+
+#[cfg(not(any(by_name, downstream, empty)))]
+#[unsafe(no_mangle)]
+pub extern "C" fn inspect(_: *const c_char, _: c_int) -> c_int {
+    unsafe extern "C" {
+        fn cuDriverGetVersion(version: *mut c_int) -> c_int;
+        static fixture_id: c_int;
+    }
+    let mut version = 0;
+    if unsafe { cuDriverGetVersion(&mut version) == 0 && version == fixture_id } {
+        version
+    } else {
+        -1
+    }
+}
+
+#[cfg(executable)]
+fn main() {
+    println!("{}", inspect(core::ptr::null(), 0));
+}
+
+#[cfg(downstream)]
+fn main() {
+    unsafe extern "C" {
+        fn inspect(name: *const c_char, flags: c_int) -> c_int;
+    }
+    std::process::exit(unsafe { inspect(c"libcuda.so.1".as_ptr(), 2) });
+}
diff --git a/pkgs/development/cuda-modules/packages/tests/driver-selection/dl.rs b/pkgs/development/cuda-modules/packages/tests/driver-selection/dl.rs
new file mode 100644
index 000000000000..9fd7c17b0bfd
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/tests/driver-selection/dl.rs
@@ -0,0 +1,42 @@
+// Each fixture is linked separately and uses a different subset of glibc's API.
+#![allow(dead_code)]
+
+use core::ffi::{c_char, c_int, c_void};
+
+pub const NOW: c_int = 2;
+pub const NOLOAD: c_int = 4;
+pub const NEW_NAMESPACE: isize = -1;
+
+#[link(name = "dl")]
+unsafe extern "C" {
+    #[cfg_attr(static_lookup, link_name = env!("CUDA_STATIC_LOOKUP_SYMBOL"))]
+    #[cfg_attr(forwarded_lookup, link_name = "forward")]
+    pub fn dlopen(name: *const c_char, flags: c_int) -> *mut c_void;
+    pub fn dlmopen(namespace: isize, name: *const c_char, flags: c_int) -> *mut c_void;
+    pub fn dlsym(handle: *mut c_void, name: *const c_char) -> *mut c_void;
+    pub fn dlclose(handle: *mut c_void) -> c_int;
+    pub fn dlerror() -> *const c_char;
+}
+
+pub unsafe fn fixture_id(handle: *mut c_void) -> Option<c_int> {
+    let value = unsafe { dlsym(handle, c"fixture_id".as_ptr()) }.cast::<c_int>();
+    unsafe { value.as_ref().copied() }
+}
+
+#[cfg(any(by_name, driver_note))]
+#[unsafe(no_mangle)]
+pub unsafe extern "C" fn inspect(name: *const c_char, flags: c_int) -> c_int {
+    let driver = unsafe { dlopen(name, flags) };
+    if driver.is_null() {
+        if flags & NOLOAD != 0 {
+            return 0;
+        }
+        unsafe extern "C" {
+            static stderr: *mut core::ffi::c_void;
+            fn fprintf(stream: *mut core::ffi::c_void, format: *const c_char, ...) -> c_int;
+        }
+        unsafe { fprintf(stderr, c"dlopen(%s): %s\n".as_ptr(), name, dlerror()) };
+        return -1;
+    }
+    unsafe { fixture_id(driver) }.unwrap_or(-1)
+}
diff --git a/pkgs/development/cuda-modules/packages/tests/driver-selection/forward.rs b/pkgs/development/cuda-modules/packages/tests/driver-selection/forward.rs
new file mode 100644
index 000000000000..39a2a01a5de7
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/tests/driver-selection/forward.rs
@@ -0,0 +1,12 @@
+#![no_std]
+#![feature(explicit_tail_calls)]
+#![allow(incomplete_features)]
+mod dl;
+
+use core::ffi::{c_char, c_int, c_void};
+
+// The extension must see the original requester's return address.
+#[unsafe(no_mangle)]
+pub unsafe extern "C" fn forward(name: *const c_char, flags: c_int) -> *mut c_void {
+    unsafe { become dl::dlopen(name, flags) }
+}
diff --git a/pkgs/development/cuda-modules/packages/tests/driver-selection/package.nix b/pkgs/development/cuda-modules/packages/tests/driver-selection/package.nix
new file mode 100644
index 000000000000..323748e4b94b
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/tests/driver-selection/package.nix
@@ -0,0 +1,173 @@
+{
+  autoAddCudaCompatRunpath,
+  buildEnv,
+  buildPackages,
+  callPackage,
+  cudaDriverSelector,
+  lib,
+  pythonDriverLookup,
+  runCommandCC,
+  stdenv,
+}:
+let
+  # Each fixture is a separate ELF executable or shared object at the system loader boundary.
+  fixtures = lib.fileset.toSource {
+    root = ./.;
+    fileset = lib.fileset.fileFilter (file: file.hasExt "rs") ./.;
+  };
+  rustc = ''${buildPackages.rustc}/bin/rustc --edition=2024 --target=${stdenv.hostPlatform.rust.rustcTargetSpec} -Clinker="$CC" -Cpanic=abort -Copt-level=2'';
+  shared = "${rustc} --crate-type=cdylib";
+  selector = cudaDriverSelector.override { hostRoot = "."; };
+  python = buildPackages.python3.withPackages (ps: [ ps.pyelftools ]);
+  redistSystem = if stdenv.hostPlatform.isAarch64 then "linux-sbsa" else "linux-x86_64";
+  installDriver = callPackage ../../cudaDriverSelector/install-driver.nix {
+    inherit redistSystem;
+    cudaDriverSelector = selector;
+  };
+  mock =
+    runCommandCC "mock-cuda-drivers"
+      {
+        version = "620.70.06";
+        outputs = [
+          "out"
+          "older"
+        ];
+      }
+      ''
+        mkdir -p "$out"/{compat,host,control} unknown/compat
+        provider() {
+          FIXTURE_ID="$1" NOTE_FORMAT="$2" DRIVER_BRANCHES="$3" ${shared} --cfg driver_note ${fixtures}/provider.rs \
+            -Clink-arg=-Wl,-soname,libcuda.so.1 -o "$4"
+        }
+        provider 615 2 615 unknown/compat/libcuda.so.615.71.09
+        ln -s libcuda.so.615.71.09 unknown/compat/libcuda.so.1
+        cp -L unknown/compat/libcuda.so.1 "$out/host/"
+        provider 620 1 615,620 "$out/compat/libcuda.so.620.70.06"
+        ln -s libcuda.so.620.70.06 "$out/compat/libcuda.so.1"
+        ln -s libcuda.so.1 "$out/host/libcuda.so"
+        mkdir -p "$older/compat"
+        provider 619 1 610,615 "$older/compat/libcuda.so.619.1"
+        ln -s libcuda.so.619.1 "$older/compat/libcuda.so.1"
+        companion=libnvidia-ptxjitcompiler.so
+        FIXTURE_ID=620 ${shared} ${fixtures}/provider.rs -Clink-arg=-Wl,-soname,$companion.1 -o "$out/compat/$companion.620"
+        ln -s "$companion.620" "$out/compat/$companion.1"
+        FIXTURE_ID=615 ${shared} ${fixtures}/provider.rs -Clink-arg=-Wl,-soname,$companion.1 -o "$out/host/$companion.1"
+        ${installDriver} "$out"
+        ${installDriver} "$older"
+        ${python.interpreter} -B ${../../cudaDriverSelector/elf}/manifest.py ${redistSystem} "$PWD/unknown"
+        diff -u <(printf '615.71.9\n\n%s\n' "$PWD/unknown/compat/libcuda.so.615.71.09") \
+          unknown/nix-support/nix-cuda-compat
+        ${rustc} ${fixtures}/probe.rs -o "$out/control/probe"
+        ${shared} --cfg by_name ${fixtures}/consumer.rs -o "$out/control/observer.so"
+        name=''${out##*/}
+        CUDA_STATIC_LOOKUP_SYMBOL="nix_cuda_dlopen_''${name%%-*}_archive" \
+          ${shared} --cfg by_name --cfg static_lookup ${fixtures}/consumer.rs \
+          -Clink-arg="$out/libexec/nix-cuda-static-lookup.o" -Clink-arg=-Wl,-z,defs -o "$out/control/static-runtime.so"
+        mkdir -p "$out/control/extension"
+        CUDA_BINDINGS_LOOKUP=__real_dlopen CUDA_BINDINGS_HOST_ANCHOR=absent-anchor.so \
+          ${selector.compileObject} nix_cuda_bindings explicit_tail_calls,link_llvm_intrinsics \
+          ${../../../../python-modules/cuda-bindings/driver-wrap.rs} -o bindings.o
+        ${selector.compileObject} forward explicit_tail_calls ${fixtures}/forward.rs -o forward.o
+        "$CC" -shared forward.o bindings.o -Wl,--wrap=dlopen,-z,defs -ldl -o "$out/control/extension/adapter.so"
+        ${shared} --cfg by_name --cfg forwarded_lookup ${fixtures}/consumer.rs \
+          -Clink-arg="$out/control/extension/adapter.so" '-Clink-arg=-Wl,-rpath,$ORIGIN/../host' -o "$out/control/requester.so"
+        ${shared} --cfg retain_paths ${fixtures}/auditor.rs -o "$out/control/retaining-auditor.so"
+        ${rustc} ${fixtures}/retained_path.rs -o "$out/control/retained-path"
+        ${shared} ${fixtures}/auditor.rs -o "$out/control/existing-audit.so"
+      '';
+  hook =
+    cuda_compat:
+    autoAddCudaCompatRunpath.override {
+      inherit cuda_compat;
+      # These mock redistributables model a server toolkit even in an Orin package set.
+      backendStdenv = {
+        hostRedistSystem = redistSystem;
+        cudaCapabilities = [ "9.0" ];
+      };
+      cudaDriverSelector = selector;
+    };
+  pythonAdapter = pythonDriverLookup.override { autoAddCudaCompatRunpath = hook mock; };
+  runtime =
+    major: candidate:
+    stdenv.mkDerivation {
+      name = "mock-cuda-runtime-${major}";
+      phases = [
+        "installPhase"
+        "fixupPhase"
+      ];
+      nativeBuildInputs = [ (hook candidate) ];
+      cudaCompatWrapDlopen = "${candidate}/nix-support/nix-cuda-compat";
+      installPhase = ''
+        mkdir -p "$out"/{lib,bin}
+        # A runtime can supply policy even when another library opens the driver.
+        ${shared} --cfg empty ${fixtures}/consumer.rs -Clink-arg=-Wl,-soname,libcudart.so.${major} -o "$out/lib/libcudart.so.${major}"
+        ${shared} --cfg by_name ${fixtures}/consumer.rs -o "$out/lib/libclient-${major}.so"
+        cp ${mock}/control/probe "$out/bin/consumer-${major}"
+      '';
+    };
+  profile = buildEnv {
+    name = "mock-cuda-driver-profile";
+    paths = [
+      (runtime "12" mock.older)
+      (runtime "13" mock)
+    ];
+  };
+in
+stdenv.mkDerivation {
+  name = "cuda-driver-selection-test";
+  strictDeps = true;
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+  nativeBuildInputs = [
+    (hook mock.older)
+    (hook mock)
+    buildPackages.binutils
+  ];
+  cudaCompatWrapDlopen = "${mock}/nix-support/nix-cuda-compat";
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out"/{bin,linked,runtime/private}
+    cp ${pythonAdapter} "$out/driver.py"
+    ${rustc} --cfg executable ${fixtures}/consumer.rs -Clink-arg=${mock}/host/libcuda.so.1 \
+      -Clink-arg=-Wl,--audit,${mock}/control/existing-audit.so -o "$out/bin/direct"
+    ${shared} ${fixtures}/consumer.rs -Clink-arg=${mock}/host/libcuda.so.1 -o "$out/linked/plugin.so"
+    ${shared} --cfg by_name ${fixtures}/consumer.rs '-Clink-arg=-Wl,-soname,libcudart.so.13,-rpath,$ORIGIN/private' \
+      -o "$out/runtime/libcudart.so.13"
+    FIXTURE_ID=7 ${shared} ${fixtures}/provider.rs -o "$out/runtime/private/libcaller-path.so"
+    cp ${mock}/control/probe "$out/bin/late"
+    runHook postInstall
+  '';
+  # Structural checks also run on foreign target binaries.
+  postPhases = [ "checkDriverSelection" ];
+  checkDriverSelection = ''
+    # A downstream executable must still link after the runtime's import was renamed.
+    ${rustc} --cfg downstream ${fixtures}/consumer.rs -Clink-arg=-fuse-ld=bfd -Clink-arg=-Wl,--no-allow-shlib-undefined \
+      -Clink-arg="$out/runtime/libcudart.so.13" -o downstream
+    audit=$(${stdenv.cc.targetPrefix}readelf -Wd "$out/bin/direct" | grep -E '\((AUDIT|DEPAUDIT)\)')
+    grep -F '${mock}/control/existing-audit.so' <<< "$audit"
+    grep -F '${selector}/lib/libnix-cuda-audit.so' <<< "$audit"
+    helper=${mock}/libexec/libnix-cuda-driver-lookup.so
+    search=$(${stdenv.cc.targetPrefix}readelf -Wd "$helper" | sed -nE 's/.*\((RPATH|RUNPATH)\).* \[(.*)\]$/\1 \2/p')
+    [[ $search == "RPATH ${mock}/libexec/driver" ]]
+    index="$out/nix-support/cuda-driver-selection"
+    [[ -f "$index" && ! -L "$index" ]]
+    expected=$(printf '%s\n' ${mock}/nix-support/nix-cuda-compat ${mock.older}/nix-support/nix-cuda-compat | sort)
+    test "$(sort "$index")" = "$expected"
+    for dir in "$out/bin" "$out/linked" "$out/runtime" "${profile}/bin" "${profile}/lib"; do
+      test ! -e "$dir/nix-cuda-compat"
+    done
+    for major in 12 13; do
+      executable=$(realpath "${profile}/bin/consumer-$major")
+      test -s "''${executable%/bin/*}/nix-support/cuda-driver-selection"
+    done
+    ${lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      PYTHON=${buildPackages.python3.interpreter} bash ${./check.sh} "$out" "${mock}" "${selector}/lib/libnix-cuda-audit.so" "${profile}" \
+        "${stdenv.cc.bintools.dynamicLinker}" ${if stdenv.hostPlatform.isAarch64 then "615" else "620"}
+    ''}
+  '';
+  meta.platforms = [
+    "aarch64-linux"
+    "x86_64-linux"
+  ];
+}
diff --git a/pkgs/development/cuda-modules/packages/tests/driver-selection/panic.rs b/pkgs/development/cuda-modules/packages/tests/driver-selection/panic.rs
new file mode 100644
index 000000000000..0e77663eb56e
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/tests/driver-selection/panic.rs
@@ -0,0 +1,9 @@
+#[link(name = "c")]
+unsafe extern "C" {
+    pub fn abort() -> !;
+}
+
+#[panic_handler]
+fn panic(_: &core::panic::PanicInfo<'_>) -> ! {
+    unsafe { abort() }
+}
diff --git a/pkgs/development/cuda-modules/packages/tests/driver-selection/probe.rs b/pkgs/development/cuda-modules/packages/tests/driver-selection/probe.rs
new file mode 100644
index 000000000000..b14cf4db465c
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/tests/driver-selection/probe.rs
@@ -0,0 +1,58 @@
+mod dl;
+
+use std::env;
+use std::ffi::{CStr, CString, c_char, c_int};
+use std::os::unix::ffi::OsStrExt;
+
+// Each open handle remains in its namespace until an explicit close action.
+fn main() -> Result<(), Box<dyn std::error::Error>> {
+    let mut args = env::args_os().skip(1);
+    while let Some(action) = args.next() {
+        let path = args.next().ok_or("missing library path")?;
+        let action = action.to_str().ok_or("invalid action")?;
+        if action == "chdir" {
+            env::set_current_dir(path)?;
+            continue;
+        }
+        let path = CString::new(path.as_bytes())?;
+        if action == "absent" {
+            if !unsafe { dl::dlopen(path.as_ptr(), dl::NOLOAD | dl::NOW) }.is_null() {
+                return Err(format!("{path:?} was already loaded").into());
+            }
+            continue;
+        }
+
+        let handle = if action == "separate" {
+            unsafe { dl::dlmopen(dl::NEW_NAMESPACE, path.as_ptr(), dl::NOW) }
+        } else {
+            unsafe { dl::dlopen(path.as_ptr(), dl::NOW) }
+        };
+        if handle.is_null() {
+            let error = unsafe { CStr::from_ptr(dl::dlerror()) };
+            return Err(format!("{path:?}: {}", error.to_string_lossy()).into());
+        }
+        match action {
+            "open" | "separate" => (),
+            "close" if unsafe { dl::dlclose(handle) } == 0 => (),
+            "close" => return Err(format!("could not close {path:?}").into()),
+            "call" | "noload" => {
+                let name = args.next().ok_or("missing driver name")?;
+                let name = CString::new(name.as_bytes())?;
+                let address = unsafe { dl::dlsym(handle, c"inspect".as_ptr()) };
+                if address.is_null() {
+                    return Err(format!("{path:?} does not export inspect").into());
+                }
+                let inspect: unsafe extern "C" fn(*const c_char, c_int) -> c_int =
+                    unsafe { std::mem::transmute(address) };
+                let flags = if action == "noload" {
+                    dl::NOW | dl::NOLOAD
+                } else {
+                    dl::NOW
+                };
+                println!("{}", unsafe { inspect(name.as_ptr(), flags) });
+            }
+            _ => return Err(format!("unknown probe action {action}").into()),
+        }
+    }
+    Ok(())
+}
diff --git a/pkgs/development/cuda-modules/packages/tests/driver-selection/provider.rs b/pkgs/development/cuda-modules/packages/tests/driver-selection/provider.rs
new file mode 100644
index 000000000000..cc3e29e2d7a7
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/tests/driver-selection/provider.rs
@@ -0,0 +1,64 @@
+#![no_std]
+
+#[cfg(driver_note)]
+mod dl;
+mod panic;
+
+use core::ffi::c_int;
+const ID: c_int = match c_int::from_str_radix(env!("FIXTURE_ID"), 10) {
+    Ok(id) => id,
+    Err(_) => panic!("FIXTURE_ID must be an integer"),
+};
+
+#[cfg(driver_note)]
+mod driver_note {
+    const OWNER: &[u8; 19] = b"NVIDIA Corporation\0";
+    const POLICY: &[u8] = concat!(
+        "{\"format\":",
+        env!("NOTE_FORMAT"),
+        ",\"driver\":[",
+        env!("DRIVER_BRANCHES"),
+        "]}\0"
+    )
+    .as_bytes();
+
+    // ELF aligns both the owner and the descriptor to four bytes.
+    #[repr(C, align(4))]
+    struct Aligned<const N: usize>([u8; N]);
+
+    #[repr(C)]
+    struct Note {
+        namesz: u32,
+        descsz: u32,
+        kind: u32,
+        name: Aligned<{ OWNER.len() }>,
+        desc: Aligned<{ POLICY.len() }>,
+    }
+
+    #[used]
+    #[unsafe(link_section = ".note.cuda.fwd_compatibility")]
+    static NOTE: Note = Note {
+        namesz: OWNER.len() as u32,
+        descsz: POLICY.len() as u32,
+        kind: 0,
+        name: Aligned(*OWNER),
+        desc: Aligned(*POLICY.as_array().unwrap()),
+    };
+}
+
+#[unsafe(no_mangle)]
+pub static mut fixture_id: c_int = ID;
+
+#[cfg(driver_note)]
+#[unsafe(no_mangle)]
+pub unsafe extern "C" fn cuDriverGetVersion(version: *mut c_int) -> c_int {
+    unsafe { version.write(ID) };
+    0
+}
+
+#[cfg(driver_note)]
+#[unsafe(no_mangle)]
+pub extern "C" fn cuInit(_: u32) -> c_int {
+    // Loading a driver must leave initialization to the application.
+    unsafe { panic::abort() }
+}
diff --git a/pkgs/development/cuda-modules/packages/tests/driver-selection/retained_path.rs b/pkgs/development/cuda-modules/packages/tests/driver-selection/retained_path.rs
new file mode 100644
index 000000000000..e2d4caa3363a
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/tests/driver-selection/retained_path.rs
@@ -0,0 +1,20 @@
+mod dl;
+
+use std::ffi::CString;
+
+fn main() -> Result<(), Box<dyn std::error::Error>> {
+    let path = std::env::args_os().nth(1).ok_or("missing requester")?;
+    let path = CString::new(path.as_encoded_bytes())?;
+    let requester = unsafe { dl::dlopen(path.as_ptr(), dl::NOW) };
+    assert!(!requester.is_null());
+    for (kernel, expected) in [("615.1", 620), ("610.1", 619)] {
+        std::fs::write("sys/module/nvidia/version", kernel)?;
+        let driver = unsafe { dl::dlopen(c"libcuda.so.1".as_ptr(), dl::NOW) };
+        assert!(!driver.is_null());
+        assert_eq!(unsafe { dl::fixture_id(driver) }, Some(expected));
+        assert_eq!(unsafe { dl::dlclose(driver) }, 0);
+    }
+    assert_eq!(unsafe { dl::dlclose(requester) }, 0);
+    assert!(!unsafe { dl::dlopen(c"verify-retained-audit-path.so".as_ptr(), dl::NOW) }.is_null());
+    Ok(())
+}
diff --git a/pkgs/development/python-modules/cuda-bindings/13_4.nix b/pkgs/development/python-modules/cuda-bindings/13_4.nix
index d6767bfa48ee..3c5a9ea4ac6c 100644
--- a/pkgs/development/python-modules/cuda-bindings/13_4.nix
+++ b/pkgs/development/python-modules/cuda-bindings/13_4.nix
@@ -8,7 +8,6 @@
 
   nvidiaLibsPatch = replaceVars ./patch-nvidia-libs-paths_13_4.patch {
     inherit (cudaLibPaths)
-      libcuda
       libcudart
       libcudla
       libcufile
diff --git a/pkgs/development/python-modules/cuda-bindings/13_5.nix b/pkgs/development/python-modules/cuda-bindings/13_5.nix
index 2923c76016bd..43281e807c0e 100644
--- a/pkgs/development/python-modules/cuda-bindings/13_5.nix
+++ b/pkgs/development/python-modules/cuda-bindings/13_5.nix
@@ -11,7 +11,6 @@
 
   nvidiaLibsPatch = replaceVars ./patch-nvidia-libs-paths_13_5.patch {
     inherit (cudaLibPaths)
-      libcuda
       libcudart
       libcudla
       libcufile
diff --git a/pkgs/development/python-modules/cuda-bindings/default.nix b/pkgs/development/python-modules/cuda-bindings/default.nix
index f3f449d0155e..4f16a584b185 100644
--- a/pkgs/development/python-modules/cuda-bindings/default.nix
+++ b/pkgs/development/python-modules/cuda-bindings/default.nix
@@ -28,16 +28,9 @@
 
 let
   cudaVersion = cudaPackages.cudaMajorMinorVersion;
+  inherit (cudaPackages.autoAddCudaCompatRunpath) driverLookup;
 
   cudaLibPaths = {
-    libcuda =
-      # Use cuda_compat to provide libcuda.so from its `compat` directory
-      if (cudaPackages.cuda_compat.meta.available or false) then
-        "${cudaPackages.cuda_compat}/compat"
-
-      # Else, use the host CUDA driver library
-      else
-        "${addDriverRunpath.driverLink}/lib";
     libcudart = lib.getLib cudaPackages.cuda_cudart;
     # libcudla is only available on Xavier and Orin Jetson devices
     libcudla =
@@ -106,23 +99,16 @@ buildPythonPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/${versionSpecificAttrs.sourceDir or "cuda_bindings"}";
 
-  postPatch =
-    # Since 13.4, libcuda is loaded from driver_linux.pyx, handled by nvidiaLibsPatch
-    lib.optionalString (cudaOlder "13.4") ''
-      substituteInPlace cuda/bindings/_internal/nvjitlink_linux.pyx \
-        --replace-fail \
-          "handle = dlopen('libcuda.so.1'" \
-          "handle = dlopen('${cudaLibPaths.libcuda}/libcuda.so.1'"
-
-      substituteInPlace cuda/bindings/_bindings/cydriver.pyx.in \
-        --replace-fail \
-          "path = 'libcuda.so.1'" \
-          "path = '${cudaLibPaths.libcuda}/libcuda.so.1'"
-    ''
-    + (versionSpecificAttrs.postPatch or "");
+  postPatch = versionSpecificAttrs.postPatch or "";
 
   preBuild = ''
     export CUDA_PYTHON_PARALLEL_LEVEL=$NIX_BUILD_CORES
+    CUDA_BINDINGS_LOOKUP=${driverLookup.symbol or "__real_dlopen"} \
+      CUDA_BINDINGS_HOST_ANCHOR=${cudaPackages.pythonDriverLookup.host} \
+      ${cudaPackages.cudaDriverSelector.compileObject} nix_cuda_bindings explicit_tail_calls,link_llvm_intrinsics \
+        ${./driver-wrap.rs} -o "$TMPDIR/nix-cuda-bindings.o"
+    $AR rcs "$TMPDIR/libnix-cuda-bindings.a" "$TMPDIR/nix-cuda-bindings.o"
+    export NIX_LDFLAGS+=" --wrap=dlopen $TMPDIR/libnix-cuda-bindings.a --push-state --as-needed ${driverLookup.path or ""} --pop-state"
   '';
 
   build-system = [
diff --git a/pkgs/development/python-modules/cuda-bindings/driver-wrap.rs b/pkgs/development/python-modules/cuda-bindings/driver-wrap.rs
new file mode 100644
index 000000000000..22172e39606d
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-bindings/driver-wrap.rs
@@ -0,0 +1,62 @@
+#![no_std]
+#![feature(explicit_tail_calls, link_llvm_intrinsics)]
+#![allow(incomplete_features, internal_features)]
+
+use core::ffi::{c_char, c_int, c_void};
+use core::mem::MaybeUninit;
+
+type Handle = *mut c_void;
+const RTLD_NOLOAD: c_int = 4;
+const HOST_ANCHOR: &[u8] = concat!(env!("CUDA_BINDINGS_HOST_ANCHOR"), "\0").as_bytes();
+
+#[repr(C)]
+struct DlInfo {
+    filename: *const c_char,
+    base: *const c_void,
+    symbol: *const c_char,
+    address: *const c_void,
+}
+
+unsafe extern "C" {
+    fn __real_dlopen(name: *const c_char, flags: c_int) -> Handle;
+    #[link_name = env!("CUDA_BINDINGS_LOOKUP")]
+    fn lookup(name: *const c_char, flags: c_int) -> Handle;
+    fn strcmp(left: *const c_char, right: *const c_char) -> c_int;
+    fn dladdr(address: *const c_void, info: *mut DlInfo) -> c_int;
+    fn dlclose(handle: Handle) -> c_int;
+    #[link_name = "llvm.returnaddress"]
+    fn return_address(level: i32) -> *const c_void;
+}
+
+unsafe fn image(address: *const c_void) -> Option<*const c_void> {
+    let mut info = MaybeUninit::<DlInfo>::uninit();
+    unsafe { (dladdr(address, info.as_mut_ptr()) != 0).then(|| (*info.as_ptr()).base) }
+}
+
+// Each extension must bind references to its own copy of the wrapper.
+core::arch::global_asm!(".hidden __wrap_dlopen");
+
+#[unsafe(no_mangle)]
+unsafe extern "C" fn __wrap_dlopen(name: *const c_char, flags: c_int) -> Handle {
+    unsafe {
+        if name.is_null() || flags & RTLD_NOLOAD != 0 || strcmp(name, c"libcuda.so.1".as_ptr()) != 0
+        {
+            become __real_dlopen(name, flags);
+        }
+        // An upstream tail call can leave the return address in another DSO.
+        // Only an extension's own driver requests get its host-directory retry.
+        let caller = image(return_address(0));
+        if caller.is_none() || caller != image(__wrap_dlopen as *const c_void) {
+            become lookup(name, flags);
+        }
+        let mut driver = lookup(name, flags);
+        if driver.is_null() {
+            let anchor = __real_dlopen(HOST_ANCHOR.as_ptr().cast(), flags);
+            if !anchor.is_null() {
+                driver = __real_dlopen(name, flags);
+                dlclose(anchor);
+            }
+        }
+        driver
+    }
+}
diff --git a/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_4.patch b/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_4.patch
index 8145ba7739b1..8e1cedd999fd 100644
--- a/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_4.patch
+++ b/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_4.patch
@@ -51,22 +51,18 @@ index 6fc1ca20c77..6090745eb4e 100644
  
  from .utils import FunctionNotFoundError, NotSupportedError
 -from cuda.pathfinder import load_nvidia_dynamic_lib
-+from ctypes import CDLL
++cimport cuda.bindings._lib.dlfcn as dlfcn
  
  
  ###############################################################################
-@@ -3785,7 +3785,13 @@ cpdef _inspect_function_pointer(str name):
+@@ -3785,7 +3785,9 @@ cpdef _inspect_function_pointer(str name):
  
  
  cdef void* load_library() except* with gil:
 -    cdef uintptr_t handle = load_nvidia_dynamic_lib("cuda")._handle_uint
-+    # Search like the dynamic linker would for a library with the driver link in its RUNPATH: LD_LIBRARY_PATH
-+    # first (e.g. a host driver exposed by nixglhost or a container runtime), then the configured path.
-+    cdef uintptr_t handle
-+    try:
-+        handle = CDLL("libcuda.so.1")._handle
-+    except OSError:
-+        handle = CDLL("@libcuda@/libcuda.so.1")._handle
++    cdef void *handle = dlfcn.dlopen("libcuda.so.1", dlfcn.RTLD_NOW)
++    if handle == NULL:
++        raise OSError(dlfcn.dlerror().decode())
      return <void*>handle
  
  
@@ -190,7 +186,7 @@ diff --git a/cuda_bindings/cuda/bindings/_internal/runtime_linux.pyx b/cuda_bind
 index 1ae37127bd1..eb7b9054cf1 100644
 --- a/cuda_bindings/cuda/bindings/_internal/runtime_linux.pyx
 +++ b/cuda_bindings/cuda/bindings/_internal/runtime_linux.pyx
-@@ -9,11 +9,19 @@ import os
+@@ -9,11 +9,11 @@ import os
  
  from libc.stdint cimport uintptr_t
  
@@ -200,18 +196,10 @@ index 1ae37127bd1..eb7b9054cf1 100644
  cimport cuda.bindings._internal.runtime_ptds as ptds
  cimport cython
  
-+try:
-+    CDLL("libcuda.so.1")
-+except OSError:
-+    try:
-+        CDLL("@libcuda@/libcuda.so.1")
-+    except OSError:
-+        pass
-+
  
  ###############################################################################
  # Per-thread default stream dispatch
-@@ -50,14 +58,14 @@ include "../_lib/cyruntime/cyruntime.pxi"
+@@ -50,14 +50,14 @@ include "../_lib/cyruntime/cyruntime.pxi"
  cdef cudaError_t _getLocalRuntimeVersion(int* runtimeVersion) except ?cudaErrorCallRequiresNewerDriver nogil:
      # Load cudart dynamically to read its embedded version number.
      with gil:
diff --git a/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_5.patch b/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_5.patch
index add4eda3eb02..8f4b9cbffcdb 100644
--- a/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_5.patch
+++ b/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_5.patch
@@ -51,22 +51,18 @@ index a1a4472fe91..965d1bae5da 100644
  
  from .utils import FunctionNotFoundError, NotSupportedError
 -from cuda.pathfinder import load_nvidia_dynamic_lib
-+from ctypes import CDLL
++cimport cuda.bindings._lib.dlfcn as dlfcn
  
  
  ###############################################################################
-@@ -3799,7 +3799,13 @@ cpdef _inspect_function_pointer(str name):
+@@ -3799,7 +3799,9 @@ cpdef _inspect_function_pointer(str name):
  
  
  cdef void* load_library() except* with gil:
 -    cdef uintptr_t handle = load_nvidia_dynamic_lib("cuda")._handle_uint
-+    # Search like the dynamic linker would for a library with the driver link in its RUNPATH: LD_LIBRARY_PATH
-+    # first (e.g. a host driver exposed by nixglhost or a container runtime), then the configured path.
-+    cdef uintptr_t handle
-+    try:
-+        handle = CDLL("libcuda.so.1")._handle
-+    except OSError:
-+        handle = CDLL("@libcuda@/libcuda.so.1")._handle
++    cdef void *handle = dlfcn.dlopen("libcuda.so.1", dlfcn.RTLD_NOW)
++    if handle == NULL:
++        raise OSError(dlfcn.dlerror().decode())
      return <void*>handle
  
  
@@ -190,7 +186,7 @@ diff --git a/cuda_bindings_13/cuda/bindings/_internal/runtime_linux.pyx b/cuda_b
 index 0cbc3454ba2..6be8b7961e9 100644
 --- a/cuda_bindings_13/cuda/bindings/_internal/runtime_linux.pyx
 +++ b/cuda_bindings_13/cuda/bindings/_internal/runtime_linux.pyx
-@@ -9,11 +9,19 @@ import os
+@@ -9,11 +9,11 @@ import os
  
  from libc.stdint cimport uintptr_t
  
@@ -200,18 +196,10 @@ index 0cbc3454ba2..6be8b7961e9 100644
  cimport cuda.bindings._internal.runtime_ptds as ptds
  cimport cython
  
-+try:
-+    CDLL("libcuda.so.1")
-+except OSError:
-+    try:
-+        CDLL("@libcuda@/libcuda.so.1")
-+    except OSError:
-+        pass
-+
  
  ###############################################################################
  # Per-thread default stream dispatch
-@@ -50,14 +58,14 @@ include "../_lib/cyruntime/cyruntime.pxi"
+@@ -50,14 +50,14 @@ include "../_lib/cyruntime/cyruntime.pxi"
  cdef cudaError_t _getLocalRuntimeVersion(int* runtimeVersion) except ?cudaErrorCallRequiresNewerDriver nogil:
      # Load cudart dynamically to read its embedded version number.
      with gil:
diff --git a/pkgs/development/python-modules/cuda-tile/default.nix b/pkgs/development/python-modules/cuda-tile/default.nix
index 5ec832843a2a..3a6b5a15ad65 100644
--- a/pkgs/development/python-modules/cuda-tile/default.nix
+++ b/pkgs/development/python-modules/cuda-tile/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  addDriverRunpath,
   config,
   buildPythonPackage,
   fetchFromGitHub,
@@ -33,14 +32,6 @@
   cuda-tile,
 }:
 let
-  libCudaDir =
-    # `cuda_compat` provides a newer `libcuda.so` in its `compat` directory
-    if (cudaPackages.cuda_compat.meta.available or false) then
-      "${cudaPackages.cuda_compat}/compat"
-    # Else: the host driver library
-    else
-      "${addDriverRunpath.driverLink}/lib";
-
   # https://github.com/NVIDIA/cutile-python/blob/v1.7.0/cmake/FetchXLAHeaders.cmake#L5-L6
   xla = fetchFromGitHub {
     owner = "openxla";
@@ -67,7 +58,9 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools==84.0.0" "setuptools"
+      --replace-fail \
+        "setuptools==84.0.0" \
+        "setuptools"
   ''
   # Otherwise fails to find libc
   # xla_ffi.cpp:(.text+0x308): undefined reference to `__stack_chk_fail'
@@ -92,12 +85,12 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
   + ''
     echo "${finalAttrs.version}" >src/cuda/tile/VERSION
   ''
-  # `libcuda.so.1` is loaded by name, which the dynamic loader doesn't find outside of FHS dirs
   + ''
+    cp ${cudaPackages.pythonDriverLookup} src/cuda/tile/_nix_driver.py
     substituteInPlace src/cuda/tile/_load_libcuda.py \
       --replace-fail \
-        '_dll = CDLL("libcuda.so.1")' \
-        '_dll = CDLL("${libCudaDir}/libcuda.so.1")'
+        'from ctypes import CDLL' \
+        'from ._nix_driver import load_driver as CDLL'
   ''
   # Use tileiras from Nixpkgs instead of searching for it in /usr/local/cuda*, which is the last place cuTile looks
   # (after the nvidia-cuda-tileiras Python package, PATH, and $CUDA_HOME/bin).
diff --git a/pkgs/development/python-modules/numba-cuda/default.nix b/pkgs/development/python-modules/numba-cuda/default.nix
index 6428a264e7d0..4fb2d0334c99 100644
--- a/pkgs/development/python-modules/numba-cuda/default.nix
+++ b/pkgs/development/python-modules/numba-cuda/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   config,
-  addDriverRunpath,
   buildPythonPackage,
   cudaPackages,
   fetchFromGitHub,
@@ -37,14 +36,6 @@ let
     else
       lib.getLib cudaPackages.libnvvm;
 
-  libCudaDir =
-    # `cuda_compat` provides `libcuda.so` in its `compat` directory
-    if (cudaPackages.cuda_compat.meta.available or false) then
-      "${cudaPackages.cuda_compat}/compat"
-    # Else: the host driver library
-    else
-      "${addDriverRunpath.driverLink}/lib";
-
   cudartInclude = "${lib.getInclude cudaPackages.cuda_cudart}/include";
   # `cuda/atomic` & al., to compile the NRT headers with NVRTC
   ccclInclude = "${lib.getInclude cudaPackages.cccl}/include";
@@ -83,17 +74,15 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
           "if numpy_version >= (2, 0):" \
           "if (2, 0) <= numpy_version < (2, 5):"
     ''
-    # `libcuda.so` is looked up in hardcoded FHS dirs, and the `NUMBA_CUDA_DRIVER` override is gone
     + ''
-      substituteInPlace numba_cuda/numba/cuda/cudadrv/driver.py \
-        --replace-fail \
-          'dldir = ["/usr/lib", "/usr/lib64"]' \
-          'dldir = ["${libCudaDir}"]'
+      cp ${cudaPackages.pythonDriverLookup} numba_cuda/numba/cuda/cudadrv/_nix_driver.py
     ''
     # Expanded at parse time even when overridden, making the build log look like `make` failed
     + ''
       substituteInPlace testing/Makefile \
-        --replace-fail "GPU_CC := " "GPU_CC ?= "
+        --replace-fail \
+          "GPU_CC := " \
+          "GPU_CC ?= "
     ''
     # `determine_include_flags()` wants a single `INCLUDES=` line from `nvcc -v`; nixpkgs' prints
     # two, neither carrying the runtime headers
diff --git a/pkgs/development/python-modules/numba-cuda/nvidia-libs-paths.patch b/pkgs/development/python-modules/numba-cuda/nvidia-libs-paths.patch
index 813c64f0a40f..eb7793a87ba8 100644
--- a/pkgs/development/python-modules/numba-cuda/nvidia-libs-paths.patch
+++ b/pkgs/development/python-modules/numba-cuda/nvidia-libs-paths.patch
@@ -92,3 +92,18 @@ index 8eb881b..73e05ae 100644
  
      if config.CUDA_NVRTC_EXTRA_SEARCH_PATHS:
          extra_includes = config.CUDA_NVRTC_EXTRA_SEARCH_PATHS.split(":")
+--- a/numba_cuda/numba/cuda/cudadrv/driver.py
++++ b/numba_cuda/numba/cuda/cudadrv/driver.py
+@@ -165,10 +165,9 @@
+         dldir = ["/usr/local/cuda/lib"]
+         dlnames = ["libcuda.dylib"]
+     else:
+-        # Assume to be *nix like
+-        dlloader = ctypes.CDLL
++        from ._nix_driver import load_driver as dlloader
+         dldir = ["/usr/lib", "/usr/lib64"]
+-        dlnames = ["libcuda.so", "libcuda.so.1"]
++        dlnames = ["libcuda.so.1", "libcuda.so"]
+
+     # First search for the name in the default library path.
+     # If that is not found, try specific common paths.
diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index ea3475c8cafb..a2be5c4f0c9d 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -27,7 +27,6 @@
   python,
 
   # CUDA-only dependencies:
-  addDriverRunpath,
   autoAddDriverRunpath,
   cudaPackages,
 
@@ -47,13 +46,6 @@ let
     else
       "${lib.getLib cudaPackages.libnvvm}";
 
-  libCudaDir =
-    # Use cuda_compat to provide libcuda.so from its `compat` directory
-    if (cudaPackages.cuda_compat.meta.available or false) then
-      "${cudaPackages.cuda_compat}/compat"
-    # Else, use the host CUDA driver library
-    else
-      "${addDriverRunpath.driverLink}/lib";
 in
 buildPythonPackage (finalAttrs: {
   version = "0.67.0";
@@ -79,7 +71,6 @@ buildPythonPackage (finalAttrs: {
     # Hardcode the paths of the NVIDIA libraries which numba looks up at runtime, instead of
     # relying on its discovery heuristics (conda environment, `CUDA_HOME`, `/usr/local/cuda`, ...)
     (replaceVars ./nvidia-libs-paths.patch {
-      libcuda = libCudaDir;
       libcudart = lib.getLib cudaPackages.cuda_cudart;
       libcudart_static = lib.getOutput "static" cudaPackages.cuda_cudart;
       libnvrtc = lib.getLib cudaPackages.cuda_nvrtc;
@@ -87,6 +78,10 @@ buildPythonPackage (finalAttrs: {
     })
   ];
 
+  postPatch = lib.optionalString cudaSupport ''
+    cp ${cudaPackages.pythonDriverLookup} numba/cuda/cudadrv/_nix_driver.py
+  '';
+
   build-system = [
     setuptools
     numpy
diff --git a/pkgs/development/python-modules/numba/nvidia-libs-paths.patch b/pkgs/development/python-modules/numba/nvidia-libs-paths.patch
index f9f95e1ca4d6..1591dc8ed984 100644
--- a/pkgs/development/python-modules/numba/nvidia-libs-paths.patch
+++ b/pkgs/development/python-modules/numba/nvidia-libs-paths.patch
@@ -28,16 +28,18 @@ index 8ff96640d..7eb262a22 100644
          }
          # Cache result
          get_cuda_paths._cached_result = d
-diff --git a/numba/cuda/cudadrv/driver.py b/numba/cuda/cudadrv/driver.py
-index bea271fce..79312f1ae 100644
 --- a/numba/cuda/cudadrv/driver.py
 +++ b/numba/cuda/cudadrv/driver.py
-@@ -118,7 +118,7 @@ def locate_driver_and_loader():
+@@ -116,10 +116,9 @@
+         dldir = ['/usr/local/cuda/lib']
+         dlnames = ['libcuda.dylib']
      else:
-         # Assume to be *nix like
-         dlloader = ctypes.CDLL
--        dldir = ['/usr/lib', '/usr/lib64']
-+        dldir = ['@libcuda@']
-         dlnames = ['libcuda.so', 'libcuda.so.1']
+-        # Assume to be *nix like
+-        dlloader = ctypes.CDLL
++        from ._nix_driver import load_driver as dlloader
+         dldir = ['/usr/lib', '/usr/lib64']
+-        dlnames = ['libcuda.so', 'libcuda.so.1']
++        dlnames = ['libcuda.so.1', 'libcuda.so']
  
      if envpath:
+         try:
diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index cf054210a34b..1ffe6b3e6ff4 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -175,8 +175,6 @@ let
   supportedCudaCapabilities = lists.intersectLists flags.cudaCapabilities supportedTorchCudaCapabilities;
   unsupportedCudaCapabilities = lists.subtractLists supportedCudaCapabilities flags.cudaCapabilities;
 
-  isCudaJetson = cudaSupport && cudaPackages.flags.isJetsonBuild;
-
   # Use trivial.warnIf to print a warning if any unsupported GPU targets are specified.
   gpuArchWarner =
     supported: unsupported:
@@ -639,7 +637,6 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
       cuda_nvcc
     ]
   )
-  ++ lib.optionals isCudaJetson [ cudaPackages.autoAddCudaCompatRunpath ]
   # FindMPI locates MPI through its compiler wrappers (mpicc, mpicxx), which must be on PATH.
   ++ lib.optionals MPISupport [ mpi ]
   ++ lib.optionals rocmSupport [ rocmtoolkit_joined ];
diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 8b14479fa0c3..1535c93efac7 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -332,8 +332,6 @@ let
   supportedCudaCapabilities = lists.intersectLists flags.cudaCapabilities supportedTorchCudaCapabilities;
   unsupportedCudaCapabilities = lists.subtractLists supportedCudaCapabilities flags.cudaCapabilities;
 
-  isCudaJetson = cudaSupport && cudaPackages.flags.isJetsonBuild;
-
   # Use trivial.warnIf to print a warning if any unsupported GPU targets are specified.
   gpuArchWarner =
     supported: unsupported:
@@ -460,9 +458,6 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
   ++ lib.optionals cudaSupport [
     cudaPackages.cuda_nvcc
     autoAddDriverRunpath
-  ]
-  ++ lib.optionals isCudaJetson [
-    cudaPackages.autoAddCudaCompatRunpath
   ];
 
   build-system = [
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 4fc6dea92528..56414fb84b7b 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -348,17 +348,6 @@ let
       '';
     };
 
-    enableCudaDriverCompat = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        Whether to enable the cuda_compat package which provides user mode backports of newer kernel
-        mode driver functionality.
-        Only enable this if your host driver is older than the driver provided by the default
-        cudaPackages package set.
-      '';
-    };
-
     replaceBootstrapFiles = mkMassRebuild {
       type = types.functionTo (types.attrsOf types.package);
       default = lib.id;
