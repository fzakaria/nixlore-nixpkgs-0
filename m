From: "joostn" <joostn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rocmPackages: 6.4.3 -> 7.0.2
Date: Mon, 15 Dec 2025 15:25:15 +0000
Message-ID: <469378.rc2619874032@nixpkgs.nixlore.dev>
In-Reply-To: <469378.rc2618448869@nixpkgs.nixlore.dev>
References: <469378@nixpkgs.nixlore.dev> <469378.rc2618448869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469378#discussion_r2619874032
X-GitHub-Login: joostn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -307,6 +309,16 @@ buildPythonPackage.override { inherit stdenv; } rec {
>      ./fix-cmake-cuda-toolkit.patch
>      ./nvtx3-hpp-path-fix.patch
>    ]
> +  ++ lib.optionals (rocmSupport && (lib.versionAtLeast rocmPackages.clr.version "7.0")) [

I'm using an RX7900XTX. I ran into these:

 ```
[ 4869.318851] python3.13[627998]: segfault at 111 ip 00007fffa0cba450 sp 00007fffffff55d0 error 4 in libamdhip64.so.7.0.51831[431450,7fffa09d8000+328000] likely on CPU 240 (core 48, socket 1)

[ 4869.318875] Code: 06 e9 99 00 00 00 0f 1f 40 00 41 bc 08 00 00 00 41 81 7c 1d 00 9c 11 00 00 0f 84 1b ff ff ff 4d 8b 26 e9 13 ff ff ff 0f 1f 00 <4d> 8b 26 4c 89 64 24 18 4c 89 e7 31 f6 e8 1e 12 fb ff 41 8b 4c 1d

[ 4885.558389] amdgpu: Freeing queue vital buffer 0x7fdf52400000, queue evicted

[ 4885.558398] amdgpu: Freeing queue vital buffer 0x7fdf55200000, queue evicted

[ 4995.610425] python3.13[696899]: segfault at 41 ip 00007fffa0cba450 sp 00007fffffff4370 error 4 in libamdhip64.so.7.0.51831[431450,7fffa09d8000+328000] likely on CPU 255 (core 63, socket 1)

[ 4995.610448] Code: 06 e9 99 00 00 00 0f 1f 40 00 41 bc 08 00 00 00 41 81 7c 1d 00 9c 11 00 00 0f 84 1b ff ff ff 4d 8b 26 e9 13 ff ff ff 0f 1f 00 <4d> 8b 26 4c 89 64 24 18 4c 89 e7 31 f6 e8 1e 12 fb ff 41 8b 4c 1d

[ 5026.536763] amdgpu: Freeing queue vital buffer 0x7fe3e1200000, queue evicted

[ 5026.536780] amdgpu: Freeing queue vital buffer 0x7fe3ea800000, queue evicted
```This stack trace:
```
#0 0x00007fffa0cba450 _ZN3amd16KernelParameters13captureAndSetEPPvPhmS3_ (libamdhip64.so.7 + 0x432450)

#1 0x00007fffa0cb5a46 _ZN3amd20NDRangeKernelCommand23AllocCaptureSetValidateEPPvPhm (libamdhip64.so.7 + 0x42da46)

#2 0x00007fffa0b9809c _ZN3hip23ihipLaunchKernelCommandERPN3amd7CommandEP18ihipModuleSymbol_tRNS0_12LaunchParamsEPNS_6StreamEPPvSB_P11ihipEvent_tSD_jjjjmmj (libamdhip64.so.7 + 0x31009c)

#3 0x00007fffa0b9875a _ZN3hip22ihipModuleLaunchKernelEP18ihipModuleSymbol_tRN3amd12LaunchParamsEP12ihipStream_tPPvS8_P11ihipEvent_tSA_jjjjmmj (libamdhip64.so.7 + 0x31075a)

#4 0x00007fffa0b99cbd _ZN3hip21hipModuleLaunchKernelEP18ihipModuleSymbol_tjjjjjjjP12ihipStream_tPPvS5_ (libamdhip64.so.7 + 0x311cbd)

#5 0x00007fff93b3baa0 _ZN8aotriton12TritonKernel6invokeESt17basic_string_viewIcSt11char_traitsIcEES4_S4_S4_4dim3RSt6vectorIPvSaIS7_EEP12ihipStream_t (libaotriton_v2.so.0.10.0 + 0x277aa0)

#6 0x00007fff93a6adc5 _ZNK8aotriton2v35flash14AttnFwdContext6launchEP12ihipStream_t (libaotriton_v2.so.0.10.0 + 0x1a6dc5)

#7 0x00007fff93b40fdb _ZN8aotriton2v25flash16_attn_fwd_commonENS_10TensorViewILi4EEES3_S3_S3_NS2_ILi2EEENS2_ILi1EEES5_iiifS4_S3_fNS2_ILi0EEES6_lS6_S6_S3_bS6_NS_14StreamTemplateIP12ihipStream_tEEPNS1_17FwdExtraArgumentsE (libaotriton_v2.so.0.10.0 + 0x27cfdb)

#8 0x00007fff93b41417 _ZN8aotriton2v25flash8attn_fwdENS_10TensorViewILi4EEES3_S3_S3_fNS2_ILi2EEES3_fNS2_ILi0EEES5_lS5_S5_S3_bS5_NS_14StreamTemplateIP12ihipStream_tEEPNS1_17FwdExtraArgumentsE (libaotriton_v2.so.0.10.0 + 0x27d417)

#9 0x00007fffd82a6bc5 _ZN2at6native28_efficient_attention_forwardERKNS_6TensorES3_S3_RKSt8optionalIS1_ES7_S7_S4_IlES8_dlbS4_IdES7_S8_ (libtorch_hip.so + 0x2244bc5)

#10 0x00007fffd8833e65 _ZN2at12_GLOBAL__N_112_GLOBAL__N_142wrapper_CUDA___efficient_attention_forwardERKNS_6TensorES4_S4_RKSt8optionalIS2_ES8_S8_S5_IN3c106SymIntEESB_dlbS5_IdES8_S5_IlE (libtorch_hip.so + 0x27d1e65)

#11 0x00007fffd883463c _ZN3c104impl28wrap_kernel_functor_unboxed_INS0_6detail24WrapFunctionIntoFunctor_INS_26CompileTimeFunctionPointerIFSt5tupleIJN2at6TensorES7_S7_S7_NS_6SymIntES8_EERKS7_SB_SB_RKSt8optionalIS7_ESF_SF_SC_IS8_ESG_dlbSC_IdESF_SC_IlEEXadL_ZNS6_12_GLOBAL__N_112_GLOBAL__N_142wrapper_CUDA___efficient_attention_forwardESB_SB_SB_SF_SF_SF_SG_SG_dlbSH_SF_SI_EEEES9_NS_4guts8typelist8typelistIJSB_SB_SB_SF_SF_SF_SG_SG_dlbSH_SF_SI_EEEEESJ_E4callEPNS_14OperatorKernelENS_14DispatchKeySetESB_SB_SB_SF_SF_SF_SG_SG_dlbSH_SF_SI_ (libtorch_hip.so + 0x27d263c)

#12 0x00007fffe8d85703 _ZN2at4_ops28_efficient_attention_forward4callERKNS_6TensorES4_S4_RKSt8optionalIS2_ES8_S8_S5_IN3c106SymIntEESB_dlbS5_IdES8_S5_IlE (libtorch_cpu.so + 0x2d3c703)

#13 0x00007fffd82adc32 _ZN2at28_efficient_attention_forwardERKNS_6TensorES2_S2_RKSt8optionalIS0_ES6_S6_S3_IlES7_dlbS3_IdES6_S7_ (libtorch_hip.so + 0x224bc32)

#14 0x00007fffd82a379e _ZZN2at6native44_scaled_dot_product_efficient_attention_cudaERKNS_6TensorES3_S3_RKSt8optionalIS1_EbdbS4_IdEENKUlS3_S3_S3_S7_E_clES3_S3_S3_S7_ (libtorch_hip.so + 0x224179e)

#15 0x00007fffd82a21aa _ZN2at6native44_scaled_dot_product_efficient_attention_cudaERKNS_6TensorES3_S3_RKSt8optionalIS1_EbdbS4_IdE (libtorch_hip.so + 0x22401aa)

#16 0x00007fffd881cb97 _ZN2at12_GLOBAL__N_112_GLOBAL__N_153wrapper_CUDA___scaled_dot_product_efficient_attentionERKNS_6TensorES4_S4_RKSt8optionalIS2_EbdbS5_IdE (libtorch_hip.so + 0x27bab97)

#17 0x00007fffd881ccde _ZN3c104impl28wrap_kernel_functor_unboxed_INS0_6detail24WrapFunctionIntoFunctor_INS_26CompileTimeFunctionPointerIFSt5tupleIJN2at6TensorES7_S7_S7_EERKS7_SA_SA_RKSt8optionalIS7_EbdbSB_IdEEXadL_ZNS6_12_GLOBAL__N_112_GLOBAL__N_153wrapper_CUDA___scaled_dot_product_efficient_attentionESA_SA_SA_SE_bdbSF_EEEES8_NS_4guts8typelist8typelistIJSA_SA_SA_SE_bdbSF_EEEEESG_E4callEPNS_14OperatorKernelENS_14DispatchKeySetESA_SA_SA_SE_bdbSF_ (libtorch_hip.so + 0x27bacde)

#18 0x00007fffe8ce8f95 _ZN2at4_ops39_scaled_dot_product_efficient_attention10redispatchEN3c1014DispatchKeySetERKNS_6TensorES6_S6_RKSt8optionalIS4_EbdbS7_IdE (libtorch_cpu.so + 0x2c9ff95)

#19 0x00007fffeb79b309 _ZN5torch8autograd12VariableType12_GLOBAL__N_139_scaled_dot_product_efficient_attentionEN3c1014DispatchKeySetERKN2at6TensorES8_S8_RKSt8optionalIS6_EbdbS9_IdE (libtorch_cpu.so + 0x5752309)

#20 0x00007fffeb79b471 _ZN3c104impl28wrap_kernel_functor_unboxed_INS0_6detail24WrapFunctionIntoFunctor_INS_26CompileTimeFunctionPointerIFSt5tupleIJN2at6TensorES7_S7_S7_EENS_14DispatchKeySetERKS7_SB_SB_RKSt8optionalIS7_EbdbSC_IdEEXadL_ZN5torch8autograd12VariableType12_GLOBAL__N_139_scaled_dot_product_efficient_attentionES9_SB_SB_SB_SF_bdbSG_EEEES8_NS_4guts8typelist8typelistIJS9_SB_SB_SB_SF_bdbSG_EEEEESH_E4callEPNS_14OperatorKernelES9_SB_SB_SB_SF_bdbSG_ (libtorch_cpu.so + 0x5752471)

#21 0x00007fffe8d850d9 _ZN2at4_ops39_scaled_dot_product_efficient_attention4callERKNS_6TensorES4_S4_RKSt8optionalIS2_EbdbS5_IdE (libtorch_cpu.so + 0x2d3c0d9)

#22 0x00007fffe86acc33 _ZN2at6native28scaled_dot_product_attentionERKNS_6TensorES3_S3_RKSt8optionalIS1_EdbS4_IdEb (libtorch_cpu.so + 0x2663c33)

#23 0x00007fffe9372f72 _ZN3c104impl28wrap_kernel_functor_unboxed_INS0_6detail24WrapFunctionIntoFunctor_INS_26CompileTimeFunctionPointerIFN2at6TensorERKS6_S8_S8_RKSt8optionalIS6_EdbS9_IdEbEXadL_ZNS5_12_GLOBAL__N_112_GLOBAL__N_163wrapper_CompositeImplicitAutograd__scaled_dot_product_attentionES8_S8_S8_SC_dbSD_bEEEES6_NS_4guts8typelist8typelistIJS8_S8_S8_SC_dbSD_bEEEEESE_E4callEPNS_14OperatorKernelENS_14DispatchKeySetES8_S8_S8_SC_dbSD_b (libtorch_cpu.so + 0x3329f72)

#24 0x00007fffe8bd0799 _ZN2at4_ops28scaled_dot_product_attention4callERKNS_6TensorES4_S4_RKSt8optionalIS2_EdbS5_IdEb (libtorch_cpu.so + 0x2b87799)

#25 0x00007ffff5b9d4ad _ZN5torch8autogradL40THPVariable_scaled_dot_product_attentionEP7_objectS2_S2_ (libtorch_python.so + 0x6ad4ad)

#26 0x00007ffff7ba192c cfunction_call (libpython3.13.so.1.0 + 0x27592c)

#27 0x00007ffff7aae23e _PyObject_Call (libpython3.13.so.1.0 + 0x18223e)

#28 0x00007ffff7cef7a9 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3c37a9)

#29 0x00007ffff7b9871a method_vectorcall (libpython3.13.so.1.0 + 0x26c71a)

#30 0x00007ffff7aae2fc _PyObject_Call (libpython3.13.so.1.0 + 0x1822fc)

#31 0x00007ffff7cef7a9 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3c37a9)

#32 0x00007ffff7b9871a method_vectorcall (libpython3.13.so.1.0 + 0x26c71a)

#33 0x00007ffff7aae2fc _PyObject_Call (libpython3.13.so.1.0 + 0x1822fc)

#34 0x00007ffff7cef7a9 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3c37a9)

#35 0x00007ffff7aafcc7 _PyObject_VectorcallDictTstate (libpython3.13.so.1.0 + 0x183cc7)

#36 0x00007ffff7aaff43 slot_tp_call (libpython3.13.so.1.0 + 0x183f43)

#37 0x00007ffff7aafa46 _PyObject_MakeTpCall (libpython3.13.so.1.0 + 0x183a46)

#38 0x00007ffff7cf3226 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3c7226)

#39 0x00007ffff7b9871a method_vectorcall (libpython3.13.so.1.0 + 0x26c71a)

#40 0x00007ffff7aae2fc _PyObject_Call (libpython3.13.so.1.0 + 0x1822fc)

#41 0x00007ffff7cef7a9 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3c37a9)

#42 0x00007ffff7b9871a method_vectorcall (libpython3.13.so.1.0 + 0x26c71a)

#43 0x00007ffff7aae2fc _PyObject_Call (libpython3.13.so.1.0 + 0x1822fc)

#44 0x00007ffff7cef7a9 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3c37a9)

#45 0x00007ffff7b9871a method_vectorcall (libpython3.13.so.1.0 + 0x26c71a)

#46 0x00007ffff7aae2fc _PyObject_Call (libpython3.13.so.1.0 + 0x1822fc)

#47 0x00007ffff7cef7a9 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3c37a9)

#48 0x00007ffff7aafcc7 _PyObject_VectorcallDictTstate (libpython3.13.so.1.0 + 0x183cc7)

#49 0x00007ffff7aaff43 slot_tp_call (libpython3.13.so.1.0 + 0x183f43)

#50 0x00007ffff7aafa46 _PyObject_MakeTpCall (libpython3.13.so.1.0 + 0x183a46)

#51 0x00007ffff7cf3226 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3c7226)

#52 0x00007ffff7b9871a method_vectorcall (libpython3.13.so.1.0 + 0x26c71a)

#53 0x00007ffff7aae2fc _PyObject_Call (libpython3.13.so.1.0 + 0x1822fc)

#54 0x00007ffff7cef7a9 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3c37a9)

#55 0x00007ffff7b9871a method_vectorcall (libpython3.13.so.1.0 + 0x26c71a)

#56 0x00007ffff7aae2fc _PyObject_Call (libpython3.13.so.1.0 + 0x1822fc)

#57 0x00007ffff7cef7a9 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3c37a9)

#58 0x00007ffff7aafcc7 _PyObject_VectorcallDictTstate (libpython3.13.so.1.0 + 0x183cc7)

#59 0x00007ffff7aaff43 slot_tp_call (libpython3.13.so.1.0 + 0x183f43)

#60 0x00007ffff7aafa46 _PyObject_MakeTpCall (libpython3.13.so.1.0 + 0x183a46)

#61 0x00007ffff7cf3226 _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3c7226)

#62 0x00007ffff7b9871a method_vectorcall (libpython3.13.so.1.0 + 0x26c71a)

#63 0x00007ffff7aae2fc _PyObject_Call (libpython3.13.so.1.0 + 0x1822fc) 
```
The problem went away when I added an overlay for libaotriton 0.11b. But my nix environment already has several overlays which were causing python to be rebuilt. Perhaps there was some kind of binary incompatibility that was solved just by rebuilding libaotriton (and not the particular version).

I just  mentioned all this to say that the AOTRITON_CI_SUPPLIED_SHA1 env was needed to build libaotriton. This took me a while to figure out, so it might help someone.
