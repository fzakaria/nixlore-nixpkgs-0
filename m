From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pwvucontrol: gtk4 theming possibly broken along with LEDs
Date: Fri, 23 Jan 2026 07:51:31 +0000
Message-ID: <479501.c3788847860@nixpkgs.nixlore.dev>
In-Reply-To: <479501@nixpkgs.nixlore.dev>
References: <479501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479501#issuecomment-3788847860
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried debugging this a bit more.  Ctl+Shift+i lets me access GTK Inspector directly from pwvucontrol.  Within that, I can see Adwaita as the last tab and I can even enable the "System Supports Color Schemes" option and set the "Preferred Color Scheme" option to "Prefer Dark" from the default "No Preference" selection, and I immediately get two dark mode themed windows, both pwvucontrol itself as well as the GTK Inspector window also.  Of course, this is not exactly a method I wish to use moving forward and it also doesn't seem to fix the LEDs.

Under the Global tab -> Settings, I see "GTK Theme" set as "Adwaita-empty" and the "System Color Scheme" set to "Light".  Changing that option there to "Dark" doesn't result in any immediate changes of any kind.

Under Global tab -> Information, I see the following details:

General Information
| Name | Value |
| - | - |
| Operating System | NixOS 26.05 (Yarara) |
| GTK Version | 4.20.3 |
| GDK Backend | X11 |
| GSK Renderer | GL |
| Pango Fontmap | fontconfig |
| Media Backend | gstreamer |
| Input Method | gtk-im-context-simple |
| Accessibility backend | none |

Application
| Name | Value |
| - | - |
| Application ID | com.saivert.pwvucontrol |
| Resource Path | /com/saivert/pwvucontrol |

Environment
| Name | Value |
| - | - |
| Prefix | /nix/store/2q23pqf1c03iwdr61pn6anrdbm3iia7r-gtk4-4.20.3 |
| Environment|
DISPLAY=:0
GTK_A11Y=none
GTK_PATH=/home/nipsy/.nix-profile/lib/gtk-2.0:/home/nipsy/.nix-profile/lib/gtk-3.0:/home/nipsy/.nix-profile/lib/gtk-4.0:/nix/profile/lib/gtk-2.0:/nix/profile/lib/gtk-3.0:/nix/profile/lib/gtk-4.0:/home/nipsy/.local/state/nix/profile/lib/gtk-2.0:/home/nipsy/.local/state/nix/profile/lib/gtk-3.0:/home/nipsy/.local/state/nix/profile/lib/gtk-4.0:/etc/profiles/per-user/nipsy/lib/gtk-2.0:/etc/profiles/per-user/nipsy/lib/gtk-3.0:/etc/profiles/per-user/nipsy/lib/gtk-4.0:/nix/var/nix/profiles/default/lib/gtk-2.0:/nix/var/nix/profiles/default/lib/gtk-3.0:/nix/var/nix/profiles/default/lib/gtk-4.0:/run/current-system/sw/lib/gtk-2.0:/run/current-system/sw/lib/gtk-3.0:/run/current-system/sw/lib/gtk-4.0
LANG=en_US.UTF-8
XDG_DATA_DIRS=/nix/store/l0dxsrj3q73kxlj74cf4v7s07zh0zaln-pwvucontrol-0.5.1/share:/nix/store/las4lwsvf3an27b8v16wvp076zicnscp-gsettings-desktop-schemas-49.1/share/gsettings-schemas/gsettings-desktop-schemas-49.1:/nix/store/2q23pqf1c03iwdr61pn6anrdbm3iia7r-gtk4-4.20.3/share/gsettings-schemas/gtk4-4.20.3:/nix/store/w2hnnmym4x9y21w7vs23db636ky6wlia-pipewire-1.4.9/share/gsettings-schemas/pipewire-1.4.9:/nix/store/l0dxsrj3q73kxlj74cf4v7s07zh0zaln-pwvucontrol-0.5.1/share/gsettings-schemas/pwvucontrol-0.5.1:/nix/store/ddsijrk7rv6qw6pz5fl4yw306j6cpxb1-network-manager-applet-1.36.0/share:/nix/store/yvf4y717w6lhb7qn7gb8q1mb2w5ccgwi-desktops/share:/home/nipsy/.nix-profile/share:/nix/profile/share:/home/nipsy/.local/state/nix/profile/share:/etc/profiles/per-user/nipsy/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share
XDG_RUNTIME_DIR=/run/user/1000 |

Display
| Name | Value |
| - | - |
| Display | :0 |
| RGBA Visual | ✓ |
| Composited | ✓ |

Monitors
| Name | Value |
| - | - |
| Monitor 0 | AOC DisplayPort-0 |
| Description | (null) |
| Connector | DisplayPort-0 |
| Geometry | 2560 × 1440 at 0, 0 |
| Pixels | 2560 × 1440 |
| Size | 597 × 336 mm² |
| Resolution | 108.9 dpi |
| Refresh Rate | 170.00 Hz |

Seats
| Name | Value |
| - | - |
| Seat 0 | Pointer, Keyboard |
| Model F Labs LLC FSSKr2 Keyboard (FW:r5) System Control | keyboard |
| Layouts | English (US)* |
| Power Button | keyboard |
| Layouts | English (US)* |
| Virtual core XTEST keyboard | keyboard |
| Layouts | English (US)* |
| Model F Labs LLC FSSKr2 Keyboard (FW:r5) | keyboard |
| Layouts | English (US)* |
| Logitech Gaming Mouse G600 Keyboard | keyboard |
| Layouts | English (US)* |
| Model F Labs LLC FSSKr2 Keyboard (FW:r5) Consumer Control | keyboard |
| Layouts | English (US)* |
| Model F Labs LLC FSSKr2 Keyboard (FW:r5) Keyboard | keyboard |
| Layouts | English (US)* |
| Power Button | keyboard |
| Layouts | English (US)* |
| Video Bus | keyboard |
| Layouts | English (US)* |
| Model F Labs LLC FSSKr2 Keyboard (FW:r5) Mouse | mouse |
| Virtual core XTEST pointer | mouse |
| Logitech Gaming Mouse G600 | mouse |
| Model F Labs LLC FSSKr2 Keyboard (FW:r5) Consumer Control | mouse |

OpenGL
| Name | Value |
| - | - |
| GL Backend Version | EGL 1.5 |
| GL Backend Vendor | Mesa Project |
| GL Version | GLES  3.2 |
| GL Vendor | AMD |
| GL Renderer | AMD Radeon RX 9070 XT (radeonsi, gfx1201, LLVM 21.1.7, DRM 3.64, 6.18.6) |
| GL Full Version | OpenGL ES 3.2 Mesa 25.3.3 |
| GLSL Version | OpenGL ES GLSL ES 3.20 |
| GL Extensions | 162 Extensions
GL_ANDROID_extension_pack_es31a
GL_ANGLE_pack_reverse_row_order
GL_ANGLE_texture_compression_dxt3
GL_ANGLE_texture_compression_dxt5
GL_APPLE_sync
GL_APPLE_texture_max_level
GL_EXT_EGL_image_storage
GL_EXT_EGL_image_storage_compression
GL_EXT_base_instance
GL_EXT_blend_func_extended
GL_EXT_blend_minmax
GL_EXT_buffer_storage
GL_EXT_clear_texture
GL_EXT_clip_control
GL_EXT_clip_cull_distance
GL_EXT_color_buffer_float
GL_EXT_color_buffer_half_float
GL_EXT_compressed_ETC1_RGB8_sub_texture
GL_EXT_conservative_depth
GL_EXT_copy_image
GL_EXT_debug_label
GL_EXT_demote_to_helper_invocation
GL_EXT_depth_clamp
GL_EXT_discard_framebuffer
GL_EXT_disjoint_timer_query
GL_EXT_draw_buffers
GL_EXT_draw_buffers_indexed
GL_EXT_draw_elements_base_vertex
GL_EXT_draw_instanced
GL_EXT_float_blend
GL_EXT_frag_depth
GL_EXT_geometry_point_size
GL_EXT_geometry_shader
GL_EXT_gpu_shader5
GL_EXT_instanced_arrays
GL_EXT_map_buffer_range
GL_EXT_memory_object
GL_EXT_memory_object_fd
GL_EXT_multi_draw_arrays
GL_EXT_multi_draw_indirect
GL_EXT_occlusion_query_boolean
GL_EXT_polygon_offset_clamp
GL_EXT_primitive_bounding_box
GL_EXT_read_format_bgra
GL_EXT_render_snorm
GL_EXT_robustness
GL_EXT_sRGB
GL_EXT_sRGB_write_control
GL_EXT_semaphore
GL_EXT_semaphore_fd
GL_EXT_separate_shader_objects
GL_EXT_shader_clock
GL_EXT_shader_group_vote
GL_EXT_shader_implicit_conversions
GL_EXT_shader_integer_mix
GL_EXT_shader_io_blocks
GL_EXT_shadow_samplers
GL_EXT_tessellation_point_size
GL_EXT_tessellation_shader
GL_EXT_texture_border_clamp
GL_EXT_texture_buffer
GL_EXT_texture_compression_bptc
GL_EXT_texture_compression_dxt1
GL_EXT_texture_compression_rgtc
GL_EXT_texture_compression_s3tc
GL_EXT_texture_compression_s3tc_srgb
GL_EXT_texture_cube_map_array
GL_EXT_texture_filter_anisotropic
GL_EXT_texture_filter_minmax
GL_EXT_texture_format_BGRA8888
GL_EXT_texture_mirror_clamp_to_edge
GL_EXT_texture_norm16
GL_EXT_texture_query_lod
GL_EXT_texture_rg
GL_EXT_texture_sRGB_R8
GL_EXT_texture_sRGB_RG8
GL_EXT_texture_sRGB_decode
GL_EXT_texture_shadow_lod
GL_EXT_texture_storage
GL_EXT_texture_storage_compression
GL_EXT_texture_type_2_10_10_10_REV
GL_EXT_texture_view
GL_EXT_unpack_subimage
GL_EXT_window_rectangles
GL_INTEL_blackhole_render
GL_KHR_blend_equation_advanced
GL_KHR_context_flush_control
GL_KHR_debug
GL_KHR_no_error
GL_KHR_parallel_shader_compile
GL_KHR_robust_buffer_access_behavior
GL_KHR_robustness
GL_KHR_shader_subgroup
GL_KHR_texture_compression_astc_ldr
GL_KHR_texture_compression_astc_sliced_3d
GL_MESA_bgra
GL_MESA_framebuffer_flip_y
GL_MESA_sampler_objects
GL_MESA_shader_integer_functions
GL_MESA_texture_const_bandwidth
GL_NV_alpha_to_coverage_dither_control
GL_NV_compute_shader_derivatives
GL_NV_conditional_render
GL_NV_draw_buffers
GL_NV_fbo_color_attachments
GL_NV_generate_mipmap_sRGB
GL_NV_image_formats
GL_NV_pack_subimage
GL_NV_pixel_buffer_object
GL_NV_read_buffer
GL_NV_read_depth
GL_NV_read_depth_stencil
GL_NV_read_stencil
GL_NV_shader_noperspective_interpolation
GL_NV_texture_barrier
GL_OES_EGL_image
GL_OES_EGL_image_external
GL_OES_EGL_image_external_essl3
GL_OES_EGL_sync
GL_OES_compressed_ETC1_RGB8_texture
GL_OES_copy_image
GL_OES_depth24
GL_OES_depth_texture
GL_OES_depth_texture_cube_map
GL_OES_draw_buffers_indexed
GL_OES_draw_elements_base_vertex
GL_OES_element_index_uint
GL_OES_fbo_render_mipmap
GL_OES_geometry_point_size
GL_OES_geometry_shader
GL_OES_get_program_binary
GL_OES_gpu_shader5
GL_OES_mapbuffer
GL_OES_packed_depth_stencil
GL_OES_primitive_bounding_box
GL_OES_required_internalformat
GL_OES_rgb8_rgba8
GL_OES_sample_shading
GL_OES_sample_variables
GL_OES_shader_image_atomic
GL_OES_shader_io_blocks
GL_OES_shader_multisample_interpolation
GL_OES_standard_derivatives
GL_OES_stencil8
GL_OES_surfaceless_context
GL_OES_tessellation_point_size
GL_OES_tessellation_shader
GL_OES_texture_3D
GL_OES_texture_border_clamp
GL_OES_texture_buffer
GL_OES_texture_cube_map_array
GL_OES_texture_float
GL_OES_texture_float_linear
GL_OES_texture_half_float
GL_OES_texture_half_float_linear
GL_OES_texture_npot
GL_OES_texture_stencil8
GL_OES_texture_storage_multisample_2d_array
GL_OES_texture_view
GL_OES_vertex_array_object
GL_OES_vertex_half_float
GL_OES_viewport_array |
| EGL Extensions | 41 Extensions
EGL_ANDROID_blob_cache
EGL_ANDROID_native_fence_sync
EGL_CHROMIUM_sync_control
EGL_ANGLE_sync_control_rate
EGL_EXT_buffer_age
EGL_EXT_config_select_group
EGL_EXT_create_context_robustness
EGL_EXT_image_dma_buf_import
EGL_EXT_image_dma_buf_import_modifiers
EGL_EXT_query_reset_notification_strategy
EGL_EXT_surface_compression
EGL_EXT_swap_buffers_with_damage
EGL_IMG_context_priority
EGL_KHR_cl_event2
EGL_KHR_config_attribs
EGL_KHR_context_flush_control
EGL_KHR_create_context
EGL_KHR_create_context_no_error
EGL_KHR_fence_sync
EGL_KHR_get_all_proc_addresses
EGL_KHR_gl_colorspace
EGL_KHR_gl_renderbuffer_image
EGL_KHR_gl_texture_2D_image
EGL_KHR_gl_texture_3D_image
EGL_KHR_gl_texture_cubemap_image
EGL_KHR_image
EGL_KHR_image_base
EGL_KHR_image_pixmap
EGL_KHR_no_config_context
EGL_KHR_reusable_sync
EGL_KHR_surfaceless_context
EGL_KHR_swap_buffers_with_damage
EGL_EXT_pixel_format_float
EGL_KHR_wait_sync
EGL_MESA_configless_context
EGL_MESA_gl_interop
EGL_MESA_image_dma_buf_export
EGL_MESA_query_driver
EGL_MESA_x11_native_visual_id
EGL_NOK_texture_from_pixmap
 |
| Features | debug
base-instance
buffer-storage |

Vulkan
| Name | Value |
| - | - |
| Vulkan Device | AMD Radeon RX 9070 XT (RADV GFX1201) (discrete GPU) |
| Vulkan API Version | 1.4.328 |
| Vulkan Driver Version | 25.3.3 |
| Layers | VK_LAYER_MESA_device_select
VK_LAYER_MESA_anti_lag
VK_LAYER_VALVE_steam_fossilize_64
VK_LAYER_VALVE_steam_overlay_32
VK_LAYER_VALVE_steam_fossilize_32
VK_LAYER_VALVE_steam_overlay_64
VK_LAYER_MANGOHUD_overlay_32_x86
VK_LAYER_MANGOHUD_overlay_64_x86_64
VK_LAYER_MESA_vram_report_limit
VK_LAYER_MESA_screenshot
VK_LAYER_MESA_overlay
VK_LAYER_INTEL_nullhw |
| Vulkan Extensions | 250 Extensions
VK_KHR_device_group_creation
VK_KHR_get_physical_device_properties2
VK_KHR_get_surface_capabilities2
VK_KHR_surface
VK_KHR_wayland_surface
VK_KHR_xcb_surface
VK_KHR_xlib_surface
VK_EXT_debug_report
VK_EXT_debug_utils
VK_EXT_headless_surface
VK_KHR_display
VK_KHR_external_fence_capabilities
VK_KHR_external_memory_capabilities
VK_KHR_external_semaphore_capabilities
VK_KHR_get_display_properties2
VK_KHR_surface_protected_capabilities
VK_EXT_acquire_drm_display
VK_EXT_acquire_xlib_display
VK_EXT_direct_mode_display
VK_EXT_display_surface_counter
VK_EXT_surface_maintenance1
VK_EXT_swapchain_colorspace
VK_KHR_portability_enumeration
VK_LUNARG_direct_driver_loadingVK_KHR_8bit_storage
VK_KHR_16bit_storage
VK_KHR_acceleration_structure
VK_KHR_bind_memory2
VK_KHR_buffer_device_address
VK_KHR_calibrated_timestamps
VK_KHR_compute_shader_derivatives
VK_KHR_cooperative_matrix
VK_KHR_copy_commands2
VK_KHR_create_renderpass2
VK_KHR_dedicated_allocation
VK_KHR_deferred_host_operations
VK_KHR_depth_clamp_zero_one
VK_KHR_depth_stencil_resolve
VK_KHR_descriptor_update_template
VK_KHR_device_group
VK_KHR_draw_indirect_count
VK_KHR_driver_properties
VK_KHR_dynamic_rendering
VK_KHR_dynamic_rendering_local_read
VK_KHR_external_fence
VK_KHR_external_fence_fd
VK_KHR_external_memory
VK_KHR_external_memory_fd
VK_KHR_external_semaphore
VK_KHR_external_semaphore_fd
VK_KHR_format_feature_flags2
VK_KHR_fragment_shader_barycentric
VK_KHR_fragment_shading_rate
VK_KHR_get_memory_requirements2
VK_KHR_global_priority
VK_KHR_image_format_list
VK_KHR_imageless_framebuffer
VK_KHR_incremental_present
VK_KHR_index_type_uint8
VK_KHR_line_rasterization
VK_KHR_load_store_op_none
VK_KHR_maintenance1
VK_KHR_maintenance2
VK_KHR_maintenance3
VK_KHR_maintenance4
VK_KHR_maintenance5
VK_KHR_maintenance6
VK_KHR_maintenance7
VK_KHR_maintenance8
VK_KHR_maintenance9
VK_KHR_map_memory2
VK_KHR_multiview
VK_KHR_pipeline_binary
VK_KHR_pipeline_executable_properties
VK_KHR_pipeline_library
VK_KHR_present_id
VK_KHR_present_id2
VK_KHR_present_wait
VK_KHR_present_wait2
VK_KHR_push_descriptor
VK_KHR_ray_query
VK_KHR_ray_tracing_maintenance1
VK_KHR_ray_tracing_pipeline
VK_KHR_ray_tracing_position_fetch
VK_KHR_relaxed_block_layout
VK_KHR_robustness2
VK_KHR_sampler_mirror_clamp_to_edge
VK_KHR_sampler_ycbcr_conversion
VK_KHR_separate_depth_stencil_layouts
VK_KHR_shader_atomic_int64
VK_KHR_shader_bfloat16
VK_KHR_shader_clock
VK_KHR_shader_draw_parameters
VK_KHR_shader_expect_assume
VK_KHR_shader_float16_int8
VK_KHR_shader_float_controls
VK_KHR_shader_float_controls2
VK_KHR_shader_integer_dot_product
VK_KHR_shader_maximal_reconvergence
VK_KHR_shader_non_semantic_info
VK_KHR_shader_quad_control
VK_KHR_shader_relaxed_extended_instruction
VK_KHR_shader_subgroup_extended_types
VK_KHR_shader_subgroup_rotate
VK_KHR_shader_subgroup_uniform_control_flow
VK_KHR_shader_terminate_invocation
VK_KHR_shader_untyped_pointers
VK_KHR_spirv_1_4
VK_KHR_storage_buffer_storage_class
VK_KHR_swapchain
VK_KHR_swapchain_mutable_format
VK_KHR_synchronization2
VK_KHR_timeline_semaphore
VK_KHR_unified_image_layouts
VK_KHR_uniform_buffer_standard_layout
VK_KHR_variable_pointers
VK_KHR_vertex_attribute_divisor
VK_KHR_video_decode_av1
VK_KHR_video_decode_h264
VK_KHR_video_decode_h265
VK_KHR_video_decode_queue
VK_KHR_video_decode_vp9
VK_KHR_video_encode_av1
VK_KHR_video_encode_h264
VK_KHR_video_encode_h265
VK_KHR_video_encode_intra_refresh
VK_KHR_video_encode_quantization_map
VK_KHR_video_encode_queue
VK_KHR_video_maintenance1
VK_KHR_video_maintenance2
VK_KHR_video_queue
VK_KHR_vulkan_memory_model
VK_KHR_workgroup_memory_explicit_layout
VK_KHR_zero_initialize_workgroup_memory
VK_EXT_4444_formats
VK_EXT_attachment_feedback_loop_dynamic_state
VK_EXT_attachment_feedback_loop_layout
VK_EXT_border_color_swizzle
VK_EXT_buffer_device_address
VK_EXT_calibrated_timestamps
VK_EXT_color_write_enable
VK_EXT_conditional_rendering
VK_EXT_conservative_rasterization
VK_EXT_custom_border_color
VK_EXT_depth_bias_control
VK_EXT_depth_clamp_control
VK_EXT_depth_clamp_zero_one
VK_EXT_depth_clip_control
VK_EXT_depth_clip_enable
VK_EXT_depth_range_unrestricted
VK_EXT_descriptor_buffer
VK_EXT_descriptor_indexing
VK_EXT_device_address_binding_report
VK_EXT_device_fault
VK_EXT_device_generated_commands
VK_EXT_device_memory_report
VK_EXT_discard_rectangles
VK_EXT_display_control
VK_EXT_dynamic_rendering_unused_attachments
VK_EXT_extended_dynamic_state
VK_EXT_extended_dynamic_state2
VK_EXT_extended_dynamic_state3
VK_EXT_external_memory_acquire_unmodified
VK_EXT_external_memory_dma_buf
VK_EXT_external_memory_host
VK_EXT_fragment_shader_interlock
VK_EXT_global_priority
VK_EXT_global_priority_query
VK_EXT_graphics_pipeline_library
VK_EXT_hdr_metadata
VK_EXT_host_query_reset
VK_EXT_image_2d_view_of_3d
VK_EXT_image_drm_format_modifier
VK_EXT_image_robustness
VK_EXT_image_sliced_view_of_3d
VK_EXT_image_view_min_lod
VK_EXT_index_type_uint8
VK_EXT_inline_uniform_block
VK_EXT_legacy_vertex_attributes
VK_EXT_line_rasterization
VK_EXT_load_store_op_none
VK_EXT_map_memory_placed
VK_EXT_memory_budget
VK_EXT_memory_priority
VK_EXT_mesh_shader
VK_EXT_multi_draw
VK_EXT_mutable_descriptor_type
VK_EXT_nested_command_buffer
VK_EXT_non_seamless_cube_map
VK_EXT_pci_bus_info
VK_EXT_physical_device_drm
VK_EXT_pipeline_creation_cache_control
VK_EXT_pipeline_creation_feedback
VK_EXT_pipeline_library_group_handles
VK_EXT_pipeline_robustness
VK_EXT_post_depth_coverage
VK_EXT_primitive_topology_list_restart
VK_EXT_primitives_generated_query
VK_EXT_private_data
VK_EXT_provoking_vertex
VK_EXT_queue_family_foreign
VK_EXT_robustness2
VK_EXT_sample_locations
VK_EXT_sampler_filter_minmax
VK_EXT_scalar_block_layout
VK_EXT_separate_stencil_usage
VK_EXT_shader_atomic_float
VK_EXT_shader_atomic_float2
VK_EXT_shader_demote_to_helper_invocation
VK_EXT_shader_float8
VK_EXT_shader_image_atomic_int64
VK_EXT_shader_module_identifier
VK_EXT_shader_object
VK_EXT_shader_replicated_composites
VK_EXT_shader_stencil_export
VK_EXT_shader_subgroup_ballot
VK_EXT_shader_subgroup_vote
VK_EXT_shader_viewport_index_layer
VK_EXT_subgroup_size_control
VK_EXT_swapchain_maintenance1
VK_EXT_texel_buffer_alignment
VK_EXT_tooling_info
VK_EXT_transform_feedback
VK_EXT_vertex_attribute_divisor
VK_EXT_vertex_input_dynamic_state
VK_EXT_ycbcr_2plane_444_formats
VK_EXT_ycbcr_image_arrays
VK_EXT_zero_initialize_device_memory
VK_AMD_buffer_marker
VK_AMD_device_coherent_memory
VK_AMD_draw_indirect_count
VK_AMD_gcn_shader
VK_AMD_gpu_shader_half_float
VK_AMD_gpu_shader_int16
VK_AMD_memory_overallocation_behavior
VK_AMD_mixed_attachment_samples
VK_AMD_shader_ballot
VK_AMD_shader_core_properties
VK_AMD_shader_core_properties2
VK_AMD_shader_early_and_late_fragment_tests
VK_AMD_shader_explicit_vertex_parameter
VK_AMD_shader_image_load_store_lod
VK_AMD_shader_trinary_minmax
VK_GOOGLE_decorate_string
VK_GOOGLE_hlsl_functionality1
VK_GOOGLE_user_type
VK_INTEL_shader_integer_functions2
VK_MESA_image_alignment_control
VK_NV_compute_shader_derivatives
VK_VALVE_mutable_descriptor_type |
| Features | dmabuf
ycbcr
timeline-semaphore
semaphore-export
semaphore-import |

Lastly, I also tried various iterations of starting it directly from the command line with:
```
env GTK_THEME="Adwaita-dark" pwvucontrol
env GTK_THEME="Adwaita:dark" pwvucontrol
```
with and without env, to no avail.  No obvious difference in appearance regardless of incantation.

I guess I should have also said at the top, I'm using i3 as my window manager, so obviously less than a full GNOME desktop environment.  But since this worked up until the GTK4 switch (or, at least I think this is around the time it broke), I wouldn't think that would matter too much.  But it's obviously possible that I could be missing some library or even service dependency now which GTK4 requires that previous versions didn't.

Anyway, I'm open to any more suggestions!  It obviously works at some level in some configurations.
