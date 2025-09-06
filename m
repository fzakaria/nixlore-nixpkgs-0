From: "benbot" <benbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monado: segfault on startup
Date: Sat, 06 Sep 2025 13:06:40 +0000
Message-ID: <439075.c3262118881@nixpkgs.nixlore.dev>
In-Reply-To: <439075@nixpkgs.nixlore.dev>
References: <439075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439075#issuecomment-3262118881
X-GitHub-Login: benbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrm... neither of those worked for me.

adding the `-DBUILD_WITH_OPENCV=OFF` flag didn't change anything
I did this:
```
  services.monado = {
    enable = true;
    defaultRuntime = true;
    package = pkgs.monado.overrideAttrs (old: {
      cmakeFlags = old.cmakeFlags ++ [ "-DBUILD_WITH_OPENCV=OFF" ];
    });
  };
```
and @Nervyalloy5 's fix still segfaults, but on some vulkan error instead :(
```
Sep 06 09:01:00 darch systemd[2271]: Started Monado XR runtime service module.
Sep 06 09:01:00 darch monado-service[57317]: XRT_JSON_LOG=FALSE (nil)
Sep 06 09:01:00 darch monado-service[57317]: XRT_METRICS_FILE=(null) (nil)
Sep 06 09:01:00 darch monado-service[57317]: XRT_LOG=warn (nil)
Sep 06 09:01:00 darch monado-service[57317]: IPC_LOG=info (nil)
Sep 06 09:01:00 darch monado-service[57317]:  INFO [ipc_server_main] Monado(XRT) by Collabora et al 'GIT-NOTFOUND' starting up...
Sep 06 09:01:00 darch monado-service[57317]: XRT_DEBUG_GUI=FALSE (nil)
Sep 06 09:01:00 darch monado-service[57317]: IPC_EXIT_ON_DISCONNECT=FALSE (off)
Sep 06 09:01:00 darch monado-service[57317]: PROBER_LOG=info (nil)
Sep 06 09:01:00 darch monado-service[57317]: XRT_TRACK_VARIABLES=FALSE (nil)
Sep 06 09:01:00 darch monado-service[57317]: QWERTY_ENABLE=FALSE (nil)
Sep 06 09:01:00 darch monado-service[57317]: SIMULATED_ENABLE=FALSE (nil)
Sep 06 09:01:00 darch monado-service[57317]: PSVR_ENABLE=TRUE (nil)
Sep 06 09:01:00 darch monado-service[57317]: PSVR_LOG=warn (nil)
Sep 06 09:01:00 darch monado-service[57317]: ARDUINO_ENABLE=TRUE (nil)
Sep 06 09:01:00 darch monado-service[57317]: DAYDREAM_ENABLE=TRUE (nil)
Sep 06 09:01:00 darch monado-service[57317]: QWERTY_ENABLE=FALSE (nil)
Sep 06 09:01:00 darch monado-service[57317]: P_OVERRIDE_ACTIVE_CONFIG=(null) (nil)
Sep 06 09:01:00 darch monado-service[57317]: SIMULA_CONFIG_PATH=(null) (nil)
Sep 06 09:01:00 darch monado-service[57317]: STEAMVR_LH_ENABLE=TRUE (1)
Sep 06 09:01:00 darch monado-service[57317]: LH_DRIVER=survive (nil)
Sep 06 09:01:00 darch monado-service[57317]: WMR_LOG=info (nil)
Sep 06 09:01:00 darch monado-service[57317]: OHMD_EXTERNAL_DRIVER=FALSE (nil)
Sep 06 09:01:00 darch monado-service[57317]: RS_TRACKING=0 (nil)
Sep 06 09:01:00 darch monado-service[57317]: SIMULATED_ROTATE=FALSE (nil)
Sep 06 09:01:00 darch monado-service[57317]: SIMULATED_LOG=warn (nil)
Sep 06 09:01:00 darch monado-service[57317]: SIMULATED_VIEW_COUNT=2 (nil)
Sep 06 09:01:00 darch monado-service[57317]: MATH_DEBUG_VIEWS=FALSE (nil)
Sep 06 09:01:00 darch monado-service[57317]: XRT_TRACKING_ORIGIN_OFFSET_X=0.000000 (nil)
Sep 06 09:01:00 darch monado-service[57317]: XRT_TRACKING_ORIGIN_OFFSET_Y=0.000000 (nil)
Sep 06 09:01:00 darch monado-service[57317]: XRT_TRACKING_ORIGIN_OFFSET_Z=0.000000 (nil)
Sep 06 09:01:00 darch monado-service[57317]:  INFO [p_create_system] Creating system:
Sep 06 09:01:00 darch monado-service[57317]:         Builders:
Sep 06 09:01:00 darch monado-service[57317]:                 qwerty: Qwerty devices builder
Sep 06 09:01:00 darch monado-service[57317]:                 remote: Remote simulation devices builder
Sep 06 09:01:00 darch monado-service[57317]:                 simulated: Simulated devices builder
Sep 06 09:01:00 darch monado-service[57317]:                 rift_s: Oculus Rift S
Sep 06 09:01:00 darch monado-service[57317]:                 rgb_tracking: RGB tracking based devices (PSVR, PSMV, ...)
Sep 06 09:01:00 darch monado-service[57317]:                 simula: SimulaVR headset
Sep 06 09:01:00 darch monado-service[57317]:                 steamvr: SteamVR proprietary wrapper (Vive, Index, Tundra trackers, etc.) devices builder
Sep 06 09:01:00 darch monado-service[57317]:                 lighthouse: Lighthouse-tracked FLOSS (Vive, Index, Tundra trackers, etc.) devices builder
Sep 06 09:01:00 darch monado-service[57317]:                 wmr: Windows Mixed Reality
Sep 06 09:01:00 darch monado-service[57317]:                 xreal_air: Xreal Air
Sep 06 09:01:00 darch monado-service[57317]:                 legacy: Legacy probing system
Sep 06 09:01:00 darch monado-service[57317]:         No builder selected in config (or wasn't compiled in)
Sep 06 09:01:00 darch monado-service[57317]:         No builder was certain that it could create a head device
Sep 06 09:01:00 darch monado-service[57317]:         Selected legacy because it maybe could create a head
Sep 06 09:01:00 darch monado-service[57317]:         Using builder legacy: Legacy probing system
Sep 06 09:01:00 darch monado-service[57317]:         Got devices:
Sep 06 09:01:00 darch monado-service[57317]:                 0: Simulated HMD
Sep 06 09:01:00 darch monado-service[57317]:         In roles:
Sep 06 09:01:00 darch monado-service[57317]:                 head: Simulated HMD, view count: 2
Sep 06 09:01:00 darch monado-service[57317]:                 eyes: <none>
Sep 06 09:01:00 darch monado-service[57317]:                 face: <none>
Sep 06 09:01:00 darch monado-service[57317]:                 left: <none>
Sep 06 09:01:00 darch monado-service[57317]:                 right: <none>
Sep 06 09:01:00 darch monado-service[57317]:                 gamepad: <none>
Sep 06 09:01:00 darch monado-service[57317]:                 hand_tracking.left: <none>
Sep 06 09:01:00 darch monado-service[57317]:                 hand_tracking.right: <none>
Sep 06 09:01:00 darch monado-service[57317]:         Result: XRT_SUCCESS
Sep 06 09:01:00 darch monado-service[57317]: XRT_COMPOSITOR_NULL=FALSE (nil)
Sep 06 09:01:00 darch monado-service[57317]: DEBUG [comp_main_create_system_compositor] Doing init 0x560c924d68f0
Sep 06 09:01:00 darch monado-service[57317]: XRT_COMPOSITOR_DEFAULT_FRAMERATE=60 (nil)
Sep 06 09:01:00 darch monado-service[57317]: XRT_COMPOSITOR_COMPUTE=TRUE (1)
Sep 06 09:01:00 darch monado-service[57317]: XRT_COMPOSITOR_XCB_DISPLAY=-1 (nil)
Sep 06 09:01:00 darch monado-service[57317]: XRT_COMPOSITOR_XCB_FULLSCREEN=FALSE (nil)
Sep 06 09:01:00 darch monado-service[57317]: XRT_COMPOSITOR_LOG=debug (debug)
Sep 06 09:01:00 darch monado-service[57317]: XRT_COMPOSITOR_PRINT_MODES=FALSE (nil)
Sep 06 09:01:00 darch monado-service[57317]: XRT_COMPOSITOR_FORCE_GPU_INDEX=-1 (nil)
Sep 06 09:01:00 darch monado-service[57317]: XRT_COMPOSITOR_FORCE_CLIENT_GPU_INDEX=-1 (nil)
Sep 06 09:01:00 darch monado-service[57317]: XRT_COMPOSITOR_DESIRED_MODE=-1 (nil)
Sep 06 09:01:00 darch monado-service[57317]: XRT_COMPOSITOR_SCALE_PERCENTAGE=140 (nil)
Sep 06 09:01:00 darch monado-service[57317]: XRT_COMPOSITOR_FORCE_NVIDIA_DISPLAY=(null) (nil)
Sep 06 09:01:00 darch monado-service[57317]: XRT_COMPOSITOR_FORCE_NVIDIA=FALSE (nil)
Sep 06 09:01:00 darch monado-service[57317]: XRT_COMPOSITOR_FORCE_VK_DISPLAY=-1 (nil)
Sep 06 09:01:00 darch monado-service[57317]: XRT_COMPOSITOR_FORCE_RANDR=FALSE (nil)
Sep 06 09:01:00 darch monado-service[57317]: XRT_COMPOSITOR_FORCE_WAYLAND_DIRECT=FALSE (nil)
Sep 06 09:01:00 darch monado-service[57317]: XRT_COMPOSITOR_FORCE_XCB=FALSE (nil)
Sep 06 09:01:00 darch monado-service[57317]: XRT_COMPOSITOR_FORCE_WAYLAND=FALSE (nil)
Sep 06 09:01:00 darch monado-service[57317]: DEBUG [check_vulkan_caps] Checking for NVIDIA vulkan driver.
Sep 06 09:01:00 darch monado-service[57317]: ERROR [_test_for_nvidia] NVIDIA: No allowlisted displays found!
Sep 06 09:01:00 darch monado-service[57317]:         == Current Allowlist (8) ==
Sep 06 09:01:00 darch monado-service[57317]:                 Sony SIE  HMD *08
Sep 06 09:01:00 darch monado-service[57317]:                 HTC Corporation HTC-VIVE
Sep 06 09:01:00 darch monado-service[57317]:                 HTC Corporation VIVE Pro
Sep 06 09:01:00 darch monado-service[57317]:                 Oculus VR Inc. Rift
Sep 06 09:01:00 darch monado-service[57317]:                 Valve Corporation Index HMD
Sep 06 09:01:00 darch monado-service[57317]:                 Seiko/Epson SEC144A
Sep 06 09:01:00 darch monado-service[57317]:                 HPN
Sep 06 09:01:00 darch monado-service[57317]:                 PNP
Sep 06 09:01:00 darch monado-service[57317]:         == Found Displays (2) ==
Sep 06 09:01:00 darch monado-service[57317]:                 Acer KA242Y (HDMI-0)
Sep 06 09:01:00 darch monado-service[57317]:                 ICB DP (DP-2)
Sep 06 09:01:01 darch monado-service[57317]: XRT_COMPOSITOR_DISABLE_DEFERRED=FALSE (nil)
Sep 06 09:01:01 darch monado-service[57317]: XRT_COMPOSITOR_WAYLAND_CONNECTOR=(null) (nil)
Sep 06 09:01:01 darch monado-service[57317]:  INFO [comp_window_direct_wayland_init] No connector was chosen, will use first available connector
Sep 06 09:01:01 darch monado-service[57317]:  INFO [_drm_lease_device_drm_fd] Available DRM lease device: /dev/dri/card1
Sep 06 09:01:01 darch monado-service[57317]:  INFO [comp_window_direct_wayland_init] Found no connectors available for direct mode
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [compositor_try_window] Target backend wayland initialized!
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [vk_build_instance_extensions] Using optional instance ext VK_EXT_swapchain_colorspace
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [should_skip_optional_instance_ext] Skipping optional instance extension VK_EXT_display_surface_counter because VK_KHR_display is not enabled
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [select_physical_device] Choosing Vulkan device index
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [select_physical_device] Available GPUs
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [vk_print_device_info] GPU index 0
Sep 06 09:01:01 darch monado-service[57317]:         name: NVIDIA GeForce RTX 4090
Sep 06 09:01:01 darch monado-service[57317]:         vendor: 0x10de
Sep 06 09:01:01 darch monado-service[57317]:         product: 0x2684
Sep 06 09:01:01 darch monado-service[57317]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
Sep 06 09:01:01 darch monado-service[57317]:         apiVersion: 1.4.303
Sep 06 09:01:01 darch monado-service[57317]:         driverVersion: 0x8fd00140
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [vk_print_device_info] GPU index 1
Sep 06 09:01:01 darch monado-service[57317]:         name: llvmpipe (LLVM 19.1.7, 256 bits)
Sep 06 09:01:01 darch monado-service[57317]:         vendor: 0x10005
Sep 06 09:01:01 darch monado-service[57317]:         product: 0x0000
Sep 06 09:01:01 darch monado-service[57317]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_CPU
Sep 06 09:01:01 darch monado-service[57317]:         apiVersion: 1.4.318
Sep 06 09:01:01 darch monado-service[57317]:         driverVersion: 0x06402002
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [vk_print_device_info] Selected GPU: 0
Sep 06 09:01:01 darch monado-service[57317]:         name: NVIDIA GeForce RTX 4090
Sep 06 09:01:01 darch monado-service[57317]:         vendor: 0x10de
Sep 06 09:01:01 darch monado-service[57317]:         product: 0x2684
Sep 06 09:01:01 darch monado-service[57317]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
Sep 06 09:01:01 darch monado-service[57317]:         apiVersion: 1.4.303
Sep 06 09:01:01 darch monado-service[57317]:         driverVersion: 0x8fd00140
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [build_device_extensions] Using required device ext VK_KHR_swapchain
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [build_device_extensions] Using required device ext VK_KHR_dedicated_allocation
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_fence
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_memory
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_semaphore
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [build_device_extensions] Using required device ext VK_KHR_get_memory_requirements2
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_memory_fd
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [build_device_extensions] NOT using optional device ext VK_GOOGLE_display_timing
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_global_priority
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_external_semaphore_fd
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_external_fence_fd
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_format_feature_flags2
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_global_priority
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_image_format_list
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_maintenance1
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_maintenance2
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_timeline_semaphore
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_calibrated_timestamps
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_robustness2
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [should_skip_optional_device_ext] Skipping optional instance extension VK_EXT_display_control because VK_EXT_display_surface_counter instance ext is not enabled
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_synchronization2
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [filter_device_features] Features:
Sep 06 09:01:01 darch monado-service[57317]:         null_descriptor: 1
Sep 06 09:01:01 darch monado-service[57317]:         shader_image_gather_extended: 1
Sep 06 09:01:01 darch monado-service[57317]:         shader_storage_image_write_without_format: 1
Sep 06 09:01:01 darch monado-service[57317]:         timeline_semaphore: 1
Sep 06 09:01:01 darch monado-service[57317]:         synchronization_2: 1
Sep 06 09:01:01 darch monado-service[57317]:  INFO [create_device] Created device and COMPUTE queue with QUEUE_GLOBAL_PRIORITY_REALTIME.
Sep 06 09:01:01 darch monado-service[57317]:  INFO [vk_print_device_info] Device info:
Sep 06 09:01:01 darch monado-service[57317]:         name: NVIDIA GeForce RTX 4090
Sep 06 09:01:01 darch monado-service[57317]:         vendor: 0x10de
Sep 06 09:01:01 darch monado-service[57317]:         product: 0x2684
Sep 06 09:01:01 darch monado-service[57317]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
Sep 06 09:01:01 darch monado-service[57317]:         apiVersion: 1.4.303
Sep 06 09:01:01 darch monado-service[57317]:         driverVersion: 0x8fd00140
Sep 06 09:01:01 darch monado-service[57317]:  INFO [vk_print_features_info] Features:
Sep 06 09:01:01 darch monado-service[57317]:         timestamp_compute_and_graphics: true
Sep 06 09:01:01 darch monado-service[57317]:         timestamp_period: 1.000000
Sep 06 09:01:01 darch monado-service[57317]:         timestamp_valid_bits: 64
Sep 06 09:01:01 darch monado-service[57317]:         timeline_semaphore: true
Sep 06 09:01:01 darch monado-service[57317]:  INFO [vk_print_external_handles_info] Supported images:
Sep 06 09:01:01 darch monado-service[57317]:         VK_EXTERNAL_MEMORY_HANDLE_TYPE_OPAQUE_FD_BIT:
Sep 06 09:01:01 darch monado-service[57317]:                 color import=true export=true
Sep 06 09:01:01 darch monado-service[57317]:                 depth import=true export=true
Sep 06 09:01:01 darch monado-service[57317]:  INFO [vk_print_external_handles_info] Supported fences:
Sep 06 09:01:01 darch monado-service[57317]:         VK_EXTERNAL_FENCE_HANDLE_TYPE_SYNC_FD_BIT: true
Sep 06 09:01:01 darch monado-service[57317]:         VK_EXTERNAL_FENCE_HANDLE_TYPE_OPAQUE_FD_BIT: true
Sep 06 09:01:01 darch monado-service[57317]:  INFO [vk_print_external_handles_info] Supported semaphores:
Sep 06 09:01:01 darch monado-service[57317]:         VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_SYNC_FD_BIT(binary): true
Sep 06 09:01:01 darch monado-service[57317]:         VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_OPAQUE_FD_BIT(binary): true
Sep 06 09:01:01 darch monado-service[57317]:         VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_SYNC_FD_BIT(timeline): false
Sep 06 09:01:01 darch monado-service[57317]:         VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_OPAQUE_FD_BIT(timeline): true
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [fill_in_results] Selected 0 with uuid: 7d 60 f5 b1 09 10 79 df 41 87 61 9b da 08 8a c3
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [fill_in_results] Suggest 0 with uuid: 7d 60 f5 b1 09 10 79 df 41 87 61 9b da 08 8a c3 to clients
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [render_shaders_load] Shaders loaded!
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [renderer_ensure_images_and_renderings] Creating images and renderings (force_recreate: false).
Sep 06 09:01:01 darch monado-service[57317]: U_PACING_COMP_PRESENT_TO_DISPLAY_OFFSET_MS=4.000000 (nil)
Sep 06 09:01:01 darch monado-service[57317]: U_PACING_COMP_MIN_TIME_MS=3.000000 (nil)
Sep 06 09:01:01 darch monado-service[57317]: ERROR [comp_target_swapchain_create_images] vkGetPhysicalDeviceSurfaceSupportKHR: Surface not supported!
Sep 06 09:01:01 darch monado-service[57317]: ERROR [vk_print_surface_info] VkSurfaceKHR info:
Sep 06 09:01:01 darch monado-service[57317]:         caps.minImageCount: 2
Sep 06 09:01:01 darch monado-service[57317]:         caps.maxImageCount: 8
Sep 06 09:01:01 darch monado-service[57317]:         caps.currentExtent: 4294967295x4294967295
Sep 06 09:01:01 darch monado-service[57317]:         caps.minImageExtent: 1x1
Sep 06 09:01:01 darch monado-service[57317]:         caps.maxImageExtent: 16384x16384
Sep 06 09:01:01 darch monado-service[57317]:         caps.maxImageArrayLayers: 1
Sep 06 09:01:01 darch monado-service[57317]:         caps.supportedTransforms:
Sep 06 09:01:01 darch monado-service[57317]:                 VK_SURFACE_TRANSFORM_IDENTITY_BIT_KHR
Sep 06 09:01:01 darch monado-service[57317]:         caps.currentTransform: VK_SURFACE_TRANSFORM_IDENTITY_BIT_KHR
Sep 06 09:01:01 darch monado-service[57317]:         caps.supportedCompositeAlpha:
Sep 06 09:01:01 darch monado-service[57317]:                 VK_COMPOSITE_ALPHA_OPAQUE_BIT_KHR
Sep 06 09:01:01 darch monado-service[57317]:                 VK_COMPOSITE_ALPHA_PRE_MULTIPLIED_BIT_KHR
Sep 06 09:01:01 darch monado-service[57317]:         caps.supportedUsageFlags:
Sep 06 09:01:01 darch monado-service[57317]:                 VK_IMAGE_USAGE_TRANSFER_SRC_BIT
Sep 06 09:01:01 darch monado-service[57317]:                 VK_IMAGE_USAGE_TRANSFER_DST_BIT
Sep 06 09:01:01 darch monado-service[57317]:                 VK_IMAGE_USAGE_SAMPLED_BIT
Sep 06 09:01:01 darch monado-service[57317]:                 VK_IMAGE_USAGE_STORAGE_BIT
Sep 06 09:01:01 darch monado-service[57317]:                 VK_IMAGE_USAGE_COLOR_ATTACHMENT_BIT
Sep 06 09:01:01 darch monado-service[57317]:                 VK_IMAGE_USAGE_INPUT_ATTACHMENT_BIT
Sep 06 09:01:01 darch monado-service[57317]:         present_modes(4):
Sep 06 09:01:01 darch monado-service[57317]:                 VK_PRESENT_MODE_MAILBOX_KHR
Sep 06 09:01:01 darch monado-service[57317]:                 UNKNOWN MODE
Sep 06 09:01:01 darch monado-service[57317]:                 VK_PRESENT_MODE_FIFO_KHR
Sep 06 09:01:01 darch monado-service[57317]:                 VK_PRESENT_MODE_IMMEDIATE_KHR
Sep 06 09:01:01 darch monado-service[57317]:         formats(7):
Sep 06 09:01:01 darch monado-service[57317]:                 [format = VK_FORMAT_A2R10G10B10_UNORM_PACK32, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
Sep 06 09:01:01 darch monado-service[57317]:                 [format = VK_FORMAT_A2B10G10R10_UNORM_PACK32, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
Sep 06 09:01:01 darch monado-service[57317]:                 [format = VK_FORMAT_B8G8R8A8_SRGB, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
Sep 06 09:01:01 darch monado-service[57317]:                 [format = VK_FORMAT_B8G8R8A8_UNORM, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
Sep 06 09:01:01 darch monado-service[57317]:                 [format = VK_FORMAT_R8G8B8A8_SRGB, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
Sep 06 09:01:01 darch monado-service[57317]:                 [format = VK_FORMAT_R8G8B8A8_UNORM, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
Sep 06 09:01:01 darch monado-service[57317]:                 [format = VK_FORMAT_R16G16B16A16_SFLOAT, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
Sep 06 09:01:01 darch monado-service[57317]: ERROR [renderer_create_renderings_and_fences] Requested 0 command buffers.
Sep 06 09:01:01 darch monado-service[57317]:  WARN [comp_window_peek_create] Peek window cannot be enabled on compute compositor
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [comp_main_create_system_compositor] Done 0x560c924d68f0
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [vk_csci_is_format_supported] Format 'VK_FORMAT_R16G16B16_UNORM' cannot be sampled from in optimal layout!
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [vk_csci_is_format_supported] Format 'VK_FORMAT_R16G16B16_SFLOAT' cannot be sampled from in optimal layout!
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [vk_csci_is_format_supported] Format 'VK_FORMAT_R8G8B8_SRGB' cannot be sampled from in optimal layout!
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [vk_csci_is_format_supported] Format 'VK_FORMAT_R8G8B8_UNORM' cannot be sampled from in optimal layout!
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [vk_csci_is_format_supported] Format 'VK_FORMAT_B8G8R8_UNORM' cannot be sampled from in optimal layout!
Sep 06 09:01:01 darch monado-service[57317]:  INFO [comp_vulkan_formats_log] Supported formats:
Sep 06 09:01:01 darch monado-service[57317]:         VK_FORMAT_R16G16B16A16_UNORM: true
Sep 06 09:01:01 darch monado-service[57317]:         VK_FORMAT_R16G16B16A16_SFLOAT: true
Sep 06 09:01:01 darch monado-service[57317]:         VK_FORMAT_R16G16B16_UNORM: false
Sep 06 09:01:01 darch monado-service[57317]:         VK_FORMAT_R16G16B16_SFLOAT: false
Sep 06 09:01:01 darch monado-service[57317]:         VK_FORMAT_R8G8B8A8_SRGB: true
Sep 06 09:01:01 darch monado-service[57317]:         VK_FORMAT_B8G8R8A8_SRGB: true
Sep 06 09:01:01 darch monado-service[57317]:         VK_FORMAT_R8G8B8_SRGB: false
Sep 06 09:01:01 darch monado-service[57317]:         VK_FORMAT_R8G8B8A8_UNORM: true
Sep 06 09:01:01 darch monado-service[57317]:         VK_FORMAT_B8G8R8A8_UNORM: true
Sep 06 09:01:01 darch monado-service[57317]:         VK_FORMAT_R8G8B8_UNORM: false
Sep 06 09:01:01 darch monado-service[57317]:         VK_FORMAT_B8G8R8_UNORM: false
Sep 06 09:01:01 darch monado-service[57317]:         VK_FORMAT_R5G6B5_UNORM_PACK16: true
Sep 06 09:01:01 darch monado-service[57317]:         VK_FORMAT_R32_SFLOAT: true
Sep 06 09:01:01 darch monado-service[57317]:         VK_FORMAT_D32_SFLOAT: true
Sep 06 09:01:01 darch monado-service[57317]:         VK_FORMAT_D16_UNORM: true
Sep 06 09:01:01 darch monado-service[57317]:         VK_FORMAT_X8_D24_UNORM_PACK32: true
Sep 06 09:01:01 darch monado-service[57317]:         VK_FORMAT_D24_UNORM_S8_UINT: true
Sep 06 09:01:01 darch monado-service[57317]:         VK_FORMAT_D32_SFLOAT_S8_UINT: true
Sep 06 09:01:01 darch monado-service[57317]:         VK_FORMAT_S8_UINT: true
Sep 06 09:01:01 darch monado-service[57317]:  INFO [u_linux_try_to_set_realtime_priority_on_thread] Raised priority of thread 'Multi Client Module' to policy: 'SCHED_FIFO', priority: '99'
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [compositor_begin_session] BEGIN_SESSION
Sep 06 09:01:01 darch monado-service[57317]:  INFO [print_linux_end_user_started_information]
Sep 06 09:01:01 darch monado-service[57317]: ################################################################################
Sep 06 09:01:01 darch monado-service[57317]: #                                                                              #
Sep 06 09:01:01 darch monado-service[57317]: #                        The Monado service has started.                       #
Sep 06 09:01:01 darch monado-service[57317]: #                                                                              #
Sep 06 09:01:01 darch monado-service[57317]: ################################################################################
Sep 06 09:01:01 darch monado-service[57317]: DEBUG [renderer_ensure_images_and_renderings] Creating images and renderings (force_recreate: false).
Sep 06 09:01:01 darch monado-service[57317]: ERROR [comp_target_swapchain_create_images] vkGetPhysicalDeviceSurfaceSupportKHR: Surface not supported!
Sep 06 09:01:01 darch monado-service[57317]: ERROR [vk_print_surface_info] VkSurfaceKHR info:
Sep 06 09:01:01 darch monado-service[57317]:         caps.minImageCount: 2
Sep 06 09:01:01 darch monado-service[57317]:         caps.maxImageCount: 8
Sep 06 09:01:01 darch monado-service[57317]:         caps.currentExtent: 4294967295x4294967295
Sep 06 09:01:01 darch monado-service[57317]:         caps.minImageExtent: 1x1
Sep 06 09:01:01 darch monado-service[57317]:         caps.maxImageExtent: 16384x16384
Sep 06 09:01:01 darch monado-service[57317]:         caps.maxImageArrayLayers: 1
Sep 06 09:01:01 darch monado-service[57317]:         caps.supportedTransforms:
Sep 06 09:01:01 darch monado-service[57317]:                 VK_SURFACE_TRANSFORM_IDENTITY_BIT_KHR
Sep 06 09:01:01 darch monado-service[57317]:         caps.currentTransform: VK_SURFACE_TRANSFORM_IDENTITY_BIT_KHR
Sep 06 09:01:01 darch monado-service[57317]:         caps.supportedCompositeAlpha:
Sep 06 09:01:01 darch monado-service[57317]:                 VK_COMPOSITE_ALPHA_OPAQUE_BIT_KHR
Sep 06 09:01:01 darch monado-service[57317]:                 VK_COMPOSITE_ALPHA_PRE_MULTIPLIED_BIT_KHR
Sep 06 09:01:01 darch monado-service[57317]:         caps.supportedUsageFlags:
Sep 06 09:01:01 darch monado-service[57317]:                 VK_IMAGE_USAGE_TRANSFER_SRC_BIT
Sep 06 09:01:01 darch monado-service[57317]:                 VK_IMAGE_USAGE_TRANSFER_DST_BIT
Sep 06 09:01:01 darch monado-service[57317]:                 VK_IMAGE_USAGE_SAMPLED_BIT
Sep 06 09:01:01 darch monado-service[57317]:                 VK_IMAGE_USAGE_STORAGE_BIT
Sep 06 09:01:01 darch monado-service[57317]:                 VK_IMAGE_USAGE_COLOR_ATTACHMENT_BIT
Sep 06 09:01:01 darch monado-service[57317]:                 VK_IMAGE_USAGE_INPUT_ATTACHMENT_BIT
Sep 06 09:01:01 darch monado-service[57317]:         present_modes(4):
Sep 06 09:01:01 darch monado-service[57317]:                 VK_PRESENT_MODE_MAILBOX_KHR
Sep 06 09:01:01 darch monado-service[57317]:                 UNKNOWN MODE
Sep 06 09:01:01 darch monado-service[57317]:                 VK_PRESENT_MODE_FIFO_KHR
Sep 06 09:01:01 darch monado-service[57317]:                 VK_PRESENT_MODE_IMMEDIATE_KHR
Sep 06 09:01:01 darch monado-service[57317]:         formats(7):
Sep 06 09:01:01 darch monado-service[57317]:                 [format = VK_FORMAT_A2R10G10B10_UNORM_PACK32, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
Sep 06 09:01:01 darch monado-service[57317]:                 [format = VK_FORMAT_A2B10G10R10_UNORM_PACK32, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
Sep 06 09:01:01 darch monado-service[57317]:                 [format = VK_FORMAT_B8G8R8A8_SRGB, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
Sep 06 09:01:01 darch monado-service[57317]:                 [format = VK_FORMAT_B8G8R8A8_UNORM, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
Sep 06 09:01:01 darch monado-service[57317]:                 [format = VK_FORMAT_R8G8B8A8_SRGB, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
Sep 06 09:01:01 darch monado-service[57317]:                 [format = VK_FORMAT_R8G8B8A8_UNORM, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
Sep 06 09:01:01 darch monado-service[57317]:                 [format = VK_FORMAT_R16G16B16A16_SFLOAT, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
Sep 06 09:01:01 darch monado-service[57317]: ERROR [renderer_create_renderings_and_fences] Requested 0 command buffers.
Sep 06 09:01:01 darch monado-service[57317]: ERROR [renderer_acquire_swapchain_image] comp_target_acquire: VK_ERROR_INITIALIZATION_FAILED
Sep 06 09:01:01 darch systemd-coredump[57337]: [🡕] Process 57317 (monado-service) of user 1000 dumped core.
                                               
                                               Module /nix/store/7fbd2payyl320bvmj9kf1w203gn3fpdk-monado-25.0.0/bin/monado-service without build-id.
                                               Module libVkLayer_MND_enable_timeline_semaphore.so without build-id.
                                               Module libXext.so.6 without build-id.
                                               Module libxcb-glx.so.0 without build-id.
                                               Module libxml2.so.16 without build-id.
                                               Module libexpat.so.1 without build-id.
                                               Module libxcb-keysyms.so.1 without build-id.
                                               Module libxshmfence.so.1 without build-id.
                                               Module libxcb-shm.so.0 without build-id.
                                               Module libxcb-sync.so.1 without build-id.
                                               Module libxcb-xfixes.so.0 without build-id.
                                               Module libxcb-present.so.0 without build-id.
                                               Module libxcb-dri3.so.0 without build-id.
                                               Module libSDL3.so.0 without build-id.
                                               Module libgomp.so.1 without build-id.
                                               Module libgfortran.so.5 without build-id.
                                               Module libbz2.so.1 without build-id.
                                               Module libzstd.so.1 without build-id.
                                               Module liblzma.so.5 without build-id.
                                               Module libXdmcp.so.6 without build-id.
                                               Module libXau.so.6 without build-id.
                                               Module libjsoncpp.so.26 without build-id.
                                               Module liblapacke.so.3 without build-id.
                                               Module libcblas.so.3 without build-id.
                                               Module libpcre2-8.so.0 without build-id.
                                               Module libffi.so.8 without build-id.
                                               Module libunwind.so.8 without build-id.
                                               Module liborc-0.4.so.0 without build-id.
                                               Module libcap.so.2 without build-id.
                                               Module libmd.so.0 without build-id.
                                               Module libgcc_s.so.1 without build-id.
                                               Module libstdc++.so.6 without build-id.
                                               Module libcjson.so.1 without build-id.
                                               Module libvulkan.so.1 without build-id.
                                               Module libdrm.so.2 without build-id.
                                               Module libxcb.so.1 without build-id.
                                               Module libX11.so.6 without build-id.
                                               Module libX11-xcb.so.1 without build-id.
                                               Module libxcb-randr.so.0 without build-id.
                                               Module libSDL2-2.0.so.0 without build-id.
                                               Module libopenvr_api.so without build-id.
                                               Module libsurvive.so.0 without build-id.
                                               Module libz.so.1 without build-id.
                                               Module libjpeg.so.62 without build-id.
                                               Module librealsense2.so.2.56 without build-id.
                                               Module libhidapi-libusb.so.0 without build-id.
                                               Module libbluetooth.so.3 without build-id.
                                               Module libopenhmd.so.0 without build-id.
                                               Module libusb-1.0.so.0 without build-id.
                                               Module libuvc.so.0 without build-id.
                                               Module libbsd.so.0 without build-id.
                                               Stack trace of thread 57335:
                                               #0  0x0000560c7cb16fc5 comp_renderer_draw (/nix/store/7fbd2payyl320bvmj9kf1w203gn3fpdk-monado-25.0.0/bin/monado-service + 0x475fc5)
                                               #1  0x0000560c7cb143fb compositor_layer_commit (/nix/store/7fbd2payyl320bvmj9kf1w203gn3fpdk-monado-25.0.0/bin/monado-service + 0x4733fb)
                                               #2  0x0000560c7cb4337d thread_func (/nix/store/7fbd2payyl320bvmj9kf1w203gn3fpdk-monado-25.0.0/bin/monado-service + 0x4a237d)
                                               #3  0x00007f10eee9a97a start_thread (libc.so.6 + 0x9a97a)
                                               #4  0x00007f10eef22d2c __clone3 (libc.so.6 + 0x122d2c)
                                               
                                               Stack trace of thread 57328:
                                               #0  0x00007f10eee97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                               #1  0x00007f10eee9a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                                               #2  0x00007f101601eb2c n/a (libnvidia-glcore.so.575.64.05 + 0xa1eb2c)
                                               #3  0x00007f101646f7a1 n/a (libnvidia-glcore.so.575.64.05 + 0xe6f7a1)
                                               #4  0x00007f101601ece4 n/a (libnvidia-glcore.so.575.64.05 + 0xa1ece4)
                                               #5  0x00007f10eee9a97a start_thread (libc.so.6 + 0x9a97a)
                                               #6  0x00007f10eef22d2c __clone3 (libc.so.6 + 0x122d2c)
                                               
                                               Stack trace of thread 57317:
                                               #0  0x00007f10eeee9223 clock_nanosleep@GLIBC_2.2.5 (libc.so.6 + 0xe9223)
                                               #1  0x00007f10eeef58e7 __nanosleep (libc.so.6 + 0xf58e7)
                                               #2  0x0000560c7c6e81e6 ipc_server_main (/nix/store/7fbd2payyl320bvmj9kf1w203gn3fpdk-monado-25.0.0/bin/monado-service + 0x471e6)
                                               #3  0x0000560c7c6e2050 main (/nix/store/7fbd2payyl320bvmj9kf1w203gn3fpdk-monado-25.0.0/bin/monado-service + 0x41050)
                                               #4  0x00007f10eee2a4d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                                               #5  0x00007f10eee2a59b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                                               #6  0x0000560c7c6e3c65 _start (/nix/store/7fbd2payyl320bvmj9kf1w203gn3fpdk-monado-25.0.0/bin/monado-service + 0x42c65)
                                               
                                               Stack trace of thread 57329:
                                               #0  0x00007f10eee97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                               #1  0x00007f10eee9a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                                               #2  0x00007f101601eb2c n/a (libnvidia-glcore.so.575.64.05 + 0xa1eb2c)
                                               #3  0x00007f101647d3f2 n/a (libnvidia-glcore.so.575.64.05 + 0xe7d3f2)
                                               #4  0x00007f101601ece4 n/a (libnvidia-glcore.so.575.64.05 + 0xa1ece4)
                                               #5  0x00007f10eee9a97a start_thread (libc.so.6 + 0x9a97a)
                                               #6  0x00007f10eef22d2c __clone3 (libc.so.6 + 0x122d2c)
                                               
                                               Stack trace of thread 57325:
                                               #0  0x00007f10eef1443d __poll (libc.so.6 + 0x11443d)
                                               #1  0x00007f10f0acffaf linux_udev_event_thread_main (libusb-1.0.so.0 + 0x14faf)
                                               #2  0x00007f10eee9a97a start_thread (libc.so.6 + 0x9a97a)
                                               #3  0x00007f10eef22d2c __clone3 (libc.so.6 + 0x122d2c)
                                               
                                               Stack trace of thread 57332:
                                               #0  0x00007f10eee97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                               #1  0x00007f10eee9a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                                               #2  0x00007f101601eb2c n/a (libnvidia-glcore.so.575.64.05 + 0xa1eb2c)
                                               #3  0x00007f101644f92d n/a (libnvidia-glcore.so.575.64.05 + 0xe4f92d)
                                               #4  0x00007f101601ece4 n/a (libnvidia-glcore.so.575.64.05 + 0xa1ece4)
                                               #5  0x00007f10eee9a97a start_thread (libc.so.6 + 0x9a97a)
                                               #6  0x00007f10eef22d2c __clone3 (libc.so.6 + 0x122d2c)
                                               
                                               Stack trace of thread 57334:
                                               #0  0x00007f10eee97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                               #1  0x00007f10eee9a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                                               #2  0x00007f101601eb2c n/a (libnvidia-glcore.so.575.64.05 + 0xa1eb2c)
                                               #3  0x00007f101657f7e9 n/a (libnvidia-glcore.so.575.64.05 + 0xf7f7e9)
                                               #4  0x00007f1016575556 n/a (libnvidia-glcore.so.575.64.05 + 0xf75556)
                                               #5  0x00007f101601ece4 n/a (libnvidia-glcore.so.575.64.05 + 0xa1ece4)
                                               #6  0x00007f10eee9a97a start_thread (libc.so.6 + 0x9a97a)
                                               #7  0x00007f10eef22d2c __clone3 (libc.so.6 + 0x122d2c)
                                               
                                               Stack trace of thread 57330:
                                               #0  0x00007f10eee97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                               #1  0x00007f10eee99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                               #2  0x00007f101601eacc n/a (libnvidia-glcore.so.575.64.05 + 0xa1eacc)
                                               #3  0x00007f10164678a5 n/a (libnvidia-glcore.so.575.64.05 + 0xe678a5)
                                               #4  0x00007f101601ece4 n/a (libnvidia-glcore.so.575.64.05 + 0xa1ece4)
                                               #5  0x00007f10eee9a97a start_thread (libc.so.6 + 0x9a97a)
                                               #6  0x00007f10eef22d2c __clone3 (libc.so.6 + 0x122d2c)
                                               ELF object binary architecture: AMD x86-64
Sep 06 09:01:01 darch systemd[2271]: monado.service: Main process exited, code=dumped, status=11/SEGV
Sep 06 09:01:01 darch systemd[2271]: monado.service: Failed with result 'core-dump'.
```
