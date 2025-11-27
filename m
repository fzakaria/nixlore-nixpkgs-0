From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchdata: disable test that times out on Darwin
Date: Thu, 27 Nov 2025 19:03:48 +0000
Message-ID: <465432.c3587055361@nixpkgs.nixlore.dev>
In-Reply-To: <465432@nixpkgs.nixlore.dev>
References: <465432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465432#issuecomment-3587055361
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**NOTE:** This will be handled in its own PR as the debugging will be a longer project. `torchdata` itself is ready to merge.

Darwin console errors for torchtune (mirrors a similar failure in accelerate):

```sh
Thread 0 Crashed::  Dispatch queue: com.apple.main-thread
0   ???                           	               0x0 ???
1   libpython3.13.dylib           	       0x104df50d8 state_fini + 228
2   libpython3.13.dylib           	       0x104df2828 _sre_SRE_Pattern_match + 712
3   libpython3.13.dylib           	       0x104b03cd0 method_vectorcall_FASTCALL_KEYWORDS_METHOD + 188
4   libpython3.13.dylib           	       0x104af38c8 PyObject_VectorcallMethod + 168
5   libpython3.13.dylib           	       0x104c5242c check_matched + 112
6   libpython3.13.dylib           	       0x104c4ebb8 warn_explicit + 1368
7   libpython3.13.dylib           	       0x104c5120c do_warn + 176
8   libpython3.13.dylib           	       0x104c4e158 PyErr_WarnFormat + 108
9   libpython3.13.dylib           	       0x104bb549c _PyType_FromMetaclass_impl + 3940
10  _sentencepiece.cpython-313-darwin.so	       0x11ff5e4a4 SwigPyPacked_TypeOnce() + 104
11  _sentencepiece.cpython-313-darwin.so	       0x11ff3e738 PyInit__sentencepiece + 1244
12  libpython3.13.dylib           	       0x104d10c38 _PyImport_RunModInitFunc + 100
13  libpython3.13.dylib           	       0x104d0c6e0 import_run_extension + 192
14  libpython3.13.dylib           	       0x104d0f490 _imp_create_dynamic + 536
15  libpython3.13.dylib           	       0x104b76d54 cfunction_vectorcall_FASTCALL + 280
16  libpython3.13.dylib           	       0x104ca6eb0 _PyEval_EvalFrameDefault + 13948
-------- RECURSION LEVEL 9
17  libpython3.13.dylib           	       0x104af3dc4 object_vacall + 428
18  libpython3.13.dylib           	       0x104af3ac4 PyObject_CallMethodObjArgs + 124
19  libpython3.13.dylib           	       0x104d0a164 PyImport_ImportModuleLevelObject + 3048
20  libpython3.13.dylib           	       0x104c9b90c builtin___import__ + 316
21  libpython3.13.dylib           	       0x104b76e68 cfunction_vectorcall_FASTCALL_KEYWORDS + 148
22  libpython3.13.dylib           	       0x104ca6eb0 _PyEval_EvalFrameDefault + 13948
```

Having sentencepiece show up in the failing iteration makes me suspicious.
