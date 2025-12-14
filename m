From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.sentencepiece 02.1: dependent packages fail with Error 139 on Darwin (checkPhase/importsCheckPhase)
Date: Sun, 14 Dec 2025 00:23:42 +0000
Message-ID: <466092.c3649971034@nixpkgs.nixlore.dev>
In-Reply-To: <466092@nixpkgs.nixlore.dev>
References: <466092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466092#issuecomment-3649971034
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stack trace from `gguf` built on MacOS 15.x:

```
Thread 0 Crashed::  Dispatch queue: com.apple.main-thread
0   ???                           	               0x0 ???
1   libpython3.13.dylib           	       0x1058790d8 state_fini + 228
2   libpython3.13.dylib           	       0x105876828 _sre_SRE_Pattern_match + 712
3   libpython3.13.dylib           	       0x105587cd0 method_vectorcall_FASTCALL_KEYWORDS_METHOD + 188
4   libpython3.13.dylib           	       0x1055778c8 PyObject_VectorcallMethod + 168
5   libpython3.13.dylib           	       0x1056d642c check_matched + 112
6   libpython3.13.dylib           	       0x1056d2bb8 warn_explicit + 1368
7   libpython3.13.dylib           	       0x1056d520c do_warn + 176
8   libpython3.13.dylib           	       0x1056d2158 PyErr_WarnFormat + 108
9   libpython3.13.dylib           	       0x10563949c _PyType_FromMetaclass_impl + 3940
10  _sentencepiece.cpython-313-darwin.so	       0x1066724a4 SwigPyPacked_TypeOnce() + 104
11  _sentencepiece.cpython-313-darwin.so	       0x106652738 PyInit__sentencepiece + 1244
12  libpython3.13.dylib           	       0x105794c38 _PyImport_RunModInitFunc + 100
13  libpython3.13.dylib           	       0x1057906e0 import_run_extension + 192
14  libpython3.13.dylib           	       0x105793490 _imp_create_dynamic + 536
15  libpython3.13.dylib           	       0x1055fad54 cfunction_vectorcall_FASTCALL + 280
16  libpython3.13.dylib           	       0x10572aeb0 _PyEval_EvalFrameDefault + 13948
17  libpython3.13.dylib           	       0x105577dc4 object_vacall + 428
18  libpython3.13.dylib           	       0x105577ac4 PyObject_CallMethodObjArgs + 124
19  libpython3.13.dylib           	       0x10578e164 PyImport_ImportModuleLevelObject + 3048
20  libpython3.13.dylib           	       0x10571f90c builtin___import__ + 316
21  libpython3.13.dylib           	       0x1055fae68 cfunction_vectorcall_FASTCALL_KEYWORDS + 148
22  libpython3.13.dylib           	       0x10572aeb0 _PyEval_EvalFrameDefault + 13948
23  libpython3.13.dylib           	       0x105577dc4 object_vacall + 428
24  libpython3.13.dylib           	       0x105577ac4 PyObject_CallMethodObjArgs + 124
25  libpython3.13.dylib           	       0x10578e304 PyImport_ImportModuleLevelObject + 3464
26  libpython3.13.dylib           	       0x1057302c8 _PyEval_EvalFrameDefault + 35476
27  libpython3.13.dylib           	       0x105727328 PyEval_EvalCode + 308
28  libpython3.13.dylib           	       0x105721d48 builtin_exec + 1888
29  libpython3.13.dylib           	       0x1055fae68 cfunction_vectorcall_FASTCALL_KEYWORDS + 148
30  libpython3.13.dylib           	       0x10572aeb0 _PyEval_EvalFrameDefault + 13948
31  libpython3.13.dylib           	       0x105577dc4 object_vacall + 428
32  libpython3.13.dylib           	       0x105577ac4 PyObject_CallMethodObjArgs + 124
33  libpython3.13.dylib           	       0x10578e164 PyImport_ImportModuleLevelObject + 3048
34  libpython3.13.dylib           	       0x1057302c8 _PyEval_EvalFrameDefault + 35476
35  libpython3.13.dylib           	       0x105727328 PyEval_EvalCode + 308
36  libpython3.13.dylib           	       0x105721d48 builtin_exec + 1888
37  libpython3.13.dylib           	       0x1055fae68 cfunction_vectorcall_FASTCALL_KEYWORDS + 148
38  libpython3.13.dylib           	       0x10572aeb0 _PyEval_EvalFrameDefault + 13948
39  libpython3.13.dylib           	       0x105577dc4 object_vacall + 428
40  libpython3.13.dylib           	       0x105577ac4 PyObject_CallMethodObjArgs + 124
41  libpython3.13.dylib           	       0x10578e164 PyImport_ImportModuleLevelObject + 3048
42  libpython3.13.dylib           	       0x1057302c8 _PyEval_EvalFrameDefault + 35476
43  libpython3.13.dylib           	       0x105727328 PyEval_EvalCode + 308
44  libpython3.13.dylib           	       0x105721d48 builtin_exec + 1888
45  libpython3.13.dylib           	       0x1055fae68 cfunction_vectorcall_FASTCALL_KEYWORDS + 148
46  libpython3.13.dylib           	       0x10572aeb0 _PyEval_EvalFrameDefault + 13948
47  libpython3.13.dylib           	       0x10571d288 map_next + 260
48  libpython3.13.dylib           	       0x1055bf5f0 list_extend_iter_lock_held + 280
49  libpython3.13.dylib           	       0x1055bdd78 list_vectorcall + 488
50  libpython3.13.dylib           	       0x105575c98 PyObject_Vectorcall + 92
51  libpython3.13.dylib           	       0x105729f18 _PyEval_EvalFrameDefault + 9956
52  libpython3.13.dylib           	       0x105727328 PyEval_EvalCode + 308
53  libpython3.13.dylib           	       0x1057cddf4 run_eval_code_obj + 268
54  libpython3.13.dylib           	       0x1057cd6cc run_mod + 384
55  libpython3.13.dylib           	       0x1057c9bbc _PyRun_SimpleStringFlagsWithName + 544
56  libpython3.13.dylib           	       0x105801e9c Py_RunMain + 2184
57  libpython3.13.dylib           	       0x105802590 pymain_main + 756
58  libpython3.13.dylib           	       0x10580269c Py_BytesMain + 60
59  dyld                          	       0x193c96b98 start + 6076

```
