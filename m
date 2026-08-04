From: "Ink-Sakura" <Ink-Sakura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blender: crashes at startup with vulkan backend
Date: Tue, 04 Aug 2026 15:40:49 +0000
Message-ID: <549184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549184
X-GitHub-Login: Ink-Sakura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

It launches normally with opengl. But there's an other problem in opengl, I don't know if they are related so I split it into https://github.com/NixOS/nixpkgs/issues/549185.


### Steps to reproduce

/

### Expected behaviour

/

### Screenshots

_No response_

### Relevant log output

```console
Coredump(cuda not selected):


Stack trace of thread 55758:
#0  0x0000734fabd98787 _ZNSt17_Function_handlerIFvPKjEZN8spvtools3opt17AggressiveDCEPass21AddOperandsToWorkListEPKNS4_11InstructionEEUlS1_E_E9_M_invokeERKSt9_Any_dataOS1_ (libglslang.so.16 + 0x4bb787)
#1  0x0000734fabcfbcc0 _ZNSt17_Function_handlerIFbPKjEZNK8spvtools3opt11Instruction11ForEachInIdERKSt8functionIFvS1_EEEUlS1_E_E9_M_invokeERKSt9_Any_dataOS1_ (libglslang.so.16 + 0x41ecc0)
#2  0x0000734fabd97dd3 _ZN8spvtools3opt17AggressiveDCEPass21AddOperandsToWorkListEPKNS0_11InstructionE (libglslang.so.16 + 0x4badd3)
#3  0x0000734fabd9b7e6 _ZN8spvtools3opt17AggressiveDCEPass15ProcessWorkListEPNS0_8FunctionE (libglslang.so.16 + 0x4be7e6)
#4  0x0000734fabd9b9a8 _ZN8spvtools3opt17AggressiveDCEPass13AggressiveDCEEPNS0_8FunctionE (libglslang.so.16 + 0x4be9a8)
#5  0x0000734fabd9c835 _ZN8spvtools3opt17AggressiveDCEPass11ProcessImplEv (libglslang.so.16 + 0x4bf835)
#6  0x0000734fabce1cb9 _ZN8spvtools3opt4Pass3RunEPNS0_9IRContextE (libglslang.so.16 + 0x404cb9)
#7  0x0000734fabce5d4a _ZN8spvtools3opt11PassManager3RunEPNS0_9IRContextE (libglslang.so.16 + 0x408d4a)
#8  0x0000734fabcd8b3d _ZNK8spvtools9Optimizer3RunEPKjmPSt6vectorIjSaIjEEP23spv_optimizer_options_t (libglslang.so.16 + 0x3fbb3d)
#9  0x0000734fce49d7e9 _ZN12shaderc_util18SpirvToolsOptimizeENS_8Compiler9TargetEnvENS0_16TargetEnvVersionERKSt6vectorINS_6PassIdESaIS4_EERN8spvtools16OptimizerOptionsEPS3_IjSaIjEEPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE (libshaderc_shared.so.1 + 0x177e9)
#10 0x0000734fce499c62 _ZNK12shaderc_util8Compiler7CompileERKNS_12string_pieceE11EShLanguageRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcRKSt8functionIFS4_PSoS3_EERNS_16CountingIncluderENS0_10OutputTypeESG_PmSO_ (libshaderc_shared.so.1 + 0x13c62)
#11 0x0000734fce48f63b _ZN12_GLOBAL__N_1L28CompileToSpecifiedOutputTypeEP16shaderc_compilerPKcm19shaderc_shader_kindS3_S3_P23shaderc_compile_optionsN12shaderc_util8Compiler10OutputTypeE (libshaderc_shared.so.1 + 0x963b)
#12 0x0000734fce48ff3e shaderc_compile_into_spv (libshaderc_shared.so.1 + 0x9f3e)
#13 0x00005f76acfb1e2e _ZN7blender3gpu16VKShaderCompiler14compile_moduleERNS0_8VKShaderE19shaderc_shader_kindRNS0_14VKShaderModuleE (.blender-wrapped + 0x1657e2e)
#14 0x00005f76acfb0340 _ZN7blender3gpu8VKShader19build_shader_moduleENS_11MutableSpanINS_13StringRefNullEEE19shaderc_shader_kindRNS0_14VKShaderModuleE (.blender-wrapped + 0x1656340)
#15 0x00005f76acd403b6 _ZN7blender3gpu14ShaderCompiler7compileERKNS0_6shader16ShaderCreateInfoEb (.blender-wrapped + 0x13e63b6)
#16 0x00005f76acd491b8 _ZN7blender3gpu12StaticShader3getEv (.blender-wrapped + 0x13ef1b8)
#17 0x00005f76ad369db9 _ZN7blender9workbench10OpaquePass4syncERKNS0_10SceneStateERNS0_14SceneResourcesE (.blender-wrapped + 0x1a0fdb9)
#18 0x00005f76ad358d9f _ZN7blender9workbench8Instance10begin_syncEv (.blender-wrapped + 0x19fed9f)
#19 0x00005f76ad28bfd1 _ZN7blender10DRWContext21engines_init_and_syncESt8functionIFvRNS_17DupliCacheManagerERNS_15ExtractionGraphEEE (.blender-wrapped + 0x1931fd1)
#20 0x00005f76ad28d627 _ZN7blenderL23drw_draw_render_loop_3dERNS_10DRWContextEPNS_16RenderEngineTypeE (.blender-wrapped + 0x1933627)
#21 0x00005f76ad28e7a4 _ZN7blender13DRW_draw_viewEPKNS_8bContextE (.blender-wrapped + 0x19347a4)
#22 0x00005f76af005ce7 _ZN7blender23view3d_main_region_drawEPKNS_8bContextEPNS_7ARegionE (.blender-wrapped + 0x36abce7)
#23 0x00005f76ae0a0364 _ZN7blender17ED_region_do_drawEPNS_8bContextEPNS_7ARegionE (.blender-wrapped + 0x2746364)
#24 0x00005f76ad100605 _ZN7blenderL22wm_draw_area_offscreenEPNS_8bContextEPNS_8wmWindowEPNS_7ScrAreaEb (.blender-wrapped + 0x17a6605)
#25 0x00005f76ad10237d _ZN7blender14wm_draw_updateEPNS_8bContextE (.blender-wrapped + 0x17a837d)
#26 0x00005f76ad0ff4e0 _ZN7blender7WM_mainEPNS_8bContextE (.blender-wrapped + 0x17a54e0)
#27 0x00005f76ac0914bc main (.blender-wrapped + 0x7374bc)
#28 0x0000734faec7c285 __libc_start_call_main (libc.so.6 + 0x2b285)
#29 0x0000734faec7c338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
#30 0x00005f76ac0b5d85 _start (.blender-wrapped + 0x75bd85)

Stack trace of thread 55765:
#0  0x0000734faecf6a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
#1  0x0000734faecea10c __internal_syscall_cancel (libc.so.6 + 0x9910c)
#2  0x0000734faecea88c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
#3  0x0000734faecf68f8 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0xa58f8)
#4  0x0000734faf337425 _ZN13IlmThread_3_49Semaphore4waitEv (libIlmThread-3_4.so.33 + 0x7425)
#5  0x0000734faf3351b9 _ZN13IlmThread_3_412_GLOBAL__N_125DefaultThreadPoolProvider10threadLoopESt10shared_ptrINS0_21DefaultThreadPoolDataEE (libIlmThread-3_4.so.33 + 0x51b9)
#6  0x0000734faf335719 _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMN13IlmThread_3_412_GLOBAL__N_125DefaultThreadPoolProviderEFvSt10shared_ptrINS4_21DefaultThreadPoolDataEEEPS5_S8_EEEEE6_M_runEv (libIlmThread-3_4.so.33 + 0x5719)
#7  0x0000734faef4cea4 execute_native_thread_routine (libstdc++.so.6 + 0xf2ea4)
#8  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#9  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55771:
#0  0x0000734faecf6a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
#1  0x0000734faecea10c __internal_syscall_cancel (libc.so.6 + 0x9910c)
#2  0x0000734faecea184 __syscall_cancel (libc.so.6 + 0x99184)
#3  0x0000734faed75375 epoll_wait (libc.so.6 + 0x124375)
#4  0x0000734f8e036c95 impl_pollfd_wait (libspa-support.so + 0x2cc95)
#5  0x0000734f8e01373b loop_iterate (libspa-support.so + 0x973b)
#6  0x0000734f9f2704c1 do_loop (libpipewire-0.3.so.0 + 0xc54c1)
#7  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#8  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55783:
#0  0x0000734faecf6a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
#1  0x0000734faecea10c __internal_syscall_cancel (libc.so.6 + 0x9910c)
#2  0x0000734faecea88c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
#3  0x0000734faeced500 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9c500)
#4  0x0000734f1fc654ac n/a (libnvidia-glcore.so.580.173.02 + 0xa104ac)
#5  0x0000734f200d30c2 n/a (libnvidia-glcore.so.580.173.02 + 0xe7e0c2)
#6  0x0000734f1fc65664 n/a (libnvidia-glcore.so.580.173.02 + 0xa10664)
#7  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#8  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55786:
#0  0x0000734faecf6a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
#1  0x0000734faecea10c __internal_syscall_cancel (libc.so.6 + 0x9910c)
#2  0x0000734faecea88c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
#3  0x0000734faeced500 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9c500)
#4  0x0000734f1fc654ac n/a (libnvidia-glcore.so.580.173.02 + 0xa104ac)
#5  0x0000734f201e2c79 n/a (libnvidia-glcore.so.580.173.02 + 0xf8dc79)
#6  0x0000734f201ccb66 n/a (libnvidia-glcore.so.580.173.02 + 0xf77b66)
#7  0x0000734f1fc65664 n/a (libnvidia-glcore.so.580.173.02 + 0xa10664)
#8  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#9  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55787:
#0  0x0000734faecf6a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
#1  0x0000734faecea10c __internal_syscall_cancel (libc.so.6 + 0x9910c)
#2  0x0000734faecea88c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
#3  0x0000734faeced500 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9c500)
#4  0x00005f76acb14dce _ZN7blender28BLI_thread_queue_pop_timeoutEPNS_11ThreadQueueEi (.blender-wrapped + 0x11badce)
#5  0x00005f76acf847d9 _ZN7blender3gpu8VKDevice17submission_runnerEPNS_8TaskPoolEPv (.blender-wrapped + 0x162a7d9)
#6  0x00005f76acb0eb38 _ZN7blender8TaskPool19background_task_runEPv (.blender-wrapped + 0x11b4b38)
#7  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#8  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55795:
#0  0x0000734fab9af870 n/a (libglslang.so.16 + 0xd2870)
#1  0x0000734fabe9abd2 _ZNSt17_Function_handlerIFbPjEZN8spvtools3opt10InlinePass17CloneSameBlockOpsEPSt10unique_ptrINS3_11InstructionESt14default_deleteIS6_EEPSt13unordered_mapIjjSt4hashIjESt8equal_toIjESaISt4pairIKjjEEEPSB_IjPS6_SD_SF_SaISG_ISH_SM_EEEPS5_INS3_10BasicBlockES7_ISR_EEEUlS0_E_E10_M_managerERSt9_Any_dataRKSX_St18_Manager_operation (libglslang.so.16 + 0x5bdbd2)
#2  0x0000734fabe9c6fd _ZN8spvtools3opt10InlinePass17CloneSameBlockOpsEPSt10unique_ptrINS0_11InstructionESt14default_deleteIS3_EEPSt13unordered_mapIjjSt4hashIjESt8equal_toIjESaISt4pairIKjjEEEPS8_IjPS3_SA_SC_SaISD_ISE_SJ_EEEPS2_INS0_10BasicBlockES4_ISO_EE (libglslang.so.16 + 0x5bf6fd)
#3  0x0000734fabe9fa72 _ZN8spvtools3opt10InlinePass32MoveCallerInstsAfterFunctionCallEPSt13unordered_mapIjPNS0_11InstructionESt4hashIjESt8equal_toIjESaISt4pairIKjS4_EEEPS2_IjjS6_S8_SaIS9_ISA_jEEEPSt10unique_ptrINS0_10BasicBlockESt14default_deleteISK_EENS0_15InstructionList8iteratorEb (libglslang.so.16 + 0x5c2a72)
#4  0x0000734fabea753b _ZN8spvtools3opt10InlinePass13GenInlineCodeEPSt6vectorISt10unique_ptrINS0_10BasicBlockESt14default_deleteIS4_EESaIS7_EEPS2_IS3_INS0_11InstructionES5_ISB_EESaISD_EENS0_15InstructionList8iteratorENS0_18UptrVectorIteratorIS4_Lb0EEE (libglslang.so.16 + 0x5ca53b)
#5  0x0000734fabe94e9f _ZN8spvtools3opt20InlineExhaustivePass16InlineExhaustiveEPNS0_8FunctionE (libglslang.so.16 + 0x5b7e9f)
#6  0x0000734fabe96f98 _ZNSt17_Function_handlerIFbPN8spvtools3opt8FunctionEEZNS1_20InlineExhaustivePass11ProcessImplEvEUlS3_E_E9_M_invokeERKSt9_Any_dataOS3_ (libglslang.so.16 + 0x5b9f98)
#7  0x0000734fabede910 _ZN8spvtools3opt9IRContext24ProcessCallTreeFromRootsERSt8functionIFbPNS0_8FunctionEEEPSt5queueIjSt5dequeIjSaIjEEE (libglslang.so.16 + 0x601910)
#8  0x0000734fabedf482 _ZN8spvtools3opt9IRContext24ProcessReachableCallTreeERSt8functionIFbPNS0_8FunctionEEE (libglslang.so.16 + 0x602482)
#9  0x0000734fabe94c90 _ZN8spvtools3opt20InlineExhaustivePass11ProcessImplEv (libglslang.so.16 + 0x5b7c90)
#10 0x0000734fabce1cb9 _ZN8spvtools3opt4Pass3RunEPNS0_9IRContextE (libglslang.so.16 + 0x404cb9)
#11 0x0000734fabce5d4a _ZN8spvtools3opt11PassManager3RunEPNS0_9IRContextE (libglslang.so.16 + 0x408d4a)
#12 0x0000734fabcd8b3d _ZNK8spvtools9Optimizer3RunEPKjmPSt6vectorIjSaIjEEP23spv_optimizer_options_t (libglslang.so.16 + 0x3fbb3d)
#13 0x0000734fce49d7e9 _ZN12shaderc_util18SpirvToolsOptimizeENS_8Compiler9TargetEnvENS0_16TargetEnvVersionERKSt6vectorINS_6PassIdESaIS4_EERN8spvtools16OptimizerOptionsEPS3_IjSaIjEEPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE (libshaderc_shared.so.1 + 0x177e9)
#14 0x0000734fce499c62 _ZNK12shaderc_util8Compiler7CompileERKNS_12string_pieceE11EShLanguageRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcRKSt8functionIFS4_PSoS3_EERNS_16CountingIncluderENS0_10OutputTypeESG_PmSO_ (libshaderc_shared.so.1 + 0x13c62)
#15 0x0000734fce48f63b _ZN12_GLOBAL__N_1L28CompileToSpecifiedOutputTypeEP16shaderc_compilerPKcm19shaderc_shader_kindS3_S3_P23shaderc_compile_optionsN12shaderc_util8Compiler10OutputTypeE (libshaderc_shared.so.1 + 0x963b)
#16 0x0000734fce48ff3e shaderc_compile_into_spv (libshaderc_shared.so.1 + 0x9f3e)
#17 0x00005f76acfb1e2e _ZN7blender3gpu16VKShaderCompiler14compile_moduleERNS0_8VKShaderE19shaderc_shader_kindRNS0_14VKShaderModuleE (.blender-wrapped + 0x1657e2e)
#18 0x00005f76acfb0340 _ZN7blender3gpu8VKShader19build_shader_moduleENS_11MutableSpanINS_13StringRefNullEEE19shaderc_shader_kindRNS0_14VKShaderModuleE (.blender-wrapped + 0x1656340)
#19 0x00005f76acd3fd36 _ZN7blender3gpu14ShaderCompiler7compileERKNS0_6shader16ShaderCreateInfoEb (.blender-wrapped + 0x13e5d36)
#20 0x00005f76acd422ce _ZN7blender3gpu14ShaderCompiler7do_workERNS1_12ParallelWorkE (.blender-wrapped + 0x13e82ce)
#21 0x00005f76ace73ac3 _ZN7blender3gpu9GPUWorker3runESt10shared_ptrINS0_19GPUSecondaryContextEE (.blender-wrapped + 0x1519ac3)
#22 0x00005f76ace73c8b _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZN7blender3gpu9GPUWorkerC4EjNS5_11ContextTypeEPFvPvEEUlvE_EEEEE6_M_runEv (.blender-wrapped + 0x1519c8b)
#23 0x0000734faef4cea4 execute_native_thread_routine (libstdc++.so.6 + 0xf2ea4)
#24 0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#25 0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55788:
#0  0x0000734faef36da8 _ZSt29_Rb_tree_insert_and_rebalancebPSt18_Rb_tree_node_baseS0_RS_ (libstdc++.so.6 + 0xdcda8)
#1  0x0000734fabe2b16b _ZN8spvtools3opt8analysis13DefUseManager14AnalyzeInstUseEPNS0_11InstructionE (libglslang.so.16 + 0x54e16b)
#2  0x0000734fabe7e664 _ZNSt17_Function_handlerIFbPN8spvtools3opt11InstructionEEZNS1_8Function11ForEachInstERKSt8functionIFvS3_EEbbEUlS3_E_E9_M_invokeERKSt9_Any_dataOS3_ (libglslang.so.16 + 0x5a1664)
#3  0x0000734fabe7ec3c _ZN8spvtools3opt8Function13WhileEachInstERKSt8functionIFbPNS0_11InstructionEEEbb (libglslang.so.16 + 0x5a1c3c)
#4  0x0000734fabe7ee2f _ZN8spvtools3opt8Function11ForEachInstERKSt8functionIFvPNS0_11InstructionEEEbb (libglslang.so.16 + 0x5a1e2f)
#5  0x0000734fabf5fea7 _ZN8spvtools3opt6Module11ForEachInstERKSt8functionIFvPNS0_11InstructionEEEb (libglslang.so.16 + 0x682ea7)
#6  0x0000734fabe2a152 _ZN8spvtools3opt8analysis13DefUseManager13AnalyzeDefUseEPNS0_6ModuleE (libglslang.so.16 + 0x54d152)
#7  0x0000734fabd1decd _ZN8spvtools3opt9IRContext18BuildDefUseManagerEv (libglslang.so.16 + 0x440ecd)
#8  0x0000734fabd994d8 _ZN8spvtools3opt17AggressiveDCEPass37InitializeModuleScopeLiveInstructionsEv (libglslang.so.16 + 0x4bc4d8)
#9  0x0000734fabd9c803 _ZN8spvtools3opt17AggressiveDCEPass11ProcessImplEv (libglslang.so.16 + 0x4bf803)
#10 0x0000734fabce1cb9 _ZN8spvtools3opt4Pass3RunEPNS0_9IRContextE (libglslang.so.16 + 0x404cb9)
#11 0x0000734fabce5d4a _ZN8spvtools3opt11PassManager3RunEPNS0_9IRContextE (libglslang.so.16 + 0x408d4a)
#12 0x0000734fabcd8b3d _ZNK8spvtools9Optimizer3RunEPKjmPSt6vectorIjSaIjEEP23spv_optimizer_options_t (libglslang.so.16 + 0x3fbb3d)
#13 0x0000734fce49d7e9 _ZN12shaderc_util18SpirvToolsOptimizeENS_8Compiler9TargetEnvENS0_16TargetEnvVersionERKSt6vectorINS_6PassIdESaIS4_EERN8spvtools16OptimizerOptionsEPS3_IjSaIjEEPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE (libshaderc_shared.so.1 + 0x177e9)
#14 0x0000734fce499c62 _ZNK12shaderc_util8Compiler7CompileERKNS_12string_pieceE11EShLanguageRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcRKSt8functionIFS4_PSoS3_EERNS_16CountingIncluderENS0_10OutputTypeESG_PmSO_ (libshaderc_shared.so.1 + 0x13c62)
#15 0x0000734fce48f63b _ZN12_GLOBAL__N_1L28CompileToSpecifiedOutputTypeEP16shaderc_compilerPKcm19shaderc_shader_kindS3_S3_P23shaderc_compile_optionsN12shaderc_util8Compiler10OutputTypeE (libshaderc_shared.so.1 + 0x963b)
#16 0x0000734fce48ff3e shaderc_compile_into_spv (libshaderc_shared.so.1 + 0x9f3e)
#17 0x00005f76acfb1e2e _ZN7blender3gpu16VKShaderCompiler14compile_moduleERNS0_8VKShaderE19shaderc_shader_kindRNS0_14VKShaderModuleE (.blender-wrapped + 0x1657e2e)
#18 0x00005f76acfb0340 _ZN7blender3gpu8VKShader19build_shader_moduleENS_11MutableSpanINS_13StringRefNullEEE19shaderc_shader_kindRNS0_14VKShaderModuleE (.blender-wrapped + 0x1656340)
#19 0x00005f76acd3fd36 _ZN7blender3gpu14ShaderCompiler7compileERKNS0_6shader16ShaderCreateInfoEb (.blender-wrapped + 0x13e5d36)
#20 0x00005f76acd422ce _ZN7blender3gpu14ShaderCompiler7do_workERNS1_12ParallelWorkE (.blender-wrapped + 0x13e82ce)
#21 0x00005f76ace73ac3 _ZN7blender3gpu9GPUWorker3runESt10shared_ptrINS0_19GPUSecondaryContextEE (.blender-wrapped + 0x1519ac3)
#22 0x00005f76ace73c8b _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZN7blender3gpu9GPUWorkerC4EjNS5_11ContextTypeEPFvPvEEUlvE_EEEEE6_M_runEv (.blender-wrapped + 0x1519c8b)
#23 0x0000734faef4cea4 execute_native_thread_routine (libstdc++.so.6 + 0xf2ea4)
#24 0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#25 0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55790:
#0  0x0000734faba1df41 _ZN7glslang17TSymbolTableLevel6insertERNS_7TSymbolEbRKNSt7__cxx1112basic_stringIcSt11char_traitsIcENS_14pool_allocatorIcEEEE (libglslang.so.16 + 0x140f41)
#1  0x0000734faba1e56c _ZN7glslang12TSymbolTable6insertERNS_7TSymbolE (libglslang.so.16 + 0x14156c)
#2  0x0000734fabad0632 _ZN7glslang13TParseContext15declareNonArrayERKNS_10TSourceLocERKNSt7__cxx1112basic_stringIcSt11char_traitsIcENS_14pool_allocatorIcEEEERKNS_5TTypeE (libglslang.so.16 + 0x1f3632)
#3  0x0000734fabafe83a _ZN7glslang13TParseContext15declareVariableERKNS_10TSourceLocERNSt7__cxx1112basic_stringIcSt11char_traitsIcENS_14pool_allocatorIcEEEERKNS_11TPublicTypeEPNS_11TArraySizesEPNS_12TIntermTypedE (libglslang.so.16 + 0x22183a)
#4  0x0000734fab9c8cf1 _Z7yyparsePN7glslang13TParseContextE (libglslang.so.16 + 0xebcf1)
#5  0x0000734faba9e619 _ZN7glslang13TParseContext18parseShaderStringsERNS_10TPpContextERNS_13TInputScannerEb (libglslang.so.16 + 0x1c1619)
#6  0x0000734fabb28ed6 _ZN12_GLOBAL__N_1L15ProcessDeferredINS_11DoFullParseEEEbP9TCompilerPKPKciPKiS7_S5_20EShOptimizationLevelPK16TBuiltInResourcei8EProfilebib11EShMessagesRN7glslang13TIntermediateERT_bRNSG_7TShader8IncluderENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKNSG_12TEnvironmentEb.constprop.0.isra.0 (libglslang.so.16 + 0x24bed6)
#7  0x0000734fabb29a93 _ZN7glslang7TShader5parseEPK16TBuiltInResourcei8EProfilebb11EShMessagesRNS0_8IncluderE (libglslang.so.16 + 0x24ca93)
#8  0x0000734fce499999 _ZNK12shaderc_util8Compiler7CompileERKNS_12string_pieceE11EShLanguageRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcRKSt8functionIFS4_PSoS3_EERNS_16CountingIncluderENS0_10OutputTypeESG_PmSO_ (libshaderc_shared.so.1 + 0x13999)
#9  0x0000734fce48f63b _ZN12_GLOBAL__N_1L28CompileToSpecifiedOutputTypeEP16shaderc_compilerPKcm19shaderc_shader_kindS3_S3_P23shaderc_compile_optionsN12shaderc_util8Compiler10OutputTypeE (libshaderc_shared.so.1 + 0x963b)
#10 0x0000734fce48ff3e shaderc_compile_into_spv (libshaderc_shared.so.1 + 0x9f3e)
#11 0x00005f76acfb1e2e _ZN7blender3gpu16VKShaderCompiler14compile_moduleERNS0_8VKShaderE19shaderc_shader_kindRNS0_14VKShaderModuleE (.blender-wrapped + 0x1657e2e)
#12 0x00005f76acfb0340 _ZN7blender3gpu8VKShader19build_shader_moduleENS_11MutableSpanINS_13StringRefNullEEE19shaderc_shader_kindRNS0_14VKShaderModuleE (.blender-wrapped + 0x1656340)
#13 0x00005f76acd3fd36 _ZN7blender3gpu14ShaderCompiler7compileERKNS0_6shader16ShaderCreateInfoEb (.blender-wrapped + 0x13e5d36)
#14 0x00005f76acd422ce _ZN7blender3gpu14ShaderCompiler7do_workERNS1_12ParallelWorkE (.blender-wrapped + 0x13e82ce)
#15 0x00005f76ace73ac3 _ZN7blender3gpu9GPUWorker3runESt10shared_ptrINS0_19GPUSecondaryContextEE (.blender-wrapped + 0x1519ac3)
#16 0x00005f76ace73c8b _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZN7blender3gpu9GPUWorkerC4EjNS5_11ContextTypeEPFvPvEEUlvE_EEEEE6_M_runEv (.blender-wrapped + 0x1519c8b)
#17 0x0000734faef4cea4 execute_native_thread_routine (libstdc++.so.6 + 0xf2ea4)
#18 0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#19 0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55793:
#0  0x0000734fabe29839 _ZNK8spvtools3opt8analysis13DefUseManager6GetDefEj (libglslang.so.16 + 0x54c839)
#1  0x0000734fabe29ae5 _ZNK8spvtools3opt8analysis13DefUseManager13WhileEachUserEjRKSt8functionIFbPNS0_11InstructionEEE (libglslang.so.16 + 0x54cae5)
#2  0x0000734fabef650d _ZN8spvtools3opt33LocalSingleBlockLoadStoreElimPass20HasOnlySupportedRefsEj (libglslang.so.16 + 0x61950d)
#3  0x0000734fabe29a7a _ZNK8spvtools3opt8analysis13DefUseManager13WhileEachUserEPKNS0_11InstructionERKSt8functionIFbPS3_EE (libglslang.so.16 + 0x54ca7a)
#4  0x0000734fabef650d _ZN8spvtools3opt33LocalSingleBlockLoadStoreElimPass20HasOnlySupportedRefsEj (libglslang.so.16 + 0x61950d)
#5  0x0000734fabef85b1 _ZN8spvtools3opt33LocalSingleBlockLoadStoreElimPass29LocalSingleBlockLoadStoreElimEPNS0_8FunctionE (libglslang.so.16 + 0x61b5b1)
#6  0x0000734fabede910 _ZN8spvtools3opt9IRContext24ProcessCallTreeFromRootsERSt8functionIFbPNS0_8FunctionEEEPSt5queueIjSt5dequeIjSaIjEEE (libglslang.so.16 + 0x601910)
#7  0x0000734fabedf482 _ZN8spvtools3opt9IRContext24ProcessReachableCallTreeERSt8functionIFbPNS0_8FunctionEEE (libglslang.so.16 + 0x602482)
#8  0x0000734fabef74ed _ZN8spvtools3opt33LocalSingleBlockLoadStoreElimPass11ProcessImplEv (libglslang.so.16 + 0x61a4ed)
#9  0x0000734fabce1cb9 _ZN8spvtools3opt4Pass3RunEPNS0_9IRContextE (libglslang.so.16 + 0x404cb9)
#10 0x0000734fabce5d4a _ZN8spvtools3opt11PassManager3RunEPNS0_9IRContextE (libglslang.so.16 + 0x408d4a)
#11 0x0000734fabcd8b3d _ZNK8spvtools9Optimizer3RunEPKjmPSt6vectorIjSaIjEEP23spv_optimizer_options_t (libglslang.so.16 + 0x3fbb3d)
#12 0x0000734fce49d7e9 _ZN12shaderc_util18SpirvToolsOptimizeENS_8Compiler9TargetEnvENS0_16TargetEnvVersionERKSt6vectorINS_6PassIdESaIS4_EERN8spvtools16OptimizerOptionsEPS3_IjSaIjEEPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE (libshaderc_shared.so.1 + 0x177e9)
#13 0x0000734fce499c62 _ZNK12shaderc_util8Compiler7CompileERKNS_12string_pieceE11EShLanguageRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcRKSt8functionIFS4_PSoS3_EERNS_16CountingIncluderENS0_10OutputTypeESG_PmSO_ (libshaderc_shared.so.1 + 0x13c62)
#14 0x0000734fce48f63b _ZN12_GLOBAL__N_1L28CompileToSpecifiedOutputTypeEP16shaderc_compilerPKcm19shaderc_shader_kindS3_S3_P23shaderc_compile_optionsN12shaderc_util8Compiler10OutputTypeE (libshaderc_shared.so.1 + 0x963b)
#15 0x0000734fce48ff3e shaderc_compile_into_spv (libshaderc_shared.so.1 + 0x9f3e)
#16 0x00005f76acfb1e2e _ZN7blender3gpu16VKShaderCompiler14compile_moduleERNS0_8VKShaderE19shaderc_shader_kindRNS0_14VKShaderModuleE (.blender-wrapped + 0x1657e2e)
#17 0x00005f76acfb0340 _ZN7blender3gpu8VKShader19build_shader_moduleENS_11MutableSpanINS_13StringRefNullEEE19shaderc_shader_kindRNS0_14VKShaderModuleE (.blender-wrapped + 0x1656340)
#18 0x00005f76acd403b6 _ZN7blender3gpu14ShaderCompiler7compileERKNS0_6shader16ShaderCreateInfoEb (.blender-wrapped + 0x13e63b6)
#19 0x00005f76acd422ce _ZN7blender3gpu14ShaderCompiler7do_workERNS1_12ParallelWorkE (.blender-wrapped + 0x13e82ce)
#20 0x00005f76ace73ac3 _ZN7blender3gpu9GPUWorker3runESt10shared_ptrINS0_19GPUSecondaryContextEE (.blender-wrapped + 0x1519ac3)
#21 0x00005f76ace73c8b _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZN7blender3gpu9GPUWorkerC4EjNS5_11ContextTypeEPFvPvEEUlvE_EEEEE6_M_runEv (.blender-wrapped + 0x1519c8b)
#22 0x0000734faef4cea4 execute_native_thread_routine (libstdc++.so.6 + 0xf2ea4)
#23 0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#24 0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55791:
#0  0x0000734fac07aad0 _ZN8spvtools3val15InstructionPassERNS0_17ValidationState_tEPKNS0_11InstructionE (libglslang.so.16 + 0x79dad0)
#1  0x0000734fabfdb827 _ZN8spvtools3val12_GLOBAL__N_1L44ValidateBinaryUsingContextAndValidationStateERK13spv_context_tPKjmPP16spv_diagnostic_tPNS0_17ValidationState_tE (libglslang.so.16 + 0x6fe827)
#2  0x0000734fabfde27b spvValidateWithOptions (libglslang.so.16 + 0x70127b)
#3  0x0000734fabfbdf54 _ZNK8spvtools10SpirvTools8ValidateEPKjmP23spv_validator_options_t (libglslang.so.16 + 0x6e0f54)
#4  0x0000734fabcd8a71 _ZNK8spvtools9Optimizer3RunEPKjmPSt6vectorIjSaIjEEP23spv_optimizer_options_t (libglslang.so.16 + 0x3fba71)
#5  0x0000734fce49d7e9 _ZN12shaderc_util18SpirvToolsOptimizeENS_8Compiler9TargetEnvENS0_16TargetEnvVersionERKSt6vectorINS_6PassIdESaIS4_EERN8spvtools16OptimizerOptionsEPS3_IjSaIjEEPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE (libshaderc_shared.so.1 + 0x177e9)
#6  0x0000734fce499c62 _ZNK12shaderc_util8Compiler7CompileERKNS_12string_pieceE11EShLanguageRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcRKSt8functionIFS4_PSoS3_EERNS_16CountingIncluderENS0_10OutputTypeESG_PmSO_ (libshaderc_shared.so.1 + 0x13c62)
#7  0x0000734fce48f63b _ZN12_GLOBAL__N_1L28CompileToSpecifiedOutputTypeEP16shaderc_compilerPKcm19shaderc_shader_kindS3_S3_P23shaderc_compile_optionsN12shaderc_util8Compiler10OutputTypeE (libshaderc_shared.so.1 + 0x963b)
#8  0x0000734fce48ff3e shaderc_compile_into_spv (libshaderc_shared.so.1 + 0x9f3e)
#9  0x00005f76acfb1e2e _ZN7blender3gpu16VKShaderCompiler14compile_moduleERNS0_8VKShaderE19shaderc_shader_kindRNS0_14VKShaderModuleE (.blender-wrapped + 0x1657e2e)
#10 0x00005f76acfb0340 _ZN7blender3gpu8VKShader19build_shader_moduleENS_11MutableSpanINS_13StringRefNullEEE19shaderc_shader_kindRNS0_14VKShaderModuleE (.blender-wrapped + 0x1656340)
#11 0x00005f76acd3fd36 _ZN7blender3gpu14ShaderCompiler7compileERKNS0_6shader16ShaderCreateInfoEb (.blender-wrapped + 0x13e5d36)
#12 0x00005f76acd422ce _ZN7blender3gpu14ShaderCompiler7do_workERNS1_12ParallelWorkE (.blender-wrapped + 0x13e82ce)
#13 0x00005f76ace73ac3 _ZN7blender3gpu9GPUWorker3runESt10shared_ptrINS0_19GPUSecondaryContextEE (.blender-wrapped + 0x1519ac3)
#14 0x00005f76ace73c8b _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZN7blender3gpu9GPUWorkerC4EjNS5_11ContextTypeEPFvPvEEUlvE_EEEEE6_M_runEv (.blender-wrapped + 0x1519c8b)
#15 0x0000734faef4cea4 execute_native_thread_routine (libstdc++.so.6 + 0xf2ea4)
#16 0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#17 0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55811:
#0  0x0000734faecf6a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
#1  0x0000734faecea10c __internal_syscall_cancel (libc.so.6 + 0x9910c)
#2  0x0000734faecea88c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
#3  0x0000734faeced2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
#4  0x0000734faf553866 _ZZN11OpenImageIO4v3_111thread_pool4Impl10set_threadEiENKUlvE_clEv (libOpenImageIO_Util.so.3.1 + 0xc8866)
#5  0x0000734faef4cea4 execute_native_thread_routine (libstdc++.so.6 + 0xf2ea4)
#6  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#7  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55784:
#0  0x0000734faecf6a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
#1  0x0000734faecea10c __internal_syscall_cancel (libc.so.6 + 0x9910c)
#2  0x0000734faecea88c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
#3  0x0000734faeced500 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9c500)
#4  0x0000734f1fc654ac n/a (libnvidia-glcore.so.580.173.02 + 0xa104ac)
#5  0x0000734f200a250d n/a (libnvidia-glcore.so.580.173.02 + 0xe4d50d)
#6  0x0000734f1fc65664 n/a (libnvidia-glcore.so.580.173.02 + 0xa10664)
#7  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#8  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55763:
#0  0x0000734faecf6a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
#1  0x0000734faecea10c __internal_syscall_cancel (libc.so.6 + 0x9910c)
#2  0x0000734faecea88c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
#3  0x0000734faecf68f8 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0xa58f8)
#4  0x0000734faf337425 _ZN13IlmThread_3_49Semaphore4waitEv (libIlmThread-3_4.so.33 + 0x7425)
#5  0x0000734faf3351b9 _ZN13IlmThread_3_412_GLOBAL__N_125DefaultThreadPoolProvider10threadLoopESt10shared_ptrINS0_21DefaultThreadPoolDataEE (libIlmThread-3_4.so.33 + 0x51b9)
#6  0x0000734faf335719 _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMN13IlmThread_3_412_GLOBAL__N_125DefaultThreadPoolProviderEFvSt10shared_ptrINS4_21DefaultThreadPoolDataEEEPS5_S8_EEEEE6_M_runEv (libIlmThread-3_4.so.33 + 0x5719)
#7  0x0000734faef4cea4 execute_native_thread_routine (libstdc++.so.6 + 0xf2ea4)
#8  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#9  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55800:
#0  0x0000734faed72c4d syscall (libc.so.6 + 0x121c4d)
#1  0x0000734fce9d5aa3 _ZN3tbb6detail2r116binary_semaphore1PEv (libtbb.so.12 + 0x12aa3)
#2  0x0000734fce9f4ae1 _ZN3tbb6detail2r13rml14private_worker14thread_routineEPv (libtbb.so.12 + 0x31ae1)
#3  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#4  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55770:
#0  0x0000734faecf6a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
#1  0x0000734faecea10c __internal_syscall_cancel (libc.so.6 + 0x9910c)
#2  0x0000734faecea184 __syscall_cancel (libc.so.6 + 0x99184)
#3  0x0000734faed75375 epoll_wait (libc.so.6 + 0x124375)
#4  0x0000734f8e036c95 impl_pollfd_wait (libspa-support.so + 0x2cc95)
#5  0x0000734f8e01373b loop_iterate (libspa-support.so + 0x973b)
#6  0x0000734f9f2704c1 do_loop (libpipewire-0.3.so.0 + 0xc54c1)
#7  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#8  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55772:
#0  0x0000734faecf6a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
#1  0x0000734faecea10c __internal_syscall_cancel (libc.so.6 + 0x9910c)
#2  0x0000734faecea88c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
#3  0x0000734faeced2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
#4  0x00005f76ac397f7c _ZN7blenderL24delayed_close_thread_runEv (.blender-wrapped + 0xa3df7c)
#5  0x0000734faef4cea4 execute_native_thread_routine (libstdc++.so.6 + 0xf2ea4)
#6  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#7  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55767:
#0  0x0000734faecf6a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
#1  0x0000734faecea10c __internal_syscall_cancel (libc.so.6 + 0x9910c)
#2  0x0000734faecea88c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
#3  0x0000734faecf68f8 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0xa58f8)
#4  0x0000734faf337425 _ZN13IlmThread_3_49Semaphore4waitEv (libIlmThread-3_4.so.33 + 0x7425)
#5  0x0000734faf3351b9 _ZN13IlmThread_3_412_GLOBAL__N_125DefaultThreadPoolProvider10threadLoopESt10shared_ptrINS0_21DefaultThreadPoolDataEE (libIlmThread-3_4.so.33 + 0x51b9)
#6  0x0000734faf335719 _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMN13IlmThread_3_412_GLOBAL__N_125DefaultThreadPoolProviderEFvSt10shared_ptrINS4_21DefaultThreadPoolDataEEEPS5_S8_EEEEE6_M_runEv (libIlmThread-3_4.so.33 + 0x5719)
#7  0x0000734faef4cea4 execute_native_thread_routine (libstdc++.so.6 + 0xf2ea4)
#8  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#9  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55805:
#0  0x0000734faed72c4d syscall (libc.so.6 + 0x121c4d)
#1  0x0000734fce9d5aa3 _ZN3tbb6detail2r116binary_semaphore1PEv (libtbb.so.12 + 0x12aa3)
#2  0x0000734fce9f4ae1 _ZN3tbb6detail2r13rml14private_worker14thread_routineEPv (libtbb.so.12 + 0x31ae1)
#3  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#4  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55762:
#0  0x0000734faecf6a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
#1  0x0000734faecea10c __internal_syscall_cancel (libc.so.6 + 0x9910c)
#2  0x0000734faecea88c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
#3  0x0000734faecf68f8 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0xa58f8)
#4  0x0000734faf337425 _ZN13IlmThread_3_49Semaphore4waitEv (libIlmThread-3_4.so.33 + 0x7425)
#5  0x0000734faf3351b9 _ZN13IlmThread_3_412_GLOBAL__N_125DefaultThreadPoolProvider10threadLoopESt10shared_ptrINS0_21DefaultThreadPoolDataEE (libIlmThread-3_4.so.33 + 0x51b9)
#6  0x0000734faf335719 _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMN13IlmThread_3_412_GLOBAL__N_125DefaultThreadPoolProviderEFvSt10shared_ptrINS4_21DefaultThreadPoolDataEEEPS5_S8_EEEEE6_M_runEv (libIlmThread-3_4.so.33 + 0x5719)
#7  0x0000734faef4cea4 execute_native_thread_routine (libstdc++.so.6 + 0xf2ea4)
#8  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#9  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55801:
#0  0x0000734faed72c4d syscall (libc.so.6 + 0x121c4d)
#1  0x0000734fce9d5aa3 _ZN3tbb6detail2r116binary_semaphore1PEv (libtbb.so.12 + 0x12aa3)
#2  0x0000734fce9f4ae1 _ZN3tbb6detail2r13rml14private_worker14thread_routineEPv (libtbb.so.12 + 0x31ae1)
#3  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#4  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55792:
#0  0x0000734fabeaa40c _ZNK8spvtools3opt11Instruction20GetSingleWordOperandEj (libglslang.so.16 + 0x5cd40c)
#1  0x0000734fabe3836a _ZN8spvtools3opt13DominatorTree15GetOrInsertNodeEPNS0_10BasicBlockE (libglslang.so.16 + 0x55b36a)
#2  0x0000734fabe3a087 _ZN8spvtools3opt13DominatorTree14InitializeTreeERKNS0_3CFGEPKNS0_8FunctionE (libglslang.so.16 + 0x55d087)
#3  0x0000734fabed56ae _ZN8spvtools3opt9IRContext20GetDominatorAnalysisEPKNS0_8FunctionE (libglslang.so.16 + 0x5f86ae)
#4  0x0000734fabf51790 _ZN8spvtools3opt15MergeReturnPass25RecordImmediateDominatorsEPNS0_8FunctionE (libglslang.so.16 + 0x674790)
#5  0x0000734fabf59f8f _ZN8spvtools3opt15MergeReturnPass17ProcessStructuredEPNS0_8FunctionERKSt6vectorIPNS0_10BasicBlockESaIS6_EE (libglslang.so.16 + 0x67cf8f)
#6  0x0000734fabf5a8e1 _ZNSt17_Function_handlerIFbPN8spvtools3opt8FunctionEEZNS1_15MergeReturnPass7ProcessEvEUlS3_E_E9_M_invokeERKSt9_Any_dataOS3_ (libglslang.so.16 + 0x67d8e1)
#7  0x0000734fabede910 _ZN8spvtools3opt9IRContext24ProcessCallTreeFromRootsERSt8functionIFbPNS0_8FunctionEEEPSt5queueIjSt5dequeIjSaIjEEE (libglslang.so.16 + 0x601910)
#8  0x0000734fabedf482 _ZN8spvtools3opt9IRContext24ProcessReachableCallTreeERSt8functionIFbPNS0_8FunctionEEE (libglslang.so.16 + 0x602482)
#9  0x0000734fabf4fa49 _ZN8spvtools3opt15MergeReturnPass7ProcessEv (libglslang.so.16 + 0x672a49)
#10 0x0000734fabce1cb9 _ZN8spvtools3opt4Pass3RunEPNS0_9IRContextE (libglslang.so.16 + 0x404cb9)
#11 0x0000734fabce5d4a _ZN8spvtools3opt11PassManager3RunEPNS0_9IRContextE (libglslang.so.16 + 0x408d4a)
#12 0x0000734fabcd8b3d _ZNK8spvtools9Optimizer3RunEPKjmPSt6vectorIjSaIjEEP23spv_optimizer_options_t (libglslang.so.16 + 0x3fbb3d)
#13 0x0000734fce49d7e9 _ZN12shaderc_util18SpirvToolsOptimizeENS_8Compiler9TargetEnvENS0_16TargetEnvVersionERKSt6vectorINS_6PassIdESaIS4_EERN8spvtools16OptimizerOptionsEPS3_IjSaIjEEPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE (libshaderc_shared.so.1 + 0x177e9)
#14 0x0000734fce499c62 _ZNK12shaderc_util8Compiler7CompileERKNS_12string_pieceE11EShLanguageRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcRKSt8functionIFS4_PSoS3_EERNS_16CountingIncluderENS0_10OutputTypeESG_PmSO_ (libshaderc_shared.so.1 + 0x13c62)
#15 0x0000734fce48f63b _ZN12_GLOBAL__N_1L28CompileToSpecifiedOutputTypeEP16shaderc_compilerPKcm19shaderc_shader_kindS3_S3_P23shaderc_compile_optionsN12shaderc_util8Compiler10OutputTypeE (libshaderc_shared.so.1 + 0x963b)
#16 0x0000734fce48ff3e shaderc_compile_into_spv (libshaderc_shared.so.1 + 0x9f3e)
#17 0x00005f76acfb1e2e _ZN7blender3gpu16VKShaderCompiler14compile_moduleERNS0_8VKShaderE19shaderc_shader_kindRNS0_14VKShaderModuleE (.blender-wrapped + 0x1657e2e)
#18 0x00005f76acfb0340 _ZN7blender3gpu8VKShader19build_shader_moduleENS_11MutableSpanINS_13StringRefNullEEE19shaderc_shader_kindRNS0_14VKShaderModuleE (.blender-wrapped + 0x1656340)
#19 0x00005f76acd3fd36 _ZN7blender3gpu14ShaderCompiler7compileERKNS0_6shader16ShaderCreateInfoEb (.blender-wrapped + 0x13e5d36)
#20 0x00005f76acd422ce _ZN7blender3gpu14ShaderCompiler7do_workERNS1_12ParallelWorkE (.blender-wrapped + 0x13e82ce)
#21 0x00005f76ace73ac3 _ZN7blender3gpu9GPUWorker3runESt10shared_ptrINS0_19GPUSecondaryContextEE (.blender-wrapped + 0x1519ac3)
#22 0x00005f76ace73c8b _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZN7blender3gpu9GPUWorkerC4EjNS5_11ContextTypeEPFvPvEEUlvE_EEEEE6_M_runEv (.blender-wrapped + 0x1519c8b)
#23 0x0000734faef4cea4 execute_native_thread_routine (libstdc++.so.6 + 0xf2ea4)
#24 0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#25 0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55809:
#0  0x0000734faecf6a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
#1  0x0000734faecea10c __internal_syscall_cancel (libc.so.6 + 0x9910c)
#2  0x0000734faecea88c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
#3  0x0000734faeced2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
#4  0x0000734faf553866 _ZZN11OpenImageIO4v3_111thread_pool4Impl10set_threadEiENKUlvE_clEv (libOpenImageIO_Util.so.3.1 + 0xc8866)
#5  0x0000734faef4cea4 execute_native_thread_routine (libstdc++.so.6 + 0xf2ea4)
#6  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#7  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55802:
#0  0x0000734faed72c4d syscall (libc.so.6 + 0x121c4d)
#1  0x0000734fce9d5aa3 _ZN3tbb6detail2r116binary_semaphore1PEv (libtbb.so.12 + 0x12aa3)
#2  0x0000734fce9f4ae1 _ZN3tbb6detail2r13rml14private_worker14thread_routineEPv (libtbb.so.12 + 0x31ae1)
#3  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#4  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55781:
#0  0x0000734faecf6a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
#1  0x0000734faecea10c __internal_syscall_cancel (libc.so.6 + 0x9910c)
#2  0x0000734faecea88c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
#3  0x0000734faeced2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
#4  0x0000734f1fc6544c n/a (libnvidia-glcore.so.580.173.02 + 0xa1044c)
#5  0x0000734f200bb64e n/a (libnvidia-glcore.so.580.173.02 + 0xe6664e)
#6  0x0000734f1fc65664 n/a (libnvidia-glcore.so.580.173.02 + 0xa10664)
#7  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#8  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55808:
#0  0x0000734faecf6a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
#1  0x0000734faecea10c __internal_syscall_cancel (libc.so.6 + 0x9910c)
#2  0x0000734faecea88c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
#3  0x0000734faeced2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
#4  0x0000734faf553866 _ZZN11OpenImageIO4v3_111thread_pool4Impl10set_threadEiENKUlvE_clEv (libOpenImageIO_Util.so.3.1 + 0xc8866)
#5  0x0000734faef4cea4 execute_native_thread_routine (libstdc++.so.6 + 0xf2ea4)
#6  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#7  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55766:
#0  0x0000734faecf6a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
#1  0x0000734faecea10c __internal_syscall_cancel (libc.so.6 + 0x9910c)
#2  0x0000734faecea88c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
#3  0x0000734faecf68f8 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0xa58f8)
#4  0x0000734faf337425 _ZN13IlmThread_3_49Semaphore4waitEv (libIlmThread-3_4.so.33 + 0x7425)
#5  0x0000734faf3351b9 _ZN13IlmThread_3_412_GLOBAL__N_125DefaultThreadPoolProvider10threadLoopESt10shared_ptrINS0_21DefaultThreadPoolDataEE (libIlmThread-3_4.so.33 + 0x51b9)
#6  0x0000734faf335719 _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMN13IlmThread_3_412_GLOBAL__N_125DefaultThreadPoolProviderEFvSt10shared_ptrINS4_21DefaultThreadPoolDataEEEPS5_S8_EEEEE6_M_runEv (libIlmThread-3_4.so.33 + 0x5719)
#7  0x0000734faef4cea4 execute_native_thread_routine (libstdc++.so.6 + 0xf2ea4)
#8  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#9  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55813:
#0  0x0000734faecf6a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
#1  0x0000734faecea10c __internal_syscall_cancel (libc.so.6 + 0x9910c)
#2  0x0000734faecea88c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
#3  0x0000734faeced2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
#4  0x0000734faf553866 _ZZN11OpenImageIO4v3_111thread_pool4Impl10set_threadEiENKUlvE_clEv (libOpenImageIO_Util.so.3.1 + 0xc8866)
#5  0x0000734faef4cea4 execute_native_thread_routine (libstdc++.so.6 + 0xf2ea4)
#6  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#7  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55764:
#0  0x0000734faecf6a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
#1  0x0000734faecea10c __internal_syscall_cancel (libc.so.6 + 0x9910c)
#2  0x0000734faecea88c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
#3  0x0000734faecf68f8 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0xa58f8)
#4  0x0000734faf337425 _ZN13IlmThread_3_49Semaphore4waitEv (libIlmThread-3_4.so.33 + 0x7425)
#5  0x0000734faf3351b9 _ZN13IlmThread_3_412_GLOBAL__N_125DefaultThreadPoolProvider10threadLoopESt10shared_ptrINS0_21DefaultThreadPoolDataEE (libIlmThread-3_4.so.33 + 0x51b9)
#6  0x0000734faf335719 _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMN13IlmThread_3_412_GLOBAL__N_125DefaultThreadPoolProviderEFvSt10shared_ptrINS4_21DefaultThreadPoolDataEEEPS5_S8_EEEEE6_M_runEv (libIlmThread-3_4.so.33 + 0x5719)
#7  0x0000734faef4cea4 execute_native_thread_routine (libstdc++.so.6 + 0xf2ea4)
#8  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#9  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55806:
#0  0x0000734faed72c4d syscall (libc.so.6 + 0x121c4d)
#1  0x0000734fce9d5aa3 _ZN3tbb6detail2r116binary_semaphore1PEv (libtbb.so.12 + 0x12aa3)
#2  0x0000734fce9f4ae1 _ZN3tbb6detail2r13rml14private_worker14thread_routineEPv (libtbb.so.12 + 0x31ae1)
#3  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#4  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55769:
#0  0x0000734faecf6a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
#1  0x0000734faecea10c __internal_syscall_cancel (libc.so.6 + 0x9910c)
#2  0x0000734faecea88c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
#3  0x0000734faecf68f8 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0xa58f8)
#4  0x0000734faf337425 _ZN13IlmThread_3_49Semaphore4waitEv (libIlmThread-3_4.so.33 + 0x7425)
#5  0x0000734faf3351b9 _ZN13IlmThread_3_412_GLOBAL__N_125DefaultThreadPoolProvider10threadLoopESt10shared_ptrINS0_21DefaultThreadPoolDataEE (libIlmThread-3_4.so.33 + 0x51b9)
#6  0x0000734faf335719 _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMN13IlmThread_3_412_GLOBAL__N_125DefaultThreadPoolProviderEFvSt10shared_ptrINS4_21DefaultThreadPoolDataEEEPS5_S8_EEEEE6_M_runEv (libIlmThread-3_4.so.33 + 0x5719)
#7  0x0000734faef4cea4 execute_native_thread_routine (libstdc++.so.6 + 0xf2ea4)
#8  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#9  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55789:
#0  0x0000734fac07d207 _ZN8spvtools3val12_GLOBAL__N_1L24ModuleScopedInstructionsERNS0_17ValidationState_tEPKNS0_11InstructionEN3spv2OpE (libglslang.so.16 + 0x7a0207)
#1  0x0000734fabfdb801 _ZN8spvtools3val12_GLOBAL__N_1L44ValidateBinaryUsingContextAndValidationStateERK13spv_context_tPKjmPP16spv_diagnostic_tPNS0_17ValidationState_tE (libglslang.so.16 + 0x6fe801)
#2  0x0000734fabfde27b spvValidateWithOptions (libglslang.so.16 + 0x70127b)
#3  0x0000734fabfbdf54 _ZNK8spvtools10SpirvTools8ValidateEPKjmP23spv_validator_options_t (libglslang.so.16 + 0x6e0f54)
#4  0x0000734fabcd8a71 _ZNK8spvtools9Optimizer3RunEPKjmPSt6vectorIjSaIjEEP23spv_optimizer_options_t (libglslang.so.16 + 0x3fba71)
#5  0x0000734fce49d7e9 _ZN12shaderc_util18SpirvToolsOptimizeENS_8Compiler9TargetEnvENS0_16TargetEnvVersionERKSt6vectorINS_6PassIdESaIS4_EERN8spvtools16OptimizerOptionsEPS3_IjSaIjEEPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE (libshaderc_shared.so.1 + 0x177e9)
#6  0x0000734fce499c62 _ZNK12shaderc_util8Compiler7CompileERKNS_12string_pieceE11EShLanguageRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcRKSt8functionIFS4_PSoS3_EERNS_16CountingIncluderENS0_10OutputTypeESG_PmSO_ (libshaderc_shared.so.1 + 0x13c62)
#7  0x0000734fce48f63b _ZN12_GLOBAL__N_1L28CompileToSpecifiedOutputTypeEP16shaderc_compilerPKcm19shaderc_shader_kindS3_S3_P23shaderc_compile_optionsN12shaderc_util8Compiler10OutputTypeE (libshaderc_shared.so.1 + 0x963b)
#8  0x0000734fce48ff3e shaderc_compile_into_spv (libshaderc_shared.so.1 + 0x9f3e)
#9  0x00005f76acfb1e2e _ZN7blender3gpu16VKShaderCompiler14compile_moduleERNS0_8VKShaderE19shaderc_shader_kindRNS0_14VKShaderModuleE (.blender-wrapped + 0x1657e2e)
#10 0x00005f76acfb0340 _ZN7blender3gpu8VKShader19build_shader_moduleENS_11MutableSpanINS_13StringRefNullEEE19shaderc_shader_kindRNS0_14VKShaderModuleE (.blender-wrapped + 0x1656340)
#11 0x00005f76acd3fd36 _ZN7blender3gpu14ShaderCompiler7compileERKNS0_6shader16ShaderCreateInfoEb (.blender-wrapped + 0x13e5d36)
#12 0x00005f76acd422ce _ZN7blender3gpu14ShaderCompiler7do_workERNS1_12ParallelWorkE (.blender-wrapped + 0x13e82ce)
#13 0x00005f76ace73ac3 _ZN7blender3gpu9GPUWorker3runESt10shared_ptrINS0_19GPUSecondaryContextEE (.blender-wrapped + 0x1519ac3)
#14 0x00005f76ace73c8b _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZN7blender3gpu9GPUWorkerC4EjNS5_11ContextTypeEPFvPvEEUlvE_EEEEE6_M_runEv (.blender-wrapped + 0x1519c8b)
#15 0x0000734faef4cea4 execute_native_thread_routine (libstdc++.so.6 + 0xf2ea4)
#16 0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#17 0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55812:
#0  0x0000734faecf6a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
#1  0x0000734faecea10c __internal_syscall_cancel (libc.so.6 + 0x9910c)
#2  0x0000734faecea88c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
#3  0x0000734faeced2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
#4  0x0000734faf553866 _ZZN11OpenImageIO4v3_111thread_pool4Impl10set_threadEiENKUlvE_clEv (libOpenImageIO_Util.so.3.1 + 0xc8866)
#5  0x0000734faef4cea4 execute_native_thread_routine (libstdc++.so.6 + 0xf2ea4)
#6  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#7  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55773:
#0  0x0000734faecf6a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
#1  0x0000734faecea10c __internal_syscall_cancel (libc.so.6 + 0x9910c)
#2  0x0000734faecea184 __syscall_cancel (libc.so.6 + 0x99184)
#3  0x0000734faed671ce __poll (libc.so.6 + 0x1161ce)
#4  0x00005f76ad52fdbf _ZL27gwl_display_event_thread_fnPv (.blender-wrapped + 0x1bd5dbf)
#5  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#6  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55804:
#0  0x0000734faed72c4d syscall (libc.so.6 + 0x121c4d)
#1  0x0000734fce9d5aa3 _ZN3tbb6detail2r116binary_semaphore1PEv (libtbb.so.12 + 0x12aa3)
#2  0x0000734fce9f4ae1 _ZN3tbb6detail2r13rml14private_worker14thread_routineEPv (libtbb.so.12 + 0x31ae1)
#3  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#4  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55778:
#0  0x0000734faecf6a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
#1  0x0000734faecea10c __internal_syscall_cancel (libc.so.6 + 0x9910c)
#2  0x0000734faecea88c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
#3  0x0000734faeced2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
#4  0x0000734f23c931d9 cnd_wait (libvulkan_intel.so + 0x5011d9)
#5  0x0000734f23c74efc util_queue_thread_func (libvulkan_intel.so + 0x4e2efc)
#6  0x0000734f23c93138 impl_thrd_routine (libvulkan_intel.so + 0x501138)
#7  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#8  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55768:
#0  0x0000734faecf6a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
#1  0x0000734faecea10c __internal_syscall_cancel (libc.so.6 + 0x9910c)
#2  0x0000734faecea88c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
#3  0x0000734faecf68f8 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0xa58f8)
#4  0x0000734faf337425 _ZN13IlmThread_3_49Semaphore4waitEv (libIlmThread-3_4.so.33 + 0x7425)
#5  0x0000734faf3351b9 _ZN13IlmThread_3_412_GLOBAL__N_125DefaultThreadPoolProvider10threadLoopESt10shared_ptrINS0_21DefaultThreadPoolDataEE (libIlmThread-3_4.so.33 + 0x51b9)
#6  0x0000734faf335719 _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMN13IlmThread_3_412_GLOBAL__N_125DefaultThreadPoolProviderEFvSt10shared_ptrINS4_21DefaultThreadPoolDataEEEPS5_S8_EEEEE6_M_runEv (libIlmThread-3_4.so.33 + 0x5719)
#7  0x0000734faef4cea4 execute_native_thread_routine (libstdc++.so.6 + 0xf2ea4)
#8  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#9  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55810:
#0  0x0000734faecf6a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
#1  0x0000734faecea10c __internal_syscall_cancel (libc.so.6 + 0x9910c)
#2  0x0000734faecea88c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
#3  0x0000734faeced2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
#4  0x0000734faf553866 _ZZN11OpenImageIO4v3_111thread_pool4Impl10set_threadEiENKUlvE_clEv (libOpenImageIO_Util.so.3.1 + 0xc8866)
#5  0x0000734faef4cea4 execute_native_thread_routine (libstdc++.so.6 + 0xf2ea4)
#6  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#7  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55780:
#0  0x0000734faecf6a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
#1  0x0000734faecea10c __internal_syscall_cancel (libc.so.6 + 0x9910c)
#2  0x0000734faecea88c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
#3  0x0000734faeced500 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9c500)
#4  0x0000734f1fc654ac n/a (libnvidia-glcore.so.580.173.02 + 0xa104ac)
#5  0x0000734f200b3ce1 n/a (libnvidia-glcore.so.580.173.02 + 0xe5ece1)
#6  0x0000734f1fc65664 n/a (libnvidia-glcore.so.580.173.02 + 0xa10664)
#7  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#8  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55803:
#0  0x0000734faed72c4d syscall (libc.so.6 + 0x121c4d)
#1  0x0000734fce9d5aa3 _ZN3tbb6detail2r116binary_semaphore1PEv (libtbb.so.12 + 0x12aa3)
#2  0x0000734fce9f4ae1 _ZN3tbb6detail2r13rml14private_worker14thread_routineEPv (libtbb.so.12 + 0x31ae1)
#3  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#4  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55794:
#0  0x0000734fce98f69b __TBB_malloc_safer_free (libtbbmalloc.so.2 + 0x1369b)
#1  0x0000734fce977d59 _ZdlPv (libtbbmalloc_proxy.so.2 + 0x2d59)
#2  0x0000734fabed2518 _ZNSt8_Rb_treeIN8spvtools3opt8analysis9UserEntryES3_St9_IdentityIS3_ENS2_13UserEntryLessESaIS3_EE8_M_eraseEPSt13_Rb_tree_nodeIS3_E.isra.0 (libglslang.so.16 + 0x5f5518)
#3  0x0000734fabed5d7b _ZN8spvtools3opt9IRContext18InvalidateAnalysesENS1_8AnalysisE (libglslang.so.16 + 0x5f8d7b)
#4  0x0000734fabce1cfd _ZN8spvtools3opt4Pass3RunEPNS0_9IRContextE (libglslang.so.16 + 0x404cfd)
#5  0x0000734fabce5d4a _ZN8spvtools3opt11PassManager3RunEPNS0_9IRContextE (libglslang.so.16 + 0x408d4a)
#6  0x0000734fabcd8b3d _ZNK8spvtools9Optimizer3RunEPKjmPSt6vectorIjSaIjEEP23spv_optimizer_options_t (libglslang.so.16 + 0x3fbb3d)
#7  0x0000734fce49d7e9 _ZN12shaderc_util18SpirvToolsOptimizeENS_8Compiler9TargetEnvENS0_16TargetEnvVersionERKSt6vectorINS_6PassIdESaIS4_EERN8spvtools16OptimizerOptionsEPS3_IjSaIjEEPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE (libshaderc_shared.so.1 + 0x177e9)
#8  0x0000734fce499c62 _ZNK12shaderc_util8Compiler7CompileERKNS_12string_pieceE11EShLanguageRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPKcRKSt8functionIFS4_PSoS3_EERNS_16CountingIncluderENS0_10OutputTypeESG_PmSO_ (libshaderc_shared.so.1 + 0x13c62)
#9  0x0000734fce48f63b _ZN12_GLOBAL__N_1L28CompileToSpecifiedOutputTypeEP16shaderc_compilerPKcm19shaderc_shader_kindS3_S3_P23shaderc_compile_optionsN12shaderc_util8Compiler10OutputTypeE (libshaderc_shared.so.1 + 0x963b)
#10 0x0000734fce48ff3e shaderc_compile_into_spv (libshaderc_shared.so.1 + 0x9f3e)
#11 0x00005f76acfb1e2e _ZN7blender3gpu16VKShaderCompiler14compile_moduleERNS0_8VKShaderE19shaderc_shader_kindRNS0_14VKShaderModuleE (.blender-wrapped + 0x1657e2e)
#12 0x00005f76acfb0340 _ZN7blender3gpu8VKShader19build_shader_moduleENS_11MutableSpanINS_13StringRefNullEEE19shaderc_shader_kindRNS0_14VKShaderModuleE (.blender-wrapped + 0x1656340)
#13 0x00005f76acd3fd36 _ZN7blender3gpu14ShaderCompiler7compileERKNS0_6shader16ShaderCreateInfoEb (.blender-wrapped + 0x13e5d36)
#14 0x00005f76acd422ce _ZN7blender3gpu14ShaderCompiler7do_workERNS1_12ParallelWorkE (.blender-wrapped + 0x13e82ce)
#15 0x00005f76ace73ac3 _ZN7blender3gpu9GPUWorker3runESt10shared_ptrINS0_19GPUSecondaryContextEE (.blender-wrapped + 0x1519ac3)
#16 0x00005f76ace73c8b _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZN7blender3gpu9GPUWorkerC4EjNS5_11ContextTypeEPFvPvEEUlvE_EEEEE6_M_runEv (.blender-wrapped + 0x1519c8b)
#17 0x0000734faef4cea4 execute_native_thread_routine (libstdc++.so.6 + 0xf2ea4)
#18 0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#19 0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)

Stack trace of thread 55807:
#0  0x0000734faecf6a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
#1  0x0000734faecea10c __internal_syscall_cancel (libc.so.6 + 0x9910c)
#2  0x0000734faecea88c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
#3  0x0000734faeced2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
#4  0x0000734faf553866 _ZZN11OpenImageIO4v3_111thread_pool4Impl10set_threadEiENKUlvE_clEv (libOpenImageIO_Util.so.3.1 + 0xc8866)
#5  0x0000734faef4cea4 execute_native_thread_routine (libstdc++.so.6 + 0xf2ea4)
#6  0x0000734faecede53 start_thread (libc.so.6 + 0x9ce53)
#7  0x0000734faed7507c __clone3 (libc.so.6 + 0x12407c)
ELF object binary architecture: AMD x86-64
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.4-gnu, NixOS, 26.11 (Zokor), 26.11.20260804.e72e4f2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/ysmvzxkvfyzjix8llqsvjiwnhfl5kpyf-source`

### Notify maintainers

@amarshall
@veprbl

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/549184
