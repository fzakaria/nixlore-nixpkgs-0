From: "MichailiK" <MichailiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium: fails to use hardware accel / gpu on Wayland in NixOS 25.11
Date: Thu, 07 Aug 2025 01:09:44 +0000
Message-ID: <431637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431637
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

A regression seems to have occurred on Chromium with Wayland: When using NixOS 25.11 (commit ce01daebf8489ba97bd1609d185ea276efdeb121) and launching Chromium with `NIXOS_OZONE_WL=1` set, Chromium is unable to use the GPU & falls back to software rendering. However, on 25.05 (commit 9e83b64f727c88a7711a2c463a7b16eedb69a84c) Chromium can successfully utilize the GPU for hardware acceleration.

When unsetting `NIXOS_OZONE_WL`, Chromium runs on X11 & can successfully utilize the GPUs.

It seems like Electron applications are using software rendering as well, as WebGL reports it is using the ANGLE renderer.

### Steps to reproduce

0. Use Wayland
1. Launch Chromium with `NIXOS_OZONE_WL=1`
2. Navigate to `chrome://gpu` & observe available graphics status

### Expected behaviour

Chromium should successfully use the GPU.

### Screenshots

NixOS 25.05:

https://github.com/user-attachments/assets/f0121ee9-1f5a-412b-966d-d2688fd77320

NixOS 25.11:

https://github.com/user-attachments/assets/887ba645-d057-4270-ae2f-5371dc15f00c

### Relevant log output
```console
$ chromium
[6980:6980:0807/024743.326221:ERROR:ui/gl/angle_platform_impl.cc:49] Display.cpp:1079 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
ERR: Display.cpp:1079 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[6980:6980:0807/024743.326334:ERROR:ui/gl/gl_display.cc:408] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[6980:6980:0807/024743.326350:ERROR:ui/gl/gl_display.cc:680] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[6980:6980:0807/024743.326381:ERROR:ui/gl/angle_platform_impl.cc:49] Display.cpp:1079 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
ERR: Display.cpp:1079 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[6980:6980:0807/024743.326393:ERROR:ui/gl/gl_display.cc:408] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[6980:6980:0807/024743.326405:ERROR:ui/gl/gl_display.cc:680] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[6980:6980:0807/024743.326416:ERROR:ui/gl/gl_display.cc:715] Initialization of all EGL display types failed.
[6980:6980:0807/024743.326427:ERROR:ui/ozone/common/gl_ozone_egl.cc:26] GLDisplayEGL::Initialize failed.
[6980:6980:0807/024743.355887:ERROR:ui/gl/angle_platform_impl.cc:49] Display.cpp:1079 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
ERR: Display.cpp:1079 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[6980:6980:0807/024743.355934:ERROR:ui/gl/gl_display.cc:408] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[6980:6980:0807/024743.355955:ERROR:ui/gl/gl_display.cc:680] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[6980:6980:0807/024743.355973:ERROR:ui/gl/angle_platform_impl.cc:49] Display.cpp:1079 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
ERR: Display.cpp:1079 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[6980:6980:0807/024743.355984:ERROR:ui/gl/gl_display.cc:408] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[6980:6980:0807/024743.355994:ERROR:ui/gl/gl_display.cc:680] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[6980:6980:0807/024743.356004:ERROR:ui/gl/gl_display.cc:715] Initialization of all EGL display types failed.
[6980:6980:0807/024743.356014:ERROR:ui/ozone/common/gl_ozone_egl.cc:26] GLDisplayEGL::Initialize failed.
[6980:6980:0807/024743.356492:ERROR:components/viz/service/main/viz_main_impl.cc:184] Exiting GPU process due to errors during initialization
[7046:7046:0807/024743.582849:ERROR:ui/gl/angle_platform_impl.cc:49] Display.cpp:1079 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
ERR: Display.cpp:1079 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[7046:7046:0807/024743.582903:ERROR:ui/gl/gl_display.cc:408] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[7046:7046:0807/024743.582917:ERROR:ui/gl/gl_display.cc:680] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[7046:7046:0807/024743.582952:ERROR:ui/gl/angle_platform_impl.cc:49] Display.cpp:1079 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
ERR: Display.cpp:1079 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[7046:7046:0807/024743.582970:ERROR:ui/gl/gl_display.cc:408] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[7046:7046:0807/024743.582984:ERROR:ui/gl/gl_display.cc:680] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[7046:7046:0807/024743.582998:ERROR:ui/gl/gl_display.cc:715] Initialization of all EGL display types failed.
[7046:7046:0807/024743.583013:ERROR:ui/ozone/common/gl_ozone_egl.cc:26] GLDisplayEGL::Initialize failed.
[7046:7046:0807/024743.612212:ERROR:ui/gl/angle_platform_impl.cc:49] Display.cpp:1079 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
ERR: Display.cpp:1079 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[7046:7046:0807/024743.612259:ERROR:ui/gl/gl_display.cc:408] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[7046:7046:0807/024743.612273:ERROR:ui/gl/gl_display.cc:680] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[7046:7046:0807/024743.612293:ERROR:ui/gl/angle_platform_impl.cc:49] Display.cpp:1079 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
ERR: Display.cpp:1079 (initialize): ANGLE Display::initialize error 12289: Failed to get system egl display
[7046:7046:0807/024743.612308:ERROR:ui/gl/gl_display.cc:408] EGL Driver message (Critical) eglInitialize: Failed to get system egl display
[7046:7046:0807/024743.612321:ERROR:ui/gl/gl_display.cc:680] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[7046:7046:0807/024743.612333:ERROR:ui/gl/gl_display.cc:715] Initialization of all EGL display types failed.
[7046:7046:0807/024743.612346:ERROR:ui/ozone/common/gl_ozone_egl.cc:26] GLDisplayEGL::Initialize failed.
[7046:7046:0807/024743.612777:ERROR:components/viz/service/main/viz_main_impl.cc:184] Exiting GPU process due to errors during initialization
```
### Additional context

Hopefully relevant/useful info on my system:

eglinfo output
```
$ eglinfo -e
EGL device ID: egl0 or egl, DRI device path: /dev/dri/card1
EGL device ID: egl1, DRI device path: /dev/dri/card0
EGL device ID: egl2

$ eglinfo egl0
EGL device ID: egl0 or egl
DRI device path: /dev/dri/card1
EGL client APIs string: OpenGL OpenGL_ES 
EGL vendor string: Mesa Project
EGL version string: 1.5
display EGL extensions:
    EGL_ANDROID_blob_cache, EGL_ANDROID_native_fence_sync, 
    EGL_EXT_config_select_group, EGL_EXT_create_context_robustness, 
    EGL_EXT_image_dma_buf_import, EGL_EXT_image_dma_buf_import_modifiers, 
    EGL_EXT_pixel_format_float, EGL_EXT_query_reset_notification_strategy, 
    EGL_EXT_surface_compression, EGL_IMG_context_priority, EGL_KHR_cl_event2, 
    EGL_KHR_config_attribs, EGL_KHR_context_flush_control, 
    EGL_KHR_create_context, EGL_KHR_create_context_no_error, 
    EGL_KHR_fence_sync, EGL_KHR_get_all_proc_addresses, EGL_KHR_gl_colorspace, 
    EGL_KHR_gl_renderbuffer_image, EGL_KHR_gl_texture_2D_image, 
    EGL_KHR_gl_texture_3D_image, EGL_KHR_gl_texture_cubemap_image, 
    EGL_KHR_image_base, EGL_KHR_no_config_context, EGL_KHR_reusable_sync, 
    EGL_KHR_surfaceless_context, EGL_KHR_wait_sync, 
    EGL_MESA_configless_context, EGL_MESA_drm_image, EGL_MESA_gl_interop, 
    EGL_MESA_image_dma_buf_export, EGL_MESA_query_driver, 
    EGL_MESA_x11_native_visual_id, EGL_WL_bind_wayland_display
client EGL extensions:
    EGL_EXT_client_extensions, EGL_EXT_device_base, 
    EGL_EXT_device_enumeration, EGL_EXT_device_query, EGL_EXT_explicit_device, 
    EGL_EXT_platform_base, EGL_EXT_platform_device, EGL_EXT_platform_wayland, 
    EGL_EXT_platform_x11, EGL_EXT_platform_xcb, 
    EGL_KHR_client_get_all_proc_addresses, EGL_KHR_debug, 
    EGL_KHR_platform_gbm, EGL_KHR_platform_wayland, EGL_KHR_platform_x11, 
    EGL_MESA_platform_gbm, EGL_MESA_platform_surfaceless
EGL version: 1.5
Memory info (GL_ATI_meminfo):
    VBO free memory - total: 6890 MB, largest block: 6890 MB
    VBO free aux. memory - total: 15661 MB, largest block: 15661 MB
    Texture free memory - total: 6890 MB, largest block: 6890 MB
    Texture free aux. memory - total: 15661 MB, largest block: 15661 MB
    Renderbuffer free memory - total: 6890 MB, largest block: 6890 MB
    Renderbuffer free aux. memory - total: 15661 MB, largest block: 15661 MB
Memory info (GL_NVX_gpu_memory_info):
    Dedicated video memory: 8192 MB
    Total available memory: 24113 MB
    Currently available dedicated video memory: 6890 MB
OpenGL vendor string: AMD
OpenGL renderer string: AMD Radeon Pro W7600 (radeonsi, navi33, LLVM 19.1.7, DRM 3.61, 6.12.41)
OpenGL core profile version string: 4.6 (Core Profile) Mesa 25.1.7
OpenGL core profile shading language version string: 4.60
OpenGL core profile extensions:
    GL_AMD_conservative_depth, GL_AMD_depth_clamp_separate, 
    GL_AMD_draw_buffers_blend, GL_AMD_gpu_shader_int64, 
    GL_AMD_multi_draw_indirect, GL_AMD_pinned_memory, 
    GL_AMD_query_buffer_object, GL_AMD_seamless_cubemap_per_texture, 
    GL_AMD_shader_stencil_export, GL_AMD_shader_trinary_minmax, 
    GL_AMD_texture_texture4, GL_AMD_vertex_shader_layer, 
    GL_AMD_vertex_shader_viewport_index, GL_ANGLE_texture_compression_dxt3, 
    GL_ANGLE_texture_compression_dxt5, GL_ARB_ES2_compatibility, 
    GL_ARB_ES3_1_compatibility, GL_ARB_ES3_2_compatibility, 
    GL_ARB_ES3_compatibility, GL_ARB_arrays_of_arrays, GL_ARB_base_instance, 
    GL_ARB_bindless_texture, GL_ARB_blend_func_extended, 
    GL_ARB_buffer_storage, GL_ARB_clear_buffer_object, GL_ARB_clear_texture, 
    GL_ARB_clip_control, GL_ARB_color_buffer_float, 
    GL_ARB_compressed_texture_pixel_storage, GL_ARB_compute_shader, 
    GL_ARB_compute_variable_group_size, GL_ARB_conditional_render_inverted, 
    GL_ARB_conservative_depth, GL_ARB_copy_buffer, GL_ARB_copy_image, 
    GL_ARB_cull_distance, GL_ARB_debug_output, GL_ARB_depth_buffer_float, 
    GL_ARB_depth_clamp, GL_ARB_derivative_control, GL_ARB_direct_state_access, 
    GL_ARB_draw_buffers, GL_ARB_draw_buffers_blend, 
    GL_ARB_draw_elements_base_vertex, GL_ARB_draw_indirect, 
    GL_ARB_draw_instanced, GL_ARB_enhanced_layouts, 
    GL_ARB_explicit_attrib_location, GL_ARB_explicit_uniform_location, 
    GL_ARB_fragment_coord_conventions, GL_ARB_fragment_layer_viewport, 
    GL_ARB_fragment_shader, GL_ARB_framebuffer_no_attachments, 
    GL_ARB_framebuffer_object, GL_ARB_framebuffer_sRGB, 
    GL_ARB_get_program_binary, GL_ARB_get_texture_sub_image, GL_ARB_gl_spirv, 
    GL_ARB_gpu_shader5, GL_ARB_gpu_shader_fp64, GL_ARB_gpu_shader_int64, 
    GL_ARB_half_float_pixel, GL_ARB_half_float_vertex, 
    GL_ARB_indirect_parameters, GL_ARB_instanced_arrays, 
    GL_ARB_internalformat_query, GL_ARB_internalformat_query2, 
    GL_ARB_invalidate_subdata, GL_ARB_map_buffer_alignment, 
    GL_ARB_map_buffer_range, GL_ARB_multi_bind, GL_ARB_multi_draw_indirect, 
    GL_ARB_occlusion_query2, GL_ARB_parallel_shader_compile, 
    GL_ARB_pipeline_statistics_query, GL_ARB_pixel_buffer_object, 
    GL_ARB_point_sprite, GL_ARB_polygon_offset_clamp, 
    GL_ARB_post_depth_coverage, GL_ARB_program_interface_query, 
    GL_ARB_provoking_vertex, GL_ARB_query_buffer_object, 
    GL_ARB_robust_buffer_access_behavior, GL_ARB_robustness, 
    GL_ARB_sample_shading, GL_ARB_sampler_objects, GL_ARB_seamless_cube_map, 
    GL_ARB_seamless_cubemap_per_texture, GL_ARB_separate_shader_objects, 
    GL_ARB_shader_atomic_counter_ops, GL_ARB_shader_atomic_counters, 
    GL_ARB_shader_ballot, GL_ARB_shader_bit_encoding, GL_ARB_shader_clock, 
    GL_ARB_shader_draw_parameters, GL_ARB_shader_group_vote, 
    GL_ARB_shader_image_load_store, GL_ARB_shader_image_size, 
    GL_ARB_shader_objects, GL_ARB_shader_precision, 
    GL_ARB_shader_stencil_export, GL_ARB_shader_storage_buffer_object, 
    GL_ARB_shader_subroutine, GL_ARB_shader_texture_image_samples, 
    GL_ARB_shader_texture_lod, GL_ARB_shader_viewport_layer_array, 
    GL_ARB_shading_language_420pack, GL_ARB_shading_language_include, 
    GL_ARB_shading_language_packing, GL_ARB_sparse_buffer, 
    GL_ARB_sparse_texture, GL_ARB_sparse_texture2, 
    GL_ARB_sparse_texture_clamp, GL_ARB_spirv_extensions, 
    GL_ARB_stencil_texturing, GL_ARB_sync, GL_ARB_tessellation_shader, 
    GL_ARB_texture_barrier, GL_ARB_texture_border_clamp, 
    GL_ARB_texture_buffer_object, GL_ARB_texture_buffer_object_rgb32, 
    GL_ARB_texture_buffer_range, GL_ARB_texture_compression_bptc, 
    GL_ARB_texture_compression_rgtc, GL_ARB_texture_cube_map_array, 
    GL_ARB_texture_filter_anisotropic, GL_ARB_texture_filter_minmax, 
    GL_ARB_texture_float, GL_ARB_texture_gather, 
    GL_ARB_texture_mirror_clamp_to_edge, GL_ARB_texture_multisample, 
    GL_ARB_texture_non_power_of_two, GL_ARB_texture_query_levels, 
    GL_ARB_texture_query_lod, GL_ARB_texture_rectangle, GL_ARB_texture_rg, 
    GL_ARB_texture_rgb10_a2ui, GL_ARB_texture_stencil8, 
    GL_ARB_texture_storage, GL_ARB_texture_storage_multisample, 
    GL_ARB_texture_swizzle, GL_ARB_texture_view, GL_ARB_timer_query, 
    GL_ARB_transform_feedback2, GL_ARB_transform_feedback3, 
    GL_ARB_transform_feedback_instanced, 
    GL_ARB_transform_feedback_overflow_query, GL_ARB_uniform_buffer_object, 
    GL_ARB_vertex_array_bgra, GL_ARB_vertex_array_object, 
    GL_ARB_vertex_attrib_64bit, GL_ARB_vertex_attrib_binding, 
    GL_ARB_vertex_buffer_object, GL_ARB_vertex_shader, 
    GL_ARB_vertex_type_10f_11f_11f_rev, GL_ARB_vertex_type_2_10_10_10_rev, 
    GL_ARB_viewport_array, GL_ATI_blend_equation_separate, GL_ATI_meminfo, 
    GL_ATI_texture_float, GL_ATI_texture_mirror_once, 
    GL_EXT_EGL_image_storage, GL_EXT_EGL_image_storage_compression, 
    GL_EXT_EGL_sync, GL_EXT_abgr, GL_EXT_blend_equation_separate, 
    GL_EXT_debug_label, GL_EXT_demote_to_helper_invocation, 
    GL_EXT_depth_bounds_test, GL_EXT_draw_buffers2, GL_EXT_draw_instanced, 
    GL_EXT_framebuffer_blit, GL_EXT_framebuffer_multisample, 
    GL_EXT_framebuffer_multisample_blit_scaled, GL_EXT_framebuffer_object, 
    GL_EXT_framebuffer_sRGB, GL_EXT_memory_object, GL_EXT_memory_object_fd, 
    GL_EXT_packed_depth_stencil, GL_EXT_packed_float, 
    GL_EXT_pixel_buffer_object, GL_EXT_polygon_offset_clamp, 
    GL_EXT_provoking_vertex, GL_EXT_semaphore, GL_EXT_semaphore_fd, 
    GL_EXT_shader_image_load_formatted, GL_EXT_shader_image_load_store, 
    GL_EXT_shader_integer_mix, GL_EXT_texture_array, 
    GL_EXT_texture_compression_dxt1, GL_EXT_texture_compression_rgtc, 
    GL_EXT_texture_compression_s3tc, GL_EXT_texture_filter_anisotropic, 
    GL_EXT_texture_filter_minmax, GL_EXT_texture_integer, 
    GL_EXT_texture_mirror_clamp, GL_EXT_texture_sRGB, GL_EXT_texture_sRGB_R8, 
    GL_EXT_texture_sRGB_RG8, GL_EXT_texture_sRGB_decode, 
    GL_EXT_texture_shadow_lod, GL_EXT_texture_shared_exponent, 
    GL_EXT_texture_snorm, GL_EXT_texture_storage, GL_EXT_texture_swizzle, 
    GL_EXT_timer_query, GL_EXT_transform_feedback, GL_EXT_vertex_array_bgra, 
    GL_EXT_vertex_attrib_64bit, GL_EXT_window_rectangles, 
    GL_IBM_multimode_draw_arrays, GL_INTEL_blackhole_render, 
    GL_KHR_blend_equation_advanced, GL_KHR_context_flush_control, 
    GL_KHR_debug, GL_KHR_no_error, GL_KHR_parallel_shader_compile, 
    GL_KHR_robust_buffer_access_behavior, GL_KHR_robustness, 
    GL_KHR_shader_subgroup, GL_KHR_texture_compression_astc_ldr, 
    GL_KHR_texture_compression_astc_sliced_3d, GL_MESA_framebuffer_flip_y, 
    GL_MESA_pack_invert, GL_MESA_shader_integer_functions, 
    GL_MESA_texture_const_bandwidth, GL_MESA_texture_signed_rgba, 
    GL_NVX_gpu_memory_info, GL_NV_alpha_to_coverage_dither_control, 
    GL_NV_compute_shader_derivatives, GL_NV_conditional_render, 
    GL_NV_copy_image, GL_NV_depth_clamp, GL_NV_packed_depth_stencil, 
    GL_NV_shader_atomic_int64, GL_NV_texture_barrier, GL_NV_vdpau_interop, 
    GL_OES_EGL_image, GL_S3_s3tc

OpenGL version string: 4.6 (Compatibility Profile) Mesa 25.1.7
OpenGL shading language version string: 4.60
OpenGL extensions:
    GL_AMD_conservative_depth, GL_AMD_depth_clamp_separate, 
    GL_AMD_draw_buffers_blend, GL_AMD_multi_draw_indirect, 
    GL_AMD_pinned_memory, GL_AMD_query_buffer_object, 
    GL_AMD_seamless_cubemap_per_texture, GL_AMD_shader_stencil_export, 
    GL_AMD_shader_trinary_minmax, GL_AMD_texture_texture4, 
    GL_AMD_vertex_shader_layer, GL_AMD_vertex_shader_viewport_index, 
    GL_ANGLE_texture_compression_dxt3, GL_ANGLE_texture_compression_dxt5, 
    GL_APPLE_packed_pixels, GL_ARB_ES2_compatibility, 
    GL_ARB_ES3_1_compatibility, GL_ARB_ES3_2_compatibility, 
    GL_ARB_ES3_compatibility, GL_ARB_arrays_of_arrays, GL_ARB_base_instance, 
    GL_ARB_bindless_texture, GL_ARB_blend_func_extended, 
    GL_ARB_buffer_storage, GL_ARB_clear_buffer_object, GL_ARB_clear_texture, 
    GL_ARB_clip_control, GL_ARB_color_buffer_float, GL_ARB_compatibility, 
    GL_ARB_compressed_texture_pixel_storage, GL_ARB_compute_shader, 
    GL_ARB_compute_variable_group_size, GL_ARB_conditional_render_inverted, 
    GL_ARB_conservative_depth, GL_ARB_copy_buffer, GL_ARB_copy_image, 
    GL_ARB_cull_distance, GL_ARB_debug_output, GL_ARB_depth_buffer_float, 
    GL_ARB_depth_clamp, GL_ARB_depth_texture, GL_ARB_derivative_control, 
    GL_ARB_direct_state_access, GL_ARB_draw_buffers, 
    GL_ARB_draw_buffers_blend, GL_ARB_draw_elements_base_vertex, 
    GL_ARB_draw_indirect, GL_ARB_draw_instanced, GL_ARB_enhanced_layouts, 
    GL_ARB_explicit_attrib_location, GL_ARB_explicit_uniform_location, 
    GL_ARB_fragment_coord_conventions, GL_ARB_fragment_layer_viewport, 
    GL_ARB_fragment_program, GL_ARB_fragment_program_shadow, 
    GL_ARB_fragment_shader, GL_ARB_framebuffer_no_attachments, 
    GL_ARB_framebuffer_object, GL_ARB_framebuffer_sRGB, 
    GL_ARB_get_program_binary, GL_ARB_get_texture_sub_image, GL_ARB_gl_spirv, 
    GL_ARB_gpu_shader5, GL_ARB_gpu_shader_fp64, GL_ARB_gpu_shader_int64, 
    GL_ARB_half_float_pixel, GL_ARB_half_float_vertex, 
    GL_ARB_indirect_parameters, GL_ARB_instanced_arrays, 
    GL_ARB_internalformat_query, GL_ARB_internalformat_query2, 
    GL_ARB_invalidate_subdata, GL_ARB_map_buffer_alignment, 
    GL_ARB_map_buffer_range, GL_ARB_multi_bind, GL_ARB_multi_draw_indirect, 
    GL_ARB_multisample, GL_ARB_multitexture, GL_ARB_occlusion_query, 
    GL_ARB_occlusion_query2, GL_ARB_parallel_shader_compile, 
    GL_ARB_pipeline_statistics_query, GL_ARB_pixel_buffer_object, 
    GL_ARB_point_parameters, GL_ARB_point_sprite, GL_ARB_polygon_offset_clamp, 
    GL_ARB_post_depth_coverage, GL_ARB_program_interface_query, 
    GL_ARB_provoking_vertex, GL_ARB_query_buffer_object, 
    GL_ARB_robust_buffer_access_behavior, GL_ARB_robustness, 
    GL_ARB_sample_shading, GL_ARB_sampler_objects, GL_ARB_seamless_cube_map, 
    GL_ARB_seamless_cubemap_per_texture, GL_ARB_separate_shader_objects, 
    GL_ARB_shader_atomic_counter_ops, GL_ARB_shader_atomic_counters, 
    GL_ARB_shader_ballot, GL_ARB_shader_bit_encoding, GL_ARB_shader_clock, 
    GL_ARB_shader_draw_parameters, GL_ARB_shader_group_vote, 
    GL_ARB_shader_image_load_store, GL_ARB_shader_image_size, 
    GL_ARB_shader_objects, GL_ARB_shader_precision, 
    GL_ARB_shader_stencil_export, GL_ARB_shader_storage_buffer_object, 
    GL_ARB_shader_subroutine, GL_ARB_shader_texture_image_samples, 
    GL_ARB_shader_texture_lod, GL_ARB_shader_viewport_layer_array, 
    GL_ARB_shading_language_100, GL_ARB_shading_language_420pack, 
    GL_ARB_shading_language_include, GL_ARB_shading_language_packing, 
    GL_ARB_shadow, GL_ARB_sparse_buffer, GL_ARB_sparse_texture, 
    GL_ARB_sparse_texture2, GL_ARB_sparse_texture_clamp, 
    GL_ARB_spirv_extensions, GL_ARB_stencil_texturing, GL_ARB_sync, 
    GL_ARB_tessellation_shader, GL_ARB_texture_barrier, 
    GL_ARB_texture_border_clamp, GL_ARB_texture_buffer_object, 
    GL_ARB_texture_buffer_object_rgb32, GL_ARB_texture_buffer_range, 
    GL_ARB_texture_compression, GL_ARB_texture_compression_bptc, 
    GL_ARB_texture_compression_rgtc, GL_ARB_texture_cube_map, 
    GL_ARB_texture_cube_map_array, GL_ARB_texture_env_add, 
    GL_ARB_texture_env_combine, GL_ARB_texture_env_crossbar, 
    GL_ARB_texture_env_dot3, GL_ARB_texture_filter_anisotropic, 
    GL_ARB_texture_filter_minmax, GL_ARB_texture_float, GL_ARB_texture_gather, 
    GL_ARB_texture_mirror_clamp_to_edge, GL_ARB_texture_mirrored_repeat, 
    GL_ARB_texture_multisample, GL_ARB_texture_non_power_of_two, 
    GL_ARB_texture_query_levels, GL_ARB_texture_query_lod, 
    GL_ARB_texture_rectangle, GL_ARB_texture_rg, GL_ARB_texture_rgb10_a2ui, 
    GL_ARB_texture_stencil8, GL_ARB_texture_storage, 
    GL_ARB_texture_storage_multisample, GL_ARB_texture_swizzle, 
    GL_ARB_texture_view, GL_ARB_timer_query, GL_ARB_transform_feedback2, 
    GL_ARB_transform_feedback3, GL_ARB_transform_feedback_instanced, 
    GL_ARB_transform_feedback_overflow_query, GL_ARB_transpose_matrix, 
    GL_ARB_uniform_buffer_object, GL_ARB_vertex_array_bgra, 
    GL_ARB_vertex_array_object, GL_ARB_vertex_attrib_64bit, 
    GL_ARB_vertex_attrib_binding, GL_ARB_vertex_buffer_object, 
    GL_ARB_vertex_program, GL_ARB_vertex_shader, 
    GL_ARB_vertex_type_10f_11f_11f_rev, GL_ARB_vertex_type_2_10_10_10_rev, 
    GL_ARB_viewport_array, GL_ARB_window_pos, GL_ATI_blend_equation_separate, 
    GL_ATI_draw_buffers, GL_ATI_fragment_shader, GL_ATI_meminfo, 
    GL_ATI_separate_stencil, GL_ATI_texture_compression_3dc, 
    GL_ATI_texture_env_combine3, GL_ATI_texture_float, 
    GL_ATI_texture_mirror_once, GL_EXT_EGL_image_storage, 
    GL_EXT_EGL_image_storage_compression, GL_EXT_EGL_sync, GL_EXT_abgr, 
    GL_EXT_bgra, GL_EXT_blend_color, GL_EXT_blend_equation_separate, 
    GL_EXT_blend_func_separate, GL_EXT_blend_minmax, GL_EXT_blend_subtract, 
    GL_EXT_compiled_vertex_array, GL_EXT_copy_texture, GL_EXT_debug_label, 
    GL_EXT_demote_to_helper_invocation, GL_EXT_depth_bounds_test, 
    GL_EXT_direct_state_access, GL_EXT_draw_buffers2, GL_EXT_draw_instanced, 
    GL_EXT_draw_range_elements, GL_EXT_fog_coord, GL_EXT_framebuffer_blit, 
    GL_EXT_framebuffer_multisample, GL_EXT_framebuffer_multisample_blit_scaled, 
    GL_EXT_framebuffer_object, GL_EXT_framebuffer_sRGB, 
    GL_EXT_gpu_program_parameters, GL_EXT_gpu_shader4, GL_EXT_memory_object, 
    GL_EXT_memory_object_fd, GL_EXT_multi_draw_arrays, 
    GL_EXT_packed_depth_stencil, GL_EXT_packed_float, GL_EXT_packed_pixels, 
    GL_EXT_pixel_buffer_object, GL_EXT_point_parameters, 
    GL_EXT_polygon_offset_clamp, GL_EXT_provoking_vertex, 
    GL_EXT_rescale_normal, GL_EXT_secondary_color, GL_EXT_semaphore, 
    GL_EXT_semaphore_fd, GL_EXT_separate_specular_color, 
    GL_EXT_shader_image_load_formatted, GL_EXT_shader_image_load_store, 
    GL_EXT_shader_integer_mix, GL_EXT_shadow_funcs, GL_EXT_stencil_two_side, 
    GL_EXT_stencil_wrap, GL_EXT_subtexture, GL_EXT_texture, GL_EXT_texture3D, 
    GL_EXT_texture_array, GL_EXT_texture_buffer_object, 
    GL_EXT_texture_compression_dxt1, GL_EXT_texture_compression_latc, 
    GL_EXT_texture_compression_rgtc, GL_EXT_texture_compression_s3tc, 
    GL_EXT_texture_cube_map, GL_EXT_texture_edge_clamp, 
    GL_EXT_texture_env_add, GL_EXT_texture_env_combine, 
    GL_EXT_texture_env_dot3, GL_EXT_texture_filter_anisotropic, 
    GL_EXT_texture_filter_minmax, GL_EXT_texture_integer, 
    GL_EXT_texture_lod_bias, GL_EXT_texture_mirror_clamp, 
    GL_EXT_texture_object, GL_EXT_texture_rectangle, GL_EXT_texture_sRGB, 
    GL_EXT_texture_sRGB_R8, GL_EXT_texture_sRGB_RG8, 
    GL_EXT_texture_sRGB_decode, GL_EXT_texture_shadow_lod, 
    GL_EXT_texture_shared_exponent, GL_EXT_texture_snorm, 
    GL_EXT_texture_storage, GL_EXT_texture_swizzle, GL_EXT_timer_query, 
    GL_EXT_transform_feedback, GL_EXT_vertex_array, GL_EXT_vertex_array_bgra, 
    GL_EXT_vertex_attrib_64bit, GL_EXT_window_rectangles, 
    GL_IBM_multimode_draw_arrays, GL_IBM_rasterpos_clip, 
    GL_IBM_texture_mirrored_repeat, GL_INGR_blend_func_separate, 
    GL_INTEL_blackhole_render, GL_KHR_blend_equation_advanced, 
    GL_KHR_context_flush_control, GL_KHR_debug, GL_KHR_no_error, 
    GL_KHR_parallel_shader_compile, GL_KHR_robust_buffer_access_behavior, 
    GL_KHR_robustness, GL_KHR_shader_subgroup, 
    GL_KHR_texture_compression_astc_ldr, 
    GL_KHR_texture_compression_astc_sliced_3d, GL_MESA_framebuffer_flip_y, 
    GL_MESA_pack_invert, GL_MESA_shader_integer_functions, 
    GL_MESA_texture_const_bandwidth, GL_MESA_texture_signed_rgba, 
    GL_MESA_window_pos, GL_NVX_gpu_memory_info, GL_NV_ES1_1_compatibility, 
    GL_NV_alpha_to_coverage_dither_control, GL_NV_blend_square, 
    GL_NV_compute_shader_derivatives, GL_NV_conditional_render, 
    GL_NV_copy_depth_to_color, GL_NV_copy_image, GL_NV_depth_clamp, 
    GL_NV_fog_distance, GL_NV_half_float, GL_NV_light_max_exponent, 
    GL_NV_packed_depth_stencil, GL_NV_primitive_restart, 
    GL_NV_shader_atomic_int64, GL_NV_texgen_reflection, GL_NV_texture_barrier, 
    GL_NV_texture_env_combine4, GL_NV_texture_rectangle, GL_NV_vdpau_interop, 
    GL_OES_EGL_image, GL_OES_read_format, GL_S3_s3tc, 
    GL_SGIS_generate_mipmap, GL_SGIS_texture_border_clamp, 
    GL_SGIS_texture_edge_clamp, GL_SGIS_texture_lod, GL_SUN_multi_draw_arrays

112 EGLConfigs:
Cfg   tra buf lev buf colorbuffer   dep ste client APIs   ms  cav  surf
ID    ns  sz  el  typ r  g  b  a  F th  ncl GL ES ES2 VG ns b eat  typ
-----------------------------------------------------------------------
0x001 .   32  0   rgb 10 10 10 2  f 0   0   y  y  y   .  0  0 None A..
0x002 .   32  0   rgb 10 10 10 2  f 16  0   y  y  y   .  0  0 None A..
0x003 .   32  0   rgb 10 10 10 2  f 24  0   y  y  y   .  0  0 None A..
0x004 .   32  0   rgb 10 10 10 2  f 24  8   y  y  y   .  0  0 None A..
0x005 .   32  0   rgb 10 10 10 2  f 0   0   y  y  y   .  2  1 None A..
0x006 .   32  0   rgb 10 10 10 2  f 0   0   y  y  y   .  4  1 None A..
0x007 .   32  0   rgb 10 10 10 2  f 0   0   y  y  y   .  8  1 None A..
0x008 .   32  0   rgb 10 10 10 2  f 16  0   y  y  y   .  2  1 None A..
0x009 .   32  0   rgb 10 10 10 2  f 16  0   y  y  y   .  4  1 None A..
0x00a .   32  0   rgb 10 10 10 2  f 16  0   y  y  y   .  8  1 None A..
0x00b .   32  0   rgb 10 10 10 2  f 24  0   y  y  y   .  2  1 None A..
0x00c .   32  0   rgb 10 10 10 2  f 24  0   y  y  y   .  4  1 None A..
0x00d .   32  0   rgb 10 10 10 2  f 24  0   y  y  y   .  8  1 None A..
0x00e .   32  0   rgb 10 10 10 2  f 24  8   y  y  y   .  2  1 None A..
0x00f .   32  0   rgb 10 10 10 2  f 24  8   y  y  y   .  4  1 None A..
0x010 .   32  0   rgb 10 10 10 2  f 24  8   y  y  y   .  8  1 None A..
0x011 .   30  0   rgb 10 10 10 0  f 0   0   y  y  y   .  0  0 None R..
0x012 .   30  0   rgb 10 10 10 0  f 16  0   y  y  y   .  0  0 None R..
0x013 .   30  0   rgb 10 10 10 0  f 24  0   y  y  y   .  0  0 None R..
0x014 .   30  0   rgb 10 10 10 0  f 24  8   y  y  y   .  0  0 None R..
0x015 .   30  0   rgb 10 10 10 0  f 0   0   y  y  y   .  2  1 None R..
0x016 .   30  0   rgb 10 10 10 0  f 0   0   y  y  y   .  4  1 None R..
0x017 .   30  0   rgb 10 10 10 0  f 0   0   y  y  y   .  8  1 None R..
0x018 .   30  0   rgb 10 10 10 0  f 16  0   y  y  y   .  2  1 None R..
0x019 .   30  0   rgb 10 10 10 0  f 16  0   y  y  y   .  4  1 None R..
0x01a .   30  0   rgb 10 10 10 0  f 16  0   y  y  y   .  8  1 None R..
0x01b .   30  0   rgb 10 10 10 0  f 24  0   y  y  y   .  2  1 None R..
0x01c .   30  0   rgb 10 10 10 0  f 24  0   y  y  y   .  4  1 None R..
0x01d .   30  0   rgb 10 10 10 0  f 24  0   y  y  y   .  8  1 None R..
0x01e .   30  0   rgb 10 10 10 0  f 24  8   y  y  y   .  2  1 None R..
0x01f .   30  0   rgb 10 10 10 0  f 24  8   y  y  y   .  4  1 None R..
0x020 .   30  0   rgb 10 10 10 0  f 24  8   y  y  y   .  8  1 None R..
0x021 .   32  0   rgb 8  8  8  8  f 0   0   y  y  y   .  0  0 None A..
0x022 .   32  0   rgb 8  8  8  8  f 16  0   y  y  y   .  0  0 None A..
0x023 .   32  0   rgb 8  8  8  8  f 24  0   y  y  y   .  0  0 None A..
0x024 .   32  0   rgb 8  8  8  8  f 24  8   y  y  y   .  0  0 None A..
0x025 .   32  0   rgb 8  8  8  8  f 0   0   y  y  y   .  2  1 None A..
0x026 .   32  0   rgb 8  8  8  8  f 0   0   y  y  y   .  4  1 None A..
0x027 .   32  0   rgb 8  8  8  8  f 0   0   y  y  y   .  8  1 None A..
0x028 .   32  0   rgb 8  8  8  8  f 16  0   y  y  y   .  2  1 None A..
0x029 .   32  0   rgb 8  8  8  8  f 16  0   y  y  y   .  4  1 None A..
0x02a .   32  0   rgb 8  8  8  8  f 16  0   y  y  y   .  8  1 None A..
0x02b .   32  0   rgb 8  8  8  8  f 24  0   y  y  y   .  2  1 None A..
0x02c .   32  0   rgb 8  8  8  8  f 24  0   y  y  y   .  4  1 None A..
0x02d .   32  0   rgb 8  8  8  8  f 24  0   y  y  y   .  8  1 None A..
0x02e .   32  0   rgb 8  8  8  8  f 24  8   y  y  y   .  2  1 None A..
0x02f .   32  0   rgb 8  8  8  8  f 24  8   y  y  y   .  4  1 None A..
0x030 .   32  0   rgb 8  8  8  8  f 24  8   y  y  y   .  8  1 None A..
0x031 .   24  0   rgb 8  8  8  0  f 0   0   y  y  y   .  0  0 None R..
0x032 .   24  0   rgb 8  8  8  0  f 16  0   y  y  y   .  0  0 None R..
0x033 .   24  0   rgb 8  8  8  0  f 24  0   y  y  y   .  0  0 None R..
0x034 .   24  0   rgb 8  8  8  0  f 24  8   y  y  y   .  0  0 None R..
0x035 .   24  0   rgb 8  8  8  0  f 0   0   y  y  y   .  2  1 None R..
0x036 .   24  0   rgb 8  8  8  0  f 0   0   y  y  y   .  4  1 None R..
0x037 .   24  0   rgb 8  8  8  0  f 0   0   y  y  y   .  8  1 None R..
0x038 .   24  0   rgb 8  8  8  0  f 16  0   y  y  y   .  2  1 None R..
0x039 .   24  0   rgb 8  8  8  0  f 16  0   y  y  y   .  4  1 None R..
0x03a .   24  0   rgb 8  8  8  0  f 16  0   y  y  y   .  8  1 None R..
0x03b .   24  0   rgb 8  8  8  0  f 24  0   y  y  y   .  2  1 None R..
0x03c .   24  0   rgb 8  8  8  0  f 24  0   y  y  y   .  4  1 None R..
0x03d .   24  0   rgb 8  8  8  0  f 24  0   y  y  y   .  8  1 None R..
0x03e .   24  0   rgb 8  8  8  0  f 24  8   y  y  y   .  2  1 None R..
0x03f .   24  0   rgb 8  8  8  0  f 24  8   y  y  y   .  4  1 None R..
0x040 .   24  0   rgb 8  8  8  0  f 24  8   y  y  y   .  8  1 None R..
0x041 .   16  0   rgb 5  6  5  0  f 0   0   y  y  y   .  0  0 None R..
0x042 .   16  0   rgb 5  6  5  0  f 16  0   y  y  y   .  0  0 None R..
0x043 .   16  0   rgb 5  6  5  0  f 24  0   y  y  y   .  0  0 None R..
0x044 .   16  0   rgb 5  6  5  0  f 24  8   y  y  y   .  0  0 None R..
0x045 .   16  0   rgb 5  6  5  0  f 0   0   y  y  y   .  2  1 None R..
0x046 .   16  0   rgb 5  6  5  0  f 0   0   y  y  y   .  4  1 None R..
0x047 .   16  0   rgb 5  6  5  0  f 0   0   y  y  y   .  8  1 None R..
0x048 .   16  0   rgb 5  6  5  0  f 16  0   y  y  y   .  2  1 None R..
0x049 .   16  0   rgb 5  6  5  0  f 16  0   y  y  y   .  4  1 None R..
0x04a .   16  0   rgb 5  6  5  0  f 16  0   y  y  y   .  8  1 None R..
0x04b .   16  0   rgb 5  6  5  0  f 24  0   y  y  y   .  2  1 None R..
0x04c .   16  0   rgb 5  6  5  0  f 24  0   y  y  y   .  4  1 None R..
0x04d .   16  0   rgb 5  6  5  0  f 24  0   y  y  y   .  8  1 None R..
0x04e .   16  0   rgb 5  6  5  0  f 24  8   y  y  y   .  2  1 None R..
0x04f .   16  0   rgb 5  6  5  0  f 24  8   y  y  y   .  4  1 None R..
0x050 .   16  0   rgb 5  6  5  0  f 24  8   y  y  y   .  8  1 None R..
0x051 .   64  0   rgb 16 16 16 16 f 0   0   y  y  y   .  0  0 None A..
0x052 .   64  0   rgb 16 16 16 16 f 16  0   y  y  y   .  0  0 None A..
0x053 .   64  0   rgb 16 16 16 16 f 24  0   y  y  y   .  0  0 None A..
0x054 .   64  0   rgb 16 16 16 16 f 24  8   y  y  y   .  0  0 None A..
0x055 .   64  0   rgb 16 16 16 16 f 0   0   y  y  y   .  2  1 None A..
0x056 .   64  0   rgb 16 16 16 16 f 0   0   y  y  y   .  4  1 None A..
0x057 .   64  0   rgb 16 16 16 16 f 0   0   y  y  y   .  8  1 None A..
0x058 .   64  0   rgb 16 16 16 16 f 16  0   y  y  y   .  2  1 None A..
0x059 .   64  0   rgb 16 16 16 16 f 16  0   y  y  y   .  4  1 None A..
0x05a .   64  0   rgb 16 16 16 16 f 16  0   y  y  y   .  8  1 None A..
0x05b .   64  0   rgb 16 16 16 16 f 24  0   y  y  y   .  2  1 None A..
0x05c .   64  0   rgb 16 16 16 16 f 24  0   y  y  y   .  4  1 None A..
0x05d .   64  0   rgb 16 16 16 16 f 24  0   y  y  y   .  8  1 None A..
0x05e .   64  0   rgb 16 16 16 16 f 24  8   y  y  y   .  2  1 None A..
0x05f .   64  0   rgb 16 16 16 16 f 24  8   y  y  y   .  4  1 None A..
0x060 .   64  0   rgb 16 16 16 16 f 24  8   y  y  y   .  8  1 None A..
0x061 .   48  0   rgb 16 16 16 0  f 0   0   y  y  y   .  0  0 None R..
0x062 .   48  0   rgb 16 16 16 0  f 16  0   y  y  y   .  0  0 None R..
0x063 .   48  0   rgb 16 16 16 0  f 24  0   y  y  y   .  0  0 None R..
0x064 .   48  0   rgb 16 16 16 0  f 24  8   y  y  y   .  0  0 None R..
0x065 .   48  0   rgb 16 16 16 0  f 0   0   y  y  y   .  2  1 None R..
0x066 .   48  0   rgb 16 16 16 0  f 0   0   y  y  y   .  4  1 None R..
0x067 .   48  0   rgb 16 16 16 0  f 0   0   y  y  y   .  8  1 None R..
0x068 .   48  0   rgb 16 16 16 0  f 16  0   y  y  y   .  2  1 None R..
0x069 .   48  0   rgb 16 16 16 0  f 16  0   y  y  y   .  4  1 None R..
0x06a .   48  0   rgb 16 16 16 0  f 16  0   y  y  y   .  8  1 None R..
0x06b .   48  0   rgb 16 16 16 0  f 24  0   y  y  y   .  2  1 None R..
0x06c .   48  0   rgb 16 16 16 0  f 24  0   y  y  y   .  4  1 None R..
0x06d .   48  0   rgb 16 16 16 0  f 24  0   y  y  y   .  8  1 None R..
0x06e .   48  0   rgb 16 16 16 0  f 24  8   y  y  y   .  2  1 None R..
0x06f .   48  0   rgb 16 16 16 0  f 24  8   y  y  y   .  4  1 None R..
0x070 .   48  0   rgb 16 16 16 0  f 24  8   y  y  y   .  8  1 None R..
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/4danq4f7rxpsax7bx18709c533v9krii-source`

### Notify maintainers

@networkException @emilylange

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/431637
