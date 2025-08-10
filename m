From: "MelihDarcanxyz" <MelihDarcanxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_16.nvidia_x11_latest_open
Date: Sun, 10 Aug 2025 10:42:46 +0000
Message-ID: <429624.c3172537330@nixpkgs.nixlore.dev>
In-Reply-To: <429624@nixpkgs.nixlore.dev>
References: <429624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429624#issuecomment-3172537330
X-GitHub-Login: MelihDarcanxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having a similar error with `hardware.nvidia.open = true;`. After switching to false, system update works without errors. I'm using the `25.05` branch.

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/qsz2vivbqrxh2pm6i6jymxcj3cia8vmx-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/r1c8cfbma0p82k0wvp9h0kvidsd5zzfx-piax6hq1mfdwfd127hnqcpc4ddbkipfm-0003-Workaround-nv_vm_flags_-calling-GPL-only-code.patch
patching file kernel-open/nvidia-drm/nvidia-drm-gem-user-memory.c
patching file kernel-open/nvidia-drm/nvidia-drm-gem.c
patching file kernel-open/nvidia-uvm/uvm.c
patching file kernel-open/nvidia/nv-mmap.c
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j32 SHELL=/nix/store/cfqbabpc7xwg8akbcchqbq3cai6qq2vs-bash-5.2p37/bin/bash ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/2l0bd52ch90r0r1msj0banw4smii8igk-linux-6.16-dev/lib/modules/6.16.0/build SYSSRC=/nix/store/2l0bd52ch90r0r1msj0banw4smii8igk-linux-6.16-dev/lib/modules/6.16.0/source SYSOUT=/nix/store/2l0bd52ch90r0r1msj0banw4smii8igk-linux-6.16-dev/lib/modules/6.16.0/build MODLIB=\$\(out\)/lib/modules/6.16.0 DATE= TARGET_ARCH=x86_64
make -C src/nvidia
make -C src/nvidia-modeset
make[1]: Entering directory '/build/source/src/nvidia'
make[1]: Entering directory '/build/source/src/nvidia-modeset'
 [ nvidia-modeset    ]  XZ           _out/Linux_x86_64/maxwell_shaders.xz
 [ nvidia-modeset    ]  XZ           _out/Linux_x86_64/pascal_shaders.xz
 [ nvidia-modeset    ]  XZ           _out/Linux_x86_64/volta_shaders.xz
 [ nvidia-modeset    ]  XZ           _out/Linux_x86_64/turing_shaders.xz
 [ nvidia-modeset    ]  XZ           _out/Linux_x86_64/ampere_shaders.xz
 [ nvidia-modeset    ]  XZ           _out/Linux_x86_64/hopper_shaders.xz
 [ nvidia-modeset    ]  XZ           _out/Linux_x86_64/blackwell_shaders.xz
 [ nvidia-modeset    ]  XZ           _out/Linux_x86_64/gb20x_shaders.xz
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/8086-SSE/s_commonNaNToF16UI.c
 [ nvidia-modeset    ]  CC           ../common/shared/nvstatus/nvstatus.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/8086-SSE/s_commonNaNToF64UI.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/8086-SSE/s_commonNaNToF32UI.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/8086-SSE/s_f16UIToCommonNaN.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/8086-SSE/s_f32UIToCommonNaN.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/8086-SSE/s_f64UIToCommonNaN.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/8086-SSE/s_propagateNaNF32UI.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/8086-SSE/s_propagateNaNF64UI.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/8086-SSE/softfloat_raiseFlags.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f16_to_f32.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_add.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_div.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_eq.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_eq_signaling.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_isSignalingNaN.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_le.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_le_quiet.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_lt.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_lt_quiet.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_mulAdd.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_mul.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_rem.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_roundToInt.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_sqrt.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_sub.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_to_f16.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_to_f64.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_to_i32_r_minMag.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_to_i32.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_to_i64.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_to_i64_r_minMag.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_to_ui32.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_to_ui32_r_minMag.c
 [ nvidia            ]  CC           generated/g_all_dcl_pb.c
 [ nvidia            ]  CC           generated/g_access_cntr_buffer_nvoc.c
 [ nvidia            ]  CC           generated/g_binary_api_nvoc.c
 [ nvidia            ]  CC           generated/g_bindata.c
 [ nvidia            ]  CC           generated/g_ccsl_nvoc.c
 [ nvidia            ]  CC           generated/g_ce_utils_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_to_ui64_r_minMag.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f64_add.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f32_to_ui64.c
 [ nvidia            ]  CC           generated/g_channel_descendant_nvoc.c
 [ nvidia            ]  CC           generated/g_chips2halspec_nvoc.c
 [ nvidia            ]  CC           generated/g_chipset_nvoc.c
 [ nvidia            ]  CC           generated/g_client_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f64_div.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f64_eq.c
 [ nvidia            ]  CC           generated/g_code_coverage_mgr_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f64_eq_signaling.c
 [ nvidia            ]  CC           generated/g_client_resource_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f64_isSignalingNaN.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f64_le.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f64_lt.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f64_le_quiet.c
 [ nvidia            ]  CC           generated/g_compute_instance_subscription_nvoc.c
 [ nvidia            ]  CC           generated/g_conf_compute_api_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f64_lt_quiet.c
 [ nvidia            ]  CC           generated/g_conf_compute_nvoc.c
 [ nvidia            ]  CC           generated/g_console_mem_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f64_mul.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f64_mulAdd.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f64_rem.c
 [ nvidia            ]  CC           generated/g_context_dma_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f64_roundToInt.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f64_sqrt.c
 [ nvidia            ]  CC           generated/g_crashcat_engine_nvoc.c
 [ nvidia            ]  CC           generated/g_crashcat_queue_nvoc.c
 [ nvidia            ]  CC           generated/g_crashcat_report_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f64_sub.c
 [ nvidia            ]  CC           generated/g_crashcat_wayfinder_nvoc.c
 [ nvidia            ]  CC           generated/g_dbgbuffer_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f64_to_f32.c
 [ nvidia            ]  CC           generated/g_deferred_api_nvoc.c
 [ nvidia            ]  CC           generated/g_device_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f64_to_i32.c
 [ nvidia            ]  CC           generated/g_disp_capabilities_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f64_to_i32_r_minMag.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f64_to_i64.c
 [ nvidia            ]  CC           generated/g_disp_channel_nvoc.c
 [ nvidia            ]  CC           generated/g_disp_inst_mem_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f64_to_i64_r_minMag.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f64_to_ui32.c
 [ nvidia            ]  CC           generated/g_disp_objs_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f64_to_ui32_r_minMag.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f64_to_ui64.c
 [ nvidia            ]  CC           generated/g_disp_sf_user_nvoc.c
 [ nvidia            ]  CC           generated/g_dispsw_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/f64_to_ui64_r_minMag.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/i32_to_f32.c
 [ nvidia            ]  CC           generated/g_egm_mem_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/i32_to_f64.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/i64_to_f32.c
 [ nvidia            ]  CC           generated/g_eng_state_nvoc.c
 [ nvidia            ]  CC           generated/g_engines_pb.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/i64_to_f64.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/s_addMagsF32.c
 [ nvidia            ]  CC           generated/g_event_buffer_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/s_addMagsF64.c
 [ nvidia            ]  CC           generated/g_event_nvoc.c
 [ nvidia            ]  CC           generated/g_fabric_nvoc.c
 [ nvidia            ]  CC           generated/g_fabric_vaspace_nvoc.c
 [ nvidia            ]  CC           generated/g_fbsr_nvoc.c
 [ nvidia            ]  CC           generated/g_fla_mem_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/s_approxRecipSqrt32_1.c
 [ nvidia            ]  CC           generated/g_fm_session_api_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/s_approxRecipSqrt_1Ks.c
 [ nvidia            ]  CC           generated/g_generic_engine_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/s_countLeadingZeros64.c
 [ nvidia            ]  CC           generated/g_gpu_access_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/s_countLeadingZeros8.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/s_mul64To128.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/s_mulAddF32.c
 [ nvidia            ]  CC           generated/g_gpu_acct_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/s_mulAddF64.c
 [ nvidia            ]  CC           generated/g_gpu_boost_mgr_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/s_normRoundPackToF32.c
 [ nvidia            ]  CC           generated/g_gpu_class_list.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/s_normRoundPackToF64.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/s_normSubnormalF16Sig.c
 [ nvidia            ]  CC           generated/g_gpu_db_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/s_normSubnormalF32Sig.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/s_normSubnormalF64Sig.c
 [ nvidia            ]  CC           generated/g_gpu_group_nvoc.c
 [ nvidia            ]  CC           generated/g_gpu_halspec_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/s_roundPackToF16.c
 [ nvidia            ]  CC           generated/g_gpu_instance_subscription_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/s_roundPackToF32.c
 [ nvidia            ]  CC           generated/g_gpu_mgmt_api_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/s_roundToI32.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/s_roundPackToF64.c
 [ nvidia            ]  CC           generated/g_gpu_mgr_nvoc.c
 [ nvidia            ]  CC           generated/g_gpu_nvoc.c
 [ nvidia            ]  CC           generated/g_gpu_resource_nvoc.c
 [ nvidia            ]  CC           generated/g_gpu_user_shared_data_nvoc.c
 [ nvidia            ]  CC           generated/g_gpu_vaspace_nvoc.c
 [ nvidia            ]  CC           generated/g_gr_pb.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/s_roundToI64.c
 [ nvidia            ]  CC           generated/g_gsync_api_nvoc.c
 [ nvidia            ]  CC           generated/g_gsync_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/s_roundToUI32.c
 [ nvidia            ]  CC           generated/g_hal_mgr_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/s_roundToUI64.c
 [ nvidia            ]  CC           generated/g_hal_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/s_subMagsF32.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/s_shiftRightJam128.c
 [ nvidia            ]  CC           generated/g_hda_codec_api_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/s_subMagsF64.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/softfloat_state.c
 [ nvidia            ]  CC           generated/g_heap_nvoc.c
 [ nvidia            ]  CC           generated/g_host_eng_nvoc.c
 [ nvidia            ]  CC           generated/g_hw_resources_nvoc.c
 [ nvidia            ]  CC           generated/g_hypervisor_nvoc.c
 [ nvidia            ]  CC           generated/g_i2c_api_nvoc.c
 [ nvidia            ]  CC           generated/g_imex_session_api_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/ui32_to_f32.c
 [ nvidia            ]  CC           generated/g_intr_nvoc.c
 [ nvidia            ]  CC           generated/g_intr_service_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/ui32_to_f64.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/ui64_to_f32.c
 [ nvidia            ]  CC           generated/g_io_vaspace_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/softfloat/source/ui64_to_f64.c
 [ nvidia-modeset    ]  CC           ../common/modeset/hdmipacket/nvhdmipkt.c
 [ nvidia-modeset    ]  CC           ../common/modeset/hdmipacket/nvhdmipkt_0073.c
 [ nvidia            ]  CC           generated/g_ioaccess_nvoc.c
 [ nvidia            ]  CC           generated/g_journal_nvoc.c
 [ nvidia            ]  CC           generated/g_journal_pb.c
 [ nvidia-modeset    ]  CC           ../common/modeset/hdmipacket/nvhdmipkt_9171.c
 [ nvidia-modeset    ]  CC           ../common/modeset/hdmipacket/nvhdmipkt_9271.c
 [ nvidia            ]  CC           generated/g_kern_bus_nvoc.c
 [ nvidia            ]  CC           generated/g_kern_disp_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/modeset/hdmipacket/nvhdmipkt_9471.c
 [ nvidia-modeset    ]  CC           ../common/modeset/hdmipacket/nvhdmipkt_9571.c
 [ nvidia-modeset    ]  CC           ../common/modeset/hdmipacket/nvhdmipkt_C371.c
 [ nvidia            ]  CC           generated/g_kern_fsp_nvoc.c
 [ nvidia            ]  CC           generated/g_kern_gmmu_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/modeset/hdmipacket/nvhdmipkt_C671.c
 [ nvidia            ]  CC           generated/g_kern_hwpm_common_defs_nvoc.c
 [ nvidia            ]  CC           generated/g_kern_hwpm_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/modeset/hdmipacket/nvhdmipkt_C771.c
 [ nvidia            ]  CC           generated/g_kern_hwpm_power_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/modeset/hdmipacket/nvhdmipkt_C871.c
 [ nvidia-modeset    ]  CC           ../common/modeset/hdmipacket/nvhdmipkt_C971.c
 [ nvidia            ]  CC           generated/g_kern_perf_nvoc.c
 [ nvidia            ]  CC           generated/g_kern_mem_sys_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/modeset/hdmipacket/nvhdmipkt_CA71.c
 [ nvidia            ]  CC           generated/g_kern_perfbuffer_nvoc.c
 [ nvidia            ]  CC           generated/g_kernel_bif_nvoc.c
 [ nvidia            ]  CC           generated/g_kern_pmu_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/modeset/timing/nvt_cvt.c
 [ nvidia            ]  CC           generated/g_kernel_ccu_api_nvoc.c
 [ nvidia            ]  CC           generated/g_kernel_ccu_nvoc.c
 [ nvidia            ]  CC           generated/g_kernel_ce_context_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/modeset/timing/nvt_displayid20.c
 [ nvidia            ]  CC           generated/g_kernel_ce_nvoc.c
 [ nvidia            ]  CC           generated/g_kernel_channel_group_api_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/modeset/timing/nvt_dmt.c
 [ nvidia            ]  CC           generated/g_kernel_channel_group_nvoc.c
 [ nvidia            ]  CC           generated/g_kernel_channel_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/modeset/timing/nvt_dsc_pps.c
 [ nvidia            ]  CC           generated/g_kernel_crashcat_engine_nvoc.c
 [ nvidia            ]  CC           generated/g_kernel_ctxshare_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/modeset/timing/nvt_edid.c
 [ nvidia            ]  CC           generated/g_kernel_falcon_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/modeset/timing/nvt_edidext_861.c
 [ nvidia            ]  CC           generated/g_kernel_fifo_nvoc.c
 [ nvidia            ]  CC           generated/g_kernel_graphics_context_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/modeset/timing/nvt_edidext_displayid.c
 [ nvidia            ]  CC           generated/g_kernel_graphics_manager_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/modeset/timing/nvt_edidext_displayid20.c
 [ nvidia-modeset    ]  CC           ../common/modeset/timing/nvt_gtf.c
 [ nvidia-modeset    ]  CC           ../common/modeset/timing/nvt_ovt.c
 [ nvidia-modeset    ]  CC           ../common/modeset/timing/nvt_tv.c
 [ nvidia-modeset    ]  CC           ../common/modeset/timing/nvt_util.c
 [ nvidia-modeset    ]  CC           ../common/unix/common/utils/nv_memory_tracker.c
 [ nvidia            ]  CC           generated/g_kernel_graphics_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/unix/common/utils/nv_mode_timings_utils.c
 [ nvidia-modeset    ]  CC           ../common/unix/common/utils/nv_smg.c
 [ nvidia            ]  CC           generated/g_kernel_graphics_object_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/unix/common/utils/nv_vasprintf.c
 [ nvidia            ]  CC           generated/g_kernel_gsp_nvoc.c
 [ nvidia            ]  CC           generated/g_kernel_gsplite_nvoc.c
 [ nvidia            ]  CC           generated/g_kernel_head_nvoc.c
 [ nvidia            ]  CC           generated/g_kernel_hostvgpudeviceapi_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/unix/common/utils/unix_rm_handle.c
 [ nvidia            ]  CC           generated/g_kernel_ioctrl_nvoc.c
 [ nvidia            ]  CC           generated/g_kernel_mc_nvoc.c
 [ nvidia            ]  CC           generated/g_kernel_mig_manager_nvoc.c
 [ nvidia            ]  CC           generated/g_kernel_nvdec_ctx_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/unix/nvidia-3d/src/nvidia-3d-core.c
 [ nvidia            ]  CC           generated/g_kernel_nvenc_ctx_nvoc.c
 [ nvidia            ]  CC           generated/g_kernel_nvjpg_ctx_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/unix/nvidia-3d/src/nvidia-3d-fermi.c
 [ nvidia-modeset    ]  CC           lib/nvkms-format.c
 [ nvidia-modeset    ]  CC           ../common/unix/nvidia-3d/src/nvidia-3d-hopper.c
 [ nvidia-modeset    ]  CC           ../common/unix/nvidia-3d/src/nvidia-3d-init.c
 [ nvidia-modeset    ]  CC           ../common/unix/nvidia-3d/src/nvidia-3d-kepler.c
 [ nvidia-modeset    ]  CC           ../common/unix/nvidia-3d/src/nvidia-3d-maxwell.c
 [ nvidia            ]  CC           generated/g_kernel_nvlink_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/unix/nvidia-3d/src/nvidia-3d-pascal.c
 [ nvidia-modeset    ]  CC           ../common/unix/nvidia-3d/src/nvidia-3d-surface.c
 [ nvidia-modeset    ]  CC           ../common/unix/nvidia-3d/src/nvidia-3d-turing.c
 [ nvidia-modeset    ]  CC           ../common/unix/nvidia-3d/src/nvidia-3d-vertex-arrays.c
 [ nvidia-modeset    ]  CC           ../common/unix/nvidia-3d/src/nvidia-3d-volta.c
 [ nvidia-modeset    ]  CC           ../common/unix/nvidia-push/src/nvidia-push-init.c
 [ nvidia-modeset    ]  CC           ../common/unix/nvidia-push/src/nvidia-push.c
 [ nvidia-modeset    ]  CC           kapi/src/nvkms-kapi-notifiers.c
 [ nvidia-modeset    ]  CC           kapi/src/nvkms-kapi-sync.c
 [ nvidia            ]  CC           generated/g_kernel_ofa_ctx_nvoc.c
 [ nvidia-modeset    ]  CC           kapi/src/nvkms-kapi.c
 [ nvidia            ]  CC           generated/g_kernel_rc_nvoc.c
 [ nvidia-modeset    ]  CC           lib/nvkms-sync.c
 [ nvidia            ]  CC           generated/g_kernel_sec2_nvoc.c
 [ nvidia            ]  CC           generated/g_kernel_sm_debugger_session_nvoc.c
 [ nvidia-modeset    ]  CC           src/g_nvkms-evo-states.c
 [ nvidia            ]  CC           generated/g_kernel_vgpu_mgr_nvoc.c
 [ nvidia            ]  CC           generated/g_kernel_video_engine_nvoc.c
 [ nvidia-modeset    ]  CC           src/nvkms-3dvision.c
 [ nvidia            ]  CC           generated/g_lock_stress_nvoc.c
 [ nvidia            ]  CC           generated/g_mem_export_nvoc.c
 [ nvidia            ]  CC           generated/g_mem_fabric_import_ref_nvoc.c
 [ nvidia            ]  CC           generated/g_mem_fabric_import_v2_nvoc.c
 [ nvidia            ]  CC           generated/g_mem_fabric_nvoc.c
 [ nvidia            ]  CC           generated/g_mem_list_nvoc.c
 [ nvidia            ]  CC           generated/g_mem_mapper_nvoc.c
 [ nvidia-modeset    ]  CC           src/nvkms-attributes.c
 [ nvidia            ]  CC           generated/g_mem_mgr_nvoc.c
 [ nvidia-modeset    ]  CC           src/nvkms-conf.c
 [ nvidia-modeset    ]  CC           src/nvkms-console-restore.c
 [ nvidia-modeset    ]  CC           src/nvkms-ctxdma.c
 [ nvidia            ]  CC           generated/g_mem_multicast_fabric_nvoc.c
 [ nvidia            ]  CC           generated/g_mem_nvoc.c
 [ nvidia-modeset    ]  CC           src/nvkms-cursor.c
 [ nvidia-modeset    ]  CC           src/nvkms-cursor2.c
 [ nvidia-modeset    ]  CC           src/nvkms-cursor3.c
 [ nvidia            ]  CC           generated/g_mig_config_session_nvoc.c
 [ nvidia-modeset    ]  CC           src/nvkms-difr.c
 [ nvidia-modeset    ]  CC           src/nvkms-dma.c
 [ nvidia-modeset    ]  CC           src/nvkms-dpy-override.c
 [ nvidia-modeset    ]  CC           src/nvkms-dpy.c
 [ nvidia            ]  CC           generated/g_mig_monitor_session_nvoc.c
 [ nvidia            ]  CC           generated/g_mmu_fault_buffer_nvoc.c
 [ nvidia            ]  CC           generated/g_mps_api_nvoc.c
 [ nvidia-modeset    ]  CC           src/nvkms-event.c
 [ nvidia-modeset    ]  CC           src/nvkms-evo.c
 [ nvidia            ]  CC           generated/g_no_device_mem_nvoc.c
 [ nvidia            ]  CC           generated/g_nv_debug_dump_nvoc.c
 [ nvidia-modeset    ]  CC           src/nvkms-evo1.c
 [ nvidia-modeset    ]  CC           src/nvkms-evo2.c
 [ nvidia-modeset    ]  CC           src/nvkms-evo3.c
 [ nvidia-modeset    ]  CC           src/nvkms-evo4.c
 [ nvidia-modeset    ]  CC           src/nvkms-flip.c
 [ nvidia-modeset    ]  CC           src/nvkms-framelock.c
 [ nvidia            ]  CC           generated/g_nvdebug_pb.c
 [ nvidia-modeset    ]  CC           src/nvkms-hal.c
 [ nvidia            ]  CC           generated/g_nvencsession_nvoc.c
 [ nvidia-modeset    ]  CC           src/nvkms-hdmi.c
 [ nvidia            ]  CC           generated/g_nvfbc_session_nvoc.c
 [ nvidia            ]  CC           generated/g_object_nvoc.c
 [ nvidia            ]  CC           generated/g_objsweng_nvoc.c
 [ nvidia-modeset    ]  CC           src/nvkms-headsurface-3d.c
 [ nvidia            ]  CC           generated/g_objtmr_nvoc.c
 [ nvidia-modeset    ]  CC           src/nvkms-headsurface-config.c
 [ nvidia            ]  CC           generated/g_os_desc_mem_nvoc.c
 [ nvidia-modeset    ]  CC           src/nvkms-headsurface-ioctl.c
 [ nvidia            ]  CC           generated/g_os_nvoc.c
 [ nvidia            ]  CC           generated/g_p2p_api_nvoc.c
 [ nvidia            ]  CC           generated/g_phys_mem_nvoc.c
 [ nvidia-modeset    ]  CC           src/nvkms-headsurface-matrix.c
 [ nvidia            ]  CC           generated/g_platform_nvoc.c
 [ nvidia-modeset    ]  CC           src/nvkms-headsurface-swapgroup.c
 [ nvidia-modeset    ]  CC           src/nvkms-headsurface.c
 [ nvidia            ]  CC           generated/g_platform_request_handler_nvoc.c
 [ nvidia-modeset    ]  CC           src/nvkms-hw-flip.c
 [ nvidia            ]  CC           generated/g_prereq_tracker_nvoc.c
 [ nvidia            ]  CC           generated/g_profiler_v1_nvoc.c
 [ nvidia            ]  CC           generated/g_profiler_v2_nvoc.c
 [ nvidia            ]  CC           generated/g_rc_pb.c
 [ nvidia-modeset    ]  CC           src/nvkms-hw-states.c
 [ nvidia-modeset    ]  CC           src/nvkms-lut.c
 [ nvidia-modeset    ]  CC           src/nvkms-modepool.c
 [ nvidia            ]  CC           generated/g_ref_count_nvoc.c
 [ nvidia            ]  CC           generated/g_reg_mem_nvoc.c
 [ nvidia            ]  CC           generated/g_regs_pb.c
 [ nvidia            ]  CC           generated/g_resource_nvoc.c
 [ nvidia            ]  CC           generated/g_rg_line_callback_nvoc.c
 [ nvidia-modeset    ]  CC           src/nvkms-modeset.c
 [ nvidia-modeset    ]  CC           src/nvkms-pow.c
 [ nvidia-modeset    ]  CC           src/nvkms-prealloc.c
 [ nvidia-modeset    ]  CC           src/nvkms-push.c
 [ nvidia            ]  CC           generated/g_rmconfig_util.c
 [ nvidia-modeset    ]  CC           src/nvkms-rm.c
 [ nvidia            ]  CC           generated/g_rpc_iom.c
 [ nvidia            ]  CC           generated/g_rpcstructurecopy_iom.c
 [ nvidia-modeset    ]  CC           src/nvkms-rmapi-dgpu.c
 [ nvidia            ]  CC           generated/g_rs_client_nvoc.c
 [ nvidia            ]  CC           generated/g_rs_resource_nvoc.c
 [ nvidia            ]  CC           generated/g_rs_server_nvoc.c
 [ nvidia            ]  CC           generated/g_sec2_context_nvoc.c
 [ nvidia-modeset    ]  CC           src/nvkms-stereo.c
 [ nvidia-modeset    ]  CC           src/nvkms-surface.c
 [ nvidia-modeset    ]  CC           src/nvkms-utils-flip.c
 [ nvidia-modeset    ]  CC           src/nvkms-utils.c
 [ nvidia            ]  CC           generated/g_sec2_utils_nvoc.c
 [ nvidia            ]  CC           generated/g_sem_surf_nvoc.c
 [ nvidia-modeset    ]  CC           src/nvkms-vblank-sem-control.c
 [ nvidia            ]  CC           generated/g_spdm_nvoc.c
 [ nvidia            ]  CC           generated/g_standard_mem_nvoc.c
 [ nvidia-modeset    ]  CC           src/nvkms-vrr.c
 [ nvidia            ]  CC           generated/g_subdevice_diag_nvoc.c
 [ nvidia-modeset    ]  CC           src/nvkms.c
 [ nvidia-modeset    ]  CC           ../common/unix/xzminidec/src/xz_dec_bcj.c
 [ nvidia-modeset    ]  CC           ../common/unix/xzminidec/src/xz_crc32.c
 [ nvidia            ]  CC           generated/g_subdevice_nvoc.c
 [ nvidia            ]  CC           generated/g_sw_test_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/unix/xzminidec/src/xz_dec_lzma2.c
 [ nvidia            ]  CC           generated/g_swintr_nvoc.c
 [ nvidia-modeset    ]  CC           ../common/unix/xzminidec/src/xz_dec_stream.c
 [ nvidia            ]  CC           generated/g_syncgpuboost_nvoc.c
 [ nvidia            ]  CC           generated/g_syncpoint_mem_nvoc.c
 [ nvidia            ]  CC           generated/g_system_mem_nvoc.c
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_auxretry.cpp
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_bitstream.cpp
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_configcaps.cpp
 [ nvidia            ]  CC           generated/g_system_nvoc.c
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_buffer.cpp
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_configcaps2x.cpp
 [ nvidia            ]  CC           generated/g_third_party_p2p_nvoc.c
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_connectorimpl.cpp
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_connectorimpl2x.cpp
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_crc.cpp
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_deviceimpl.cpp
 [ nvidia            ]  CC           generated/g_timed_sema_nvoc.c
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_discovery.cpp
 [ nvidia            ]  CC           generated/g_tmr_nvoc.c
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_edid.cpp
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_evoadapter.cpp
 [ nvidia            ]  CC           generated/g_traceable_nvoc.c
 [ nvidia            ]  CC           generated/g_usermode_api_nvoc.c
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_evoadapter2x.cpp
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_groupimpl.cpp
 [ nvidia            ]  CC           generated/g_uvm_channel_retainer_nvoc.c
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_guid.cpp
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_linkconfig.cpp
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_list.cpp
 [ nvidia            ]  CC           generated/g_uvm_nvoc.c
 [ nvidia            ]  CC           generated/g_uvm_sw_nvoc.c
 [ nvidia            ]  CC           generated/g_vaspace_nvoc.c
 [ nvidia            ]  CC           generated/g_vaspace_api_nvoc.c
 [ nvidia            ]  CC           generated/g_vblank_callback_nvoc.c
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_merger.cpp
 [ nvidia            ]  CC           generated/g_vgpuapi_nvoc.c
 [ nvidia            ]  CC           generated/g_vgpuconfigapi_nvoc.c
 [ nvidia            ]  CC           generated/g_video_mem_nvoc.c
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_messagecodings.cpp
 [ nvidia            ]  CC           generated/g_vidmem_access_bit_buffer_nvoc.c
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_messageheader.cpp
 [ nvidia            ]  CC           generated/g_virt_mem_allocator_nvoc.c
 [ nvidia            ]  CC           generated/g_virt_mem_mgr_nvoc.c
 [ nvidia            ]  CC           generated/g_virt_mem_range_nvoc.c
 [ nvidia            ]  CC           generated/g_virtual_mem_nvoc.c
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_messages.cpp
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_mst_edid.cpp
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_splitter.cpp
 [ nvidia            ]  CC           generated/g_zbc_api_nvoc.c
 [ nvidia            ]  CC           ../common/shared/msgq/msgq.c
 [ nvidia            ]  CC           ../common/shared/nvstatus/nvstatus.c
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_sst_edid.cpp
 [ nvidia            ]  CC           ../common/src/nvSha256.c
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_timer.cpp
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_vrr.cpp
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_wardatabase.cpp
 [ nvidia            ]  CC           ../common/nvlink/kernel/nvlink/core/nvlink_conn_mgmt.c
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dp_watermark.cpp
 [ nvidia-modeset    ]  CXX          src/dp/nvdp-connector-event-sink.cpp
 [ nvidia-modeset    ]  CXX          ../common/displayport/src/dptestutil/dp_testmessage.cpp
 [ nvidia            ]  CC           ../common/nvlink/kernel/nvlink/core/nvlink_discovery.c
 [ nvidia-modeset    ]  CXX          src/dp/nvdp-device.cpp
 [ nvidia-modeset    ]  CXX          src/dp/nvdp-connector.cpp
 [ nvidia            ]  CC           ../common/nvlink/kernel/nvlink/core/nvlink_initialize.c
 [ nvidia-modeset    ]  CXX          src/dp/nvdp-evo-interface.cpp
 [ nvidia-modeset    ]  CXX          src/dp/nvdp-timer.cpp
 [ nvidia-modeset    ]  CXX          src/dp/nvdp-host.cpp
 [ nvidia            ]  CC           ../common/nvlink/kernel/nvlink/core/nvlink_ioctl.c
 [ nvidia            ]  CC           ../common/nvlink/kernel/nvlink/core/nvlink_link_mgmt.c
 [ nvidia-modeset    ]  LD           _out/Linux_x86_64/maxwell_shaders.xz.o
 [ nvidia-modeset    ]  LD           _out/Linux_x86_64/pascal_shaders.xz.o
 [ nvidia-modeset    ]  OBJCOPY      _out/Linux_x86_64/maxwell_shaders.xz.o
 [ nvidia-modeset    ]  LD           _out/Linux_x86_64/volta_shaders.xz.o
 [ nvidia            ]  CC           ../common/nvlink/kernel/nvlink/core/nvlink_logger.c
 [ nvidia            ]  CC           ../common/nvlink/kernel/nvlink/core/nvlink_shutdown.c
 [ nvidia-modeset    ]  OBJCOPY      _out/Linux_x86_64/pascal_shaders.xz.o
 [ nvidia-modeset    ]  OBJCOPY      _out/Linux_x86_64/volta_shaders.xz.o
 [ nvidia-modeset    ]  LD           _out/Linux_x86_64/turing_shaders.xz.o
 [ nvidia-modeset    ]  LD           _out/Linux_x86_64/ampere_shaders.xz.o
 [ nvidia-modeset    ]  LD           _out/Linux_x86_64/hopper_shaders.xz.o
 [ nvidia-modeset    ]  OBJCOPY      _out/Linux_x86_64/turing_shaders.xz.o
 [ nvidia            ]  CC           ../common/nvlink/kernel/nvlink/core/nvlink_training.c
 [ nvidia            ]  CC           ../common/nvlink/kernel/nvlink/interface/nvlink_ioctl_entry.c
 [ nvidia-modeset    ]  OBJCOPY      _out/Linux_x86_64/ampere_shaders.xz.o
 [ nvidia-modeset    ]  LD           _out/Linux_x86_64/blackwell_shaders.xz.o
 [ nvidia-modeset    ]  OBJCOPY      _out/Linux_x86_64/hopper_shaders.xz.o
 [ nvidia            ]  CC           ../common/nvlink/kernel/nvlink/interface/nvlink_kern_device_mgmt_entry.c
 [ nvidia-modeset    ]  LD           _out/Linux_x86_64/gb20x_shaders.xz.o
 [ nvidia            ]  CC           ../common/nvlink/kernel/nvlink/interface/nvlink_kern_discovery_entry.c
 [ nvidia            ]  CC           ../common/nvlink/kernel/nvlink/interface/nvlink_kern_initialize_entry.c
 [ nvidia            ]  CC           ../common/nvlink/kernel/nvlink/interface/nvlink_kern_link_mgmt_entry.c
 [ nvidia-modeset    ]  OBJCOPY      _out/Linux_x86_64/gb20x_shaders.xz.o
 [ nvidia-modeset    ]  OBJCOPY      _out/Linux_x86_64/blackwell_shaders.xz.o
 [ nvidia            ]  CC           ../common/nvlink/kernel/nvlink/interface/nvlink_kern_registration_entry.c
 [ nvidia            ]  CC           ../common/nvlink/kernel/nvlink/interface/nvlink_kern_shutdown_entry.c
 [ nvidia            ]  CC           ../common/nvlink/kernel/nvlink/interface/nvlink_kern_training_entry.c
 [ nvidia            ]  CC           ../common/nvlink/kernel/nvlink/nvlink_lib_mgmt.c
 [ nvidia            ]  CC           ../common/nvlink/kernel/nvlink/nvlink_lock.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/bios_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/cci/cables/cci_common.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/cci/cables/cci_copper.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/cci/cables/cci_direct.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/cci/cables/cci_error.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/cci/cables/cci_optical.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/cci/cci_cdb_async_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/cci/cci_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/error_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/flcn/flcn_call_hal_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/flcn/flcn_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/flcn/flcnable_call_hal_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/flcn/flcnable_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/flcn/flcndmem_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/flcn/flcnqueue_dmem_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/flcn/flcnqueue_fb_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/flcn/flcnqueue_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/flcn/flcnqueuerd_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/flcn/flcnrtosdebug_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/flcn/v03/flcn0300_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/flcn/v04/flcn0400_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/flcn/v05/flcn0501_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/flcn/v06/flcn0600_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/fsprpc_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/inforom/ifrbbx_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/inforom/ifrecc_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/inforom/ifrnvlink_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/inforom/ifroms_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/inforom/ifrro_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/inforom/inforom_nvl_v3_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/inforom/inforom_nvl_v4_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/inforom/inforom_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/ipmi/fru_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/lr10/cci_lr10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/lr10/discovery_lr10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/lr10/clock_lr10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/lr10/flcn_lr10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/lr10/inforom_lr10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/lr10/link_lr10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/lr10/intr_lr10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/lr10/lr10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/lr10/minion_lr10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/lr10/pmgr_lr10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/lr10/smbpbi_lr10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/lr10/soe_lr10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/lr10/therm_lr10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/ls10/cci_ls10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/ls10/clock_ls10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/ls10/discovery_ls10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/ls10/flcn_ls10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/ls10/fsprpc_ls10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/ls10/heartbeat_ls10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/ls10/inforom_ls10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/ls10/intr_ls10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/ls10/link_ls10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/ls10/minion_ls10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/ls10/ls10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/ls10/multicast_ls10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/ls10/pmgr_ls10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/ls10/smbpbi_ls10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/ls10/soe_ls10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/ls10/therm_ls10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/ls10/sugen_ls10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/ls10/tnvl_ls10.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/pmgr_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/rom_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/smbpbi_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/soe/soe_call_hal_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/soe/soe_nvswitch.c
 [ nvidia            ]  CC           ../common/nvswitch/kernel/spi_nvswitch.c
 [ nvidia            ]  CC           arch/nvalloc/unix/src/asm/x86/nv_cpuid.c
 [ nvidia            ]  CC           arch/nvalloc/unix/src/asm/x86/nv_rdcr.c
 [ nvidia            ]  CC           arch/nvalloc/unix/src/escape.c
 [ nvidia            ]  CC           arch/nvalloc/unix/src/dynamic-power.c
 [ nvidia            ]  CC           arch/nvalloc/unix/src/exports-stubs.c
 [ nvidia            ]  CC           arch/nvalloc/unix/src/os-hypervisor.c
 [ nvidia            ]  CC           arch/nvalloc/unix/src/gcc_helper.c
 [ nvidia            ]  CC           arch/nvalloc/unix/src/os.c
 [ nvidia            ]  CC           arch/nvalloc/unix/src/osapi.c
 [ nvidia            ]  CC           arch/nvalloc/unix/src/osinit.c
 [ nvidia            ]  CC           arch/nvalloc/unix/src/osmemdesc.c
 [ nvidia            ]  CC           arch/nvalloc/unix/src/osnvlink.c
 [ nvidia            ]  CC           arch/nvalloc/unix/src/osunix.c
 [ nvidia            ]  CC           arch/nvalloc/unix/src/rm-gpu-ops.c
 [ nvidia            ]  CC           arch/nvalloc/unix/src/rmobjexportimport.c
 [ nvidia            ]  CC           arch/nvalloc/unix/src/registry.c
 [ nvidia            ]  CC           arch/nvalloc/unix/src/subdevice_ctrl_os_unix.c
 [ nvidia            ]  CC           arch/nvalloc/unix/src/unix_console.c
 [ nvidia            ]  CC           arch/nvalloc/unix/src/unix_intr.c
 [ nvidia            ]  CC           arch/nvalloc/unix/src/vbioscall.c
 [ nvidia            ]  CC           arch/nvalloc/unix/x86emu/debug.c
 [ nvidia            ]  CC           arch/nvalloc/unix/x86emu/decode.c
 [ nvidia            ]  CC           arch/nvalloc/unix/x86emu/fpu.c
 [ nvidia            ]  CC           arch/nvalloc/unix/x86emu/ops.c
 [ nvidia            ]  CC           arch/nvalloc/unix/x86emu/ops2.c
 [ nvidia            ]  CC           arch/nvalloc/unix/x86emu/prim_ops.c
 [ nvidia            ]  CC           arch/nvalloc/unix/x86emu/sys.c
 [ nvidia            ]  CC           interface/deprecated/rmapi_deprecated_allocmemory.c
 [ nvidia            ]  CC           interface/deprecated/rmapi_deprecated_control.c
 [ nvidia            ]  CC           interface/deprecated/rmapi_deprecated_misc.c
 [ nvidia            ]  CC           interface/deprecated/rmapi_deprecated_utils.c
 [ nvidia            ]  CC           interface/deprecated/rmapi_deprecated_vidheapctrl.c
 [ nvidia            ]  CC           interface/deprecated/rmapi_gss_legacy_control.c
 [ nvidia            ]  CC           interface/gsp_abi_check.c
 [ nvidia            ]  CC           interface/rmapi/src/g_finn_rm_api.c
 [ nvidia            ]  CC           src/kernel/compute/fabric.c
 [ nvidia            ]  CC           src/kernel/compute/fm_session_api.c
 [ nvidia            ]  CC           src/kernel/compute/mps_api.c
 [ nvidia            ]  CC           src/kernel/compute/imex_session_api.c
 [ nvidia            ]  CC           src/kernel/core/bin_data.c
 [ nvidia            ]  CC           src/kernel/core/hal/hal.c
 [ nvidia            ]  CC           src/kernel/core/hal/hals_all.c
 [ nvidia            ]  CC           src/kernel/core/hal/hals_stub.c
 [ nvidia            ]  CC           src/kernel/core/hal/info_block.c
 [ nvidia            ]  CC           src/kernel/core/hal_mgr.c
 [ nvidia            ]  CC           src/kernel/core/locks.c
 [ nvidia            ]  CC           src/kernel/core/locks_common.c
 [ nvidia            ]  CC           src/kernel/core/thread_state.c
 [ nvidia            ]  CC           src/kernel/core/system.c
 [ nvidia            ]  CC           src/kernel/diagnostics/code_coverage_mgr.c
 [ nvidia            ]  CC           src/kernel/diagnostics/gpu_acct.c
 [ nvidia            ]  CC           src/kernel/diagnostics/journal.c
 [ nvidia            ]  CC           src/kernel/diagnostics/nv_debug_dump.c
 [ nvidia            ]  CC           src/kernel/diagnostics/nvlog.c
 [ nvidia            ]  CC           src/kernel/diagnostics/profiler.c
 [ nvidia            ]  CC           src/kernel/diagnostics/nvlog_printf.c
 [ nvidia            ]  CC           src/kernel/disp/nvfbc_session.c
 [ nvidia            ]  CC           src/kernel/diagnostics/ucode_coverage_ctrl.c
 [ nvidia            ]  CC           src/kernel/disp/disp_sw.c
 [ nvidia            ]  CC           src/kernel/gpu/arch/ada/kern_gpu_ad102.c
 [ nvidia            ]  CC           src/kernel/gpu/arch/ampere/kern_gpu_error_cont_ga100.c
 [ nvidia            ]  CC           src/kernel/gpu/arch/ampere/kern_gpu_ga100.c
 [ nvidia            ]  CC           src/kernel/gpu/arch/blackwell/kern_gpu_error_cont_gb100.c
 [ nvidia            ]  CC           src/kernel/gpu/arch/blackwell/kern_gpu_gb100.c
 [ nvidia            ]  CC           src/kernel/gpu/arch/blackwell/kern_gpu_gb10b.c
 [ nvidia            ]  CC           src/kernel/gpu/arch/blackwell/kern_gpu_gb202.c
 [ nvidia            ]  CC           src/kernel/gpu/arch/hopper/kern_gpu_gh100.c
 [ nvidia            ]  CC           src/kernel/gpu/arch/maxwell/kern_gpu_gm107.c
 [ nvidia            ]  CC           src/kernel/gpu/arch/pascal/kern_gpu_gp100.c
 [ nvidia            ]  CC           src/kernel/gpu/arch/turing/kern_gpu_tu102.c
 [ nvidia            ]  CC           src/kernel/gpu/audio/hda_codec_api.c
 [ nvidia            ]  CC           src/kernel/gpu/bif/arch/ada/kernel_bif_ad102.c
 [ nvidia            ]  CC           src/kernel/gpu/bif/arch/ampere/kernel_bif_ga100.c
 [ nvidia            ]  CC           src/kernel/gpu/bif/arch/ampere/kernel_bif_ga102.c
 [ nvidia            ]  CC           src/kernel/gpu/bif/arch/blackwell/kernel_bif_gb100.c
 [ nvidia            ]  CC           src/kernel/gpu/bif/arch/blackwell/kernel_bif_gb10b.c
 [ nvidia            ]  CC           src/kernel/gpu/bif/arch/blackwell/kernel_bif_gb202.c
 [ nvidia            ]  CC           src/kernel/gpu/bif/arch/hopper/kernel_bif_gh100.c
 [ nvidia            ]  CC           src/kernel/gpu/bif/arch/maxwell/kernel_bif_gm200.c
 [ nvidia            ]  CC           src/kernel/gpu/bif/arch/maxwell/kernel_bif_gm107.c
 [ nvidia            ]  CC           src/kernel/gpu/bif/arch/pascal/kernel_bif_gp100.c
 [ nvidia            ]  CC           src/kernel/gpu/bif/arch/pascal/kernel_bif_gp10X.c
 [ nvidia            ]  CC           src/kernel/gpu/bif/arch/turing/kernel_bif_tu102.c
 [ nvidia            ]  CC           src/kernel/gpu/bif/arch/volta/kernel_bif_gv100.c
 [ nvidia            ]  CC           src/kernel/gpu/bif/arch/volta/kernel_bif_gv11b.c
 [ nvidia            ]  CC           src/kernel/gpu/bif/kernel_bif.c
 [ nvidia            ]  CC           src/kernel/gpu/bif/kernel_bif_vgpu.c
 [ nvidia            ]  CC           src/kernel/gpu/bus/arch/ampere/kern_bus_ga100.c
 [ nvidia            ]  CC           src/kernel/gpu/bus/arch/blackwell/kern_bus_gb100.c
 [ nvidia            ]  CC           src/kernel/gpu/bus/arch/blackwell/kern_bus_gb10b.c
 [ nvidia            ]  CC           src/kernel/gpu/bus/arch/blackwell/kern_bus_gb202.c
 [ nvidia            ]  CC           src/kernel/gpu/bus/arch/hopper/kern_bus_gh100.c
 [ nvidia            ]  CC           src/kernel/gpu/bus/arch/maxwell/kern_bus_gm107.c
 [ nvidia            ]  CC           src/kernel/gpu/bus/arch/maxwell/kern_bus_gm200.c
 [ nvidia            ]  CC           src/kernel/gpu/bus/arch/pascal/kern_bus_gp100.c
 [ nvidia            ]  CC           src/kernel/gpu/bus/arch/turing/kern_bus_tu102.c
 [ nvidia            ]  CC           src/kernel/gpu/bus/arch/volta/kern_bus_gv100.c
 [ nvidia            ]  CC           src/kernel/gpu/bus/kern_bus.c
 [ nvidia            ]  CC           src/kernel/gpu/bus/kern_bus_ctrl.c
 [ nvidia            ]  CC           src/kernel/gpu/bus/kern_bus_vgpu.c
 [ nvidia            ]  CC           src/kernel/gpu/bus/kern_bus_vbar2.c
 [ nvidia            ]  CC           src/kernel/gpu/bus/p2p.c
 [ nvidia            ]  CC           src/kernel/gpu/bus/p2p_api.c
 [ nvidia            ]  CC           src/kernel/gpu/bus/third_party_p2p.c
 [ nvidia            ]  CC           src/kernel/gpu/bus/third_party_p2p_ctrl.c
 [ nvidia            ]  CC           src/kernel/gpu/ccu/arch/blackwell/kernel_ccu_gb100.c
 [ nvidia            ]  CC           src/kernel/gpu/ccu/arch/hopper/kernel_ccu_gh100.c
 [ nvidia            ]  CC           src/kernel/gpu/ccu/kernel_ccu.c
 [ nvidia            ]  CC           src/kernel/gpu/ccu/kernel_ccu_api.c
 [ nvidia            ]  CC           src/kernel/gpu/ce/arch/ampere/kernel_ce_ga100.c
 [ nvidia            ]  CC           src/kernel/gpu/ce/arch/ampere/kernel_ce_ga102.c
 [ nvidia            ]  CC           src/kernel/gpu/ce/arch/blackwell/kernel_ce_gb100.c
 [ nvidia            ]  CC           src/kernel/gpu/ce/arch/blackwell/kernel_ce_gb10b.c
 [ nvidia            ]  CC           src/kernel/gpu/ce/arch/blackwell/kernel_ce_gb202.c
 [ nvidia            ]  CC           src/kernel/gpu/ce/arch/hopper/kernel_ce_gh100.c
 [ nvidia            ]  CC           src/kernel/gpu/ce/arch/pascal/kernel_ce_gp100.c
 [ nvidia            ]  CC           src/kernel/gpu/ce/arch/turing/kernel_ce_tu102.c
 [ nvidia            ]  CC           src/kernel/gpu/ce/arch/volta/kernel_ce_gv100.c
 [ nvidia            ]  CC           src/kernel/gpu/ce/kernel_ce.c
 [ nvidia            ]  CC           src/kernel/gpu/ce/kernel_ce_context.c
 [ nvidia            ]  CC           src/kernel/gpu/ce/kernel_ce_ctrl.c
 [ nvidia            ]  CC           src/kernel/gpu/ce/kernel_ce_shared.c
 [ nvidia            ]  CC           src/kernel/gpu/conf_compute/arch/blackwell/conf_compute_gb100.c
 [ nvidia            ]  CC           src/kernel/gpu/conf_compute/arch/blackwell/conf_compute_keystore_gb100.c
 [ nvidia            ]  CC           src/kernel/gpu/conf_compute/arch/hopper/conf_compute_gh100.c
 [ nvidia            ]  CC           src/kernel/gpu/conf_compute/arch/hopper/conf_compute_key_rotation_gh100.c
 [ nvidia            ]  CC           src/kernel/gpu/conf_compute/arch/hopper/conf_compute_keystore_gh100.c
 [ nvidia            ]  CC           src/kernel/gpu/conf_compute/ccsl.c
 [ nvidia            ]  CC           src/kernel/gpu/conf_compute/conf_compute.c
 [ nvidia            ]  CC           src/kernel/gpu/conf_compute/conf_compute_api.c
 [ nvidia            ]  CC           src/kernel/gpu/conf_compute/conf_compute_key_rotation.c
 [ nvidia            ]  CC           src/kernel/gpu/dbgbuffer.c
 [ nvidia            ]  CC           src/kernel/gpu/deferred_api.c
 [ nvidia            ]  CC           src/kernel/gpu/device.c
 [ nvidia            ]  CC           src/kernel/gpu/device_ctrl.c
 [ nvidia            ]  CC           src/kernel/gpu/device_share.c
 [ nvidia            ]  CC           src/kernel/gpu/disp/arch/v02/kern_disp_0207.c
 [ nvidia            ]  CC           src/kernel/gpu/disp/arch/v02/kern_disp_0204.c
 [ nvidia            ]  CC           src/kernel/gpu/disp/arch/v03/kern_disp_0300.c
 [ nvidia            ]  CC           src/kernel/gpu/disp/arch/v04/kern_disp_0400.c
 [ nvidia            ]  CC           src/kernel/gpu/disp/arch/v04/kern_disp_0401.c
 [ nvidia            ]  CC           src/kernel/gpu/disp/arch/v05/kern_disp_0501.c
 [ nvidia            ]  CC           src/kernel/gpu/disp/disp_capabilities.c
 [ nvidia            ]  CC           src/kernel/gpu/disp/disp_channel.c
 [ nvidia            ]  CC           src/kernel/gpu/disp/disp_common_ctrl_acpi.c
 [ nvidia            ]  CC           src/kernel/gpu/disp/disp_common_kern_ctrl_minimal.c
 [ nvidia            ]  CC           src/kernel/gpu/disp/disp_object_kern_ctrl_minimal.c
 [ nvidia            ]  CC           src/kernel/gpu/disp/disp_objs.c
 [ nvidia            ]  CC           src/kernel/gpu/disp/disp_sf_user.c
 [ nvidia            ]  CC           src/kernel/gpu/disp/head/arch/v04/kernel_head_0400.c
 [ nvidia            ]  CC           src/kernel/gpu/disp/head/arch/v05/kernel_head_0501.c
 [ nvidia            ]  CC           src/kernel/gpu/disp/head/kernel_head.c
 [ nvidia            ]  CC           src/kernel/gpu/disp/inst_mem/arch/v03/disp_inst_mem_0300.c
 [ nvidia            ]  CC           src/kernel/gpu/disp/kern_disp.c
 [ nvidia            ]  CC           src/kernel/gpu/disp/inst_mem/disp_inst_mem.c
 [ nvidia            ]  CC           src/kernel/gpu/disp/rg_line_callback/rg_line_callback.c
 [ nvidia            ]  CC           src/kernel/gpu/disp/vblank_callback/vblank.c
 [ nvidia            ]  CC           src/kernel/gpu/disp/vblank_callback/vblank_callback.c
 [ nvidia            ]  CC           src/kernel/gpu/eng_state.c
 [ nvidia            ]  CC           src/kernel/gpu/external_device/arch/blackwell/kern_gsync_gb100.c
 [ nvidia            ]  CC           src/kernel/gpu/external_device/arch/kepler/kern_external_device_gk104.c
 [ nvidia            ]  CC           src/kernel/gpu/external_device/arch/kepler/kern_gsync_p2060.c
 [ nvidia            ]  CC           src/kernel/gpu/external_device/arch/pascal/kern_gsync_p2061.c
 [ nvidia            ]  CC           src/kernel/gpu/external_device/gsync.c
 [ nvidia            ]  CC           src/kernel/gpu/external_device/gsync_api.c
 [ nvidia            ]  CC           src/kernel/gpu/external_device/kern_external_device.c
 [ nvidia            ]  CC           src/kernel/gpu/falcon/arch/ampere/kernel_falcon_ga100.c
 [ nvidia            ]  CC           src/kernel/gpu/falcon/arch/ampere/kernel_falcon_ga102.c
 [ nvidia            ]  CC           src/kernel/gpu/falcon/arch/blackwell/kernel_falcon_gb100.c
 [ nvidia            ]  CC           src/kernel/gpu/falcon/arch/turing/kernel_crashcat_engine_tu102.c
 [ nvidia            ]  CC           src/kernel/gpu/falcon/arch/turing/kernel_falcon_tu102.c
 [ nvidia            ]  CC           src/kernel/gpu/falcon/kernel_crashcat_engine.c
 [ nvidia            ]  CC           src/kernel/gpu/falcon/kernel_falcon.c
 [ nvidia            ]  CC           src/kernel/gpu/falcon/kernel_falcon_ctrl.c
 [ nvidia            ]  CC           src/kernel/gpu/fifo/arch/ada/kernel_fifo_ad102.c
 [ nvidia            ]  CC           src/kernel/gpu/fifo/arch/ampere/kernel_channel_ga100.c
 [ nvidia            ]  CC           src/kernel/gpu/fifo/arch/ampere/kernel_channel_ga10b.c
 [ nvidia            ]  CC           src/kernel/gpu/fifo/arch/ampere/kernel_fifo_ga100.c
 [ nvidia            ]  CC           src/kernel/gpu/fifo/arch/ampere/kernel_fifo_ga102.c
/nix/store/cfqbabpc7xwg8akbcchqbq3cai6qq2vs-bash-5.2p37/bin/bash: line 1: hostname: command not found
 [ nvidia            ]  CC           src/kernel/gpu/fifo/arch/blackwell/kernel_channel_gb10b.c
 [ nvidia-modeset    ]  CC           _out/Linux_x86_64/g_nvid_string.c
 [ nvidia            ]  CC           src/kernel/gpu/fifo/arch/blackwell/kernel_fifo_gb100.c
 [ nvidia            ]  CC           src/kernel/gpu/fifo/arch/blackwell/kernel_fifo_gb10b.c
 [ nvidia-modeset    ]  LD           _out/Linux_x86_64/nv-modeset-kernel.o
 [ nvidia            ]  CC           src/kernel/gpu/fifo/arch/blackwell/kernel_fifo_gb202.c
 [ nvidia            ]  CC           src/kernel/gpu/fifo/arch/hopper/kernel_channel_gh100.c
 [ nvidia            ]  CC           src/kernel/gpu/fifo/arch/hopper/kernel_fifo_gh100.c
 [ nvidia            ]  CC           src/kernel/gpu/fifo/arch/maxwell/kernel_channel_gm107.c
 [ nvidia            ]  CC           src/kernel/gpu/fifo/arch/maxwell/kernel_fifo_gm107.c
 [ nvidia            ]  CC           src/kernel/gpu/fifo/arch/maxwell/kernel_fifo_gm200.c
 [ nvidia            ]  CC           src/kernel/gpu/fifo/arch/pascal/kernel_fifo_gp102.c
 [ nvidia            ]  CC           src/kernel/gpu/fifo/arch/turing/kernel_fifo_tu102.c
 [ nvidia            ]  CC           src/kernel/gpu/fifo/arch/volta/kernel_channel_group_gv100.c
 [ nvidia            ]  CC           src/kernel/gpu/fifo/arch/volta/kernel_channel_gv100.c
 [ nvidia            ]  CC           src/kernel/gpu/fifo/arch/volta/kernel_fifo_gv100.c
 [ nvidia            ]  CC           src/kernel/gpu/fifo/channel_descendant.c
 [ nvidia            ]  CC           src/kernel/gpu/fifo/kernel_channel.c
 [ nvidia            ]  CC           src/kernel/gpu/fifo/kernel_channel_group.c
 [ nvidia            ]  CC           src/kernel/gpu/fifo/kernel_channel_group_api.c
 [ nvidia            ]  CC           src/kernel/gpu/fifo/kernel_ctxshare.c
make[1]: Leaving directory '/build/source/src/nvidia-modeset'
 [ nvidia            ]  CC           src/kernel/gpu/fifo/kernel_fifo.c
cd kernel-open/nvidia-modeset/ && ln -sf ../../src/nvidia-modeset/_out/Linux_x86_64/nv-modeset-kernel.o nv-modeset-kernel.o_binary
 [ nvidia            ]  CC           src/kernel/gpu/fifo/kernel_fifo_ctrl.c
 [ nvidia            ]  CC           src/kernel/gpu/fifo/kernel_fifo_init.c
 [ nvidia            ]  CC           src/kernel/gpu/fifo/kernel_idle_channels.c
 [ nvidia            ]  CC           src/kernel/gpu/fifo/usermode_api.c
 [ nvidia            ]  CC           src/kernel/gpu/fifo/uvm_channel_retainer.c
 [ nvidia            ]  CC           src/kernel/gpu/fsp/arch/blackwell/kern_fsp_gb100.c
 [ nvidia            ]  CC           src/kernel/gpu/fsp/arch/blackwell/kern_fsp_gb202.c
 [ nvidia            ]  CC           src/kernel/gpu/fsp/arch/hopper/kern_fsp_gh100.c
 [ nvidia            ]  CC           src/kernel/gpu/fsp/kern_fsp.c
 [ nvidia            ]  CC           src/kernel/gpu/gpu.c
 [ nvidia            ]  CC           src/kernel/gpu/gpu_access.c
 [ nvidia            ]  CC           src/kernel/gpu/gpu_device_mapping.c
 [ nvidia            ]  CC           src/kernel/gpu/gpu_engine_type.c
 [ nvidia            ]  CC           src/kernel/gpu/gpu_fabric_probe.c
 [ nvidia            ]  CC           src/kernel/gpu/gpu_gspclient.c
 [ nvidia            ]  CC           src/kernel/gpu/gpu_register_access_map.c
 [ nvidia            ]  CC           src/kernel/gpu/gpu_protobuf.c
 [ nvidia            ]  CC           src/kernel/gpu/gpu_registry.c
 [ nvidia            ]  CC           src/kernel/gpu/gpu_resource.c
 [ nvidia            ]  CC           src/kernel/gpu/gpu_resource_desc.c
 [ nvidia            ]  CC           src/kernel/gpu/gpu_rmapi.c
 [ nvidia            ]  CC           src/kernel/gpu/gpu_suspend.c
 [ nvidia            ]  CC           src/kernel/gpu/gpu_timeout.c
 [ nvidia            ]  CC           src/kernel/gpu/gpu_user_shared_data.c
 [ nvidia            ]  CC           src/kernel/gpu/gpu_uuid.c
 [ nvidia            ]  CC           src/kernel/gpu/gpu_vgpu.c
 [ nvidia            ]  CC           src/kernel/gpu/gpuvideo/videoeventlist.c
 [ nvidia            ]  CC           src/kernel/gpu/gr/arch/ampere/kgraphics_ga100.c
 [ nvidia            ]  CC           src/kernel/gpu/gr/arch/ampere/kgrmgr_ga100.c
 [ nvidia            ]  CC           src/kernel/gpu/gr/arch/blackwell/kgraphics_gb100.c
 [ nvidia            ]  CC           src/kernel/gpu/gr/arch/blackwell/kgrmgr_gb100.c
 [ nvidia            ]  CC           src/kernel/gpu/gr/arch/blackwell/kgrmgr_gb10b.c
 [ nvidia            ]  CC           src/kernel/gpu/gr/arch/maxwell/kgraphics_gm200.c
 [ nvidia            ]  CC           src/kernel/gpu/gr/arch/pascal/kgraphics_gp100.c
 [ nvidia            ]  CC           src/kernel/gpu/gr/arch/turing/kgraphics_tu102.c
 [ nvidia            ]  CC           src/kernel/gpu/gr/fecs_event_list.c
 [ nvidia            ]  CC           src/kernel/gpu/gr/kernel_graphics.c
 [ nvidia            ]  CC           src/kernel/gpu/gr/kernel_graphics_context.c
 [ nvidia            ]  CC           src/kernel/gpu/gr/kernel_graphics_manager.c
 [ nvidia            ]  CC           src/kernel/gpu/gr/kernel_graphics_object.c
 [ nvidia            ]  CC           src/kernel/gpu/gr/kernel_sm_debugger_session.c
 [ nvidia            ]  CC           src/kernel/gpu/gr/kernel_sm_debugger_session_ctrl.c
 [ nvidia            ]  CC           src/kernel/gpu/gsp/arch/ada/kernel_gsp_ad102.c
 [ nvidia            ]  CC           src/kernel/gpu/gsp/arch/ampere/kernel_gsp_falcon_ga102.c
 [ nvidia            ]  CC           src/kernel/gpu/gsp/arch/ampere/kernel_gsp_ga100.c
 [ nvidia            ]  CC           src/kernel/gpu/gsp/arch/ampere/kernel_gsp_ga102.c
 [ nvidia            ]  CC           src/kernel/gpu/gsp/arch/blackwell/kernel_gsp_ecc_gb100.c
 [ nvidia            ]  CC           src/kernel/gpu/gsp/arch/blackwell/kernel_gsp_gb100.c
 [ nvidia            ]  CC           src/kernel/gpu/gsp/arch/turing/kernel_gsp_booter_tu102.c
 [ nvidia            ]  CC           src/kernel/gpu/gsp/arch/hopper/kernel_gsp_gh100.c
 [ nvidia            ]  CC           src/kernel/gpu/gsp/arch/turing/kernel_gsp_falcon_tu102.c
 [ nvidia            ]  CC           src/kernel/gpu/gsp/arch/turing/kernel_gsp_frts_tu102.c
 [ nvidia            ]  CC           src/kernel/gpu/gsp/arch/turing/kernel_gsp_tu102.c
 [ nvidia            ]  CC           src/kernel/gpu/gsp/arch/turing/kernel_gsp_vbios_tu102.c
 [ nvidia            ]  CC           src/kernel/gpu/gsp/kernel_gsp.c
 [ nvidia            ]  CC           src/kernel/gpu/gsp/kernel_gsp_booter.c
 [ nvidia            ]  CC           src/kernel/gpu/gsp/kernel_gsp_fwsec.c
 [ nvidia            ]  CC           src/kernel/gpu/gsp/kernel_gsp_trace_rats.c
 [ nvidia            ]  CC           src/kernel/gpu/gsp/message_queue_cpu.c
 [ nvidia            ]  CC           src/kernel/gpu/gsplite/kernel_gsplite.c
 [ nvidia            ]  CC           src/kernel/gpu/host_eng/host_eng.c
 [ nvidia            ]  CC           src/kernel/gpu/hwpm/arch/blackwell/kern_hwpm_gb100.c
 [ nvidia            ]  CC           src/kernel/gpu/hwpm/arch/blackwell/kern_hwpm_gb10b.c
 [ nvidia            ]  CC           src/kernel/gpu/hwpm/arch/hopper/kern_hwpm_gh100.c
 [ nvidia            ]  CC           src/kernel/gpu/hwpm/arch/maxwell/kern_hwpm_gm107.c
 [ nvidia            ]  CC           src/kernel/gpu/hwpm/kern_hwpm.c
 [ nvidia            ]  CC           src/kernel/gpu/hwpm/kern_hwpm_streamout.c
 [ nvidia            ]  CC           src/kernel/gpu/hwpm/profiler_v1/kern_profiler_v1.c
 [ nvidia            ]  CC           src/kernel/gpu/hwpm/profiler_v2/kern_profiler_v2.c
 [ nvidia            ]  CC           src/kernel/gpu/hwpm/profiler_v2/kern_profiler_v2_ctrl.c
 [ nvidia            ]  CC           src/kernel/gpu/i2c/i2c_api.c
 [ nvidia            ]  CC           src/kernel/gpu/intr/arch/ampere/intr_cpu_ga102.c
 [ nvidia            ]  CC           src/kernel/gpu/intr/arch/ampere/intr_ga100.c
 [ nvidia            ]  CC           src/kernel/gpu/intr/arch/blackwell/intr_gb202.c
 [ nvidia            ]  CC           src/kernel/gpu/intr/arch/hopper/intr_gh100.c
 [ nvidia            ]  CC           src/kernel/gpu/intr/arch/maxwell/intr_gm107.c
 [ nvidia            ]  CC           src/kernel/gpu/intr/arch/pascal/intr_gp100.c
 [ nvidia            ]  CC           src/kernel/gpu/intr/arch/turing/intr_cpu_tu102.c
 [ nvidia            ]  CC           src/kernel/gpu/intr/arch/turing/intr_nonstall_tu102.c
 [ nvidia            ]  CC           src/kernel/gpu/intr/arch/turing/intr_sriov_tu102.c
 [ nvidia            ]  CC           src/kernel/gpu/intr/arch/turing/intr_swintr_tu102.c
 [ nvidia            ]  CC           src/kernel/gpu/intr/arch/turing/intr_tu102.c
 [ nvidia            ]  CC           src/kernel/gpu/intr/intr.c
 [ nvidia            ]  CC           src/kernel/gpu/intr/intr_service.c
 [ nvidia            ]  CC           src/kernel/gpu/intr/intr_vgpu.c
 [ nvidia            ]  CC           src/kernel/gpu/intr/swintr.c
 [ nvidia            ]  CC           src/kernel/gpu/kern_gpu_power.c
 [ nvidia            ]  CC           src/kernel/gpu/mc/arch/ampere/kernel_mc_ga100.c
 [ nvidia            ]  CC           src/kernel/gpu/mc/arch/maxwell/kernel_mc_gm107.c
 [ nvidia            ]  CC           src/kernel/gpu/mc/kernel_mc.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/arch/ada/mem_mgr_ad102.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/arch/ampere/fbsr_ga100.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/arch/ampere/mem_mgr_ga100.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/arch/ampere/mem_mgr_ga102.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/arch/blackwell/mem_mgr_gb202.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/arch/blackwell/mem_mgr_gb100.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/arch/blackwell/mem_mgr_gb202_base.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/arch/hopper/mem_utils_gh100.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/arch/hopper/virt_mem_allocator_gh100.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/arch/maxwell/fbsr_gm107.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/arch/maxwell/mem_mgr_cmn_gm107.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/arch/maxwell/mem_mgr_gm107.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/arch/maxwell/mem_mgr_gm200.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/arch/maxwell/mem_utils_gm107.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/arch/maxwell/virt_mem_allocator_gm107.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/arch/pascal/mem_mgr_gp100.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/arch/pascal/mem_mgr_scrub_gp100.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/arch/turing/mem_mgr_tu102.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/arch/turing/mem_mgr_tu102_base.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/arch/volta/mem_mgr_gv100.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/ce_utils.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/channel_utils.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/context_dma.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/dma.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/fbsr.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/heap.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/mem_ctrl.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/mem_desc.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/mem_mapper.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/mem_mgr.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/mem_mgr_ctrl.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/mem_mgr_gsp_client.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/mem_mgr_pwr_mgmt.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/mem_mgr_regions.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/mem_mgr_vgpu.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/mem_scrub.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/mem_utils.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/method_notification.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/objheap.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/phys_mem_allocator/numa.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/phys_mem_allocator/phys_mem_allocator.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/phys_mem_allocator/phys_mem_allocator_util.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/phys_mem_allocator/regmap.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/sec2_utils.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/sem_surf.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/vaspace_api.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/virt_mem_allocator.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_mgr/virt_mem_allocator_vgpu.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_sys/arch/ampere/kern_mem_sys_ga100.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_sys/arch/ampere/kern_mem_sys_ga102.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_sys/arch/blackwell/kern_mem_sys_gb100.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_sys/arch/blackwell/kern_mem_sys_gb10b.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_sys/arch/hopper/kern_mem_sys_gh100.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_sys/arch/maxwell/kern_mem_sys_gm107.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_sys/arch/maxwell/kern_mem_sys_gm200.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_sys/arch/pascal/kern_mem_sys_gp102.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_sys/arch/turing/kern_mem_sys_tu102.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_sys/arch/volta/kern_mem_sys_gv100.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_sys/kern_mem_sys.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_sys/kern_mem_sys_ctrl.c
 [ nvidia            ]  CC           src/kernel/gpu/mem_sys/zbc_api.c
 [ nvidia            ]  CC           src/kernel/gpu/mig_mgr/arch/blackwell/kmigmgr_gb100.c
 [ nvidia            ]  CC           src/kernel/gpu/mig_mgr/arch/ampere/kmigmgr_ga100.c
 [ nvidia            ]  CC           src/kernel/gpu/mig_mgr/arch/blackwell/kmigmgr_gb10b.c
 [ nvidia            ]  CC           src/kernel/gpu/mig_mgr/arch/blackwell/kmigmgr_gb202.c
 [ nvidia            ]  CC           src/kernel/gpu/mig_mgr/arch/hopper/kmigmgr_gh100.c
 [ nvidia            ]  CC           src/kernel/gpu/mig_mgr/compute_instance_subscription.c
 [ nvidia            ]  CC           src/kernel/gpu/mig_mgr/gpu_instance_subscription.c
 [ nvidia            ]  CC           src/kernel/gpu/mig_mgr/kernel_mig_manager.c
 [ nvidia            ]  CC           src/kernel/gpu/mig_mgr/mig_config_session.c
 [ nvidia            ]  CC           src/kernel/gpu/mmu/arch/ampere/kern_gmmu_fmt_ga10x.c
 [ nvidia            ]  CC           src/kernel/gpu/mig_mgr/mig_monitor_session.c
 [ nvidia            ]  CC           src/kernel/gpu/mmu/arch/ampere/kern_gmmu_ga100.c
 [ nvidia            ]  CC           src/kernel/gpu/mmu/arch/ampere/kern_gmmu_ga10b.c
 [ nvidia            ]  CC           src/kernel/gpu/mmu/arch/blackwell/kern_gmmu_fmt_gb10x.c
 [ nvidia            ]  CC           src/kernel/gpu/mmu/arch/blackwell/kern_gmmu_gb100.c
 [ nvidia            ]  CC           src/kernel/gpu/mmu/arch/hopper/kern_gmmu_fmt_gh10x.c
 [ nvidia            ]  CC           src/kernel/gpu/mmu/arch/hopper/kern_gmmu_gh100.c
 [ nvidia            ]  CC           src/kernel/gpu/mmu/arch/maxwell/kern_gmmu_fmt_gm10x.c
 [ nvidia            ]  CC           src/kernel/gpu/mmu/arch/maxwell/kern_gmmu_fmt_gm20x.c
 [ nvidia            ]  CC           src/kernel/gpu/mmu/arch/maxwell/kern_gmmu_gm107.c
 [ nvidia            ]  CC           src/kernel/gpu/mmu/arch/maxwell/kern_gmmu_gm200.c
 [ nvidia            ]  CC           src/kernel/gpu/mmu/arch/pascal/kern_gmmu_fmt_gp10x.c
 [ nvidia            ]  CC           src/kernel/gpu/mmu/arch/pascal/kern_gmmu_gp100.c
 [ nvidia            ]  CC           src/kernel/gpu/mmu/arch/turing/kern_gmmu_fmt_tu10x.c
 [ nvidia            ]  CC           src/kernel/gpu/mmu/arch/turing/kern_gmmu_tu102.c
 [ nvidia            ]  CC           src/kernel/gpu/mmu/arch/volta/kern_gmmu_gv100.c
 [ nvidia            ]  CC           src/kernel/gpu/mmu/bar2_walk.c
 [ nvidia            ]  CC           src/kernel/gpu/mmu/fault_buffer_ctrl.c
 [ nvidia            ]  CC           src/kernel/gpu/mmu/gmmu_trace.c
 [ nvidia            ]  CC           src/kernel/gpu/mmu/gmmu_walk.c
 [ nvidia            ]  CC           src/kernel/gpu/mmu/kern_gmmu.c
 [ nvidia            ]  CC           src/kernel/gpu/mmu/mmu_fault_buffer.c
 [ nvidia            ]  CC           src/kernel/gpu/mmu/mmu_fault_buffer_ctrl.c
 [ nvidia            ]  CC           src/kernel/gpu/mmu/mmu_trace.c
 [ nvidia            ]  CC           src/kernel/gpu/mmu/uvm_sw.c
 [ nvidia            ]  CC           src/kernel/gpu/nvdec/kernel_nvdec_ctx.c
 [ nvidia            ]  CC           src/kernel/gpu/nvdec/kernel_nvdec_engdesc.c
 [ nvidia            ]  CC           src/kernel/gpu/nvenc/kernel_nvenc_ctx.c
 [ nvidia            ]  CC           src/kernel/gpu/nvenc/kernel_nvenc_engdesc.c
 [ nvidia            ]  CC           src/kernel/gpu/nvenc/nvencsession.c
 [ nvidia            ]  CC           src/kernel/gpu/nvenc/nvencsessionctrl.c
 [ nvidia            ]  CC           src/kernel/gpu/nvjpg/kernel_nvjpg_ctx.c
 [ nvidia            ]  CC           src/kernel/gpu/nvjpg/kernel_nvjpg_engdesc.c
 [ nvidia            ]  CC           src/kernel/gpu/nvlink/arch/ampere/kernel_nvlink_ga100.c
 [ nvidia            ]  CC           src/kernel/gpu/nvlink/arch/blackwell/kernel_nvlink_gb100.c
 [ nvidia            ]  CC           src/kernel/gpu/nvlink/arch/hopper/kernel_nvlink_gh100.c
 [ nvidia            ]  CC           src/kernel/gpu/nvlink/arch/pascal/kernel_nvlink_gp100.c
 [ nvidia            ]  CC           src/kernel/gpu/nvlink/arch/turing/kernel_nvlink_tu102.c
 [ nvidia            ]  CC           src/kernel/gpu/nvlink/arch/volta/kernel_minion_gv100.c
 [ nvidia            ]  CC           src/kernel/gpu/nvlink/arch/volta/kernel_nvlink_gv100.c
 [ nvidia            ]  CC           src/kernel/gpu/nvlink/common_nvlinkapi.c
 [ nvidia            ]  CC           src/kernel/gpu/nvlink/kernel_ioctrl.c
 [ nvidia            ]  CC           src/kernel/gpu/nvlink/kernel_nvlink.c
 [ nvidia            ]  CC           src/kernel/gpu/nvlink/kernel_nvlinkcorelib.c
 [ nvidia            ]  CC           src/kernel/gpu/nvlink/kernel_nvlinkapi.c
 [ nvidia            ]  CC           src/kernel/gpu/nvlink/kernel_nvlinkcorelibcallback.c
 [ nvidia            ]  CC           src/kernel/gpu/nvlink/kernel_nvlinkcorelibtrain.c
 [ nvidia            ]  CC           src/kernel/gpu/nvlink/kernel_nvlinkoverrides.c
 [ nvidia            ]  CC           src/kernel/gpu/nvlink/kernel_nvlinkstate.c
 [ nvidia            ]  CC           src/kernel/gpu/ofa/kernel_ofa_ctx.c
 [ nvidia            ]  CC           src/kernel/gpu/ofa/kernel_ofa_engdesc.c
 [ nvidia            ]  CC           src/kernel/gpu/perf/kern_cuda_limit.c
 [ nvidia            ]  CC           src/kernel/gpu/perf/kern_perf_boost.c
 [ nvidia            ]  CC           src/kernel/gpu/perf/kern_perf.c
 [ nvidia            ]  CC           src/kernel/gpu/perf/kern_perf_ctrl.c
 [ nvidia            ]  CC           src/kernel/gpu/perf/kern_perf_gpuboostsync.c
 [ nvidia            ]  CC           src/kernel/gpu/perf/kern_perf_pm.c
 [ nvidia            ]  CC           src/kernel/gpu/perf/kern_perf_pwr.c
 [ nvidia            ]  CC           src/kernel/gpu/perf/kern_perfbuffer.c
 [ nvidia            ]  CC           src/kernel/gpu/pmu/kern_pmu.c
 [ nvidia            ]  CC           src/kernel/gpu/rc/kernel_rc.c
 [ nvidia            ]  CC           src/kernel/gpu/rc/kernel_rc_callback.c
 [ nvidia            ]  CC           src/kernel/gpu/rc/kernel_rc_ctrl.c
 [ nvidia            ]  CC           src/kernel/gpu/rc/kernel_rc_misc.c
 [ nvidia            ]  CC           src/kernel/gpu/rc/kernel_rc_notification.c
 [ nvidia            ]  CC           src/kernel/gpu/rc/kernel_rc_watchdog.c
 [ nvidia            ]  CC           src/kernel/gpu/rc/kernel_rc_watchdog_callback.c
 [ nvidia            ]  CC           src/kernel/gpu/rc/kernel_rc_watchdog_ctrl.c
 [ nvidia            ]  CC           src/kernel/gpu/sec2/arch/ampere/kernel_sec2_ga100.c
 [ nvidia            ]  CC           src/kernel/gpu/sec2/arch/ampere/kernel_sec2_ga102.c
 [ nvidia            ]  CC           src/kernel/gpu/sec2/arch/hopper/kernel_sec2_gh100.c
 [ nvidia            ]  CC           src/kernel/gpu/sec2/arch/turing/kernel_sec2_tu102.c
 [ nvidia            ]  CC           src/kernel/gpu/sec2/kernel_sec2.c
 [ nvidia            ]  CC           src/kernel/gpu/sec2/sec2_context.c
 [ nvidia            ]  CC           src/kernel/gpu/spdm/arch/blackwell/spdm_certs_gb100.c
 [ nvidia            ]  CC           src/kernel/gpu/spdm/arch/hopper/spdm_certs_gh100.c
 [ nvidia            ]  CC           src/kernel/gpu/spdm/arch/hopper/spdm_gh100.c
 [ nvidia            ]  CC           src/kernel/gpu/spdm/arch/hopper/spdm_module.c
 [ nvidia            ]  CC           src/kernel/gpu/spdm/spdm.c
 [ nvidia            ]  CC           src/kernel/gpu/subdevice/generic_engine.c
 [ nvidia            ]  CC           src/kernel/gpu/subdevice/subdevice.c
 [ nvidia            ]  CC           src/kernel/gpu/subdevice/subdevice_ctrl_event_kernel.c
 [ nvidia            ]  CC           src/kernel/gpu/subdevice/subdevice_ctrl_fla.c
 [ nvidia            ]  CC           src/kernel/gpu/subdevice/subdevice_ctrl_gpu_kernel.c
 [ nvidia            ]  CC           src/kernel/gpu/subdevice/subdevice_ctrl_gpu_regops.c
 [ nvidia            ]  CC           src/kernel/gpu/subdevice/subdevice_ctrl_gpu_smc.c
 [ nvidia            ]  CC           src/kernel/gpu/subdevice/subdevice_ctrl_internal_kernel.c
 [ nvidia            ]  CC           src/kernel/gpu/subdevice/subdevice_ctrl_nvd.c
 [ nvidia            ]  CC           src/kernel/gpu/subdevice/subdevice_ctrl_timer_kernel.c
 [ nvidia            ]  CC           src/kernel/gpu/subdevice/subdevice_diag.c
 [ nvidia            ]  CC           src/kernel/gpu/subdevice/subdevice_ctrl_vgpu.c
 [ nvidia            ]  CC           src/kernel/gpu/sw_eng.c
 [ nvidia            ]  CC           src/kernel/gpu/sw_test.c
 [ nvidia            ]  CC           src/kernel/gpu/timed_semaphore.c
 [ nvidia            ]  CC           src/kernel/gpu/timer/arch/ampere/timer_ga100.c
 [ nvidia            ]  CC           src/kernel/gpu/timer/arch/hopper/timer_gh100.c
 [ nvidia            ]  CC           src/kernel/gpu/timer/arch/maxwell/timer_gm107.c
 [ nvidia            ]  CC           src/kernel/gpu/timer/arch/maxwell/timer_gm200.c
 [ nvidia            ]  CC           src/kernel/gpu/timer/arch/turing/timer_tu102.c
 [ nvidia            ]  CC           src/kernel/gpu/timer/arch/volta/timer_gv100.c
 [ nvidia            ]  CC           src/kernel/gpu/timer/timer.c
 [ nvidia            ]  CC           src/kernel/gpu/timer/timer_ostimer.c
 [ nvidia            ]  CC           src/kernel/gpu/timer/timer_ptimer.c
 [ nvidia            ]  CC           src/kernel/gpu/uvm/access_cntr_buffer.c
 [ nvidia            ]  CC           src/kernel/gpu/uvm/access_cntr_buffer_ctrl.c
 [ nvidia            ]  CC           src/kernel/gpu/uvm/arch/blackwell/uvm_gb100.c
 [ nvidia            ]  CC           src/kernel/gpu/uvm/arch/turing/uvm_tu102.c
 [ nvidia            ]  CC           src/kernel/gpu/uvm/arch/volta/uvm_gv100.c
 [ nvidia            ]  CC           src/kernel/gpu/uvm/uvm.c
 [ nvidia            ]  CC           src/kernel/gpu/video/kernel_video_engine.c
 [ nvidia            ]  CC           src/kernel/gpu_mgr/gpu_db.c
 [ nvidia            ]  CC           src/kernel/gpu_mgr/gpu_group.c
 [ nvidia            ]  CC           src/kernel/gpu_mgr/gpu_mgmt_api.c
 [ nvidia            ]  CC           src/kernel/gpu_mgr/gpu_mgr.c
 [ nvidia            ]  CC           src/kernel/gpu_mgr/gpu_mgr_sli.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/console_mem.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/ctx_buf_pool.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/egm_mem.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/fabric_vaspace.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/fla_mem.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/gpu_vaspace.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/hw_resources.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/io_vaspace.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/mem_export.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/mem.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/mem_fabric.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/mem_fabric_import_ref.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/mem_fabric_import_v2.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/mem_list.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/mem_multicast_fabric.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/no_device_mem.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/os_desc_mem.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/phys_mem.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/pool_alloc.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/reg_mem.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/standard_mem.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/syncpoint_mem.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/system_mem.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/vaddr_list.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/vaspace.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/video_mem.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/virt_mem_mgr.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/virt_mem_range.c
 [ nvidia            ]  CC           src/kernel/mem_mgr/virtual_mem.c
 [ nvidia            ]  CC           src/kernel/os/os_init.c
 [ nvidia            ]  CC           src/kernel/os/os_sanity.c
 [ nvidia            ]  CC           src/kernel/os/os_stubs.c
 [ nvidia            ]  CC           src/kernel/os/os_timer.c
 [ nvidia            ]  CC           src/kernel/platform/acpi_common.c
 [ nvidia            ]  CC           src/kernel/platform/chipset/chipset.c
 [ nvidia            ]  CC           src/kernel/platform/chipset/chipset_info.c
 [ nvidia            ]  CC           src/kernel/platform/chipset/chipset_pcie.c
 [ nvidia            ]  CC           src/kernel/platform/chipset/pci_pbi.c
 [ nvidia            ]  CC           src/kernel/platform/cpu.c
 [ nvidia            ]  CC           src/kernel/platform/guids.c
 [ nvidia            ]  CC           src/kernel/platform/nbsi/nbsi_getv.c
 [ nvidia            ]  CC           src/kernel/platform/hwbc.c
 [ nvidia            ]  CC           src/kernel/platform/nbsi/nbsi_init.c
 [ nvidia            ]  CC           src/kernel/platform/nbsi/nbsi_osrg.c
 [ nvidia            ]  CC           src/kernel/platform/p2p/p2p_caps.c
 [ nvidia            ]  CC           src/kernel/platform/platform.c
 [ nvidia            ]  CC           src/kernel/platform/platform_request_handler.c
 [ nvidia            ]  CC           src/kernel/platform/platform_request_handler_ctrl.c
 [ nvidia            ]  CC           src/kernel/platform/sli/sli.c
 [ nvidia            ]  CC           src/kernel/power/gpu_boost_mgr.c
 [ nvidia            ]  CC           src/kernel/rmapi/alloc_free.c
 [ nvidia            ]  CC           src/kernel/rmapi/binary_api.c
 [ nvidia            ]  CC           src/kernel/rmapi/client.c
 [ nvidia            ]  CC           src/kernel/rmapi/client_resource.c
 [ nvidia            ]  CC           src/kernel/rmapi/client_resource_sli.c
 [ nvidia            ]  CC           src/kernel/rmapi/control.c
 [ nvidia            ]  CC           src/kernel/rmapi/deprecated_context.c
 [ nvidia            ]  CC           src/kernel/rmapi/embedded_param_copy.c
 [ nvidia            ]  CC           src/kernel/rmapi/entry_points.c
 [ nvidia            ]  CC           src/kernel/rmapi/event.c
 [ nvidia            ]  CC           src/kernel/rmapi/event_buffer.c
 [ nvidia            ]  CC           src/kernel/rmapi/event_notification.c
 [ nvidia            ]  CC           src/kernel/rmapi/lock_stress.c
 [ nvidia            ]  CC           src/kernel/rmapi/mapping.c
 [ nvidia            ]  CC           src/kernel/rmapi/mapping_cpu.c
 [ nvidia            ]  CC           src/kernel/rmapi/mapping_list.c
 [ nvidia            ]  CC           src/kernel/rmapi/nv_gpu_ops.c
 [ nvidia            ]  CC           src/kernel/rmapi/param_copy.c
 [ nvidia            ]  CC           src/kernel/rmapi/resource.c
 [ nvidia            ]  CC           src/kernel/rmapi/resource_desc.c
 [ nvidia            ]  CC           src/kernel/rmapi/rmapi.c
 [ nvidia            ]  CC           src/kernel/rmapi/rmapi_cache.c
 [ nvidia            ]  CC           src/kernel/rmapi/rmapi_cache_handlers.c
 [ nvidia            ]  CC           src/kernel/rmapi/rmapi_finn.c
 [ nvidia            ]  CC           src/kernel/rmapi/rmapi_specific.c
 [ nvidia            ]  CC           src/kernel/rmapi/rmapi_stubs.c
 [ nvidia            ]  CC           src/kernel/rmapi/rmapi_utils.c
 [ nvidia            ]  CC           src/kernel/rmapi/rpc_common.c
 [ nvidia            ]  CC           src/kernel/rmapi/rs_utils.c
 [ nvidia            ]  CC           src/kernel/rmapi/sharing.c
 [ nvidia            ]  CC           src/kernel/vgpu/arch/ampere/rpcga102.c
 [ nvidia            ]  CC           src/kernel/vgpu/arch/maxwell/rpcgm204.c
 [ nvidia            ]  CC           src/kernel/vgpu/objvgpu.c
 [ nvidia            ]  CC           src/kernel/vgpu/rpc.c
 [ nvidia            ]  CC           src/kernel/vgpu/rpcstructurecopy.c
 [ nvidia            ]  CC           src/kernel/vgpu/vgpu_events.c
 [ nvidia            ]  CC           src/kernel/vgpu/vgpu_util.c
 [ nvidia            ]  CC           src/kernel/vgpu/vgpuapi.c
 [ nvidia            ]  CC           src/kernel/vgpu/vgpuctrl.c
 [ nvidia            ]  CC           src/kernel/virtualization/common_vgpu_mgr.c
 [ nvidia            ]  CC           src/kernel/virtualization/hypervisor/hyperv/hyperv.c
 [ nvidia            ]  CC           src/kernel/virtualization/hypervisor/hypervisor.c
 [ nvidia            ]  CC           src/kernel/virtualization/hypervisor/hypervisor_access.c
 [ nvidia            ]  CC           src/kernel/virtualization/hypervisor/kvm/kvm.c
 [ nvidia            ]  CC           src/kernel/virtualization/hypervisor/vmware/vmware.c
 [ nvidia            ]  CC           src/kernel/virtualization/hypervisor/xen/xen.c
 [ nvidia            ]  CC           src/kernel/virtualization/kernel_hostvgpudeviceapi.c
 [ nvidia            ]  CC           src/kernel/virtualization/kernel_vgpu_mgr.c
 [ nvidia            ]  CC           src/kernel/virtualization/vgpuconfigapi.c
 [ nvidia            ]  CC           src/lib/base_utils.c
 [ nvidia            ]  CC           src/lib/protobuf/prbenc.c
 [ nvidia            ]  CC           src/lib/protobuf/prbutil.c
 [ nvidia            ]  CC           src/lib/ref_count.c
 [ nvidia            ]  CC           src/lib/zlib/inflate.c
 [ nvidia            ]  CC           src/libraries/containers/btree/btree.c
 [ nvidia            ]  CC           src/libraries/containers/eheap/eheap_old.c
 [ nvidia            ]  CC           src/libraries/containers/list.c
 [ nvidia            ]  CC           src/libraries/containers/map.c
 [ nvidia            ]  CC           src/libraries/containers/multimap.c
 [ nvidia            ]  CC           src/libraries/containers/queue.c
 [ nvidia            ]  CC           src/libraries/containers/ringbuf.c
 [ nvidia            ]  CC           src/libraries/containers/vector.c
 [ nvidia            ]  CC           src/libraries/crashcat/crashcat_engine.c
 [ nvidia            ]  CC           src/libraries/crashcat/crashcat_queue.c
 [ nvidia            ]  CC           src/libraries/crashcat/crashcat_report.c
 [ nvidia            ]  CC           src/libraries/crashcat/crashcat_wayfinder.c
 [ nvidia            ]  CC           src/libraries/crashcat/v1/crashcat_queue_v1.c
 [ nvidia            ]  CC           src/libraries/crashcat/v1/crashcat_report_v1.c
 [ nvidia            ]  CC           src/libraries/crashcat/v1/crashcat_wayfinder_v1.c
 [ nvidia            ]  CC           src/libraries/crashcat/v1/impl/crashcat_report_v1_generic.c
 [ nvidia            ]  CC           src/libraries/crashcat/v1/impl/crashcat_report_v1_libos2.c
 [ nvidia            ]  CC           src/libraries/crashcat/v1/impl/crashcat_report_v1_libos3.c
 [ nvidia            ]  CC           src/libraries/eventbuffer/eventbufferproducer.c
 [ nvidia            ]  CC           src/libraries/fnv_hash/fnv_hash.c
 [ nvidia            ]  CC           src/libraries/ioaccess/ioaccess.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_common_lib/libspdm_com_context_data.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_common_lib/libspdm_com_context_data_session.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_common_lib/libspdm_com_crypto_service.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_common_lib/libspdm_com_crypto_service_session.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_common_lib/libspdm_com_msg_log.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_common_lib/libspdm_com_opaque_data.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_common_lib/libspdm_com_support.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_crypt_lib/libspdm_crypt_aead.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_crypt_lib/libspdm_crypt_asym.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_crypt_lib/libspdm_crypt_cert.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_crypt_lib/libspdm_crypt_hash.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_crypt_lib/libspdm_crypt_dhe.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_crypt_lib/libspdm_crypt_hkdf.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_crypt_lib/libspdm_crypt_hmac.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_crypt_lib/libspdm_crypt_rng.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_requester_lib/libspdm_req_common.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_requester_lib/libspdm_req_communication.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_requester_lib/libspdm_req_encap_certificate.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_requester_lib/libspdm_req_encap_digests.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_requester_lib/libspdm_req_encap_error.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_requester_lib/libspdm_req_encap_request.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_requester_lib/libspdm_req_encap_key_update.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_requester_lib/libspdm_req_end_session.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_requester_lib/libspdm_req_finish.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_requester_lib/libspdm_req_get_capabilities.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_requester_lib/libspdm_req_get_certificate.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_requester_lib/libspdm_req_get_digests.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_requester_lib/libspdm_req_get_measurements.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_requester_lib/libspdm_req_get_version.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_requester_lib/libspdm_req_handle_error_response.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_requester_lib/libspdm_req_key_exchange.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_requester_lib/libspdm_req_heartbeat.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_requester_lib/libspdm_req_key_update.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_requester_lib/libspdm_req_negotiate_algorithms.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_secured_message_lib/libspdm_secmes_context_data.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_requester_lib/libspdm_req_send_receive.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_secured_message_lib/libspdm_secmes_encode_decode.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_secured_message_lib/libspdm_secmes_key_exchange.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/os_stub/memlib/compare_mem.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/library/spdm_secured_message_lib/libspdm_secmes_session.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/os_stub/platform_lib_null/time_linux.c
 [ nvidia            ]  CC           src/libraries/libspdm/3.1.1/os_stub/spdm_device_secret_lib_null/lib.c
 [ nvidia            ]  CC           src/libraries/libspdm/nvidia/nvspdm_crypt_null.c
 [ nvidia            ]  CC           src/libraries/libspdm/nvidia/nvspdm_debuglib.c
 [ nvidia            ]  CC           src/libraries/libspdm/nvidia/nvspdm_malloclib.c
 [ nvidia            ]  CC           src/libraries/libspdm/nvidia/nvspdm_memlib.c
 [ nvidia            ]  CC           src/libraries/libspdm/nvidia/nvspdm_rng.c
 [ nvidia            ]  CC           src/libraries/libspdm/nvidia/nvspdm_rsa.c
 [ nvidia            ]  CC           src/libraries/mapping_reuse/mapping_reuse.c
 [ nvidia            ]  CC           src/libraries/mmu/gmmu_fmt.c
 [ nvidia            ]  CC           src/libraries/mmu/mmu_fmt.c
 [ nvidia            ]  CC           src/libraries/mmu/mmu_walk.c
 [ nvidia            ]  CC           src/libraries/mmu/mmu_walk_commit.c
 [ nvidia            ]  CC           src/libraries/mmu/mmu_walk_fill.c
 [ nvidia            ]  CC           src/libraries/mmu/mmu_walk_info.c
 [ nvidia            ]  CC           src/libraries/mmu/mmu_walk_map.c
 [ nvidia            ]  CC           src/libraries/mmu/mmu_walk_migrate.c
 [ nvidia            ]  CC           src/libraries/mmu/mmu_walk_reserve.c
 [ nvidia            ]  CC           src/libraries/mmu/mmu_walk_sparse.c
 [ nvidia            ]  CC           src/libraries/mmu/mmu_walk_unmap.c
 [ nvidia            ]  CC           src/libraries/nvbitvector/nvbitvector.c
 [ nvidia            ]  CC           src/libraries/nvoc/src/runtime.c
 [ nvidia            ]  CC           src/libraries/nvport/core/core.c
 [ nvidia            ]  CC           src/libraries/nvport/cpu/cpu_common.c
 [ nvidia            ]  CC           src/libraries/nvport/cpu/cpu_x86_amd64.c
 [ nvidia            ]  CC           src/libraries/nvport/crypto/crypto_random_xorshift.c
 [ nvidia            ]  CC           src/libraries/nvport/memory/memory_unix_kernel_os.c
 [ nvidia            ]  CC           src/libraries/nvport/memory/memory_tracking.c
 [ nvidia            ]  CC           src/libraries/nvport/string/string_generic.c
 [ nvidia            ]  CC           src/libraries/nvport/sync/sync_unix_kernel_os.c
 [ nvidia            ]  CC           src/libraries/nvport/thread/thread_unix_kernel_os.c
 [ nvidia            ]  CC           src/libraries/nvport/util/util_gcc_clang.c
 [ nvidia            ]  CC           src/libraries/nvport/util/util_unix_kernel_os.c
 [ nvidia            ]  CC           src/libraries/poolalloc/poolalloc.c
 [ nvidia            ]  CC           src/libraries/prereq_tracker/prereq_tracker.c
 [ nvidia            ]  CC           src/libraries/resserv/src/rs_access_map.c
 [ nvidia            ]  CC           src/libraries/resserv/src/rs_access_rights.c
 [ nvidia            ]  CC           src/libraries/resserv/src/rs_client.c
 [ nvidia            ]  CC           src/libraries/resserv/src/rs_resource.c
 [ nvidia            ]  CC           src/libraries/resserv/src/rs_domain.c
 [ nvidia            ]  CC           src/libraries/resserv/src/rs_server.c
 [ nvidia            ]  CC           src/libraries/tls/tls.c
 [ nvidia            ]  CC           src/libraries/utils/nvassert.c
 [ nvidia            ]  CC           ../common/uproc/os/libos-v3.1.0/lib/libdwarf.c
 [ nvidia            ]  CC           ../common/uproc/os/libos-v3.1.0/lib/libelf.c
 [ nvidia            ]  CC           ../common/uproc/os/libos-v3.1.0/lib/liblogdecode.c
/nix/store/cfqbabpc7xwg8akbcchqbq3cai6qq2vs-bash-5.2p37/bin/bash: line 1: hostname: command not found
 [ nvidia            ]  CC           _out/Linux_x86_64/g_nvid_string.c
 [ nvidia            ]  LD           _out/Linux_x86_64/nv-kernel.o
 [ nvidia            ]  OBJCOPY      _out/Linux_x86_64/nv-kernel.o
make[1]: Leaving directory '/build/source/src/nvidia'
cd kernel-open/nvidia/ && ln -sf ../../src/nvidia/_out/Linux_x86_64/nv-kernel.o nv-kernel.o_binary
make -C kernel-open modules
make[1]: Entering directory '/build/source/kernel-open'
make[2]: Entering directory '/nix/store/2l0bd52ch90r0r1msj0banw4smii8igk-linux-6.16-dev/lib/modules/6.16.0/source'
make[3]: Entering directory '/build/source/kernel-open'
  SYMLINK nvidia/nv-kernel.o
  SYMLINK nvidia-modeset/nv-modeset-kernel.o
 CONFTEST: hash__remap_4k_pfn
 CONFTEST: set_pages_uc
 CONFTEST: list_is_first
 CONFTEST: set_memory_uc
 CONFTEST: set_memory_array_uc
 CONFTEST: set_pages_array_uc
 CONFTEST: ioremap_cache
 CONFTEST: ioremap_wc
 CONFTEST: ioremap_driver_hardened
 CONFTEST: ioremap_driver_hardened_wc
 CONFTEST: ioremap_cache_shared
 CONFTEST: pci_get_domain_bus_and_slot
 CONFTEST: get_num_physpages
 CONFTEST: pde_data
 CONFTEST: xen_ioemu_inject_msi
 CONFTEST: phys_to_dma
 CONFTEST: get_dma_ops
 CONFTEST: dma_attr_macros
 CONFTEST: dma_map_page_attrs
 CONFTEST: write_cr4
 CONFTEST: of_find_node_by_phandle
 CONFTEST: of_node_to_nid
 CONFTEST: of_get_ibm_chip_id
 CONFTEST: pci_stop_and_remove_bus_device
 CONFTEST: pci_rebar_get_possible_sizes
 CONFTEST: wait_for_random_bytes
 CONFTEST: register_cpu_notifier
 CONFTEST: cpuhp_setup_state
 CONFTEST: dma_map_resource
 CONFTEST: get_backlight_device_by_name
 CONFTEST: timer_setup
 CONFTEST: pci_enable_msix_range
 CONFTEST: kernel_read_has_pointer_pos_arg
 CONFTEST: kernel_write_has_pointer_pos_arg
 CONFTEST: dma_direct_map_resource
 CONFTEST: tegra_get_platform
 CONFTEST: tegra_bpmp_send_receive
 CONFTEST: flush_cache_all
 CONFTEST: vmf_insert_pfn
 CONFTEST: jiffies_to_timespec
 CONFTEST: ktime_get_raw_ts64
 CONFTEST: ktime_get_real_ts64
 CONFTEST: full_name_hash
 CONFTEST: pci_enable_atomic_ops_to_root
 CONFTEST: vga_tryget
 CONFTEST: cc_platform_has
 CONFTEST: cc_attr_guest_sev_snp
 CONFTEST: hv_get_isolation_type
 CONFTEST: seq_read_iter
 CONFTEST: follow_pfn
 CONFTEST: ptep_get
 CONFTEST: drm_gem_object_get
 CONFTEST: drm_gem_object_put_unlocked
 CONFTEST: add_memory_driver_managed
 CONFTEST: device_property_read_u64
 CONFTEST: devm_of_platform_populate
 CONFTEST: of_dma_configure
 CONFTEST: of_property_count_elems_of_size
 CONFTEST: of_property_read_variable_u8_array
 CONFTEST: of_property_read_variable_u32_array
 CONFTEST: i2c_new_client_device
 CONFTEST: i2c_unregister_device
 CONFTEST: of_get_named_gpio
 CONFTEST: devm_gpio_request_one
 CONFTEST: gpio_direction_input
 CONFTEST: gpio_direction_output
 CONFTEST: gpio_get_value
 CONFTEST: gpio_set_value
 CONFTEST: gpio_to_irq
 CONFTEST: icc_get
 CONFTEST: devm_of_icc_get
 CONFTEST: icc_put
 CONFTEST: icc_set_bw
 CONFTEST: dma_buf_export_args
 CONFTEST: dma_buf_ops_has_kmap
 CONFTEST: dma_buf_ops_has_kmap_atomic
 CONFTEST: dma_buf_ops_has_map
 CONFTEST: dma_buf_ops_has_map_atomic
 CONFTEST: dma_buf_has_dynamic_attachment
 CONFTEST: dma_buf_attachment_has_peer2peer
 CONFTEST: dma_set_mask_and_coherent
 CONFTEST: devm_clk_bulk_get_all
 CONFTEST: get_task_ioprio
 CONFTEST: mdev_set_iommu_device
 CONFTEST: offline_and_remove_memory
 CONFTEST: stack_trace
 CONFTEST: crypto_tfm_ctx_aligned
 CONFTEST: radix_tree_empty
 CONFTEST: radix_tree_replace_slot
 CONFTEST: pnv_npu2_init_context
 CONFTEST: cpumask_of_node
 CONFTEST: ioasid_get
 CONFTEST: mm_pasid_drop
 CONFTEST: mmget_not_zero
 CONFTEST: mmgrab
 CONFTEST: iommu_sva_bind_device_has_drvdata_arg
 CONFTEST: vm_fault_to_errno
 CONFTEST: find_next_bit_wrap
 CONFTEST: iommu_is_dma_domain
 CONFTEST: for_each_sgtable_dma_page
 CONFTEST: folio_test_swapcache
 CONFTEST: page_pgmap
 CONFTEST: acpi_video_backlight_use_native
 CONFTEST: acpi_video_register_backlight
 CONFTEST: drm_dev_unref
 CONFTEST: drm_reinit_primary_mode_group
 CONFTEST: get_user_pages_remote
 CONFTEST: get_user_pages
 CONFTEST: pin_user_pages_remote
 CONFTEST: pin_user_pages
 CONFTEST: drm_gem_object_lookup
 CONFTEST: drm_atomic_state_ref_counting
 CONFTEST: drm_driver_has_gem_prime_res_obj
 CONFTEST: drm_atomic_helper_connector_dpms
 CONFTEST: drm_connector_funcs_have_mode_in_name
 CONFTEST: drm_connector_has_vrr_capable_property
 CONFTEST: drm_framebuffer_get
 CONFTEST: drm_dev_put
 CONFTEST: drm_format_num_planes
 CONFTEST: drm_connector_for_each_possible_encoder
 CONFTEST: drm_rotation_available
 CONFTEST: drm_vma_offset_exact_lookup_locked
 CONFTEST: nvhost_dma_fence_unpack
 CONFTEST: dma_fence_set_error
 CONFTEST: fence_set_error
 CONFTEST: sync_file_get_fence
 CONFTEST: drm_aperture_remove_conflicting_pci_framebuffers
 CONFTEST: aperture_remove_conflicting_devices
 CONFTEST: aperture_remove_conflicting_pci_devices
 CONFTEST: drm_fbdev_generic_setup
 CONFTEST: drm_fbdev_ttm_setup
 CONFTEST: drm_client_setup
 CONFTEST: drm_connector_attach_hdr_output_metadata_property
 CONFTEST: drm_helper_crtc_enable_color_mgmt
 CONFTEST: drm_crtc_enable_color_mgmt
 CONFTEST: drm_atomic_helper_legacy_gamma_set
 CONFTEST: vmf_insert_mixed
 CONFTEST: pfn_to_pfn_t
 CONFTEST: drm_gem_prime_mmap
 CONFTEST: is_export_symbol_gpl_of_node_to_nid
 CONFTEST: is_export_symbol_gpl_sme_active
 CONFTEST: is_export_symbol_present_swiotlb_map_sg_attrs
 CONFTEST: is_export_symbol_present_swiotlb_dma_ops
 CONFTEST: is_export_symbol_present___close_fd
 CONFTEST: is_export_symbol_present_close_fd
 CONFTEST: is_export_symbol_present_get_unused_fd
 CONFTEST: is_export_symbol_present_get_unused_fd_flags
 CONFTEST: is_export_symbol_present_nvhost_get_default_device
 CONFTEST: is_export_symbol_present_nvhost_syncpt_unit_interface_get_byte_offset
 CONFTEST: is_export_symbol_present_nvhost_syncpt_unit_interface_get_aperture
 CONFTEST: is_export_symbol_present_tegra_dce_register_ipc_client
 CONFTEST: is_export_symbol_present_tegra_dce_unregister_ipc_client
 CONFTEST: is_export_symbol_present_tegra_dce_client_ipc_send_recv
 CONFTEST: is_export_symbol_present_dram_clk_to_mc_clk
 CONFTEST: is_export_symbol_present_get_dram_num_channels
 CONFTEST: is_export_symbol_present_tegra_dram_types
 CONFTEST: is_export_symbol_present_pxm_to_node
 CONFTEST: is_export_symbol_present_screen_info
 CONFTEST: is_export_symbol_gpl_screen_info
 CONFTEST: is_export_symbol_present_i2c_bus_status
 CONFTEST: is_export_symbol_present_tegra_fuse_control_read
 CONFTEST: is_export_symbol_present_tegra_get_platform
 CONFTEST: is_export_symbol_present_pci_find_host_bridge
 CONFTEST: is_export_symbol_present_tsec_comms_send_cmd
 CONFTEST: is_export_symbol_present_tsec_comms_set_init_cb
 CONFTEST: is_export_symbol_present_tsec_comms_clear_init_cb
 CONFTEST: is_export_symbol_present_tsec_comms_alloc_mem_from_gscco
 CONFTEST: is_export_symbol_present_tsec_comms_free_gscco_mem
 CONFTEST: is_export_symbol_present_memory_block_size_bytes
 CONFTEST: crypto
 CONFTEST: crypto_akcipher_verify
 CONFTEST: is_export_symbol_present_follow_pte
 CONFTEST: follow_pte_arg_vma
 CONFTEST: is_export_symbol_present_follow_pfnmap_start
 CONFTEST: is_export_symbol_gpl_pci_ats_supported
 CONFTEST: ecc_digits_from_bytes
 CONFTEST: is_export_symbol_present_timer_delete_sync
 CONFTEST: is_export_symbol_present_hrtimer_setup
 CONFTEST: is_export_symbol_present_int_active_memcg
 CONFTEST: is_export_symbol_present_migrate_vma_setup
 CONFTEST: is_export_symbol_present___iowrite64_lo_hi
 CONFTEST: is_export_symbol_present_make_device_exclusive
 CONFTEST: dma_ops
 CONFTEST: swiotlb_dma_ops
 CONFTEST: noncoherent_swiotlb_dma_ops
 CONFTEST: vm_fault_has_address
 CONFTEST: vm_insert_pfn_prot
 CONFTEST: vmf_insert_pfn_prot
 CONFTEST: vm_ops_fault_removed_vma_arg
 CONFTEST: kmem_cache_has_kobj_remove_work
 CONFTEST: sysfs_slab_unlink
 CONFTEST: proc_ops
 CONFTEST: timespec64
 CONFTEST: vmalloc_has_pgprot_t_arg
 CONFTEST: mm_has_mmap_lock
 CONFTEST: pci_channel_state
 CONFTEST: pci_dev_has_ats_enabled
 CONFTEST: remove_memory_has_nid_arg
 CONFTEST: add_memory_driver_managed_has_mhp_flags_arg
 CONFTEST: num_registered_fb
 CONFTEST: pci_driver_has_driver_managed_dma
 CONFTEST: vm_area_struct_has_const_vm_flags
 CONFTEST: memory_failure_has_trapno_arg
 CONFTEST: foll_longterm_present
 CONFTEST: bus_type_has_iommu_ops
 CONFTEST: class_create_has_no_owner_arg
 CONFTEST: class_devnode_has_const_arg
 CONFTEST: has_enum_pidtype_tgid
 CONFTEST: mmu_notifier_ops_invalidate_range
 CONFTEST: mmu_notifier_ops_arch_invalidate_secondary_tlbs
 CONFTEST: migrate_vma_added_flags
 CONFTEST: migrate_device_range
 CONFTEST: handle_mm_fault_has_mm_arg
 CONFTEST: handle_mm_fault_has_pt_regs_arg
 CONFTEST: mempolicy_has_unified_nodes
 CONFTEST: mempolicy_has_home_node
 CONFTEST: mpol_preferred_many_present
 CONFTEST: mmu_interval_notifier
 CONFTEST: fault_flag_remote_present
 CONFTEST: sg_dma_page_iter
 CONFTEST: struct_page_has_zone_device_data
 CONFTEST: drm_bus_present
 CONFTEST: drm_bus_has_bus_type
 CONFTEST: drm_bus_has_get_irq
 CONFTEST: drm_bus_has_get_name
 CONFTEST: drm_driver_has_device_list
 CONFTEST: drm_driver_has_legacy_dev_list
 CONFTEST: drm_driver_has_set_busid
 CONFTEST: drm_crtc_state_has_connectors_changed
 CONFTEST: drm_init_function_args
 CONFTEST: drm_helper_mode_fill_fb_struct
 CONFTEST: drm_master_drop_has_from_release_arg
 CONFTEST: drm_driver_unload_has_int_return_type
 CONFTEST: drm_atomic_helper_crtc_destroy_state_has_crtc_arg
 CONFTEST: drm_atomic_helper_plane_destroy_state_has_plane_arg
 CONFTEST: drm_mode_object_find_has_file_priv_arg
 CONFTEST: dma_buf_owner
 CONFTEST: drm_connector_list_iter
 CONFTEST: drm_atomic_helper_swap_state_has_stall_arg
 CONFTEST: drm_driver_prime_flag_present
 CONFTEST: vm_fault_t
 CONFTEST: drm_gem_object_has_resv
 CONFTEST: drm_crtc_state_has_async_flip
 CONFTEST: drm_crtc_state_has_pageflip_flags
 CONFTEST: drm_crtc_state_has_vrr_enabled
 CONFTEST: drm_format_modifiers_present
 CONFTEST: drm_vma_node_is_allowed_has_tag_arg
 CONFTEST: drm_vma_offset_node_has_readonly
 CONFTEST: drm_display_mode_has_vrefresh
 CONFTEST: drm_driver_master_set_has_int_return_type
 CONFTEST: drm_driver_has_gem_free_object
 CONFTEST: drm_prime_pages_to_sg_has_drm_device_arg
 CONFTEST: drm_driver_has_gem_prime_callbacks
 CONFTEST: drm_crtc_atomic_check_has_atomic_state_arg
 CONFTEST: drm_gem_object_vmap_has_map_arg
 CONFTEST: drm_plane_atomic_check_has_atomic_state_arg
 CONFTEST: drm_device_has_pdev
 CONFTEST: drm_crtc_state_has_no_vblank
 CONFTEST: drm_mode_config_has_allow_fb_modifiers
 CONFTEST: drm_has_hdr_output_metadata
 CONFTEST: dma_resv_add_fence
 CONFTEST: dma_resv_reserve_fences
 CONFTEST: reservation_object_reserve_shared_has_num_fences_arg
 CONFTEST: drm_connector_has_override_edid
 CONFTEST: drm_master_has_leases
 CONFTEST: drm_file_get_master
 CONFTEST: drm_modeset_lock_all_end
 CONFTEST: drm_connector_lookup
 CONFTEST: drm_connector_put
 CONFTEST: drm_driver_has_dumb_destroy
 CONFTEST: fence_ops_use_64bit_seqno
 CONFTEST: drm_aperture_remove_conflicting_pci_framebuffers_has_driver_arg
 CONFTEST: drm_mode_create_dp_colorspace_property_has_supported_colorspaces_arg
 CONFTEST: drm_syncobj_features_present
 CONFTEST: drm_unlocked_ioctl_flag_present
 CONFTEST: drm_framebuffer_obj_present
 CONFTEST: drm_color_ctm_3x4_present
 CONFTEST: drm_color_lut
 CONFTEST: drm_property_blob_put
 CONFTEST: drm_driver_has_gem_prime_mmap
 CONFTEST: drm_output_poll_changed
 CONFTEST: drm_driver_has_date
 CONFTEST: file_operations_fop_unsigned_offset_present
 CONFTEST: drm_connector_helper_funcs_mode_valid_has_const_mode_arg
 CONFTEST: dom0_kernel_present
 CONFTEST: nvidia_vgpu_kvm_build
 CONFTEST: nvidia_grid_build
 CONFTEST: nvidia_grid_csp_build
 CONFTEST: pm_runtime_available
 CONFTEST: pci_class_multimedia_hd_audio
 CONFTEST: drm_available
 CONFTEST: vfio_pci_core_available
 CONFTEST: mdev_available
 CONFTEST: cmd_uphy_display_port_init
 CONFTEST: cmd_uphy_display_port_off
 CONFTEST: memory_failure_mf_sw_simulated_defined
 CONFTEST: device_vm_build
 CONFTEST: pcie_reset_flr
 CONFTEST: module_import_ns_takes_constant
 CONFTEST: drm_atomic_available
 CONFTEST: is_export_symbol_gpl_refcount_inc
 CONFTEST: is_export_symbol_gpl_refcount_dec_and_test
 CONFTEST: drm_alpha_blending_available
 CONFTEST: is_export_symbol_present_drm_gem_prime_fd_to_handle
 CONFTEST: is_export_symbol_present_drm_gem_prime_handle_to_fd
 CONFTEST: ib_peer_memory_symbols
  CC [M]  nvidia/nv.o
  CC [M]  nvidia/nv-pci.o
  CC [M]  nvidia/nv-dmabuf.o
  CC [M]  nvidia/nv-nano-timer.o
  CC [M]  nvidia/nv-acpi.o
  CC [M]  nvidia/nv-cray.o
  CC [M]  nvidia/nv-dma.o
  CC [M]  nvidia/nv-i2c.o
  CC [M]  nvidia/nv-mmap.o
  CC [M]  nvidia/nv-p2p.o
  CC [M]  nvidia/nv-pat.o
  CC [M]  nvidia/nv-procfs.o
  CC [M]  nvidia/nv-usermap.o
  CC [M]  nvidia/nv-vm.o
  CC [M]  nvidia/nv-vtophys.o
  CC [M]  nvidia/os-interface.o
  CC [M]  nvidia/os-mlock.o
  CC [M]  nvidia/os-pci.o
  CC [M]  nvidia/os-registry.o
  CC [M]  nvidia/os-usermap.o
  CC [M]  nvidia/nv-modeset-interface.o
  CC [M]  nvidia/nv-pci-table.o
  CC [M]  nvidia/nv-kthread-q.o
  CC [M]  nvidia/nv-memdbg.o
  CC [M]  nvidia/nv-report-err.o
  CC [M]  nvidia/nv-rsync.o
  CC [M]  nvidia/nv-msi.o
  CC [M]  nvidia/nv-caps.o
  CC [M]  nvidia/nv-caps-imex.o
  CC [M]  nvidia/nv-host1x.o
  CC [M]  nvidia/nv_uvm_interface.o
  CC [M]  nvidia/libspdm_aead.o
[01m[Knvidia/libspdm_aead.c:41:5:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Klibspdm_aead_prealloc[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
   41 | int [01;35m[Klibspdm_aead_prealloc[m[K(void **context, char const *alg)
      |     [01;35m[K^~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Knvidia/libspdm_aead.c:178:5:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Klibspdm_aead_prealloced[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
  178 | int [01;35m[Klibspdm_aead_prealloced[m[K(void *context,
      |     [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~[m[K
  CC [M]  nvidia/libspdm_ecc.o
  CC [M]  nvidia/libspdm_hkdf.o
In file included from [01m[Knvidia/nv-procfs.c:27[m[K:
[01m[Knvidia/nv-procfs.c:[m[K In function '[01m[Knv_procfs_open_file[m[K':
[01m[K././common/inc/nv-linux.h:571:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  571 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[Knvidia/nv-procfs.c:273:5:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KZALLOC[m[K'
  273 |     [01;36m[KNV_KZALLOC[m[K(nvpp, sizeof(nv_procfs_private_t));
      |     [01;36m[K^~~~~~~~~~[m[K
In file included from [01m[Knvidia/nv.c:34[m[K:
[01m[Knvidia/nv.c:[m[K In function '[01m[Knvos_create_alloc[m[K':
[01m[K././common/inc/nv-linux.h:571:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  571 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[Knvidia/nv.c:324:5:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KZALLOC[m[K'
  324 |     [01;36m[KNV_KZALLOC[m[K(at, sizeof(nv_alloc_t));
      |     [01;36m[K^~~~~~~~~~[m[K
[01m[Knvidia/nv.c:[m[K In function '[01m[Knv_alloc_file_private[m[K':
[01m[K././common/inc/nv-linux.h:571:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  571 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[Knvidia/nv.c:1003:5:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KZALLOC[m[K'
 1003 |     [01;36m[KNV_KZALLOC[m[K(nvlfp, sizeof(nv_linux_file_private_t));
      |     [01;36m[K^~~~~~~~~~[m[K
[01m[Knvidia/nv.c:[m[K In function '[01m[Knvidia_ioctl[m[K':
[01m[K././common/inc/nv-linux.h:564:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  564 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[Knvidia/nv.c:2398:5:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KMALLOC[m[K'
 2398 |     [01;36m[KNV_KMALLOC[m[K(arg_copy, arg_size);
      |     [01;36m[K^~~~~~~~~~[m[K
[01m[K././common/inc/nv-linux.h:564:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  564 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[Knvidia/nv.c:2501:13:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KMALLOC[m[K'
 2501 |             [01;36m[KNV_KMALLOC[m[K(nvlfp->attached_gpus, arg_size);
      |             [01;36m[K^~~~~~~~~~[m[K
In file included from [01m[Knvidia/nv-nano-timer.c:31[m[K:
[01m[Knvidia/nv-nano-timer.c:[m[K In function '[01m[Knv_alloc_nano_timer[m[K':
[01m[K././common/inc/nv-linux.h:564:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  564 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[Knvidia/nv-nano-timer.c:90:5:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KMALLOC[m[K'
   90 |     [01;36m[KNV_KMALLOC[m[K(nv_nstimer, sizeof(nv_nano_timer_t));
      |     [01;36m[K^~~~~~~~~~[m[K
[01m[Knvidia/nv.c:[m[K In function '[01m[Knv_map_guest_pages[m[K':
[01m[K././common/inc/nv-linux.h:564:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  564 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[Knvidia/nv.c:3131:5:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KMALLOC[m[K'
 3131 |     [01;36m[KNV_KMALLOC[m[K(pages, sizeof(struct page *) * page_count);
      |     [01;36m[K^~~~~~~~~~[m[K
[01m[Knvidia/nv.c:[m[K In function '[01m[Knv_alloc_kernel_mapping[m[K':
[01m[K././common/inc/nv-linux.h:564:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  564 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[Knvidia/nv.c:3626:13:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KMALLOC[m[K'
 3626 |             [01;36m[KNV_KMALLOC[m[K(pages, sizeof(struct page *) * page_count);
      |             [01;36m[K^~~~~~~~~~[m[K
[01m[Knvidia/nv.c:[m[K In function '[01m[Knv_post_event[m[K':
[01m[K././common/inc/nv-linux.h:578:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  578 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[Knvidia/nv.c:3881:9:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KMALLOC_ATOMIC[m[K'
 3881 |         [01;36m[KNV_KMALLOC_ATOMIC[m[K(nvet, sizeof(nvidia_event_t));
      |         [01;36m[K^~~~~~~~~~~~~~~~~[m[K
In file included from [01m[K././common/inc/nv-pci.h:28[m[K,
                 from [01m[Knvidia/nv-pci.c:26[m[K:
[01m[Knvidia/nv-pci.c:[m[K In function '[01m[Knv_pci_probe[m[K':
[01m[K././common/inc/nv-linux.h:571:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  571 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[Knvidia/nv-pci.c:774:5:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KZALLOC[m[K'
  774 |     [01;36m[KNV_KZALLOC[m[K(nvl, sizeof(nv_linux_state_t));
      |     [01;36m[K^~~~~~~~~~[m[K
In file included from [01m[Knvidia/os-interface.c:27[m[K:
[01m[Knvidia/os-interface.c:[m[K In function '[01m[Kos_alloc_mem[m[K':
[01m[K././common/inc/nv-linux.h:578:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  578 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[Knvidia/os-interface.c:638:13:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KMALLOC_ATOMIC[m[K'
  638 |             [01;36m[KNV_KMALLOC_ATOMIC[m[K(*address, alloc_size);
      |             [01;36m[K^~~~~~~~~~~~~~~~~[m[K
[01m[K././common/inc/nv-linux.h:593:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  593 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[Knvidia/os-interface.c:644:13:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KMALLOC_NO_OOM[m[K'
  644 |             [01;36m[KNV_KMALLOC_NO_OOM[m[K(*address, alloc_size);
      |             [01;36m[K^~~~~~~~~~~~~~~~~[m[K
[01m[Knvidia/os-interface.c:[m[K In function '[01m[Kos_queue_work_item[m[K':
[01m[K././common/inc/nv-linux.h:578:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  578 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[Knvidia/os-interface.c:1185:5:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KMALLOC_ATOMIC[m[K'
 1185 |     [01;36m[KNV_KMALLOC_ATOMIC[m[K(oqd, sizeof(os_queue_data_t));
      |     [01;36m[K^~~~~~~~~~~~~~~~~[m[K
[01m[Knvidia/os-interface.c:[m[K In function '[01m[Kos_alloc_wait_queue[m[K':
[01m[K././common/inc/nv-linux.h:564:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  564 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[Knvidia/os-interface.c:2081:5:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KMALLOC[m[K'
 2081 |     [01;36m[KNV_KMALLOC[m[K(*wq, sizeof(os_wait_queue));
      |     [01;36m[K^~~~~~~~~~[m[K
  CC [M]  nvidia/libspdm_rand.o
  CC [M]  nvidia/libspdm_shash.o
  CC [M]  nvidia/libspdm_rsa.o
In file included from [01m[K././common/inc/nv-msi.h:27[m[K,
                 from [01m[Knvidia/nv-msi.c:24[m[K:
[01m[Knvidia/nv-msi.c:[m[K In function '[01m[Knv_init_msi[m[K':
[01m[K././common/inc/nv-linux.h:571:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  571 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[Knvidia/nv-msi.c:39:9:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KZALLOC[m[K'
   39 |         [01;36m[KNV_KZALLOC[m[K(nvl->irq_count, sizeof(nv_irq_count_info_t) * nvl->num_intr);
      |         [01;36m[K^~~~~~~~~~[m[K
[01m[Knvidia/nv-msi.c:[m[K In function '[01m[Knv_init_msix[m[K':
[01m[K././common/inc/nv-linux.h:564:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  564 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[Knvidia/nv-msi.c:90:5:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KMALLOC[m[K'
   90 |     [01;36m[KNV_KMALLOC[m[K(nvl->msix_entries, sizeof(struct msix_entry) * num_intr);
      |     [01;36m[K^~~~~~~~~~[m[K
[01m[K././common/inc/nv-linux.h:571:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  571 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[Knvidia/nv-msi.c:102:5:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KZALLOC[m[K'
  102 |     [01;36m[KNV_KZALLOC[m[K(nvl->irq_count, sizeof(nv_irq_count_info_t) * num_intr);
      |     [01;36m[K^~~~~~~~~~[m[K
[01m[Knvidia/libspdm_rand.c:34:6:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Klibspdm_random_seed[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
   34 | bool [01;35m[Klibspdm_random_seed[m[K(const uint8_t *seed, size_t seed_size)
      |      [01;35m[K^~~~~~~~~~~~~~~~~~~[m[K
  CC [M]  nvidia/libspdm_aead_aes_gcm.o
  CC [M]  nvidia/libspdm_sha.o
[01m[Knvidia/nv-mmap.c:333:5:[m[K [01;35m[Kwarning: [m[Kconflicting types for '[01m[Knv_encode_caching[m[K' due to enum/integer mismatch; have '[01m[Kint(pgprot_t *, NvU32,  nv_memory_type_t)[m[K' {aka '[01m[Kint(struct pgprot *, unsigned int,  nv_memory_type_t)[m[K'} [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wenum-int-mismatch-Wenum-int-mismatch]8;;[m[K]
  333 | int [01;35m[Knv_encode_caching[m[K(
      |     [01;35m[K^~~~~~~~~~~~~~~~~[m[K
In file included from [01m[K././common/inc/nv-linux.h:1777[m[K,
                 from [01m[Knvidia/nv-mmap.c:29[m[K:
[01m[K././common/inc/nv-proto.h:44:13:[m[K [01;36m[Knote: [m[Kprevious declaration of '[01m[Knv_encode_caching[m[K' with type '[01m[Kint(pgprot_t *, NvU32,  NvU32)[m[K' {aka '[01m[Kint(struct pgprot *, unsigned int,  unsigned int)[m[K'}
   44 | int         [01;36m[Knv_encode_caching[m[K           (pgprot_t *, NvU32, NvU32);
      |             [01;36m[K^~~~~~~~~~~~~~~~~[m[K
  CC [M]  nvidia/libspdm_hmac_sha.o
  CC [M]  nvidia/libspdm_internal_crypt_lib.o
  CC [M]  nvidia/libspdm_hkdf_sha.o
  CC [M]  nvidia/libspdm_ec.o
  CC [M]  nvidia/libspdm_x509.o
  CC [M]  nvidia/libspdm_rsa_ext.o
  CC [M]  nvidia/nvlink_linux.o
  CC [M]  nvidia/nvlink_caps.o
  CC [M]  nvidia/linux_nvswitch.o
[01m[Knvidia/libspdm_internal_crypt_lib.c:31:6:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Klibspdm_check_crypto_backend[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
   31 | bool [01;35m[Klibspdm_check_crypto_backend[m[K(void)
      |      [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
  CC [M]  nvidia/procfs_nvswitch.o
  CC [M]  nvidia/i2c_nvswitch.o
  CC [M]  nvidia-uvm/uvm_common.o
  CC [M]  nvidia-uvm/uvm_linux.o
[01m[Knvidia/libspdm_hkdf_sha.c:29:6:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Klibspdm_hkdf_sha256_extract_and_expand[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
   29 | bool [01;35m[Klibspdm_hkdf_sha256_extract_and_expand[m[K(const uint8_t *key, size_t key_size,
      |      [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Knvidia/libspdm_hkdf_sha.c:57:6:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Klibspdm_hkdf_sha384_extract_and_expand[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
   57 | bool [01;35m[Klibspdm_hkdf_sha384_extract_and_expand[m[K(const uint8_t *key, size_t key_size,
      |      [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Knvidia/libspdm_hkdf_sha.c:85:6:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Klibspdm_hkdf_sha512_extract_and_expand[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
   85 | bool [01;35m[Klibspdm_hkdf_sha512_extract_and_expand[m[K(const uint8_t *key, size_t key_size,
      |      [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
  CC [M]  nvidia-uvm/nvstatus.o
  CC [M]  nvidia-uvm/nvCpuUuid.o
[01m[Knvidia/libspdm_ec.c:36:6:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Klibspdm_ec_set_pub_key[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
   36 | bool [01;35m[Klibspdm_ec_set_pub_key[m[K(void *ec_context, const uint8_t *public_key,
      |      [01;35m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Knvidia/libspdm_ec.c:46:6:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Klibspdm_ec_get_pub_key[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
   46 | bool [01;35m[Klibspdm_ec_get_pub_key[m[K(void *ec_context, uint8_t *public_key,
      |      [01;35m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Knvidia/libspdm_ec.c:60:6:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Klibspdm_ec_check_key[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
   60 | bool [01;35m[Klibspdm_ec_check_key[m[K(const void *ec_context)
      |      [01;35m[K^~~~~~~~~~~~~~~~~~~~[m[K
  CC [M]  nvidia-uvm/nv-kthread-q.o
  CC [M]  nvidia-uvm/nv-kthread-q-selftest.o
  CC [M]  nvidia-uvm/uvm.o
  CC [M]  nvidia-uvm/uvm_tools.o
  CC [M]  nvidia-uvm/uvm_global.o
  CC [M]  nvidia-uvm/uvm_gpu.o
  CC [M]  nvidia-uvm/uvm_gpu_isr.o
[01m[Knvidia/libspdm_x509.c:35:6:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Klibspdm_x509_construct_certificate[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
   35 | bool [01;35m[Klibspdm_x509_construct_certificate[m[K(const uint8_t *cert, size_t cert_size,
      |      [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Knvidia/libspdm_x509.c:42:6:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Klibspdm_x509_construct_certificate_stack[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
   42 | bool [01;35m[Klibspdm_x509_construct_certificate_stack[m[K(uint8_t **x509_stack, ...)
      |      [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Knvidia/libspdm_x509.c:48:6:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Klibspdm_x509_free[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
   48 | void [01;35m[Klibspdm_x509_free[m[K(void *x509_cert)
      |      [01;35m[K^~~~~~~~~~~~~~~~~[m[K
[01m[Knvidia/libspdm_x509.c:53:6:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Klibspdm_x509_stack_free[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
   53 | void [01;35m[Klibspdm_x509_stack_free[m[K(void *x509_stack)
      |      [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Knvidia/libspdm_x509.c:111:6:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Klibspdm_x509_get_common_name[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
  111 | bool [01;35m[Klibspdm_x509_get_common_name[m[K(const uint8_t *cert, size_t cert_size,
      |      [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Knvidia/libspdm_x509.c:120:1:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Klibspdm_x509_get_organization_name[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
  120 | [01;35m[Klibspdm_x509_get_organization_name[m[K(const uint8_t *cert, size_t cert_size,
      | [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Knvidia/libspdm_x509.c:340:6:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Klibspdm_x509_get_tbs_cert[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
  340 | bool [01;35m[Klibspdm_x509_get_tbs_cert[m[K(const uint8_t *cert, size_t cert_size,
      |      [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Knvidia/libspdm_x509.c:371:1:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Klibspdm_x509_get_issuer_common_name[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
  371 | [01;35m[Klibspdm_x509_get_issuer_common_name[m[K(const uint8_t *cert, size_t cert_size,
      | [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Knvidia/libspdm_x509.c:380:1:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Klibspdm_x509_get_issuer_orgnization_name[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
  380 | [01;35m[Klibspdm_x509_get_issuer_orgnization_name[m[K(const uint8_t *cert, size_t cert_size,
      | [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Knvidia/libspdm_x509.c:388:6:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Klibspdm_x509_get_signature_algorithm[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
  388 | bool [01;35m[Klibspdm_x509_get_signature_algorithm[m[K(const uint8_t *cert,
      |      [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Knvidia/libspdm_x509.c:449:6:[m[K [01;35m[Kwarning: [m[Kno previous prototype for '[01m[Klibspdm_gen_x509_csr[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes]8;;[m[K]
  449 | bool [01;35m[Klibspdm_gen_x509_csr[m[K(size_t hash_nid, size_t asym_nid,
      |      [01;35m[K^~~~~~~~~~~~~~~~~~~~[m[K
  CC [M]  nvidia-uvm/uvm_procfs.o
In file included from [01m[K././common/inc/nv-dmabuf.h:27[m[K,
                 from [01m[Knvidia/nv-dmabuf.c:24[m[K:
[01m[Knvidia/nv-dmabuf.c:[m[K In function '[01m[Knv_dma_buf_alloc_file_private[m[K':
[01m[K././common/inc/nv-linux.h:571:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  571 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[Knvidia/nv-dmabuf.c:139:5:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KZALLOC[m[K'
  139 |     [01;36m[KNV_KZALLOC[m[K(priv, sizeof(nv_dma_buf_file_private_t));
      |     [01;36m[K^~~~~~~~~~[m[K
[01m[Knvidia/nv-dmabuf.c:[m[K In function '[01m[Knv_dma_buf_map_pages[m[K':
[01m[K././common/inc/nv-linux.h:571:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  571 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[Knvidia/nv-dmabuf.c:665:5:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KZALLOC[m[K'
  665 |     [01;36m[KNV_KZALLOC[m[K(sgt, sizeof(struct sg_table));
      |     [01;36m[K^~~~~~~~~~[m[K
  CC [M]  nvidia-uvm/uvm_va_space.o
[01m[Knvidia/nv-dmabuf.c:[m[K In function '[01m[Knv_dma_buf_map_pfns[m[K':
[01m[K././common/inc/nv-linux.h:571:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  571 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[Knvidia/nv-dmabuf.c:749:5:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KZALLOC[m[K'
  749 |     [01;36m[KNV_KZALLOC[m[K(sgt, sizeof(struct sg_table));
      |     [01;36m[K^~~~~~~~~~[m[K
  CC [M]  nvidia-uvm/uvm_va_space_mm.o
In file included from [01m[Knvidia/nv-caps.c:24[m[K:
[01m[Knvidia/nv-caps.c:[m[K In function '[01m[Knv_cap_procfs_open[m[K':
[01m[K././common/inc/nv-linux.h:564:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  564 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[Knvidia/nv-caps.c:435:5:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KMALLOC[m[K'
  435 |     [01;36m[KNV_KMALLOC[m[K(private, sizeof(nv_cap_file_private_t));
      |     [01;36m[K^~~~~~~~~~[m[K
[01m[Knvidia/nv-caps.c:[m[K In function '[01m[Knv_cap_alloc[m[K':
[01m[K././common/inc/nv-linux.h:564:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  564 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[Knvidia/nv-caps.c:635:5:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KMALLOC[m[K'
  635 |     [01;36m[KNV_KMALLOC[m[K(cap, sizeof(nv_cap_t));
      |     [01;36m[K^~~~~~~~~~[m[K
[01m[K././common/inc/nv-linux.h:564:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  564 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[Knvidia/nv-caps.c:642:5:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KMALLOC[m[K'
  642 |     [01;36m[KNV_KMALLOC[m[K(cap->path, len);
      |     [01;36m[K^~~~~~~~~~[m[K
[01m[K././common/inc/nv-linux.h:564:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  564 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[Knvidia/nv-caps.c:654:5:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KMALLOC[m[K'
  654 |     [01;36m[KNV_KMALLOC[m[K(cap->name, len);
      |     [01;36m[K^~~~~~~~~~[m[K
[01m[Knvidia/nv-caps.c:[m[K In function '[01m[Knv_cap_init[m[K':
[01m[K././common/inc/nv-linux.h:564:37:[m[K [01;35m[Kwarning: [m[Ksuggest braces around empty body in an '[01m[Kif[m[K' statement [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body]8;;[m[K]
  564 |             NV_MEMDBG_ADD(ptr, size)[01;35m[K;[m[K \
      |                                     [01;35m[K^[m[K
[01m[Knvidia/nv-caps.c:759:5:[m[K [01;36m[Knote: [m[Kin expansion of macro '[01m[KNV_KMALLOC[m[K'
  759 |     [01;36m[KNV_KMALLOC[m[K(name, (strlen(path) + strlen(dir)) + 1);
      |     [01;36m[K^~~~~~~~~~[m[K
  CC [M]  nvidia-uvm/uvm_gpu_semaphore.o
  CC [M]  nvidia-uvm/uvm_mem.o
  CC [M]  nvidia-uvm/uvm_rm_mem.o
  CC [M]  nvidia-uvm/uvm_channel.o
[01m[Knvidia/nv-dmabuf.c:[m[K In function '[01m[Knv_dma_buf_map[m[K':
[01m[Knvidia/nv-dmabuf.c:844:9:[m[K [01;31m[Kerror: [m[Kimplicit declaration of function '[01m[Kdma_buf_attachment_is_dynamic[m[K' [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration]8;;[m[K]
  844 |         [01;31m[Kdma_buf_attachment_is_dynamic[m[K(attachment) &&
      |         [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
  CC [M]  nvidia-uvm/uvm_lock.o
  CC [M]  nvidia-uvm/uvm_hal.o
make[5]: *** [/nix/store/2l0bd52ch90r0r1msj0banw4smii8igk-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: nvidia/nv-dmabuf.o] Error 1
make[5]: *** Waiting for unfinished jobs....
In function '[01m[Kinit_procfs_dirs[m[K',
    inlined from '[01m[Kinit_gpu[m[K' at [01m[Knvidia-uvm/uvm_gpu.c:1520:14[m[K,
    inlined from '[01m[Kadd_gpu[m[K' at [01m[Knvidia-uvm/uvm_gpu.c:2766:14[m[K,
    inlined from '[01m[Kgpu_retain_by_uuid_locked[m[K' at [01m[Knvidia-uvm/uvm_gpu.c:2904:18[m[K,
    inlined from '[01m[Kuvm_gpu_retain_by_uuid[m[K' at [01m[Knvidia-uvm/uvm_gpu.c:2934:14[m[K:
[01m[Knvidia-uvm/uvm_gpu.c:1044:10:[m[K [01;35m[Kwarning: [m[Kargument to variable-length array is too large [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-vla-larger-than-Wvla-larger-than=]8;;[m[K]
 1044 |     char [01;35m[Kuuid_buffer[m[K[max(UVM_PARENT_GPU_UUID_STRING_LENGTH, UVM_GPU_UUID_STRING_LENGTH)];
      |          [01;35m[K^~~~~~~~~~~[m[K
[01m[Knvidia-uvm/uvm_gpu.c:1044:10:[m[K [01;36m[Knote: [m[Klimit is 1 bytes, but argument is 41
[01m[Knvidia-uvm/uvm_gpu.c:1045:10:[m[K [01;35m[Kwarning: [m[Kargument to variable-length array is too large [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-vla-larger-than-Wvla-larger-than=]8;;[m[K]
 1045 |     char [01;35m[Kgpu_dir_name[m[K[sizeof(symlink_name) + sizeof(uuid_buffer) + 1];
      |          [01;35m[K^~~~~~~~~~~~[m[K
[01m[Knvidia-uvm/uvm_gpu.c:1045:10:[m[K [01;36m[Knote: [m[Klimit is 1 bytes, but argument is 58
make[4]: *** [/nix/store/2l0bd52ch90r0r1msj0banw4smii8igk-linux-6.16-dev/lib/modules/6.16.0/source/Makefile:2003: .] Error 2
make[3]: *** [/nix/store/2l0bd52ch90r0r1msj0banw4smii8igk-linux-6.16-dev/lib/modules/6.16.0/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory '/build/source/kernel-open'
make[2]: *** [Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/nix/store/2l0bd52ch90r0r1msj0banw4smii8igk-linux-6.16-dev/lib/modules/6.16.0/source'
make[1]: *** [Makefile:115: modules] Error 2
make[1]: Leaving directory '/build/source/kernel-open'
make: *** [Makefile:59: modules] Error 2
```
