From: "Phantomwise" <Phantomwise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression in 26.05: Serious visual corruption in multiple apps (Intel Sandy Bridge integrated GPU)
Date: Sat, 06 Jun 2026 17:56:23 +0000
Message-ID: <528561.c4639901752@nixpkgs.nixlore.dev>
In-Reply-To: <528561@nixpkgs.nixlore.dev>
References: <528561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528561#issuecomment-4639901752
X-GitHub-Login: Phantomwise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more logs:

eglinfo -B
> eglinfo -B
	GBM platform:
	EGL API version: 1.5
	EGL vendor string: Mesa Project
	EGL version string: 1.5
	EGL client APIs: OpenGL OpenGL_ES
	OpenGL core profile vendor: Intel
	OpenGL core profile renderer: Mesa Intel(R) HD Graphics 3000 (SNB GT2)
	OpenGL core profile version: 3.3 (Core Profile) Mesa 26.1.1
	OpenGL core profile shading language version: 3.30
	OpenGL compatibility profile vendor: Intel
	OpenGL compatibility profile renderer: Mesa Intel(R) HD Graphics 3000 (SNB GT2)
	OpenGL compatibility profile version: 3.3 (Compatibility Profile) Mesa 26.1.1
	OpenGL compatibility profile shading language version: 3.30
	OpenGL ES profile vendor: Intel
	OpenGL ES profile renderer: Mesa Intel(R) HD Graphics 3000 (SNB GT2)
	OpenGL ES profile version: OpenGL ES 3.0 Mesa 26.1.1
	OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.00

	Wayland platform:
	EGL API version: 1.5
	EGL vendor string: Mesa Project
	EGL version string: 1.5
	EGL client APIs: OpenGL OpenGL_ES
	OpenGL core profile vendor: Intel
	OpenGL core profile renderer: Mesa Intel(R) HD Graphics 3000 (SNB GT2)
	OpenGL core profile version: 3.3 (Core Profile) Mesa 26.1.1
	OpenGL core profile shading language version: 3.30
	OpenGL compatibility profile vendor: Intel
	OpenGL compatibility profile renderer: Mesa Intel(R) HD Graphics 3000 (SNB GT2)
	OpenGL compatibility profile version: 3.3 (Compatibility Profile) Mesa 26.1.1
	OpenGL compatibility profile shading language version: 3.30
	OpenGL ES profile vendor: Intel
	OpenGL ES profile renderer: Mesa Intel(R) HD Graphics 3000 (SNB GT2)
	OpenGL ES profile version: OpenGL ES 3.0 Mesa 26.1.1
	OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.00

	X11 platform:
	EGL API version: 1.5
	EGL vendor string: Mesa Project
	EGL version string: 1.5
	EGL client APIs: OpenGL OpenGL_ES
	OpenGL core profile vendor: Intel
	OpenGL core profile renderer: Mesa Intel(R) HD Graphics 3000 (SNB GT2)
	OpenGL core profile version: 3.3 (Core Profile) Mesa 26.1.1
	OpenGL core profile shading language version: 3.30
	OpenGL compatibility profile vendor: Intel
	OpenGL compatibility profile renderer: Mesa Intel(R) HD Graphics 3000 (SNB GT2)
	OpenGL compatibility profile version: 3.3 (Compatibility Profile) Mesa 26.1.1
	OpenGL compatibility profile shading language version: 3.30
	OpenGL ES profile vendor: Intel
	OpenGL ES profile renderer: Mesa Intel(R) HD Graphics 3000 (SNB GT2)
	OpenGL ES profile version: OpenGL ES 3.0 Mesa 26.1.1
	OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.00

	Surfaceless platform:
	EGL API version: 1.5
	EGL vendor string: Mesa Project
	EGL version string: 1.5
	EGL client APIs: OpenGL OpenGL_ES
	OpenGL core profile vendor: Intel
	OpenGL core profile renderer: Mesa Intel(R) HD Graphics 3000 (SNB GT2)
	OpenGL core profile version: 3.3 (Core Profile) Mesa 26.1.1
	OpenGL core profile shading language version: 3.30
	OpenGL compatibility profile vendor: Intel
	OpenGL compatibility profile renderer: Mesa Intel(R) HD Graphics 3000 (SNB GT2)
	OpenGL compatibility profile version: 3.3 (Compatibility Profile) Mesa 26.1.1
	OpenGL compatibility profile shading language version: 3.30
	OpenGL ES profile vendor: Intel
	OpenGL ES profile renderer: Mesa Intel(R) HD Graphics 3000 (SNB GT2)
	OpenGL ES profile version: OpenGL ES 3.0 Mesa 26.1.1
	OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.00

	Device platform:
	Device #0:

	Platform Device platform:
	EGL API version: 1.5
	EGL vendor string: Mesa Project
	EGL version string: 1.5
	EGL client APIs: OpenGL OpenGL_ES
	OpenGL core profile vendor: Intel
	OpenGL core profile renderer: Mesa Intel(R) HD Graphics 3000 (SNB GT2)
	OpenGL core profile version: 3.3 (Core Profile) Mesa 26.1.1
	OpenGL core profile shading language version: 3.30
	OpenGL compatibility profile vendor: Intel
	OpenGL compatibility profile renderer: Mesa Intel(R) HD Graphics 3000 (SNB GT2)
	OpenGL compatibility profile version: 3.3 (Compatibility Profile) Mesa 26.1.1
	OpenGL compatibility profile shading language version: 3.30
	OpenGL ES profile vendor: Intel
	OpenGL ES profile renderer: Mesa Intel(R) HD Graphics 3000 (SNB GT2)
	OpenGL ES profile version: OpenGL ES 3.0 Mesa 26.1.1
	OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.00

	Device #1:

	Platform Device platform:
	EGL API version: 1.5
	EGL vendor string: Mesa Project
	EGL version string: 1.5
	EGL client APIs: OpenGL OpenGL_ES
	OpenGL core profile vendor: Mesa
	OpenGL core profile renderer: llvmpipe (LLVM 21.1.8, 256 bits)
	OpenGL core profile version: 4.6 (Core Profile) Mesa 26.1.1
	OpenGL core profile shading language version: 4.60
	OpenGL compatibility profile vendor: Mesa
	OpenGL compatibility profile renderer: llvmpipe (LLVM 21.1.8, 256 bits)
	OpenGL compatibility profile version: 4.6 (Compatibility Profile) Mesa 26.1.1
	OpenGL compatibility profile shading language version: 4.60
	OpenGL ES profile vendor: Mesa
	OpenGL ES profile renderer: llvmpipe (LLVM 21.1.8, 256 bits)
	OpenGL ES profile version: OpenGL ES 3.2 Mesa 26.1.1
	OpenGL ES profile shading language version: OpenGL ES GLSL ES 3.20

vulkaninfo --summary
> vulkaninfo --summary
	WARNING: [Loader Message] Code 0 : Removing layer VK_LAYER_MESA_anti_lag (/run/current-system/sw/share/vulkan/implicit_layer.d/VkLayer_MESA_anti_lag.json) because it is a duplicate of VK_LAYER_MESA_anti_lag (/run/opengl-driver/share/vulkan/implicit_layer.d/VkLayer_MESA_anti_lag.json)
	WARNING: [Loader Message] Code 0 : Removing layer VK_LAYER_MESA_device_select (/run/current-system/sw/share/vulkan/implicit_layer.d/VkLayer_MESA_device_select.json) because it is a duplicate of VK_LAYER_MESA_device_select (/run/opengl-driver/share/vulkan/implicit_layer.d/VkLayer_MESA_device_select.json)
	WARNING: [Loader Message] Code 0 : Removing layer VK_LAYER_INTEL_nullhw (/run/current-system/sw/share/vulkan/explicit_layer.d/VkLayer_INTEL_nullhw.json) because it is a duplicate of VK_LAYER_INTEL_nullhw (/run/opengl-driver/share/vulkan/explicit_layer.d/VkLayer_INTEL_nullhw.json)
	WARNING: [Loader Message] Code 0 : Removing layer VK_LAYER_MESA_overlay (/run/current-system/sw/share/vulkan/explicit_layer.d/VkLayer_MESA_overlay.json) because it is a duplicate of VK_LAYER_MESA_overlay (/run/opengl-driver/share/vulkan/explicit_layer.d/VkLayer_MESA_overlay.json)
	WARNING: [Loader Message] Code 0 : Removing layer VK_LAYER_MESA_screenshot (/run/current-system/sw/share/vulkan/explicit_layer.d/VkLayer_MESA_screenshot.json) because it is a duplicate of VK_LAYER_MESA_screenshot (/run/opengl-driver/share/vulkan/explicit_layer.d/VkLayer_MESA_screenshot.json)
	WARNING: [Loader Message] Code 0 : Removing layer VK_LAYER_MESA_vram_report_limit (/run/current-system/sw/share/vulkan/explicit_layer.d/VkLayer_MESA_vram_report_limit.json) because it is a duplicate of VK_LAYER_MESA_vram_report_limit (/run/opengl-driver/share/vulkan/explicit_layer.d/VkLayer_MESA_vram_report_limit.json)
	WARNING: [Loader Message] Code 0 : terminator_CreateInstance: Received return code -9 from call to vkCreateInstance in ICD /nix/store/bfkyl4qgipm1vpfls2cqr3kv0afgpbya-mesa-26.1.1/lib/libvulkan_dzn.so. Skipping this driver.
	WARNING: [Loader Message] Code 0 : terminator_CreateInstance: Received return code -9 from call to vkCreateInstance in ICD /nix/store/bfkyl4qgipm1vpfls2cqr3kv0afgpbya-mesa-26.1.1/lib/libvulkan_dzn.so. Skipping this driver.
	WARNING: [Loader Message] Code 0 : ICD for selected physical device does not export vkGetPhysicalDeviceDisplayPlanePropertiesKHR!
	WARNING: [Loader Message] Code 0 : ICD for selected physical device does not export vkGetPhysicalDeviceDisplayPropertiesKHR!
	WARNING: [Loader Message] Code 0 : ICD for selected physical device does not export vkGetPhysicalDeviceDisplayPlanePropertiesKHR!
	WARNING: [Loader Message] Code 0 : ICD for selected physical device does not export vkGetPhysicalDeviceDisplayPropertiesKHR!
	==========
	VULKANINFO
	==========

	Vulkan Instance Version: 1.4.341

	Instance Extensions: count = 26
	-------------------------------
	VK_EXT_acquire_drm_display             : extension revision 1
	VK_EXT_acquire_xlib_display            : extension revision 1
	VK_EXT_debug_report                    : extension revision 10
	VK_EXT_debug_utils                     : extension revision 2
	VK_EXT_direct_mode_display             : extension revision 1
	VK_EXT_display_surface_counter         : extension revision 1
	VK_EXT_headless_surface                : extension revision 1
	VK_EXT_layer_settings                  : extension revision 2
	VK_EXT_surface_maintenance1            : extension revision 1
	VK_EXT_swapchain_colorspace            : extension revision 5
	VK_KHR_device_group_creation           : extension revision 1
	VK_KHR_display                         : extension revision 23
	VK_KHR_external_fence_capabilities     : extension revision 1
	VK_KHR_external_memory_capabilities    : extension revision 1
	VK_KHR_external_semaphore_capabilities : extension revision 1
	VK_KHR_get_display_properties2         : extension revision 1
	VK_KHR_get_physical_device_properties2 : extension revision 2
	VK_KHR_get_surface_capabilities2       : extension revision 1
	VK_KHR_portability_enumeration         : extension revision 1
	VK_KHR_surface                         : extension revision 25
	VK_KHR_surface_maintenance1            : extension revision 1
	VK_KHR_surface_protected_capabilities  : extension revision 1
	VK_KHR_wayland_surface                 : extension revision 6
	VK_KHR_xcb_surface                     : extension revision 6
	VK_KHR_xlib_surface                    : extension revision 6
	VK_LUNARG_direct_driver_loading        : extension revision 1

	Instance Layers: count = 10
	---------------------------
	VK_LAYER_INTEL_nullhw             INTEL NULL HW                                                1.1.73   version 1
	VK_LAYER_MESA_anti_lag            Open-source implementation of the VK_AMD_anti_lag extension. 1.4.303  version 1
	VK_LAYER_MESA_device_select       Linux device selection layer                                 1.4.303  version 1
	VK_LAYER_MESA_overlay             Mesa Overlay layer                                           1.4.303  version 1
	VK_LAYER_MESA_screenshot          Mesa Screenshot layer                                        1.4.303  version 1
	VK_LAYER_MESA_vram_report_limit   Limit reported VRAM                                          1.4.303  version 1
	VK_LAYER_VALVE_steam_fossilize_32 Steam Pipeline Caching Layer                                 1.3.207  version 1
	VK_LAYER_VALVE_steam_fossilize_64 Steam Pipeline Caching Layer                                 1.3.207  version 1
	VK_LAYER_VALVE_steam_overlay_32   Steam Overlay Layer                                          1.3.207  version 1
	VK_LAYER_VALVE_steam_overlay_64   Steam Overlay Layer                                          1.3.207  version 1

	Devices:
	========
	GPU0:
		apiVersion         = 1.4.348
		driverVersion      = 26.1.1
		vendorID           = 0x10005
		deviceID           = 0x0000
		deviceType         = PHYSICAL_DEVICE_TYPE_CPU
		deviceName         = llvmpipe (LLVM 21.1.8, 256 bits)
		driverID           = DRIVER_ID_MESA_LLVMPIPE
		driverName         = llvmpipe
		driverInfo         = Mesa 26.1.1 (LLVM 21.1.8)
		conformanceVersion = 1.3.1.1
		deviceUUID         = 6d657361-3236-2e31-2e31-000000000000
		driverUUID         = 6c6c766d-7069-7065-5555-494400000000
	GPU1:
		apiVersion         = 1.4.348
		driverVersion      = 26.1.1
		vendorID           = 0x10005
		deviceID           = 0x0000
		deviceType         = PHYSICAL_DEVICE_TYPE_CPU
		deviceName         = llvmpipe (LLVM 21.1.8, 256 bits)
		driverID           = DRIVER_ID_MESA_LLVMPIPE
		driverName         = llvmpipe
		driverInfo         = Mesa 26.1.1 (LLVM 21.1.8)
		conformanceVersion = 1.3.1.1
		deviceUUID         = 6d657361-3236-2e31-2e31-000000000000
		driverUUID         = 6c6c766d-7069-7065-5555-494400000000
