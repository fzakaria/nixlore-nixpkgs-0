From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.nvidiaPackages.new_feature: 610.57.04 -> 615.71.09
Date: Wed, 09 Sep 2026 16:45:52 +0000
Message-ID: <561660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561660
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Added support for VK_NV_low_latency revision 2, to enable out-of-the-box Proton support for NVIDIA Reflex in Vulkan-native games which use NvLowLatencyVk.dll.
- Fixed a bug which prevented VK_NV_low_latency2 from reducing latency on swapchains created from VK_KHR_wayland_surface and VK_KHR_display surfaces.
- Fixed multiple startup and alt-tab hangs that occurred with NVIDIA Smooth Motion enabled.
- Fixed a bug that caused a file descriptor leak when the Vulkan loader unloads libGLX_nvidia.so.0 after a call to vkDestroyInstance.
- Added support for the VK_EXT_cluster_acceleration_structure Vulkan extension.
- Fixed an Xid 109 error when loading PRAGMATA on Wayland.
- Added support for cgroups-based memory partitioning.
- Added a new token, RmDisableDisplayGlitchPerfLimit, to the NVreg_RegistryDwords nvidia.ko kernel module parameter. This may reduce idle power consumption in some multi-monitor configurations, at the risk of changing memory clocks while display is using the memory, potentially resulting in momentary display glitches.
  - Example usage:
  - modprobe nvidia "NVreg_RegistryDwords=RmDisableDisplayGlitchPerfLimit=1"
- Fixed a bug that could cause corruption when display output scaling is used on Blackwell GPUs.
- Fixed a bug that caused resume from suspend to fail if the system was previously hibernated:
  - https://github.com/NVIDIA/open-gpu-kernel-modules/pull/1199
- Fixed a rare correctness issue on Blackwell GPUs affecting kernels with two or more nested levels of thread divergence, where reconvergence could fail. Kernels with only a single level of divergence are unaffected, as are applications already built with NVCC 13.2.2 or newer. This fix guarantees correct execution, though it may come with a modest performance cost. Recompiling with NVCC 13.2.2 or newer will resolve the possible slowdown. If you are unable to recompile your application for any reason, the runtime behavior of this fix is controllable on a per-process-launch basis through the environment variable CUDA_SELECTIVE_DEVICE_CODE_RECOMPILE as follows:
  - CUDA_SELECTIVE_DEVICE_CODE_RECOMPILE=DEFAULT
    - Default behavior: attempt JIT recompilation for 15 seconds, runtime patch remaining code
  - CUDA_SELECTIVE_DEVICE_CODE_RECOMPILE=FORCED
    - Re-finalize every eligible module, ignoring the time budget
  - CUDA_SELECTIVE_DEVICE_CODE_RECOMPILE=DISABLED
    - Driver patching only, never re-finalize.

No longer required

## Currently a draft since the open-source component haven't been published. The following commands can be used to get the relevant sources in-store:
```console
nix-prefetch-url --unpack https://developer.download.nvidia.com/compute/nvidia-driver/redist/nvidia_driver/linux-x86_64/nvidia_driver-linux-x86_64-615.71.09-archive.tar.xz
nix store add-path /nix/store/bxsi9vhqarv1kw4ikkycbisax1yx0sn0-nvidia_driver-linux-x86_64-615.71.09-archive.tar.xz/src/kernel-module-source --name source
nix store add-path /nix/store/bxsi9vhqarv1kw4ikkycbisax1yx0sn0-nvidia_driver-linux-x86_64-615.71.09-archive.tar.xz/src/nvidia-settings --name source
nix store add-path /nix/store/bxsi9vhqarv1kw4ikkycbisax1yx0sn0-nvidia_driver-linux-x86_64-615.71.09-archive.tar.xz/src/nvidia-persistenced --name source
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/561660
base-commit: 891b39ed95bd04ada30c33e192a5ad7e2b0a870b
