From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wivrn: no audio
Date: Wed, 07 Jan 2026 11:41:38 +0000
Message-ID: <477714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477714
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I can connect the headset and start a game, but don't have audio in the headset.

The projects readme says:

> When the headset is connected, WiVRn will create a virtual output device named WiVRn.

https://github.com/WiVRn/WiVRn/tree/master?tab=readme-ov-file#audio

That is not the case.

### Steps to reproduce

1. Setup wivrn
```
  services.wivrn = {
    enable = true;
    openFirewall = true;

    # Write information to /etc/xdg/openxr/1/active_runtime.json, VR applications
    # will automatically read this and work with WiVRn (Note: This does not currently
    # apply for games run in Valve's Proton)
      defaultRuntime = true;

    # Run WiVRn as a systemd service on startup
    autoStart = true;
  };
```
following https://wiki.nixos.org/wiki/VR#WiVRn

2. Start Steam on PC
3. Run WiVRn on the headset and start a game

### Expected behaviour

working audio out of the box

### Screenshots

https://github.com/user-attachments/assets/016f3f09-f871-4910-bcf8-e00d7ebb06a4

### Relevant log output
```console
[2026-01-07T10:49:57.375] WiVRn 25.12 starting
[2026-01-07T10:49:57.375] For Steam games, set command to PRESSURE_VESSEL_IMPORT_OPENXR_1_RUNTIMES=1 %command%
[2026-01-07T10:49:58.406] Service published: gaming
[2026-01-07T10:50:04.214] To pair a new headset use PIN code: 392267
[2026-01-07T10:50:21.006] Headset pairing is disabled
[2026-01-07T10:59:12.586] Client connected
[2026-01-07T10:59:12.589] Server started, PID 10376
[2026-01-07T10:59:12.590]  INFO [ipc_server_main_common]  'v25.12' starting up...
[2026-01-07T10:59:12.742] DEBUG [comp_main_create_system_compositor] Doing init 0x55fbe28c00a0
[2026-01-07T10:59:12.742]  WARN [compositor_check_and_prepare_xdev] Had to fill in meshuv on xdev 'WiVRn HMD', this should be done in the driver.
[2026-01-07T10:59:12.842] [2026-01-07 10:59:12.842] [MANGOHUD] [error] [overlay_params.cpp:151] Unrecognized key: 'none'
[2026-01-07T10:59:12.858] [2026-01-07 10:59:12.857] [MANGOHUD] [info] [gpu.cpp:89] Set renderD128 as active GPU (driver=nvidia id=10de:2786 pci_dev=0000:01:00.0)
[2026-01-07T10:59:12.973]  INFO [create_device] Created device and COMPUTE queue with QUEUE_GLOBAL_PRIORITY_MEDIUM.
[2026-01-07T10:59:12.973]  INFO [vk_print_device_info] Device info:
[2026-01-07T10:59:12.973] 	name: NVIDIA GeForce RTX 4070
[2026-01-07T10:59:12.973] 	vendor: 0x10de
[2026-01-07T10:59:12.973] 	product: 0x2786
[2026-01-07T10:59:12.973] 	deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
[2026-01-07T10:59:12.973] 	apiVersion: 1.4.312
[2026-01-07T10:59:12.973] 	driverVersion: 0x911dc080
[2026-01-07T10:59:12.973]  INFO [vk_print_queues_info] Selected Queues/Families:
[2026-01-07T10:59:12.973] 	main_queue.queue: 0x55fbe287a350
[2026-01-07T10:59:12.973] 	main_queue.index: 0
[2026-01-07T10:59:12.973] 	main_queue.family_index: 2
[2026-01-07T10:59:12.973] 	encode_queue.queue: 0x55fbe2886040
[2026-01-07T10:59:12.973] 	encode_queue.index: 0
[2026-01-07T10:59:12.973] 	encode_queue.family_index: 4
[2026-01-07T10:59:12.973]  INFO [vk_print_features_info] Features:
[2026-01-07T10:59:12.973] 	timestamp_compute_and_graphics: true
[2026-01-07T10:59:12.973] 	timestamp_period: 1.000000
[2026-01-07T10:59:12.973] 	timestamp_valid_bits: 64
[2026-01-07T10:59:12.973] 	timeline_semaphore: true
[2026-01-07T10:59:12.973]  INFO [vk_print_external_handles_info] Supported images:
[2026-01-07T10:59:12.973] 	VK_EXTERNAL_MEMORY_HANDLE_TYPE_OPAQUE_FD_BIT:
[2026-01-07T10:59:12.973] 		color import=true export=true
[2026-01-07T10:59:12.973] 		depth import=true export=true
[2026-01-07T10:59:12.973]  INFO [vk_print_external_handles_info] Supported fences:
[2026-01-07T10:59:12.973] 	VK_EXTERNAL_FENCE_HANDLE_TYPE_SYNC_FD_BIT: true
[2026-01-07T10:59:12.973] 	VK_EXTERNAL_FENCE_HANDLE_TYPE_OPAQUE_FD_BIT: true
[2026-01-07T10:59:12.973]  INFO [vk_print_external_handles_info] Supported semaphores:
[2026-01-07T10:59:12.973] 	VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_SYNC_FD_BIT(binary): true
[2026-01-07T10:59:12.973] 	VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_OPAQUE_FD_BIT(binary): true
[2026-01-07T10:59:12.973] 	VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_SYNC_FD_BIT(timeline): false
[2026-01-07T10:59:12.973] 	VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_OPAQUE_FD_BIT(timeline): true
[2026-01-07T10:59:15.298]  INFO [comp_vulkan_formats_log] Supported formats:
[2026-01-07T10:59:15.299] 	VK_FORMAT_R16G16B16A16_UNORM: true
[2026-01-07T10:59:15.299] 	VK_FORMAT_R16G16B16A16_SFLOAT: true
[2026-01-07T10:59:15.299] 	VK_FORMAT_R16G16B16_UNORM: false
[2026-01-07T10:59:15.299] 	VK_FORMAT_R16G16B16_SFLOAT: false
[2026-01-07T10:59:15.299] 	VK_FORMAT_R8G8B8A8_SRGB: true
[2026-01-07T10:59:15.299] 	VK_FORMAT_B8G8R8A8_SRGB: true
[2026-01-07T10:59:15.299] 	VK_FORMAT_R8G8B8_SRGB: false
[2026-01-07T10:59:15.299] 	VK_FORMAT_R8G8B8A8_UNORM: true
[2026-01-07T10:59:15.299] 	VK_FORMAT_B8G8R8A8_UNORM: true
[2026-01-07T10:59:15.299] 	VK_FORMAT_R8G8B8_UNORM: false
[2026-01-07T10:59:15.299] 	VK_FORMAT_B8G8R8_UNORM: false
[2026-01-07T10:59:15.299] 	VK_FORMAT_R5G6B5_UNORM_PACK16: true
[2026-01-07T10:59:15.299] 	VK_FORMAT_R32_SFLOAT: true
[2026-01-07T10:59:15.299] 	VK_FORMAT_D32_SFLOAT: true
[2026-01-07T10:59:15.299] 	VK_FORMAT_D16_UNORM: true
[2026-01-07T10:59:15.299] 	VK_FORMAT_X8_D24_UNORM_PACK32: true
[2026-01-07T10:59:15.299] 	VK_FORMAT_D24_UNORM_S8_UINT: true
[2026-01-07T10:59:15.299] 	VK_FORMAT_D32_SFLOAT_S8_UINT: true
[2026-01-07T10:59:15.299] 	VK_FORMAT_S8_UINT: true
[2026-01-07T10:59:15.299]  WARN [u_linux_try_to_set_realtime_priority_on_thread] Could not raise priority for thread 'Multi Client Module'
[2026-01-07T11:00:27.020]  WARN [operator()] failed to recenter local spaces
[2026-01-07T11:00:54.109] Terminated
[2026-01-07T11:00:54.598]  INFO [ipc_server_main_common] Server exiting: '0'
[2026-01-07T11:00:54.646] Server exited, exit status 0
```
### Additional context

Hardware:

CPU: Intel i9-9900K
GPU: Nvidia RTX 4070
Memory: G.Skill Ripjaws 64 GB DDR4 RAM (3200 MHz)

Follow up to https://github.com/NixOS/nixpkgs/issues/477256.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.3064.64049ca74d63`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/lxfwbq8lv7jwsfbqmr28fmj6v4b8hqnb-nixos-25.11/nixos`

### Notify maintainers

@PassiveLemon

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477714
