From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] linuxPackages.nvidiaPackages.new_feature: 590.48.01 -> 610.43.02
Date: Tue, 26 May 2026 16:45:24 +0000
Message-ID: <524509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524509
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.nvidia.com/en-us/drivers/details/271414/

### Note: Some Wayland compositors, such as KWin, have issues with the new color pipeline. Set the parameter `color_pipeline=0` for the NVIDIA DRM module to work around this issue.

changelog
- Added support for the following Vulkan extensions:
VK_EXT_shader_long_vector
VK_KHR_internally_synchronized_queues
VK_NV_push_constant_bank
- Added support for creating Vulkan logical devices from multiple physical devices on select cards via VK_KHR_device_group_creation. This feature can be enabled by setting the environment variable
__VK_ENABLE_DEVICE_GROUPS=1.
- Fixed a Vulkan performance regression in Doom: The Dark Ages introduced in the 590 driver series.
- Improved performance in Starfield.
- Added support for FP16 EGL framebuffer configurations on Wayland.
- Added support for DRM format modifiers for multiplanar YCbCr formats.
- Added support for mmap on DMABUF file descriptors exported from discrete NVIDIA GPUs.
- Added support in the nvidia-drm kernel module for the per-plane DRM color pipeline API introduced in Linux v6.19. This allows Wayland compositors to offload color management (e.g. for HDR) to NVIDIA display hardware via the upstream COLOR_PIPELINE plane property and associated colorops, in place of NVIDIA's vendor-specific color properties.

Some Wayland compositors may not yet correctly handle color pipelines that contain non-bypassable colorops, which can cause a blank screen (e.g. when enabling system HDR). A new 'color_pipeline' kernel module parameter has been added to nvidia-drm that may be used to disable DRM color pipeline support as a workaround on affected compositors. See the "Wayland Known Issues" appendix of the README for further information.
- Removed support for using the NVIDIA X11 driver with Xinerama.
- Fixed a regression introduced in 580.65.06, that caused some mode timings, such as 1920x1080@75, to no longer be available.
- Reverted a change that led to a user regression in 580.105.08 that caused display modes to be invalidated on a number of monitors.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/524509
base-commit: 98f5b893ada6475a812ce8c850d58c944d61c6e2
