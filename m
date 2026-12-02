From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] doc/cuda: explain runtime driver selection
Date: Wed, 02 Dec 2026 22:09:32 +0000
Message-ID: <596826.patch.adf35825eb17@nixpkgs.nixlore.dev>
In-Reply-To: <596826@nixpkgs.nixlore.dev>
References: <596826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596826/commits/adf35825eb17d1d888b04a5e7f4921697175307e
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Describe how the development input, toolkit helper and glibc auditor affect the first driver lookup. Cover directly linked plugins and the host libraries visible inside containers. Keep archive update instructions in the manifest guide.

Assisted-by: Codex
---
 doc/languages-frameworks/cuda.section.md      | 16 +++----
 doc/redirects.json                            |  3 ++
 pkgs/development/cuda-modules/README.md       | 44 +++++--------------
 .../cuda-modules/driver-compatibility.md      | 42 +++++++++---------
 4 files changed, 43 insertions(+), 62 deletions(-)

diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
index 3cb4154d4030..eda92119632a 100644
--- a/doc/languages-frameworks/cuda.section.md
+++ b/doc/languages-frameworks/cuda.section.md
@@ -26,10 +26,10 @@ All CUDA package sets include common CUDA packages like `libcublas`, `cudnn`, `t
 CUDA support is not enabled by default in Nixpkgs. To enable CUDA support, make sure Nixpkgs is imported with a configuration similar to the following:
 
 ```nix
-{ pkgs }:
+{ pkgs, ... }:
 {
   allowUnfreePredicate = pkgs._cuda.lib.allowUnfreeCudaPredicate;
-  cudaCapabilities = [ <target-architectures> ];
+  cudaCapabilities = [ "8.9" ]; # Ada Lovelace
   cudaForwardCompat = true;
   cudaSupport = true;
 }
@@ -39,7 +39,7 @@ The majority of CUDA packages are unfree, so either `allowUnfreePredicate` or `a
 
 The `cudaSupport` configuration option is used by packages to conditionally enable CUDA-specific functionality. This configuration option is commonly used by packages which can be built with or without CUDA support.
 
-The `cudaCapabilities` configuration option specifies a list of CUDA capabilities. Packages may use this option to control device code generation to take advantage of architecture-specific functionality, speed up compile times by producing less device code, or slim package closures. For example, you can build for Ada Lovelace GPUs with `cudaCapabilities = [ "8.9" ];`. If `cudaCapabilities` is not provided, the default value is calculated per-package set, derived from a list of GPUs supported by that CUDA version. Please consult [supported GPUs](https://en.wikipedia.org/wiki/CUDA#GPUs_supported) for specific cards. Library maintainers should consult [NVCC Docs](https://docs.nvidia.com/cuda/cuda-compiler-driver-nvcc/) and its release notes.
+The `cudaCapabilities` configuration option specifies a list of CUDA capabilities. Packages may use this option to control device code generation to take advantage of architecture-specific functionality, speed up compile times by producing less device code, or slim package closures. If `cudaCapabilities` is not provided, the default value is calculated per-package set, derived from a list of GPUs supported by that CUDA version. Please consult [supported GPUs](https://en.wikipedia.org/wiki/CUDA#GPUs_supported) for specific cards. Library maintainers should consult [NVCC Docs](https://docs.nvidia.com/cuda/cuda-compiler-driver-nvcc/) and its release notes.
 
 ::: {.caution}
 Certain CUDA capabilities are not targeted by default, including capabilities belonging to the Jetson family of devices (e.g. `8.7`, which corresponds to the Jetson Orin) or non-baseline feature-sets (e.g. `9.0a`, which corresponds to the Hopper exclusive feature set). If you need to target these capabilities, you must explicitly set `cudaCapabilities` to include them.
@@ -49,11 +49,11 @@ The `cudaForwardCompat` boolean configuration option determines whether PTX supp
 
 ### Running against the host driver {#cuda-host-driver}
 
-On x86-64 and AArch64 Linux with glibc, packaged CUDA libraries can use NVIDIA's user-space `libcuda.so.1` and matching compiler libraries from `cudaPackages.cuda_compat` when the toolkit provides a supported archive. The host supplies the kernel driver. Selection happens at runtime without an option or a launch wrapper.
+On x86-64 and AArch64 Linux with glibc, Nixpkgs CUDA packages can select NVIDIA's user-space backport, `cudaPackages.cuda_compat`, automatically. The kernel driver comes from the host. On NixOS, other Linux distributions and inside containers, expose the GPU and make the host's user-space libraries visible for host-driver lookup. Selection works with the application's usual launch command. Remove the obsolete `enableCudaDriverCompat` setting from older configurations. [Container setup](#cuda-docker-podman)
 
-When a packaged CUDA library first opens `libcuda.so.1` inside a stock host process, it can select its toolkit's forward-compatibility library if its release is newer and NVIDIA lists the host kernel branch. This includes plugins that link the packaged CUDA runtime statically. Executables built with the normal `cuda_cudart` development input consider the newest eligible `libcuda` from all participating CUDA outputs already loaded. This also covers a direct ELF dependency on the Driver API. Further lookups by that name reuse the library while it remains loaded in the same namespace.
+At the first lookup of `libcuda.so.1` by name, the backport is eligible if the NVIDIA control device is accessible, the backport is newer than the running kernel driver, and NVIDIA lists that kernel branch. Otherwise the usual driver search applies. Further lookups by name reuse the driver while it remains loaded in the same loader namespace. Dedicated Orin builds and WSL use host lookup. NVIDIA limits forward compatibility to supported hardware. [NVIDIA's forward-compatibility guide](https://docs.nvidia.com/deploy/cuda-compatibility/latest/forward-compatibility.html)
 
-The host must expose the GPU to the process. NVIDIA restricts forward compatibility to supported hardware. A stock process loading a plugin linked directly to `libcuda.so.1` resolves that dependency before the plugin runs. A stock library making its own `dlopen` also follows the host search. Once either binds the host driver, subsequent SONAME lookups reuse it in that namespace. [NVIDIA's forward-compatibility guide](https://docs.nvidia.com/deploy/cuda-compatibility/latest/forward-compatibility.html)
+On supported glibc loaders, an executable built with `buildInputs = [ cudaPackages.cuda_cudart ];` can select the newest eligible backport from participating CUDA outputs loaded in its namespace. This covers direct Driver API linkage and plugins. In a process without the auditor, a plugin using packaged shared or static CUDART can still select its own toolkit's backport. If the plugin links directly to `libcuda.so.1` or makes the first call to an unwrapped `dlopen`, glibc uses its usual search. The maintainer guide is in `pkgs/development/cuda-modules/driver-compatibility.md`.
 
 ### Modifying CUDA package sets {#cuda-modifying-cuda-package-sets}
 
@@ -75,7 +75,7 @@ The `_cuda` attribute set previously exposed `fixups`, an attribute set mapping
 
 CUDA package sets are scopes and provide the usual `overrideScope` attribute for overriding package attributes (see the note about `_cuda` in [Configuring CUDA package sets](#cuda-modifying-cuda-package-sets)).
 
-Inspired by `pythonPackagesExtensions`, the `_cuda.extensions` attribute is a list of extensions applied to every version of the CUDA package set, allowing modification of all versions of the CUDA package set without needing to know their names or explicitly enumerate and modify them. As an example, disabling `cuda_compat` across all CUDA package sets can be accomplished with this overlay:
+Like `pythonPackagesExtensions`, `_cuda.extensions` applies each extension to every CUDA package set. For example, this overlay removes the compatibility archive from every set, leaving driver lookup to the host.
 
 ```nix
 final: prev: {
@@ -120,7 +120,7 @@ These settings ensure that the CUDA setup hooks function as intended.
 When using `callPackage`, you can choose to pass in a different variant, e.g. when a package requires a specific version of CUDA:
 
 ```nix
-{ mypkg = callPackage { cudaPackages = cudaPackages_12_6; }; }
+{ mypkg = callPackage ./mypkg.nix { cudaPackages = cudaPackages_12_8; }; }
 ```
 
 ::: {.caution}
diff --git a/doc/redirects.json b/doc/redirects.json
index 84a24e4d9aae..47c182fbee7e 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -50,6 +50,9 @@
   "cuda-gpu-unlock": [
     "index.html#cuda-gpu-unlock"
   ],
+  "cuda-host-driver": [
+    "index.html#cuda-host-driver"
+  ],
   "cuda-modifying-cuda-package-sets": [
     "index.html#cuda-modifying-cuda-package-sets",
     "index.html#cuda-configuring-cuda-package-sets"
diff --git a/pkgs/development/cuda-modules/README.md b/pkgs/development/cuda-modules/README.md
index 4d6cfd78836a..140edd7ef4bf 100644
--- a/pkgs/development/cuda-modules/README.md
+++ b/pkgs/development/cuda-modules/README.md
@@ -12,10 +12,11 @@ package set by [cuda-packages.nix](../../top-level/cuda-packages.nix).
 
 - `_cuda`: Fixed-point used to configure, construct, and extend the CUDA package
     set. This includes NVIDIA manifests.
+- [`backendStdenv`](backendStdenv) selects the host compiler for NVCC and resolves the target CUDA capabilities.
 - `buildRedist`: Contains the logic to build packages using NVIDIA's manifests.
 - `packages`: Contains packages which exist in every instance of the CUDA
-    package set. These packages are built in a `by-name` fashion.
-- `tests`: Contains tests which can be run against the CUDA package set.
+    package set. These packages are built in a `by-name` fashion and include
+    the [CUDA package set tests](packages/tests).
 
 Many redistributable packages are in the `packages` directory. Their presence
 ensures that, even if a CUDA package set which no longer includes a given package
@@ -47,37 +48,12 @@ not straightforward to include. These packages are:
 > paths to stubs with `extraAutoPatchelfLibs`; the stubs are meant to be used for
 > projects where linking against libraries available only at runtime is unavoidable.
 
-### CUDA Compatibility
+## CUDA driver compatibility
 
-NVIDIA's forward-compatibility package supplies user-space `libcuda.so.1` and
-matching compiler components for supported older host drivers. The CUDA package
-set includes `cudaPackages.cuda_compat` when NVIDIA publishes the archive. At
-first lookup, the selector compares its user-space release with the running
-host kernel driver's release and checks the supported kernel branches. [NVIDIA forward compatibility](https://docs.nvidia.com/deploy/cuda-compatibility/latest/forward-compatibility.html)
+NVIDIA's `cuda_compat` backports user-space driver components to supported older kernel drivers.
+For package inputs, the first-lookup rules, and how to inspect a built executable, see
+[CUDA driver selection](driver-compatibility.md).
 
-#### Source
-
-Up to CUDA 13.3, `cuda_compat` is part of the CUDA manifest. Starting with CUDA
-13.4, NVIDIA only lists `cuda_compat_orin` (Jetson) there, and publishes
-`cuda_compat` under the `nvidia-driver` redistributable directory instead:
-
-```
-https://developer.download.nvidia.com/compute/nvidia-driver/redist/cuda_compat/<redistSystem>/cuda_compat-<redistSystem>-<driverVersion>_cuda<major.minor>-archive.tar.xz
-```
-
-The driver manifests list these archives only from driver 620.70.06 (CUDA 13.5)
-on, so we maintain manifests containing only `cuda_compat` in
-[`_cuda/manifests/nvidia-driver`](./_cuda/manifests/nvidia-driver/README.md),
-made by hand for older drivers. Package sets select one with the `nvidia-driver`
-key in [cuda-packages.nix](../../top-level/cuda-packages.nix), and `cuda_compat`
-uses it when the CUDA manifest has no `cuda_compat` entry. We pick the latest
-driver release built for each CUDA release (e.g. 615.71.10 for CUDA 13.4 and
-620.70.06 for CUDA 13.5).
-
-#### Runtime selection
-
-The shared CUDA runtime propagates the packaging hook to its consumers. CUDA
-redistributables also receive the hook directly. It handles ordinary driver
-opens inside vendor libraries and eager dependencies in participating glibc
-executables. A stock process loading a directly linked plugin can bind the
-host driver before any Nix selection code runs. [Implementation, experiments and limits](driver-compatibility.md)
+The package uses the archive from the CUDA manifest through CUDA 13.3. From CUDA 13.4,
+pin the latest `nvidia-driver` release built for that toolkit in the package set.
+[Package set pins](../../top-level/cuda-packages.nix) · [Driver manifest update instructions](_cuda/manifests/nvidia-driver/README.md)
diff --git a/pkgs/development/cuda-modules/driver-compatibility.md b/pkgs/development/cuda-modules/driver-compatibility.md
index fcd04086fbcc..89d43f32769a 100644
--- a/pkgs/development/cuda-modules/driver-compatibility.md
+++ b/pkgs/development/cuda-modules/driver-compatibility.md
@@ -1,36 +1,38 @@
 # CUDA driver selection
 
-On `feat/cuda-compat-driver-shim`, a packaged CUDA consumer selects a real `libcuda.so.1` at its first lookup. NVIDIA’s `cuda_compat` backports user-space driver components, including the PTX and NVVM compilers, to supported older kernel drivers. The running kernel driver comes from the host, including inside a container. The user can build once and run on different hosts. The application controls CUDA initialization and device visibility. [NVIDIA forward compatibility](https://docs.nvidia.com/deploy/cuda-compatibility/latest/forward-compatibility.html)
+`cudaPackages.cuda_compat` supplies NVIDIA’s user-space backport. The kernel driver comes from the host, including in a container. A toolkit helper handles first use by packaged CUDART and other wrapped CUDA libraries. A glibc auditor covers dependencies resolved before application or plugin code runs. Both leave CUDA initialization and device visibility to the application.
 
 ## Which driver loads
 
-An existing binding to the SONAME wins in its loader namespace. For a new binding, an upgrade requires an openable `/dev/nvidiactl` character device, a readable kernel release, a strictly newer candidate, and a matching kernel branch in NVIDIA’s format-1 ELF note. Missing evidence leaves the usual driver search in effect. The comparison uses the kernel release. An eligible candidate can therefore precede a newer, still-unloaded library on `LD_LIBRARY_PATH`. Explicit paths remain under the caller’s control and can load another provider. NVIDIA’s branch test cannot guarantee hardware eligibility or graphics interoperability. [NVIDIA’s container policy](https://github.com/NVIDIA/nvidia-container-toolkit/blob/v1.20.2/cmd/nvidia-cdi-hook/cudacompat/cuda-elf-header.go)
+A bare `libcuda.so.1` lookup reuses a driver already bound by that name in its loader namespace. To qualify for a new binding, a backport must be newer than the release in `/sys/module/nvidia/version` and list that kernel branch in NVIDIA’s format-1 ELF note. The process must also be able to open the `/dev/nvidiactl` character device. Comparing against the kernel can favor a backport over an unloaded library on `LD_LIBRARY_PATH`. An explicit path can load a different provider. The chosen library still needs its dependencies. NVIDIA limits hardware and graphics interoperability support. [NVIDIA forward compatibility](https://docs.nvidia.com/deploy/cuda-compatibility/latest/forward-compatibility.html)
 
-| First lookup | Source of candidates |
+| First request for `libcuda.so.1` | Result |
 | --- | --- |
-| A CUDA redistributable calls `dlopen` in a stock process | The toolkit that supplied that library |
-| A participating executable or one of its plugins requests the driver, including through `DT_NEEDED` | The newest eligible candidate registered by a participating output in that loader namespace |
-| An unmodified stock process first loads a plugin directly linked to `libcuda.so.1` | The process’s ordinary loader search |
-| An unmodified library makes the first request in a stock process | The requesting library’s ordinary loader search |
+| Direct ELF dependency (`DT_NEEDED`) or `dlopen` with the auditor active | The auditor offers the newest eligible candidate registered in that namespace. With no match, the lookup continues. |
+| Packaged shared or static CUDART, or another wrapped vendor library, calls `dlopen` | The helper can supply its own toolkit’s eligible driver even in an unmodified host. An active auditor also sees the bare-name lookup. |
+| An unmodified plugin makes its own lookup or links directly to the driver in a process without the auditor | glibc uses the ordinary search path. It resolves the direct dependency before any plugin constructor runs. |
 
-For example, with both 13.3 and 13.5 runtimes mapped on kernel 615, the first call through 13.3 used host 615 and the first call through 13.5 used `cuda_compat` 620. With the auditor active, either caller used 620. Importing the runtimes in either order left the decision open. Each subsequent bare-name lookup reused the bound library.
+With CUDA 13.3 and 13.5 both loaded on kernel driver 615, the first call through 13.3 used host 615. Calling through 13.5 first used backport 620. With both toolkits registered, the auditor chose 620 for either caller. Loading the runtimes alone left the decision open.
 
-## How the package set implements it
+## From package inputs to the running process
 
-- **Toolkit libraries.** Each supported `cuda_compat` output installs a manifest and a private helper. A redistributable’s glibc `dlopen` import binds to a symbol unique to that toolkit. For an eligible driver lookup the helper calls glibc with the SONAME and a private `DT_RPATH` containing only the chosen driver link. This lets glibc reuse an existing binding under its loader lock. Pass-through tail calls preserve the original namespace, RUNPATH and `$ORIGIN`. Static CUDART carries a small Rust object that temporarily opens the same helper when needed. The final executable or plugin can use it without acquiring a shared CUDART dependency.
-- **Companions.** The compatibility driver opens an archived companion by its absolute path even if an older compiler with the same SONAME is already loaded. The installer embeds the archive’s aliases and canonical paths as NUL-terminated data. Other names follow ordinary lookup. Video, display and OptiX components come from the host. [Archive contents](https://docs.nvidia.com/deploy/cuda-compatibility/latest/forward-compatibility.html#installing-the-cuda-forward-compatibility-package)
-- **Participating executables.** The propagated hook appends the auditor to the final ELF’s effective `DT_AUDIT` list, preserving existing auditors. Intermediate DSOs do not reliably propagate audit metadata. Each participating output records its manifests in `nix-support/cuda-driver-selection`. The auditor verifies mapped device and inode through `/proc/self/maps`, registers that output on open, and withdraws it when its last object in that namespace closes. It retains paths previously returned to glibc because another auditor can still hold their addresses. Overlapping callbacks or a fork inheriting a busy registry disable further audit substitutions. The independent toolkit helper remains usable. [glibc audit callbacks](https://snapshots.sourceware.org/glibc/trunk/latest/manual/html_node/Audit-API-Callbacks.html)
-- **Host discovery.** After Nix glibc exhausts its ordinary search, the auditor can search host driver directories on NixOS, distributions and container images. A host compiler receives this fallback only for a verified host driver or companion. CUDA Tile, Numba and numba-cuda previously hard-coded driver paths. They now call the toolkit helper on first use. The cuda-bindings extension intercepts its own calls at link time. These packages have a final host-directory retry using a small ELF dependency with inherited RPATH, which also lets the host driver locate its JIT libraries. In that retry a host compiler can precede an unbound compiler on `LD_LIBRARY_PATH`.
-- **Packaging.** `buildInputs = [ cudaPackages.cuda_cudart ];` brings the consumer hook through the development output. An explicit `cuda_cudart.out` retains the SDK layout and bypasses executable tagging. Compiler and ELF editing tools are build-time dependencies. GPU checks running before fixup append the available NixOS driver directory to the exported library search path.
+- **Build inputs.** `buildInputs = [ cudaPackages.cuda_cudart ];` propagates a native fixup hook through the development output. An explicit `cuda_cudart.out` supplies the SDK without propagating the hook. After autoPatchelf the hook scans target ELF files, skipping the stubs output. It appends the auditor to eligible executables’ `DT_AUDIT` list and writes manifest paths to each participating output’s `nix-support/cuda-driver-selection`. It rewrites a glibc `dlopen` import only when the redistributable supplies its own toolkit policy. GPU checks that run before fixup can use `addDriverRunpath.addDriverToLibraryPath` to expose the NixOS driver. [CUDART outputs](packages/cuda_cudart.nix) · [Redistributable builder](buildRedist/default.nix) · [ELF fixup](packages/cudaDriverSelector/elf/fixup.py)
+- **Toolkit helper.** The installer reads NVIDIA’s ELF note and writes the driver release, supported kernel branches and absolute driver path to `nix-support/nix-cuda-compat`. A rewritten import binds to a symbol unique to that toolkit. For an eligible request it opens the SONAME with a private `DT_RPATH` containing only its driver link. glibc reuses an existing binding under its loader lock. Pass-through uses Rust’s explicit `become` tail call, enabled for the wrapper crate, to preserve the caller address glibc uses for namespace, search path and `$ORIGIN`. Static CUDART opens the helper temporarily. The compatibility driver opens archived companions by absolute path so it can use its matching JIT compiler even when an older one is loaded. [Manifest writer](packages/cudaDriverSelector/elf/manifest.py) · [Lookup helper](packages/cudaDriverSelector/lookup.rs) · [glibc’s use of the caller address](https://codebrowser.dev/glibc/glibc/dlfcn/dlopen.c.html)
+- **Executable auditor.** glibc reads the executable’s audit list at startup. The auditor verifies an object’s device and inode against `/proc/self/maps` before registering its output index. It withdraws candidates when the output’s last object in that namespace closes. It keeps returned path strings alive for other auditors. Overlapping callbacks or a fork inheriting a busy registry disable further substitutions. Both mechanisms share the Rust eligibility policy. [Auditor](packages/cudaDriverSelector/src/lib.rs) · [Policy](packages/cudaDriverSelector/src/policy.rs)
+- **Host libraries.** At Nix glibc’s last default-directory probe, the auditor tries host driver directories. For a missing compiler it tries the verified host driver or companion’s own directory. CUDA Tile, Numba and numba-cuda use a lazy Python adapter. The cuda-bindings extension wraps its own calls at link time. Both can retry through an ELF dependency whose inherited `RPATH` lets the host driver find its compilers. On that retry a host compiler may precede an unloaded compiler on `LD_LIBRARY_PATH`. [Host directories](packages/cudaDriverSelector/host-directories.nix) · [Python adapter](packages/pythonDriverLookup/load-driver.py) · [cuda-bindings wrapper](../python-modules/cuda-bindings/driver-wrap.rs)
 
-The auditor and the helper share a `no_std` Rust policy archive. The auditor exports four eagerly bound glibc callbacks and uses the invoking loader’s libc. Rustix handles file descriptors and fallible reads. glibc supplies the startup auxiliary vector. Rust’s explicit `become` tail calls preserve the return address glibc uses to identify a `dlopen` caller, even without optimization. The cuda-bindings adapter also checks that address before applying its extension-specific retry. The pinned Rust compilers require crate-scoped unstable features for those operations. [glibc dlopen](https://codebrowser.dev/glibc/glibc/dlfcn/dlopen.c.html) · [Rust explicit tail calls](https://doc.rust-lang.org/unstable-book/language-features/explicit-tail-calls.html)
+## Limits and checks
 
-## Boundaries and evidence
+The auditor requires glibc audit ABI 2 and declines secure execution. The toolkit helper also worked on glibc 2.31. The fully static glibc probe returned CUDA error 304 with both CUDART archives. A plugin manager that controls loading can open the real driver before a directly linked plugin. A public forwarding shim missed driver exports and initialized device visibility too early. [glibc audit ABI change](https://sourceware.org/pipermail/libc-stable/2022-April/001467.html) · [Forwarding prototype](https://github.com/ConnorBaker/nixpkgs/tree/52acfcbd12cb3184257cf6cd16aa4fbfaa499e63/pkgs/development/cuda-modules/prototypes/cuda-compat-shim)
 
-A stock host resolves a plugin’s eager relocations and imported data before any plugin constructor runs. Adding CUDART to that plugin’s dependencies or installing a public forwarding stub cannot interpose this decision transparently. A participating plugin manager can open the chosen real driver before opening a known plugin. The original public shim also missed newer driver exports and initialized device visibility too early. [glibc dependency loading](https://codebrowser.dev/glibc/glibc/elf/dl-open.c.html) · [Original forwarding prototype](https://github.com/ConnorBaker/nixpkgs/tree/52acfcbd12cb3184257cf6cd16aa4fbfaa499e63/pkgs/development/cuda-modules/prototypes/cuda-compat-shim)
+Legacy Tegra and dedicated Orin configurations use host lookup. On generic AArch64 an exposed nvgpu device or module also suppresses automatic selection, including on mixed IGX systems. For an Orin upgrade, put the matching JetPack compatibility libraries on the application’s search path. WSL uses its Windows-provided driver. Tests exercised mounted WSL and Jetson layouts. GPU execution there remains unverified. [JetPack compatibility matrix](https://docs.nvidia.com/cuda/cuda-for-tegra-appnote/index.html#cuda-upgrade-package-supported-jetpack-versions) · [CUDA on WSL](https://docs.nvidia.com/cuda/wsl-user-guide/)
 
-The auditor requires glibc audit ABI 2 and declines secure execution. On Ubuntu 20.04 AArch64 an ABI 1 auditor crashed during `dlmopen` even with no-op callbacks. The per-library helper worked with glibc 2.31. Fully static glibc executables encountered CUDA error 304 with both versions of the CUDART archive. [glibc audit ABI change](https://sourceware.org/pipermail/libc-stable/2022-April/001467.html)
+From the repository root, inspect the audit list and manifest paths with the GPU-independent loader fixtures. Cross builds check target ELF metadata and run the lookup cases when the build platform can execute the target. [Fixture](packages/tests/driver-selection/package.nix) · [Runtime cases](packages/tests/driver-selection/check.sh)
 
-Legacy Tegra and dedicated Orin configurations keep host lookup. Visible nvgpu devices or modules also suppress the SBSA upgrade on generic AArch64 and can affect a mixed IGX host. Orin upgrades require the appropriate JetPack compatibility library, which an operator can explicitly put first on the application’s library search path. The former `enableCudaDriverCompat` option has no effect. WSL uses its Windows-provided driver. Mounted WSL and Jetson layouts have been exercised. Hardware execution on both remains unverified. [JetPack upgrade matrix](https://docs.nvidia.com/cuda/cuda-for-tegra-appnote/index.html#cuda-upgrade-package-supported-jetpack-versions) · [CUDA on WSL](https://docs.nvidia.com/cuda/wsl-user-guide/)
+```sh
+out=$(nix-build --no-out-link -A cudaPackages_13_5.tests.driver-selection)
+readelf -Wd "$out/bin/direct" | grep '(AUDIT)'
+cat "$out/nix-support/cuda-driver-selection"
+```
 
-Run `nix-build -A cudaPackages_13_5.tests.driver-selection` for the real-loader fixtures. They cover direct linkage, shared and static CUDART, first binding, namespaces, multiple toolkits, chained auditors and lazy Python requests. Native and cross-built fixtures ran on AArch64, and native x86-64 fixtures ran through Tribuchet. Hardware runs on Ubuntu GB10, NixOS RTX 4090 and an NVIDIA CDI container returned zero SAXPY error, cuBLAS sum 9, and JIT kernel result 42. An occasional GB10 context allocation returned error 2 and passed in fresh processes. Its cause remains open. The earlier experiment log records the individual controls, including PTX error 222 with a mismatched compiler. [SAXPY source](packages/saxpy/src/saxpy.cu) · [Detailed experiments](https://github.com/ConnorBaker/nixpkgs/blob/234a5bca4ad4697db2a8efb73ad7b94368233e7d/pkgs/development/cuda-modules/driver-compatibility.md)
+Hardware runs on an Ubuntu GB10, a NixOS RTX 4090 and a GB10 CDI container produced zero SAXPY error, cuBLAS sum 9 and PTX JIT result 42. On the GB10, context allocation (CUDA error 2) and cuBLAS initialization (status 1) each failed intermittently and succeeded in fresh processes. Their causes remain open. [SAXPY source](packages/saxpy/src/saxpy.cu) · [Earlier experiments and controls](https://github.com/ConnorBaker/nixpkgs/blob/234a5bca4ad4697db2a8efb73ad7b94368233e7d/pkgs/development/cuda-modules/driver-compatibility.md)
