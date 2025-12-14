From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.sentencepiece 02.1: dependent packages fail with Error 139 on Darwin (checkPhase/importsCheckPhase)
Date: Sun, 14 Dec 2025 00:30:43 +0000
Message-ID: <466092.c3649978353@nixpkgs.nixlore.dev>
In-Reply-To: <466092@nixpkgs.nixlore.dev>
References: <466092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466092#issuecomment-3649978353
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried to downgrade `sentencepiece` to 0.2.0 - to no effect, I catch another `gguf` segfault.

```
Thread 0 Crashed::  Dispatch queue: com.apple.main-thread
0   ???                           	               0x0 ???
1   libpython3.13.dylib           	       0x1017d4924 dictresize + 2112
2   libpython3.13.dylib           	       0x1017d3ef4 insert_combined_dict + 108
3   libpython3.13.dylib           	       0x1017c98a8 insertdict + 1068
4   libpython3.13.dylib           	       0x1017f1b5c _PyObject_GenericSetAttrWithDict + 720
5   libpython3.13.dylib           	       0x1017f0324 PyObject_SetAttr + 160
6   libpython3.13.dylib           	       0x1017e9598 _add_methods_to_object + 176
7   libpython3.13.dylib           	       0x1017e8c2c _PyModule_CreateInitialized + 520
8   _sentencepiece.cpython-313-darwin.so	       0x102462594 PyInit__sentencepiece + 164
9   libpython3.13.dylib           	       0x101980c38 _PyImport_RunModInitFunc + 100
10  libpython3.13.dylib           	       0x10197c6e0 import_run_extension + 192
11  libpython3.13.dylib           	       0x10197f490 _imp_create_dynamic + 536
12  libpython3.13.dylib           	       0x1017e6d54 cfunction_vectorcall_FASTCALL + 280
13  libpython3.13.dylib           	       0x101916eb0 _PyEval_EvalFrameDefault + 13948
14  libpython3.13.dylib           	       0x101763dc4 object_vacall + 428
15  libpython3.13.dylib           	       0x101763ac4 PyObject_CallMethodObjArgs + 124
16  libpython3.13.dylib           	       0x10197a164 PyImport_ImportModuleLevelObject + 3048
17  libpython3.13.dylib           	       0x10190b90c builtin___import__ + 316
18  libpython3.13.dylib           	       0x1017e6e68 cfunction_vectorcall_FASTCALL_KEYWORDS + 148
19  libpython3.13.dylib           	       0x101916eb0 _PyEval_EvalFrameDefault + 13948
20  libpython3.13.dylib           	       0x101763dc4 object_vacall + 428
21  libpython3.13.dylib           	       0x101763ac4 PyObject_CallMethodObjArgs + 124
22  libpython3.13.dylib           	       0x10197a304 PyImport_ImportModuleLevelObject + 3464
23  libpython3.13.dylib           	       0x10191c2c8 _PyEval_EvalFrameDefault + 35476
24  libpython3.13.dylib           	       0x101913328 PyEval_EvalCode + 308
25  libpython3.13.dylib           	       0x10190dd48 builtin_exec + 1888
26  libpython3.13.dylib           	       0x1017e6e68 cfunction_vectorcall_FASTCALL_KEYWORDS + 148
27  libpython3.13.dylib           	       0x101916eb0 _PyEval_EvalFrameDefault + 13948
28  libpython3.13.dylib           	       0x101763dc4 object_vacall + 428
29  libpython3.13.dylib           	       0x101763ac4 PyObject_CallMethodObjArgs + 124
30  libpython3.13.dylib           	       0x10197a164 PyImport_ImportModuleLevelObject + 3048
31  libpython3.13.dylib           	       0x10191c2c8 _PyEval_EvalFrameDefault + 35476
32  libpython3.13.dylib           	       0x101913328 PyEval_EvalCode + 308
33  libpython3.13.dylib           	       0x10190dd48 builtin_exec + 1888
34  libpython3.13.dylib           	       0x1017e6e68 cfunction_vectorcall_FASTCALL_KEYWORDS + 148
35  libpython3.13.dylib           	       0x101916eb0 _PyEval_EvalFrameDefault + 13948
36  libpython3.13.dylib           	       0x101763dc4 object_vacall + 428
37  libpython3.13.dylib           	       0x101763ac4 PyObject_CallMethodObjArgs + 124
38  libpython3.13.dylib           	       0x10197a164 PyImport_ImportModuleLevelObject + 3048
39  libpython3.13.dylib           	       0x10191c2c8 _PyEval_EvalFrameDefault + 35476
40  libpython3.13.dylib           	       0x101913328 PyEval_EvalCode + 308
41  libpython3.13.dylib           	       0x10190dd48 builtin_exec + 1888
42  libpython3.13.dylib           	       0x1017e6e68 cfunction_vectorcall_FASTCALL_KEYWORDS + 148
43  libpython3.13.dylib           	       0x101916eb0 _PyEval_EvalFrameDefault + 13948
44  libpython3.13.dylib           	       0x101909288 map_next + 260
45  libpython3.13.dylib           	       0x1017ab5f0 list_extend_iter_lock_held + 280
46  libpython3.13.dylib           	       0x1017a9d78 list_vectorcall + 488
47  libpython3.13.dylib           	       0x101761c98 PyObject_Vectorcall + 92
48  libpython3.13.dylib           	       0x101915f18 _PyEval_EvalFrameDefault + 9956
49  libpython3.13.dylib           	       0x101913328 PyEval_EvalCode + 308
50  libpython3.13.dylib           	       0x1019b9df4 run_eval_code_obj + 268
51  libpython3.13.dylib           	       0x1019b96cc run_mod + 384
52  libpython3.13.dylib           	       0x1019b5bbc _PyRun_SimpleStringFlagsWithName + 544
53  libpython3.13.dylib           	       0x1019ede9c Py_RunMain + 2184
54  libpython3.13.dylib           	       0x1019ee590 pymain_main + 756
55  libpython3.13.dylib           	       0x1019ee69c Py_BytesMain + 60
56  dyld                          	       0x193c96b98 start + 6076

```
