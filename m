From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monado: segfault on startup
Date: Mon, 27 Oct 2025 20:40:39 +0000
Message-ID: <439075.c3453223099@nixpkgs.nixlore.dev>
In-Reply-To: <439075@nixpkgs.nixlore.dev>
References: <439075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439075#issuecomment-3453223099
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,
I am still experiencing the issue :
- with NixOS unstable
- with nixpkgs-xr module applied.

Log
```log
oct. 27 21:36:50 tulipe systemd[2279]: Started Monado XR runtime service module.
oct. 27 21:36:50 tulipe monado-service[335558]: XRT_JSON_LOG=FALSE (nil)
oct. 27 21:36:50 tulipe monado-service[335558]: XRT_METRICS_FILE=(null) (nil)
oct. 27 21:36:50 tulipe monado-service[335558]: XRT_LOG=warn (nil)
oct. 27 21:36:50 tulipe monado-service[335558]: IPC_LOG=info (nil)
oct. 27 21:36:50 tulipe monado-service[335558]:  INFO [ipc_server_main] Monado(XRT) by Collabora et al 'GIT-NOTFOUND' starting up...
oct. 27 21:36:50 tulipe monado-service[335558]: XRT_DEBUG_GUI=FALSE (nil)
oct. 27 21:36:50 tulipe monado-service[335558]: IPC_EXIT_ON_DISCONNECT=FALSE (off)
oct. 27 21:36:50 tulipe monado-service[335558]: IPC_EXIT_WHEN_IDLE=FALSE (nil)
oct. 27 21:36:50 tulipe monado-service[335558]: IPC_EXIT_WHEN_IDLE_DELAY_MS=5000 (nil)
oct. 27 21:36:50 tulipe monado-service[335558]: PROBER_LOG=info (nil)
oct. 27 21:36:50 tulipe monado-service[335558]: XRT_TRACK_VARIABLES=FALSE (nil)
oct. 27 21:36:50 tulipe monado-service[335558]: QWERTY_ENABLE=FALSE (nil)
oct. 27 21:36:50 tulipe monado-service[335558]: SIMULATED_ENABLE=FALSE (nil)
oct. 27 21:36:50 tulipe monado-service[335558]: PSVR_ENABLE=TRUE (nil)
oct. 27 21:36:50 tulipe monado-service[335558]: PSVR_LOG=warn (nil)
oct. 27 21:36:50 tulipe monado-service[335558]: ARDUINO_ENABLE=TRUE (nil)
oct. 27 21:36:50 tulipe monado-service[335558]: DAYDREAM_ENABLE=TRUE (nil)
oct. 27 21:36:50 tulipe monado-service[335558]: QWERTY_ENABLE=FALSE (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: P_OVERRIDE_ACTIVE_CONFIG=(null) (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: SIMULA_CONFIG_PATH=(null) (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: STEAMVR_LH_ENABLE=TRUE (1)
oct. 27 21:36:51 tulipe monado-service[335558]: LH_DRIVER=survive (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: NS_CONFIG_PATH=(null) (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: WMR_LOG=info (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: OHMD_EXTERNAL_DRIVER=FALSE (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: RS_TRACKING=0 (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: EUROC_PATH=(null) (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: SIMULATED_ROTATE=FALSE (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: SIMULATED_LOG=warn (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: SIMULATED_VIEW_COUNT=2 (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: MATH_DEBUG_VIEWS=FALSE (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: XRT_TRACKING_ORIGIN_OFFSET_X=0.000000 (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: XRT_TRACKING_ORIGIN_OFFSET_Y=0.000000 (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: XRT_TRACKING_ORIGIN_OFFSET_Z=0.000000 (nil)
oct. 27 21:36:51 tulipe monado-service[335558]:  INFO [p_create_system] Creating system:
oct. 27 21:36:51 tulipe monado-service[335558]:         Builders:
oct. 27 21:36:51 tulipe monado-service[335558]:                 qwerty: Qwerty devices builder
oct. 27 21:36:51 tulipe monado-service[335558]:                 remote: Remote simulation devices builder
oct. 27 21:36:51 tulipe monado-service[335558]:                 simulated: Simulated devices builder
oct. 27 21:36:51 tulipe monado-service[335558]:                 rift_s: Oculus Rift S
oct. 27 21:36:51 tulipe monado-service[335558]:                 rgb_tracking: RGB tracking based devices (PSVR, PSMV, ...)
oct. 27 21:36:51 tulipe monado-service[335558]:                 simula: SimulaVR headset
oct. 27 21:36:51 tulipe monado-service[335558]:                 steamvr: SteamVR proprietary wrapper (Vive, Index, Tundra trackers, etc.) devices builder
oct. 27 21:36:51 tulipe monado-service[335558]:                 lighthouse: Lighthouse-tracked FLOSS (Vive, Index, Tundra trackers, etc.) devices builder
oct. 27 21:36:51 tulipe monado-service[335558]:                 north_star: North Star headset
oct. 27 21:36:51 tulipe monado-service[335558]:                 wmr: Windows Mixed Reality
oct. 27 21:36:51 tulipe monado-service[335558]:                 xreal_air: Xreal Air
oct. 27 21:36:51 tulipe monado-service[335558]:                 legacy: Legacy probing system
oct. 27 21:36:51 tulipe monado-service[335558]:         No builder selected in config (or wasn't compiled in)
oct. 27 21:36:51 tulipe monado-service[335558]:         No builder was certain that it could create a head device
oct. 27 21:36:51 tulipe monado-service[335558]:         Selected legacy because it maybe could create a head
oct. 27 21:36:51 tulipe monado-service[335558]:         Using builder legacy: Legacy probing system
oct. 27 21:36:51 tulipe monado-service[335558]:         Got devices:
oct. 27 21:36:51 tulipe monado-service[335558]:                 0: Simulated HMD
oct. 27 21:36:51 tulipe monado-service[335558]:         In roles:
oct. 27 21:36:51 tulipe monado-service[335558]:                 head: Simulated HMD (Simulated HMD), view count: 2
oct. 27 21:36:51 tulipe monado-service[335558]:                 eyes: <none> (<none>)
oct. 27 21:36:51 tulipe monado-service[335558]:                 face: <none> (<none>)
oct. 27 21:36:51 tulipe monado-service[335558]:                 left: <none> (<none>)
oct. 27 21:36:51 tulipe monado-service[335558]:                 right: <none> (<none>)
oct. 27 21:36:51 tulipe monado-service[335558]:                 gamepad: <none> (<none>)
oct. 27 21:36:51 tulipe monado-service[335558]:                 hand_tracking.unobstructed.left: <none> (<none>)
oct. 27 21:36:51 tulipe monado-service[335558]:                 hand_tracking.unobstructed.right: <none> (<none>)
oct. 27 21:36:51 tulipe monado-service[335558]:                 hand_tracking.conforming.left: <none> (<none>)
oct. 27 21:36:51 tulipe monado-service[335558]:                 hand_tracking.conforming.right: <none> (<none>)
oct. 27 21:36:51 tulipe monado-service[335558]:         Result: XRT_SUCCESS
oct. 27 21:36:51 tulipe monado-service[335558]: XRT_COMPOSITOR_NULL=FALSE (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [comp_main_create_system_compositor] Doing init 0x55b79904a2f0
oct. 27 21:36:51 tulipe monado-service[335558]: XRT_COMPOSITOR_DEFAULT_FRAMERATE=60 (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: XRT_COMPOSITOR_COMPUTE=TRUE (1)
oct. 27 21:36:51 tulipe monado-service[335558]: XRT_COMPOSITOR_XCB_DISPLAY=-1 (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: XRT_COMPOSITOR_XCB_FULLSCREEN=FALSE (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: XRT_COMPOSITOR_LOG=debug (debug)
oct. 27 21:36:51 tulipe monado-service[335558]: XRT_COMPOSITOR_PRINT_MODES=FALSE (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: XRT_COMPOSITOR_FORCE_GPU_INDEX=-1 (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: XRT_COMPOSITOR_FORCE_CLIENT_GPU_INDEX=-1 (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: XRT_COMPOSITOR_DESIRED_MODE=-1 (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: XRT_COMPOSITOR_SCALE_PERCENTAGE=140 (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: XRT_COMPOSITOR_FORCE_NVIDIA_DISPLAY=(null) (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: XRT_COMPOSITOR_FORCE_NVIDIA=FALSE (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: XRT_COMPOSITOR_FORCE_VK_DISPLAY=-1 (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: XRT_COMPOSITOR_FORCE_RANDR=FALSE (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: XRT_COMPOSITOR_FORCE_WAYLAND_DIRECT=FALSE (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: XRT_COMPOSITOR_FORCE_XCB=FALSE (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: XRT_COMPOSITOR_FORCE_WAYLAND=FALSE (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [check_vulkan_caps] Checking for NVIDIA vulkan driver.
oct. 27 21:36:51 tulipe monado-service[335558]: ERROR [_test_for_nvidia] NVIDIA: No allowlisted displays found!
oct. 27 21:36:51 tulipe monado-service[335558]:         == Current Allowlist (9) ==
oct. 27 21:36:51 tulipe monado-service[335558]:                 Sony SIE  HMD *08
oct. 27 21:36:51 tulipe monado-service[335558]:                 HTC Corporation HTC-VIVE
oct. 27 21:36:51 tulipe monado-service[335558]:                 HTC Corporation VIVE Pro
oct. 27 21:36:51 tulipe monado-service[335558]:                 Oculus VR Inc. Rift
oct. 27 21:36:51 tulipe monado-service[335558]:                 Valve Corporation Index HMD
oct. 27 21:36:51 tulipe monado-service[335558]:                 Seiko/Epson SEC144A
oct. 27 21:36:51 tulipe monado-service[335558]:                 HPN
oct. 27 21:36:51 tulipe monado-service[335558]:                 Bigscreen, Inc. Beyond
oct. 27 21:36:51 tulipe monado-service[335558]:                 PNP
oct. 27 21:36:51 tulipe monado-service[335558]:         == Found Displays (0) ==
oct. 27 21:36:51 tulipe monado-service[335558]: XRT_COMPOSITOR_DISABLE_DEFERRED=FALSE (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: XRT_COMPOSITOR_WAYLAND_CONNECTOR=(null) (nil)
oct. 27 21:36:51 tulipe monado-service[335558]:  INFO [comp_window_direct_wayland_init] No connector was chosen, will use first available connector
oct. 27 21:36:51 tulipe monado-service[335558]:  INFO [_drm_lease_device_drm_fd] Available DRM lease device: /dev/dri/card2
oct. 27 21:36:51 tulipe monado-service[335558]:  INFO [comp_window_direct_wayland_init] Found no connectors available for direct mode
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [compositor_try_window] Target backend wayland initialized!
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [vk_build_instance_extensions] Using optional instance ext VK_EXT_swapchain_colorspace
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [should_skip_optional_instance_ext] Skipping optional instance extension VK_EXT_display_surface_counter because VK_KHR_display is not enabled
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [select_physical_device] Choosing Vulkan device index
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [select_physical_device] Available GPUs
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [vk_print_device_info] GPU index 0
oct. 27 21:36:51 tulipe monado-service[335558]:         name: AMD Radeon Graphics (RADV RENOIR)
oct. 27 21:36:51 tulipe monado-service[335558]:         vendor: 0x1002
oct. 27 21:36:51 tulipe monado-service[335558]:         product: 0x1638
oct. 27 21:36:51 tulipe monado-service[335558]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_INTEGRATED_GPU
oct. 27 21:36:51 tulipe monado-service[335558]:         apiVersion: 1.4.318
oct. 27 21:36:51 tulipe monado-service[335558]:         driverVersion: 0x06402005
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [vk_print_device_info] GPU index 1
oct. 27 21:36:51 tulipe monado-service[335558]:         name: NVIDIA GeForce RTX 3050 Laptop GPU
oct. 27 21:36:51 tulipe monado-service[335558]:         vendor: 0x10de
oct. 27 21:36:51 tulipe monado-service[335558]:         product: 0x25a5
oct. 27 21:36:51 tulipe monado-service[335558]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
oct. 27 21:36:51 tulipe monado-service[335558]:         apiVersion: 1.4.312
oct. 27 21:36:51 tulipe monado-service[335558]:         driverVersion: 0x9117c140
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [vk_print_device_info] GPU index 2
oct. 27 21:36:51 tulipe monado-service[335558]:         name: llvmpipe (LLVM 21.1.2, 256 bits)
oct. 27 21:36:51 tulipe monado-service[335558]:         vendor: 0x10005
oct. 27 21:36:51 tulipe monado-service[335558]:         product: 0x0000
oct. 27 21:36:51 tulipe monado-service[335558]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_CPU
oct. 27 21:36:51 tulipe monado-service[335558]:         apiVersion: 1.4.318
oct. 27 21:36:51 tulipe monado-service[335558]:         driverVersion: 0x06402005
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [vk_print_device_info] Selected GPU: 1
oct. 27 21:36:51 tulipe monado-service[335558]:         name: NVIDIA GeForce RTX 3050 Laptop GPU
oct. 27 21:36:51 tulipe monado-service[335558]:         vendor: 0x10de
oct. 27 21:36:51 tulipe monado-service[335558]:         product: 0x25a5
oct. 27 21:36:51 tulipe monado-service[335558]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
oct. 27 21:36:51 tulipe monado-service[335558]:         apiVersion: 1.4.312
oct. 27 21:36:51 tulipe monado-service[335558]:         driverVersion: 0x9117c140
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [build_device_extensions] Using required device ext VK_KHR_swapchain
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [build_device_extensions] Using required device ext VK_KHR_dedicated_allocation
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_fence
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_memory
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_semaphore
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [build_device_extensions] Using required device ext VK_KHR_get_memory_requirements2
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_memory_fd
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [build_device_extensions] NOT using optional device ext VK_GOOGLE_display_timing
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_global_priority
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_external_semaphore_fd
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_external_fence_fd
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_present_id
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_present_wait
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_format_feature_flags2
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_global_priority
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_image_format_list
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_maintenance1
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_maintenance2
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_timeline_semaphore
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_calibrated_timestamps
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_robustness2
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [should_skip_optional_device_ext] Skipping optional instance extension VK_EXT_display_control because VK_EXT_display_surface_counter instance ext is not enabled
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_synchronization2
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [filter_device_features] Features:
oct. 27 21:36:51 tulipe monado-service[335558]:         ext_fmt_resolve: 0
oct. 27 21:36:51 tulipe monado-service[335558]:         null_descriptor: 1
oct. 27 21:36:51 tulipe monado-service[335558]:         shader_image_gather_extended: 1
oct. 27 21:36:51 tulipe monado-service[335558]:         shader_storage_image_write_without_format: 1
oct. 27 21:36:51 tulipe monado-service[335558]:         storage_buffer_8bit_access: 0
oct. 27 21:36:51 tulipe monado-service[335558]:         synchronization_2: 1
oct. 27 21:36:51 tulipe monado-service[335558]:         timeline_semaphore: 1
oct. 27 21:36:51 tulipe monado-service[335558]:         video_maintenance_1: 0
oct. 27 21:36:51 tulipe monado-service[335558]:  INFO [create_device] Created device and COMPUTE queue with QUEUE_GLOBAL_PRIORITY_REALTIME.
oct. 27 21:36:51 tulipe monado-service[335558]:  INFO [vk_print_device_info] Device info:
oct. 27 21:36:51 tulipe monado-service[335558]:         name: NVIDIA GeForce RTX 3050 Laptop GPU
oct. 27 21:36:51 tulipe monado-service[335558]:         vendor: 0x10de
oct. 27 21:36:51 tulipe monado-service[335558]:         product: 0x25a5
oct. 27 21:36:51 tulipe monado-service[335558]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
oct. 27 21:36:51 tulipe monado-service[335558]:         apiVersion: 1.4.312
oct. 27 21:36:51 tulipe monado-service[335558]:         driverVersion: 0x9117c140
oct. 27 21:36:51 tulipe monado-service[335558]:  INFO [vk_print_queues_info] Selected Queues/Families:
oct. 27 21:36:51 tulipe monado-service[335558]:         main_queue.queue: 0x55b7995c3a60
oct. 27 21:36:51 tulipe monado-service[335558]:         main_queue.index: 0
oct. 27 21:36:51 tulipe monado-service[335558]:         main_queue.family_index: 2
oct. 27 21:36:51 tulipe monado-service[335558]:         encode_queue.queue: (nil)
oct. 27 21:36:51 tulipe monado-service[335558]:         encode_queue.index: -1
oct. 27 21:36:51 tulipe monado-service[335558]:         encode_queue.family_index: -1
oct. 27 21:36:51 tulipe monado-service[335558]:  INFO [vk_print_features_info] Features:
oct. 27 21:36:51 tulipe monado-service[335558]:         timestamp_compute_and_graphics: true
oct. 27 21:36:51 tulipe monado-service[335558]:         timestamp_period: 1.000000
oct. 27 21:36:51 tulipe monado-service[335558]:         timestamp_valid_bits: 64
oct. 27 21:36:51 tulipe monado-service[335558]:         timeline_semaphore: true
oct. 27 21:36:51 tulipe monado-service[335558]:  INFO [vk_print_external_handles_info] Supported images:
oct. 27 21:36:51 tulipe monado-service[335558]:         VK_EXTERNAL_MEMORY_HANDLE_TYPE_OPAQUE_FD_BIT:
oct. 27 21:36:51 tulipe monado-service[335558]:                 color import=true export=true
oct. 27 21:36:51 tulipe monado-service[335558]:                 depth import=true export=true
oct. 27 21:36:51 tulipe monado-service[335558]:  INFO [vk_print_external_handles_info] Supported fences:
oct. 27 21:36:51 tulipe monado-service[335558]:         VK_EXTERNAL_FENCE_HANDLE_TYPE_SYNC_FD_BIT: true
oct. 27 21:36:51 tulipe monado-service[335558]:         VK_EXTERNAL_FENCE_HANDLE_TYPE_OPAQUE_FD_BIT: true
oct. 27 21:36:51 tulipe monado-service[335558]:  INFO [vk_print_external_handles_info] Supported semaphores:
oct. 27 21:36:51 tulipe monado-service[335558]:         VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_SYNC_FD_BIT(binary): true
oct. 27 21:36:51 tulipe monado-service[335558]:         VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_OPAQUE_FD_BIT(binary): true
oct. 27 21:36:51 tulipe monado-service[335558]:         VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_SYNC_FD_BIT(timeline): false
oct. 27 21:36:51 tulipe monado-service[335558]:         VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_OPAQUE_FD_BIT(timeline): true
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [fill_in_results] Selected 1 with uuid: 05 6e 74 ad 44 9a fe b5 18 c9 32 fb 15 58 70 73
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [fill_in_results] Suggest 1 with uuid: 05 6e 74 ad 44 9a fe b5 18 c9 32 fb 15 58 70 73 to clients
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [render_shaders_load] Shaders loaded!
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [renderer_ensure_images_and_renderings] Creating images and renderings (force_recreate: false).
oct. 27 21:36:51 tulipe monado-service[335558]: U_PACING_COMP_PRESENT_TO_DISPLAY_OFFSET_MS=4.000000 (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: U_PACING_COMP_TIME_FRACTION_PERCENT=20.000000 (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: U_PACING_COMP_MIN_TIME_MS=3.000000 (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: U_PACING_COMPOSITOR_FAKE_LOG=info (nil)
oct. 27 21:36:51 tulipe monado-service[335558]:  INFO [u_pc_fake_create] Created pacer (non-feedback version aka "fake")
oct. 27 21:36:51 tulipe monado-service[335558]:         estimated_frame_period: 16.666666ms
oct. 27 21:36:51 tulipe monado-service[335558]:         percentage: 20.000000%
oct. 27 21:36:51 tulipe monado-service[335558]:         min_comp_time: 3.000000ms
oct. 27 21:36:51 tulipe monado-service[335558]:         comp_time: 3.333333ms
oct. 27 21:36:51 tulipe monado-service[335558]: XRT_COMPOSITOR_USE_PRESENT_WAIT=FALSE (nil)
oct. 27 21:36:51 tulipe monado-service[335558]: ERROR [comp_target_swapchain_create_images] vkGetPhysicalDeviceSurfaceSupportKHR: Surface not supported!
oct. 27 21:36:51 tulipe monado-service[335558]: ERROR [vk_print_surface_info] VkSurfaceKHR info:
oct. 27 21:36:51 tulipe monado-service[335558]:         caps.minImageCount: 2
oct. 27 21:36:51 tulipe monado-service[335558]:         caps.maxImageCount: 8
oct. 27 21:36:51 tulipe monado-service[335558]:         caps.currentExtent: 4294967295x4294967295
oct. 27 21:36:51 tulipe monado-service[335558]:         caps.minImageExtent: 1x1
oct. 27 21:36:51 tulipe monado-service[335558]:         caps.maxImageExtent: 16384x16384
oct. 27 21:36:51 tulipe monado-service[335558]:         caps.maxImageArrayLayers: 1
oct. 27 21:36:51 tulipe monado-service[335558]:         caps.supportedTransforms:
oct. 27 21:36:51 tulipe monado-service[335558]:                 VK_SURFACE_TRANSFORM_IDENTITY_BIT_KHR
oct. 27 21:36:51 tulipe monado-service[335558]:         caps.currentTransform: VK_SURFACE_TRANSFORM_IDENTITY_BIT_KHR
oct. 27 21:36:51 tulipe monado-service[335558]:         caps.supportedCompositeAlpha:
oct. 27 21:36:51 tulipe monado-service[335558]:                 VK_COMPOSITE_ALPHA_OPAQUE_BIT_KHR
oct. 27 21:36:51 tulipe monado-service[335558]:                 VK_COMPOSITE_ALPHA_PRE_MULTIPLIED_BIT_KHR
oct. 27 21:36:51 tulipe monado-service[335558]:         caps.supportedUsageFlags:
oct. 27 21:36:51 tulipe monado-service[335558]:                 VK_IMAGE_USAGE_TRANSFER_SRC_BIT
oct. 27 21:36:51 tulipe monado-service[335558]:                 VK_IMAGE_USAGE_TRANSFER_DST_BIT
oct. 27 21:36:51 tulipe monado-service[335558]:                 VK_IMAGE_USAGE_SAMPLED_BIT
oct. 27 21:36:51 tulipe monado-service[335558]:                 VK_IMAGE_USAGE_STORAGE_BIT
oct. 27 21:36:51 tulipe monado-service[335558]:                 VK_IMAGE_USAGE_COLOR_ATTACHMENT_BIT
oct. 27 21:36:51 tulipe monado-service[335558]:                 VK_IMAGE_USAGE_INPUT_ATTACHMENT_BIT
oct. 27 21:36:51 tulipe monado-service[335558]:         present_modes(4):
oct. 27 21:36:51 tulipe monado-service[335558]:                 VK_PRESENT_MODE_MAILBOX_KHR
oct. 27 21:36:51 tulipe monado-service[335558]:                 UNKNOWN MODE
oct. 27 21:36:51 tulipe monado-service[335558]:                 VK_PRESENT_MODE_FIFO_KHR
oct. 27 21:36:51 tulipe monado-service[335558]:                 VK_PRESENT_MODE_IMMEDIATE_KHR
oct. 27 21:36:51 tulipe monado-service[335558]:         formats(7):
oct. 27 21:36:51 tulipe monado-service[335558]:                 [format = VK_FORMAT_A2R10G10B10_UNORM_PACK32, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
oct. 27 21:36:51 tulipe monado-service[335558]:                 [format = VK_FORMAT_A2B10G10R10_UNORM_PACK32, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
oct. 27 21:36:51 tulipe monado-service[335558]:                 [format = VK_FORMAT_B8G8R8A8_SRGB, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
oct. 27 21:36:51 tulipe monado-service[335558]:                 [format = VK_FORMAT_B8G8R8A8_UNORM, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
oct. 27 21:36:51 tulipe monado-service[335558]:                 [format = VK_FORMAT_R8G8B8A8_SRGB, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
oct. 27 21:36:51 tulipe monado-service[335558]:                 [format = VK_FORMAT_R8G8B8A8_UNORM, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
oct. 27 21:36:51 tulipe monado-service[335558]:                 [format = VK_FORMAT_R16G16B16A16_SFLOAT, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
oct. 27 21:36:51 tulipe monado-service[335558]: ERROR [renderer_create_renderings_and_fences] Requested 0 command buffers.
oct. 27 21:36:51 tulipe monado-service[335558]:  WARN [comp_window_peek_create] Peek window cannot be enabled on compute compositor
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [comp_main_create_system_compositor] Done 0x55b79904a2f0
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [vk_csci_is_format_supported] Format 'VK_FORMAT_R16G16B16_UNORM' cannot be sampled from in optimal layout!
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [vk_csci_is_format_supported] Format 'VK_FORMAT_R16G16B16_SFLOAT' cannot be sampled from in optimal layout!
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [vk_csci_is_format_supported] Format 'VK_FORMAT_R8G8B8_SRGB' cannot be sampled from in optimal layout!
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [vk_csci_is_format_supported] Format 'VK_FORMAT_R8G8B8_UNORM' cannot be sampled from in optimal layout!
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [vk_csci_is_format_supported] Format 'VK_FORMAT_B8G8R8_UNORM' cannot be sampled from in optimal layout!
oct. 27 21:36:51 tulipe monado-service[335558]:  INFO [comp_vulkan_formats_log] Supported formats:
oct. 27 21:36:51 tulipe monado-service[335558]:         VK_FORMAT_R16G16B16A16_UNORM: true
oct. 27 21:36:51 tulipe monado-service[335558]:         VK_FORMAT_R16G16B16A16_SFLOAT: true
oct. 27 21:36:51 tulipe monado-service[335558]:         VK_FORMAT_R16G16B16_UNORM: false
oct. 27 21:36:51 tulipe monado-service[335558]:         VK_FORMAT_R16G16B16_SFLOAT: false
oct. 27 21:36:51 tulipe monado-service[335558]:         VK_FORMAT_R8G8B8A8_SRGB: true
oct. 27 21:36:51 tulipe monado-service[335558]:         VK_FORMAT_B8G8R8A8_SRGB: true
oct. 27 21:36:51 tulipe monado-service[335558]:         VK_FORMAT_R8G8B8_SRGB: false
oct. 27 21:36:51 tulipe monado-service[335558]:         VK_FORMAT_R8G8B8A8_UNORM: true
oct. 27 21:36:51 tulipe monado-service[335558]:         VK_FORMAT_B8G8R8A8_UNORM: true
oct. 27 21:36:51 tulipe monado-service[335558]:         VK_FORMAT_R8G8B8_UNORM: false
oct. 27 21:36:51 tulipe monado-service[335558]:         VK_FORMAT_B8G8R8_UNORM: false
oct. 27 21:36:51 tulipe monado-service[335558]:         VK_FORMAT_R5G6B5_UNORM_PACK16: true
oct. 27 21:36:51 tulipe monado-service[335558]:         VK_FORMAT_R32_SFLOAT: true
oct. 27 21:36:51 tulipe monado-service[335558]:         VK_FORMAT_D32_SFLOAT: true
oct. 27 21:36:51 tulipe monado-service[335558]:         VK_FORMAT_D16_UNORM: true
oct. 27 21:36:51 tulipe monado-service[335558]:         VK_FORMAT_X8_D24_UNORM_PACK32: true
oct. 27 21:36:51 tulipe monado-service[335558]:         VK_FORMAT_D24_UNORM_S8_UINT: true
oct. 27 21:36:51 tulipe monado-service[335558]:         VK_FORMAT_D32_SFLOAT_S8_UINT: true
oct. 27 21:36:51 tulipe monado-service[335558]:         VK_FORMAT_S8_UINT: true
oct. 27 21:36:51 tulipe monado-service[335558]:  INFO [u_linux_try_to_set_realtime_priority_on_thread] Raised priority of thread 'Multi Client Module' to policy: 'SCHED_FIFO', priority: '99'
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [compositor_begin_session] BEGIN_SESSION
oct. 27 21:36:51 tulipe monado-service[335558]:  INFO [print_linux_end_user_started_information]
oct. 27 21:36:51 tulipe monado-service[335558]: ################################################################################
oct. 27 21:36:51 tulipe monado-service[335558]: #                                                                              #
oct. 27 21:36:51 tulipe monado-service[335558]: #                        The Monado service has started.                       #
oct. 27 21:36:51 tulipe monado-service[335558]: #                                                                              #
oct. 27 21:36:51 tulipe monado-service[335558]: ################################################################################
oct. 27 21:36:51 tulipe monado-service[335558]: DEBUG [renderer_ensure_images_and_renderings] Creating images and renderings (force_recreate: false).
oct. 27 21:36:51 tulipe monado-service[335558]: ERROR [comp_target_swapchain_create_images] vkGetPhysicalDeviceSurfaceSupportKHR: Surface not supported!
oct. 27 21:36:51 tulipe monado-service[335558]: ERROR [vk_print_surface_info] VkSurfaceKHR info:
oct. 27 21:36:51 tulipe monado-service[335558]:         caps.minImageCount: 2
oct. 27 21:36:51 tulipe monado-service[335558]:         caps.maxImageCount: 8
oct. 27 21:36:51 tulipe monado-service[335558]:         caps.currentExtent: 4294967295x4294967295
oct. 27 21:36:51 tulipe monado-service[335558]:         caps.minImageExtent: 1x1
oct. 27 21:36:51 tulipe monado-service[335558]:         caps.maxImageExtent: 16384x16384
oct. 27 21:36:51 tulipe monado-service[335558]:         caps.maxImageArrayLayers: 1
oct. 27 21:36:51 tulipe monado-service[335558]:         caps.supportedTransforms:
oct. 27 21:36:51 tulipe monado-service[335558]:                 VK_SURFACE_TRANSFORM_IDENTITY_BIT_KHR
oct. 27 21:36:51 tulipe monado-service[335558]:         caps.currentTransform: VK_SURFACE_TRANSFORM_IDENTITY_BIT_KHR
oct. 27 21:36:51 tulipe monado-service[335558]:         caps.supportedCompositeAlpha:
oct. 27 21:36:51 tulipe monado-service[335558]:                 VK_COMPOSITE_ALPHA_OPAQUE_BIT_KHR
oct. 27 21:36:51 tulipe monado-service[335558]:                 VK_COMPOSITE_ALPHA_PRE_MULTIPLIED_BIT_KHR
oct. 27 21:36:51 tulipe monado-service[335558]:         caps.supportedUsageFlags:
oct. 27 21:36:51 tulipe monado-service[335558]:                 VK_IMAGE_USAGE_TRANSFER_SRC_BIT
oct. 27 21:36:51 tulipe monado-service[335558]:                 VK_IMAGE_USAGE_TRANSFER_DST_BIT
oct. 27 21:36:51 tulipe monado-service[335558]:                 VK_IMAGE_USAGE_SAMPLED_BIT
oct. 27 21:36:51 tulipe monado-service[335558]:                 VK_IMAGE_USAGE_STORAGE_BIT
oct. 27 21:36:51 tulipe monado-service[335558]:                 VK_IMAGE_USAGE_COLOR_ATTACHMENT_BIT
oct. 27 21:36:51 tulipe monado-service[335558]:                 VK_IMAGE_USAGE_INPUT_ATTACHMENT_BIT
oct. 27 21:36:51 tulipe monado-service[335558]:         present_modes(4):
oct. 27 21:36:51 tulipe monado-service[335558]:                 VK_PRESENT_MODE_MAILBOX_KHR
oct. 27 21:36:51 tulipe monado-service[335558]:                 UNKNOWN MODE
oct. 27 21:36:51 tulipe monado-service[335558]:                 VK_PRESENT_MODE_FIFO_KHR
oct. 27 21:36:51 tulipe monado-service[335558]:                 VK_PRESENT_MODE_IMMEDIATE_KHR
oct. 27 21:36:51 tulipe monado-service[335558]:         formats(7):
oct. 27 21:36:51 tulipe monado-service[335558]:                 [format = VK_FORMAT_A2R10G10B10_UNORM_PACK32, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
oct. 27 21:36:51 tulipe monado-service[335558]:                 [format = VK_FORMAT_A2B10G10R10_UNORM_PACK32, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
oct. 27 21:36:51 tulipe monado-service[335558]:                 [format = VK_FORMAT_B8G8R8A8_SRGB, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
oct. 27 21:36:51 tulipe monado-service[335558]:                 [format = VK_FORMAT_B8G8R8A8_UNORM, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
oct. 27 21:36:51 tulipe monado-service[335558]:                 [format = VK_FORMAT_R8G8B8A8_SRGB, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
oct. 27 21:36:51 tulipe monado-service[335558]:                 [format = VK_FORMAT_R8G8B8A8_UNORM, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
oct. 27 21:36:51 tulipe monado-service[335558]:                 [format = VK_FORMAT_R16G16B16A16_SFLOAT, colorSpace = VK_COLOR_SPACE_SRGB_NONLINEAR_KHR]
oct. 27 21:36:51 tulipe monado-service[335558]: ERROR [renderer_create_renderings_and_fences] Requested 0 command buffers.
oct. 27 21:36:51 tulipe monado-service[335558]: ERROR [renderer_acquire_swapchain_image] comp_target_acquire: VK_ERROR_INITIALIZATION_FAILED
oct. 27 21:36:52 tulipe systemd-coredump[335615]: [🡕] Process 335558 (monado-service) of user 1000 dumped core.
                                                  
                                                  Module /nix/store/36ybsz9257hcpyn0z0dcmvn438g3d25z-monado-44aecfc6d0a649db29fde3964fe2e95f63251b37/bin/monado-service without build-id.
                                                  Module libVkLayer_MND_enable_timeline_semaphore.so without build-id.
                                                  Module libdrm_amdgpu.so.1 without build-id.
                                                  Module libxcb-glx.so.0 without build-id.
                                                  Module libxcb-keysyms.so.1 without build-id.
                                                  Module libxshmfence.so.1 without build-id.
                                                  Module libxcb-shm.so.0 without build-id.
                                                  Module libxcb-sync.so.1 without build-id.
                                                  Module libxcb-xfixes.so.0 without build-id.
                                                  Module libxcb-present.so.0 without build-id.
                                                  Module libxcb-dri3.so.0 without build-id.
                                                  Module libFLAC.so.14 without build-id.
                                                  Module libsndfile.so.1 without build-id.
                                                  Module libGLdispatch.so.0 without build-id.
                                                  Module libpulsecommon-17.0.so without build-id.
                                                  Module libsamplerate.so.0 without build-id.
                                                  Module libdecor-0.so.0 without build-id.
                                                  Module libxkbcommon.so.0 without build-id.
                                                  Module libEGL.so.1 without build-id.
                                                  Module libgbm.so.1 without build-id.
                                                  Module libXrender.so.1 without build-id.
                                                  Module libpulse.so.0 without build-id.
                                                  Module libpipewire-0.3.so.0 without build-id.
                                                  Module libjack.so.0 without build-id.
                                                  Module libXss.so.1 without build-id.
                                                  Module libXrandr.so.2 without build-id.
                                                  Module libXfixes.so.3 without build-id.
                                                  Module libXi.so.6 without build-id.
                                                  Module libXcursor.so.1 without build-id.
                                                  Module libasound.so.2 without build-id.
                                                  Module libSDL3.so.0 without build-id.
                                                  Module libbrotlicommon.so.1 without build-id.
                                                  Module libexpat.so.1 without build-id.
                                                  Module libatomic.so.1 without build-id.
                                                  Module libXext.so.6 without build-id.
                                                  Module libmbedcrypto.so.16 without build-id.
                                                  Module libnettle.so.8 without build-id.
                                                  Module libhogweed.so.6 without build-id.
                                                  Module libtasn1.so.6 without build-id.
                                                  Module libunistring.so.5 without build-id.
                                                  Module libidn2.so.0 without build-id.
                                                  Module libp11-kit.so.0 without build-id.
                                                  Module libbrotlidec.so.1 without build-id.
                                                  Module libfreetype.so.6 without build-id.
                                                  Module libfontconfig.so.1 without build-id.
                                                  Module libvorbisfile.so.3 without build-id.
                                                  Module libmpg123.so.0 without build-id.
                                                  Module libnuma.so.1 without build-id.
                                                  Module libogg.so.0 without build-id.
                                                  Module libvmaf.so.3 without build-id.
                                                  Module libsoxr.so.0 without build-id.
                                                  Module libImath-3_2.so.30 without build-id.
                                                  Module libIex-3_3.so.32 without build-id.
                                                  Module libOpenEXRCore-3_3.so.32 without build-id.
                                                  Module libIlmThread-3_3.so.32 without build-id.
                                                  Module libzstd.so.1 without build-id.
                                                  Module libLerc.so.4 without build-id.
                                                  Module libdeflate.so.0 without build-id.
                                                  Module libsharpyuv.so.0 without build-id.
                                                  Module libvdpau.so.1 without build-id.
                                                  Module libva-drm.so.2 without build-id.
                                                  Module libssh.so.4 without build-id.
                                                  Module libsrt.so.1.5 without build-id.
                                                  Module librist.so.4 without build-id.
                                                  Module libgnutls.so.30 without build-id.
                                                  Module libgmp.so.10 without build-id.
                                                  Module libbluray.so.2 without build-id.
                                                  Module libopenmpt.so.0 without build-id.
                                                  Module libbz2.so.1 without build-id.
                                                  Module libxml2.so.16 without build-id.
                                                  Module libva.so.2 without build-id.
                                                  Module libxvidcore.so.4 without build-id.
                                                  Module libx265.so.215 without build-id.
                                                  Module libx264.so.164 without build-id.
                                                  Module libvorbisenc.so.2 without build-id.
                                                  Module libvorbis.so.0 without build-id.
                                                  Module libtheoradec.so.2 without build-id.
                                                  Module libtheoraenc.so.2 without build-id.
                                                  Module libSvtAv1Enc.so.3 without build-id.
                                                  Module libspeex.so.1 without build-id.
                                                  Module libopus.so.0 without build-id.
                                                  Module libmp3lame.so.0 without build-id.
                                                  Module libaom.so.3 without build-id.
                                                  Module libzvbi.so.0 without build-id.
                                                  Module libdav1d.so.7 without build-id.
                                                  Module liblzma.so.5 without build-id.
                                                  Module libvpx.so.11 without build-id.
                                                  Module libswresample.so.5 without build-id.
                                                  Module libabsl_log_severity.so.2508.0.0 without build-id.
                                                  Module libabsl_raw_logging_internal.so.2508.0.0 without build-id.
                                                  Module libabsl_throw_delegate.so.2508.0.0 without build-id.
                                                  Module libabsl_spinlock_wait.so.2508.0.0 without build-id.
                                                  Module libabsl_base.so.2508.0.0 without build-id.
                                                  Module libabsl_string_view.so.2508.0.0 without build-id.
                                                  Module libabsl_strings_internal.so.2508.0.0 without build-id.
                                                  Module libabsl_int128.so.2508.0.0 without build-id.
                                                  Module libabsl_strings.so.2508.0.0 without build-id.
                                                  Module libabsl_str_format_internal.so.2508.0.0 without build-id.
                                                  Module libabsl_utf8_for_code_point.so.2508.0.0 without build-id.
                                                  Module libabsl_decode_rust_punycode.so.2508.0.0 without build-id.
                                                  Module libabsl_demangle_rust.so.2508.0.0 without build-id.
                                                  Module libabsl_demangle_internal.so.2508.0.0 without build-id.
                                                  Module libabsl_malloc_internal.so.2508.0.0 without build-id.
                                                  Module libabsl_debugging_internal.so.2508.0.0 without build-id.
                                                  Module libabsl_symbolize.so.2508.0.0 without build-id.
                                                  Module libabsl_strerror.so.2508.0.0 without build-id.
                                                  Module libabsl_leak_check.so.2508.0.0 without build-id.
                                                  Module libabsl_stacktrace.so.2508.0.0 without build-id.
                                                  Module libabsl_crc_cpu_detect.so.2508.0.0 without build-id.
                                                  Module libabsl_crc_internal.so.2508.0.0 without build-id.
                                                  Module libabsl_crc32c.so.2508.0.0 without build-id.
                                                  Module libabsl_crc_cord_state.so.2508.0.0 without build-id.
                                                  Module libabsl_tracing_internal.so.2508.0.0 without build-id.
                                                  Module libabsl_time_zone.so.2508.0.0 without build-id.
                                                  Module libabsl_civil_time.so.2508.0.0 without build-id.
                                                  Module libabsl_time.so.2508.0.0 without build-id.
                                                  Module libabsl_kernel_timeout_internal.so.2508.0.0 without build-id.
                                                  Module libabsl_graphcycles_internal.so.2508.0.0 without build-id.
                                                  Module libabsl_synchronization.so.2508.0.0 without build-id.
                                                  Module libabsl_cordz_handle.so.2508.0.0 without build-id.
                                                  Module libabsl_exponential_biased.so.2508.0.0 without build-id.
                                                  Module libabsl_cordz_functions.so.2508.0.0 without build-id.
                                                  Module libabsl_city.so.2508.0.0 without build-id.
                                                  Module libabsl_cord_internal.so.2508.0.0 without build-id.
                                                  Module libabsl_cordz_info.so.2508.0.0 without build-id.
                                                  Module libabsl_cord.so.2508.0.0 without build-id.
                                                  Module libabsl_status.so.2508.0.0 without build-id.
                                                  Module libabsl_random_seed_gen_exception.so.2508.0.0 without build-id.
                                                  Module libabsl_random_internal_seed_material.so.2508.0.0 without build-id.
                                                  Module libabsl_random_internal_platform.so.2508.0.0 without build-id.
                                                  Module libabsl_random_internal_randen_slow.so.2508.0.0 without build-id.
                                                  Module libabsl_random_internal_randen_hwaes_impl.so.2508.0.0 without build-id.
                                                  Module libabsl_random_internal_randen_hwaes.so.2508.0.0 without build-id.
                                                  Module libabsl_random_internal_randen.so.2508.0.0 without build-id.
                                                  Module libabsl_random_internal_entropy_pool.so.2508.0.0 without build-id.
                                                  Module libabsl_random_seed_sequences.so.2508.0.0 without build-id.
                                                  Module libabsl_random_distributions.so.2508.0.0 without build-id.
                                                  Module libabsl_hashtablez_sampler.so.2508.0.0 without build-id.
                                                  Module libabsl_raw_hash_set.so.2508.0.0 without build-id.
                                                  Module libabsl_log_internal_globals.so.2508.0.0 without build-id.
                                                  Module libabsl_log_internal_fnmatch.so.2508.0.0 without build-id.
                                                  Module libabsl_vlog_config_internal.so.2508.0.0 without build-id.
                                                  Module libabsl_log_globals.so.2508.0.0 without build-id.
                                                  Module libabsl_flags_commandlineflag_internal.so.2508.0.0 without build-id.
                                                  Module libabsl_flags_commandlineflag.so.2508.0.0 without build-id.
                                                  Module libabsl_flags_private_handle_accessor.so.2508.0.0 without build-id.
                                                  Module libabsl_flags_program_name.so.2508.0.0 without build-id.
                                                  Module libabsl_flags_config.so.2508.0.0 without build-id.
                                                  Module libabsl_flags_reflection.so.2508.0.0 without build-id.
                                                  Module libabsl_flags_marshalling.so.2508.0.0 without build-id.
                                                  Module libabsl_flags_internal.so.2508.0.0 without build-id.
                                                  Module libabsl_log_internal_proto.so.2508.0.0 without build-id.
                                                  Module libabsl_log_entry.so.2508.0.0 without build-id.
                                                  Module libabsl_log_sink.so.2508.0.0 without build-id.
                                                  Module libabsl_log_internal_log_sink_set.so.2508.0.0 without build-id.
                                                  Module libabsl_log_internal_structured_proto.so.2508.0.0 without build-id.
                                                  Module libabsl_log_internal_format.so.2508.0.0 without build-id.
                                                  Module libabsl_examine_stack.so.2508.0.0 without build-id.
                                                  Module libabsl_log_internal_nullguard.so.2508.0.0 without build-id.
                                                  Module libabsl_log_internal_conditions.so.2508.0.0 without build-id.
                                                  Module libabsl_log_internal_check_op.so.2508.0.0 without build-id.
                                                  Module libutf8_validity.so.32.1.0 without build-id.
                                                  Module libabsl_statusor.so.2508.0.0 without build-id.
                                                  Module libabsl_log_initialize.so.2508.0.0 without build-id.
                                                  Module libabsl_die_if_null.so.2508.0.0 without build-id.
                                                  Module libgfortran.so.5 without build-id.
                                                  Module libpcre2-8.so.0 without build-id.
                                                  Module libunwind.so.8 without build-id.
                                                  Module liborc-0.4.so.0 without build-id.
                                                  Module libjsoncpp.so.26 without build-id.
                                                  Module libopenblas.so.0 without build-id.
                                                  Module libOpenCL.so.1 without build-id.
                                                  Module libabsl_hash.so.2508.0.0 without build-id.
                                                  Module libabsl_log_internal_message.so.2508.0.0 without build-id.
                                                  Module libprotobuf.so.32.1.0 without build-id.
                                                  Module libgomp.so.1 without build-id.
                                                  Module libOpenEXR-3_3.so.32 without build-id.
                                                  Module libopenjp2.so.7 without build-id.
                                                  Module libtiff.so.6 without build-id.
                                                  Module libpng16.so.16 without build-id.
                                                  Module libwebpdemux.so.2 without build-id.
                                                  Module libwebpmux.so.3 without build-id.
                                                  Module libwebp.so.7 without build-id.
                                                  Module libswscale.so.8 without build-id.
                                                  Module libavutil.so.59 without build-id.
                                                  Module libavformat.so.61 without build-id.
                                                  Module libavcodec.so.61 without build-id.
                                                  Module libnccl.so.2 without build-id.
                                                  Module libprotobuf-lite.so.32.1.0 without build-id.
                                                  Module libffi.so.8 without build-id.
                                                  Module libXdmcp.so.6 without build-id.
                                                  Module libXau.so.6 without build-id.
                                                  Module liblapacke.so.3 without build-id.
                                                  Module libcblas.so.3 without build-id.
                                                  Module libcap.so.2 without build-id.
                                                  Module libmd.so.0 without build-id.
                                                  Module libgcc_s.so.1 without build-id.
                                                  Module libstdc++.so.6 without build-id.
                                                  Module libcjson.so.1 without build-id.
                                                  Module libopenvr_api.so without build-id.
                                                  Module libopencv_cudev.so.412 without build-id.
                                                  Module libopencv_core.so.412 without build-id.
                                                  Module libopencv_imgproc.so.412 without build-id.
                                                  Module libopencv_dnn.so.412 without build-id.
                                                  Module libopencv_flann.so.412 without build-id.
                                                  Module libopencv_features2d.so.412 without build-id.
                                                  Module libopencv_calib3d.so.412 without build-id.
                                                  Module libopencv_video.so.412 without build-id.
                                                  Module libopencv_imgcodecs.so.412 without build-id.
                                                  Module libopencv_videoio.so.412 without build-id.
                                                  Module libopencv_highgui.so.412 without build-id.
                                                  Module libjpeg.so.62 without build-id.
                                                  Module libonnxruntime.so.1 without build-id.
                                                  Module libSDL2-2.0.so.0 without build-id.
                                                  Module libvulkan.so.1 without build-id.
                                                  Module libdrm.so.2 without build-id.
                                                  Module libxcb.so.1 without build-id.
                                                  Module libX11.so.6 without build-id.
                                                  Module libX11-xcb.so.1 without build-id.
                                                  Module libxcb-randr.so.0 without build-id.
                                                  Module libsurvive.so.0 without build-id.
                                                  Module libz.so.1 without build-id.
                                                  Module librealsense2.so.2.56 without build-id.
                                                  Module libhidapi-libusb.so.0 without build-id.
                                                  Module libbluetooth.so.3 without build-id.
                                                  Module libopenhmd.so.0 without build-id.
                                                  Module libusb-1.0.so.0 without build-id.
                                                  Module libuvc.so.0 without build-id.
                                                  Module libbsd.so.0 without build-id.
                                                  Stack trace of thread 335613:
                                                  #0  0x000055b764f5d337 comp_renderer_draw (/nix/store/36ybsz9257hcpyn0z0dcmvn438g3d25z-monado-44aecfc6d0a649db29fde3964fe2e95f63251b37/bin/monado-service + 0xdc337)
                                                  #1  0x000055b764f5a5bb compositor_layer_commit (/nix/store/36ybsz9257hcpyn0z0dcmvn438g3d25z-monado-44aecfc6d0a649db29fde3964fe2e95f63251b37/bin/monado-service + 0xd95bb)
                                                  #2  0x000055b764f8b78d thread_func (/nix/store/36ybsz9257hcpyn0z0dcmvn438g3d25z-monado-44aecfc6d0a649db29fde3964fe2e95f63251b37/bin/monado-service + 0x10a78d)
                                                  #3  0x00007f49f409a97a start_thread (libc.so.6 + 0x9a97a)
                                                  #4  0x00007f49f4122d2c __clone3 (libc.so.6 + 0x122d2c)
                                                  
                                                  Stack trace of thread 335558:
                                                  #0  0x00007f49f40e9223 clock_nanosleep@GLIBC_2.2.5 (libc.so.6 + 0xe9223)
                                                  #1  0x00007f49f40f58e7 __nanosleep (libc.so.6 + 0xf58e7)
                                                  #2  0x000055b764eb7056 ipc_server_main (/nix/store/36ybsz9257hcpyn0z0dcmvn438g3d25z-monado-44aecfc6d0a649db29fde3964fe2e95f63251b37/bin/monado-service + 0x36056)
                                                  #3  0x000055b764eab625 main (/nix/store/36ybsz9257hcpyn0z0dcmvn438g3d25z-monado-44aecfc6d0a649db29fde3964fe2e95f63251b37/bin/monado-service + 0x2a625)
                                                  #4  0x00007f49f402a4d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                                                  #5  0x00007f49f402a59b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                                                  #6  0x000055b764ead5b5 _start (/nix/store/36ybsz9257hcpyn0z0dcmvn438g3d25z-monado-44aecfc6d0a649db29fde3964fe2e95f63251b37/bin/monado-service + 0x2c5b5)
                                                  
                                                  Stack trace of thread 335573:
                                                  #0  0x00007f49f411443d __poll (libc.so.6 + 0x11443d)
                                                  #1  0x00007f49f978bfaf linux_udev_event_thread_main (libusb-1.0.so.0 + 0x14faf)
                                                  #2  0x00007f49f409a97a start_thread (libc.so.6 + 0x9a97a)
                                                  #3  0x00007f49f4122d2c __clone3 (libc.so.6 + 0x122d2c)
                                                  
                                                  Stack trace of thread 335596:
                                                  #0  0x00007f49f4097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                  #1  0x00007f49f4099e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                                  #2  0x00007f49510d1119 cnd_wait (libvulkan_radeon.so + 0x2d1119)
                                                  #3  0x00007f49510a7f8b util_queue_thread_func (libvulkan_radeon.so + 0x2a7f8b)
                                                  #4  0x00007f49510d1078 impl_thrd_routine (libvulkan_radeon.so + 0x2d1078)
                                                  #5  0x00007f49f409a97a start_thread (libc.so.6 + 0x9a97a)
                                                  #6  0x00007f49f4122d2c __clone3 (libc.so.6 + 0x122d2c)
                                                  
                                                  Stack trace of thread 335595:
                                                  #0  0x00007f49f4097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                  #1  0x00007f49f4099e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                                  #2  0x00007f49510d1119 cnd_wait (libvulkan_radeon.so + 0x2d1119)
                                                  #3  0x00007f49510a7f8b util_queue_thread_func (libvulkan_radeon.so + 0x2a7f8b)
                                                  #4  0x00007f49510d1078 impl_thrd_routine (libvulkan_radeon.so + 0x2d1078)
                                                  #5  0x00007f49f409a97a start_thread (libc.so.6 + 0x9a97a)
                                                  #6  0x00007f49f4122d2c __clone3 (libc.so.6 + 0x122d2c)
                                                  
                                                  Stack trace of thread 335598:
                                                  #0  0x00007f49f4097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                  #1  0x00007f49f409a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                                                  #2  0x00007f49590101bc n/a (libnvidia-glcore.so.580.95.05 + 0xa101bc)
                                                  #3  0x00007f495945b121 n/a (libnvidia-glcore.so.580.95.05 + 0xe5b121)
                                                  #4  0x00007f4959010374 n/a (libnvidia-glcore.so.580.95.05 + 0xa10374)
                                                  #5  0x00007f49f409a97a start_thread (libc.so.6 + 0x9a97a)
                                                  #6  0x00007f49f4122d2c __clone3 (libc.so.6 + 0x122d2c)
                                                  
                                                  Stack trace of thread 335599:
                                                  #0  0x00007f49f4097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                  #1  0x00007f49f4099e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                                  #2  0x00007f495901015c n/a (libnvidia-glcore.so.580.95.05 + 0xa1015c)
                                                  #3  0x00007f4959462a8e n/a (libnvidia-glcore.so.580.95.05 + 0xe62a8e)
                                                  #4  0x00007f4959010374 n/a (libnvidia-glcore.so.580.95.05 + 0xa10374)
                                                  #5  0x00007f49f409a97a start_thread (libc.so.6 + 0x9a97a)
                                                  #6  0x00007f49f4122d2c __clone3 (libc.so.6 + 0x122d2c)
                                                  
                                                  Stack trace of thread 335603:
                                                  #0  0x00007f49f4097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                  #1  0x00007f49f409a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                                                  #2  0x00007f49590101bc n/a (libnvidia-glcore.so.580.95.05 + 0xa101bc)
                                                  #3  0x00007f495947a482 n/a (libnvidia-glcore.so.580.95.05 + 0xe7a482)
                                                  #4  0x00007f4959010374 n/a (libnvidia-glcore.so.580.95.05 + 0xa10374)
                                                  #5  0x00007f49f409a97a start_thread (libc.so.6 + 0x9a97a)
                                                  #6  0x00007f49f4122d2c __clone3 (libc.so.6 + 0x122d2c)
                                                  
                                                  Stack trace of thread 335604:
                                                  #0  0x00007f49f4097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                  #1  0x00007f49f409a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                                                  #2  0x00007f49590101bc n/a (libnvidia-glcore.so.580.95.05 + 0xa101bc)
                                                  #3  0x00007f4959449a1d n/a (libnvidia-glcore.so.580.95.05 + 0xe49a1d)
                                                  #4  0x00007f4959010374 n/a (libnvidia-glcore.so.580.95.05 + 0xa10374)
                                                  #5  0x00007f49f409a97a start_thread (libc.so.6 + 0x9a97a)
                                                  #6  0x00007f49f4122d2c __clone3 (libc.so.6 + 0x122d2c)
                                                  
                                                  Stack trace of thread 335612:
                                                  #0  0x00007f49f4097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                                  #1  0x00007f49f409a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                                                  #2  0x00007f49590101bc n/a (libnvidia-glcore.so.580.95.05 + 0xa101bc)
                                                  #3  0x00007f495958a1c9 n/a (libnvidia-glcore.so.580.95.05 + 0xf8a1c9)
                                                  #4  0x00007f4959573f26 n/a (libnvidia-glcore.so.580.95.05 + 0xf73f26)
                                                  #5  0x00007f4959010374 n/a (libnvidia-glcore.so.580.95.05 + 0xa10374)
                                                  #6  0x00007f49f409a97a start_thread (libc.so.6 + 0x9a97a)
                                                  #7  0x00007f49f4122d2c __clone3 (libc.so.6 + 0x122d2c)
                                                  ELF object binary architecture: AMD x86-64
oct. 27 21:36:52 tulipe systemd[2279]: monado.service: Main process exited, code=dumped, status=11/SEGV
oct. 27 21:36:52 tulipe systemd[2279]: monado.service: Failed with result 'core-dump'.
oct. 27 21:36:52 tulipe systemd[2279]: monado.service: Consumed 971ms CPU time, 175.9M memory peak.=
```
