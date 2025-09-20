From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: frigate
Date: Sat, 20 Sep 2025 13:46:47 +0000
Message-ID: <444636.c3314980641@nixpkgs.nixlore.dev>
In-Reply-To: <444636@nixpkgs.nixlore.dev>
References: <444636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444636#issuecomment-3314980641
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I disable the tests, I get this stack trace at runtime:
```text
#0  0x00007fd24b0d350e _ZN6google8protobuf8internal15ThreadSafeArena15AllocateAlignedILNS1_16AllocationClientE1EEEPvmPKSt9type_info (libtensorflow_framework.so.2 + 0x28d350e)
#1  0x00007fd24b106d10 _ZN6google8protobuf8internal20RepeatedPtrFieldBase14InternalExtendEi (libtensorflow_framework.so.2 + 0x2906d10)
#2  0x00007fd21b006c28 _ZN4onnx8OpSchema4AttrENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEES6_NS_28AttributeProto_AttributeTypeERKSt6vectorIS6_SaIS6_EE.constprop.0 (onnxruntime_pybind11_state.so + 0xe06c28)
#3  0x00007fd21aef37c3 _ZN4onnx11GetOpSchemaINS_13RNN_Onnx_ver1EEENS_8OpSchemaEv (onnxruntime_pybind11_state.so + 0xcf37c3)
#4  0x00007fd21a55ad1e _ZN4onnx15OpSet_Onnx_ver113ForEachSchemaESt8functionIFvONS_8OpSchemaEEE (onnxruntime_pybind11_state.so + 0x35ad1e)
#5  0x00007fd21b1237e5 _ZZN11onnxruntime11Environment10InitializeESt10unique_ptrINS_7logging14LoggingManagerESt14default_deleteIS3_EEPK19OrtThreadingOptionsbENKUlvE_clEv.isra.0 (onnxruntime_pybind11_state.so + 0xf237e5)
#6  0x00007fd66049fffb __pthread_once_slow.isra.0 (libc.so.6 + 0x9fffb)
#7  0x00007fd6604a0071 pthread_once@GLIBC_2.2.5 (libc.so.6 + 0xa0071)
#8  0x00007fd21a584347 _ZN11onnxruntime11Environment10InitializeESt10unique_ptrINS_7logging14LoggingManagerESt14default_deleteIS3_EEPK19OrtThreadingOptionsb (onnxruntime_pybind11_state.so + 0x384347)
#9  0x00007fd21a586832 _ZN11onnxruntime11Environment6CreateESt10unique_ptrINS_7logging14LoggingManagerESt14default_deleteIS3_EERS1_IS0_S4_IS0_EEPK19OrtThreadingOptionsb (onnxruntime_pybind11_state.so + 0x386832)
#10 0x00007fd21a5383b3 _ZN11onnxruntime6python12_GLOBAL__N_114EnvInitializer14SharedInstanceEv.lto_priv.0 (onnxruntime_pybind11_state.so + 0x3383b3)
#11 0x00007fd21a538e08 _ZN11onnxruntime6python32CreateInferencePybindStateModuleERN8pybind117module_E (onnxruntime_pybind11_state.so + 0x338e08)
#12 0x00007fd21a4f8a96 PyInit_onnxruntime_pybind11_state (onnxruntime_pybind11_state.so + 0x2f8a96)
#13 0x00007fd660bf801f _imp_create_dynamic (libpython3.12.so.1.0 + 0x3f801f)
#14 0x00007fd660a5bbcd cfunction_vectorcall_FASTCALL (libpython3.12.so.1.0 + 0x25bbcd)
#15 0x00007fd660c0c63c _PyEval_EvalFrameDefault (libpython3.12.so.1.0 + 0x40c63c)
#16 0x00007fd660a9497f object_vacall (libpython3.12.so.1.0 + 0x29497f)
#17 0x00007fd660af3f4b PyObject_CallMethodObjArgs (libpython3.12.so.1.0 + 0x2f3f4b)
#18 0x00007fd66099b58a PyImport_ImportModuleLevelObject (libpython3.12.so.1.0 + 0x19b58a)
#19 0x00007fd660c17a94 _PyEval_EvalFrameDefault (libpython3.12.so.1.0 + 0x417a94)
#20 0x00007fd660c1cd37 PyEval_EvalCode (libpython3.12.so.1.0 + 0x41cd37)
#21 0x00007fd660c26ec5 builtin_exec (libpython3.12.so.1.0 + 0x426ec5)
#22 0x00007fd660a4c6a0 cfunction_vectorcall_FASTCALL_KEYWORDS (libpython3.12.so.1.0 + 0x24c6a0)
#23 0x00007fd660c0c63c _PyEval_EvalFrameDefault (libpython3.12.so.1.0 + 0x40c63c)
#24 0x00007fd660a9497f object_vacall (libpython3.12.so.1.0 + 0x29497f)
#25 0x00007fd660af3f4b PyObject_CallMethodObjArgs (libpython3.12.so.1.0 + 0x2f3f4b)
#26 0x00007fd66099b58a PyImport_ImportModuleLevelObject (libpython3.12.so.1.0 + 0x19b58a)
#27 0x00007fd660c17a94 _PyEval_EvalFrameDefault (libpython3.12.so.1.0 + 0x417a94)
#28 0x00007fd660c1cd37 PyEval_EvalCode (libpython3.12.so.1.0 + 0x41cd37)
#29 0x00007fd660c26ec5 builtin_exec (libpython3.12.so.1.0 + 0x426ec5)
#30 0x00007fd660a4c6a0 cfunction_vectorcall_FASTCALL_KEYWORDS (libpython3.12.so.1.0 + 0x24c6a0)
#31 0x00007fd660c0c63c _PyEval_EvalFrameDefault (libpython3.12.so.1.0 + 0x40c63c)
#32 0x00007fd660a9497f object_vacall (libpython3.12.so.1.0 + 0x29497f)
#33 0x00007fd660af3f4b PyObject_CallMethodObjArgs (libpython3.12.so.1.0 + 0x2f3f4b)
#34 0x00007fd66099b58a PyImport_ImportModuleLevelObject (libpython3.12.so.1.0 + 0x19b58a)
#35 0x00007fd660c17a94 _PyEval_EvalFrameDefault (libpython3.12.so.1.0 + 0x417a94)
#36 0x00007fd660c1cd37 PyEval_EvalCode (libpython3.12.so.1.0 + 0x41cd37)
#37 0x00007fd660c26ec5 builtin_exec (libpython3.12.so.1.0 + 0x426ec5)
#38 0x00007fd660a4c6a0 cfunction_vectorcall_FASTCALL_KEYWORDS (libpython3.12.so.1.0 + 0x24c6a0)
#39 0x00007fd660c0c63c _PyEval_EvalFrameDefault (libpython3.12.so.1.0 + 0x40c63c)
#40 0x00007fd660a9497f object_vacall (libpython3.12.so.1.0 + 0x29497f)
#41 0x00007fd660af3f4b PyObject_CallMethodObjArgs (libpython3.12.so.1.0 + 0x2f3f4b)
#42 0x00007fd66099b58a PyImport_ImportModuleLevelObject (libpython3.12.so.1.0 + 0x19b58a)
#43 0x00007fd660c17a94 _PyEval_EvalFrameDefault (libpython3.12.so.1.0 + 0x417a94)
#44 0x00007fd660c1cd37 PyEval_EvalCode (libpython3.12.so.1.0 + 0x41cd37)
#45 0x00007fd660c26ec5 builtin_exec (libpython3.12.so.1.0 + 0x426ec5)
#46 0x00007fd660a4c6a0 cfunction_vectorcall_FASTCALL_KEYWORDS (libpython3.12.so.1.0 + 0x24c6a0)
#47 0x00007fd660c0c63c _PyEval_EvalFrameDefault (libpython3.12.so.1.0 + 0x40c63c)
#48 0x00007fd660c1cd37 PyEval_EvalCode (libpython3.12.so.1.0 + 0x41cd37)
#49 0x00007fd660c26ec5 builtin_exec (libpython3.12.so.1.0 + 0x426ec5)
#50 0x00007fd660a4c6a0 cfunction_vectorcall_FASTCALL_KEYWORDS (libpython3.12.so.1.0 + 0x24c6a0)
#51 0x00007fd660c0c63c _PyEval_EvalFrameDefault (libpython3.12.so.1.0 + 0x40c63c)
#52 0x00007fd660a9497f object_vacall (libpython3.12.so.1.0 + 0x29497f)
#53 0x00007fd660af3f4b PyObject_CallMethodObjArgs (libpython3.12.so.1.0 + 0x2f3f4b)
#54 0x00007fd66099b58a PyImport_ImportModuleLevelObject (libpython3.12.so.1.0 + 0x19b58a)
#55 0x00007fd660c17a94 _PyEval_EvalFrameDefault (libpython3.12.so.1.0 + 0x417a94)
#56 0x00007fd660c1cd37 PyEval_EvalCode (libpython3.12.so.1.0 + 0x41cd37)
#57 0x00007fd660c26ec5 builtin_exec (libpython3.12.so.1.0 + 0x426ec5)
#58 0x00007fd660a4c6a0 cfunction_vectorcall_FASTCALL_KEYWORDS (libpython3.12.so.1.0 + 0x24c6a0)
#59 0x00007fd660c0c63c _PyEval_EvalFrameDefault (libpython3.12.so.1.0 + 0x40c63c)
#60 0x00007fd660a9497f object_vacall (libpython3.12.so.1.0 + 0x29497f)
#61 0x00007fd660af3f4b PyObject_CallMethodObjArgs (libpython3.12.so.1.0 + 0x2f3f4b)
#62 0x00007fd66099b58a PyImport_ImportModuleLevelObject (libpython3.12.so.1.0 + 0x19b58a)
#63 0x00007fd660c17a94 _PyEval_EvalFrameDefault (libpython3.12.so.1.0 + 0x417a94)
ELF object binary architecture: AMD x86-64
```
