From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.nvidiaPackages.vulkan_beta: 595.44.09 -> 595.44.16
Date: Tue, 04 Aug 2026 17:10:46 +0000
Message-ID: <549218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549218
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- new mirror ` > 595.44.11`
- `aarch64` support

- October 22nd, 2026 - Windows 597.33, Linux 595.44.16
  - New:
    - [VK_KHR_pipeline_library_group_handles](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_KHR_pipeline_library_group_handles.html)
  - Fixes:
    - Fixes for Vulkan CTS 1.4.7.0
    - Improve the stability and performance of descriptor heaps
    - Fix some untyped pointer bugs with descriptor heaps
    - Fix support for SPV_EXT_shader_64bit_indexing with descriptor heaps
    - OpHitObjectRecordFromQueryEXT now supports optional Hit Kind
    - Improve VK_KHR_shader_constant_data support for larger data sizes
    - Improve the reliability of the shader cache keys
    - Improve stability of multi-threaded shader compilation
- August 28th, 2026 - Windows 597.11, Linux 595.44.15
  - New:
    - [VK_NV_private_data_base_handle](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_NV_private_data_base_handle.html)
    - Added support for additional Vulkan video encode formats for Blackwell: packed 4:4:4, 4:2:2, H.264 10-bit
  - Fixes:
    - Fixed 64-bit indexing within descriptor heaps
    - Fixed texel buffer access issues when using descriptor buffers with shader objects
    - Fixed issue that could cause D32 formatted images to be corrupted after being written by a transfer or compute stage
    - Fixed VK_KHR_shader_abort functionality with compute shaders
    - Fixed race condition between Vulkan graphics and DLSS that can sometimes cause a corruption
    - Fixes for Vulkan SC conformance
- August 6th, 2026 - Windows 596.99, Linux 595.44.14
  - New:
    - [VK_EXT_cooperative_matrix_maintenance1](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_EXT_cooperative_matrix_maintenance1.html)
    - Added support for version 6 of the linux-dmabuf protocol in the Wayland WSI
  - Fixes:
    - Fixed shader access to 8-bit constants within a descriptor heap
    - VulkanSC Driver: ICD Manifest Fixes and PCC Discovery Support:
      - Fixed nv-vksc64.json on Windows to no longer include invalid layer definitions
      - Fixed the Windows installer to remove the incorrect VulkanSCImplicitLayers registry key
      - Add a PCC discovery manifest (nvidia-pcc.json) which enables third-party VulkanSC CMake projects to automatically locate the NVIDIA Pipeline Cache Compiler via the [VulkanSCPccDiscovery](https://github.com/KhronosGroup/VulkanSC-pcutil/blob/main/docs/PccDiscovery.md) module without requiring manual configuration
        - On Windows this is added to the Windows driver store and includes the associated registry key to enable discovery
        - On Linux this is installed to /etc/vulkansc/pcc.d/
- August 3rd, 2026 - Windows 596.97, Linux 595.44.13
  - New:
    - [VK_EXT_image_tiling_control](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_EXT_image_tiling_control.html)
    - Added NV16 (8-bit 4:2:2) and P216 (10-bit 4:2:2) format support for H.264/H.265 decode on Blackwell
    - Added P016 (10-bit 4:2:0) format support for H.264 decode on Blackwell
  - Fixes:
    - Fixed DontInline functionality crashing under some circumstances
    - Fixed regression with AV1 encode introduced in previous beta driver
    - Improve interoperability of video format images with CUDA
    - Miscellaneous minor Vulkan Video fixes
- July 2nd, 2026 - Windows 596.83, Linux 595.44.11
  - New:
    - [VK_EXT_shader_ocp_microscaling_types](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_EXT_shader_ocp_microscaling_types.html)
  - Fixes:
    - Fixed regression with VK_NV_device_checkpoints where checkpoints sometimes got dropped
    - Improvements to descriptor_heap stability, correctness and performance
- June 12th, 2026 - Windows 596.75, Linux 595.44.10
  - New:
    - [VK_KHR_extended_flags](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_KHR_extended_flags.html)
    - [VK_KHR_video_encode_feedback2](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_KHR_video_encode_feedback2.html)
  - Fixes:
    - Fixed regression with descriptor buffer capture/replay
    - Fixed clearing of the NV12 Y-plane not working under some conditions
    - Fixed some incorrect H.265 encoder capabilities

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
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/549218
base-commit: e7a39e27784618138c6c975356d115b3df4df0cf
