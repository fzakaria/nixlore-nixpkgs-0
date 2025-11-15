From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: frigate
Date: Sat, 15 Nov 2025 13:40:06 +0000
Message-ID: <461064.c3536499845@nixpkgs.nixlore.dev>
In-Reply-To: <461064@nixpkgs.nixlore.dev>
References: <461064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461064#issuecomment-3536499845
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got one step further with the help of kirelagin on from Matrix room #zurich:nixos.org.

Minimal reproducer:
```
nix develop .#frigate
unpackPhase
cd frigate-0.16.2-source
runPhase unpackPhase && runPhase patchPhase && runPhase installPhase
pytest --co -q
```
The resulting stack trace is:
```
(gdb) bt
#0  0x00007ffddd1aa7c1 in google::protobuf::internal::RepeatedPtrFieldBase::DestroyProtos() ()
    at /nix/store/c8dicb6bv2vs9z7q645nw309ax5xhmhx-python3.13-tensorflow-2.20.0/lib/python3.13/site-packages/tensorflow/libtensorflow_framework.so.2
#1  0x00007ffdacf65eea in onnx::GraphProto::~GraphProto() ()
    at /nix/store/p4jmp3r6n472icf481vdn1la6iiyisjx-python3.13-onnxruntime-1.22.2/lib/python3.13/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
#2  0x00007ffdacf68793 in onnx::AttributeProto::~AttributeProto() ()
    at /nix/store/p4jmp3r6n472icf481vdn1la6iiyisjx-python3.13-onnxruntime-1.22.2/lib/python3.13/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
#3  0x00007ffdacf68911 in onnx::AttributeProto::~AttributeProto() ()
    at /nix/store/p4jmp3r6n472icf481vdn1la6iiyisjx-python3.13-onnxruntime-1.22.2/lib/python3.13/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
#4  0x00007ffddd1aa7c7 in google::protobuf::internal::RepeatedPtrFieldBase::DestroyProtos() ()
    at /nix/store/c8dicb6bv2vs9z7q645nw309ax5xhmhx-python3.13-tensorflow-2.20.0/lib/python3.13/site-packages/tensorflow/libtensorflow_framework.so.2
#5  0x00007ffdacf682c9 in onnx::NodeProto::~NodeProto() ()
    at /nix/store/p4jmp3r6n472icf481vdn1la6iiyisjx-python3.13-onnxruntime-1.22.2/lib/python3.13/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
#6  0x00007ffdacf68321 in onnx::NodeProto::~NodeProto() ()
    at /nix/store/p4jmp3r6n472icf481vdn1la6iiyisjx-python3.13-onnxruntime-1.22.2/lib/python3.13/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
#7  0x00007ffddd1aa7c7 in google::protobuf::internal::RepeatedPtrFieldBase::DestroyProtos() ()
    at /nix/store/c8dicb6bv2vs9z7q645nw309ax5xhmhx-python3.13-tensorflow-2.20.0/lib/python3.13/site-packages/tensorflow/libtensorflow_framework.so.2
#8  0x00007ffdacf68c22 in onnx::FunctionProto::~FunctionProto() ()
    at /nix/store/p4jmp3r6n472icf481vdn1la6iiyisjx-python3.13-onnxruntime-1.22.2/lib/python3.13/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
#9  0x00007ffdacf0bb3a in std::_Sp_counted_ptr<onnx::FunctionProto*, (__gnu_cxx::_Lock_policy)2>::_M_dispose() ()
    at /nix/store/p4jmp3r6n472icf481vdn1la6iiyisjx-python3.13-onnxruntime-1.22.2/lib/python3.13/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
#10 0x00007ffdac4dc1da in std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release() ()
    at /nix/store/p4jmp3r6n472icf481vdn1la6iiyisjx-python3.13-onnxruntime-1.22.2/lib/python3.13/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
#11 0x00007ffdac523b28 in onnx::OpSchema::~OpSchema() [clone .lto_priv.0] ()
    at /nix/store/p4jmp3r6n472icf481vdn1la6iiyisjx-python3.13-onnxruntime-1.22.2/lib/python3.13/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
#12 0x00007ffdac5d5929 in std::_Hashtable<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::unordered_map<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::map<int, onnx::OpSchema, std::less<int>, std::allocator<std::pair<int const, onnx::OpSchema> > >, std::hash<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::equal_to<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::allocator<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::map<int, onnx::OpSchema, std::less<int>, std::allocator<std::pair<int const, onnx::OpSchema> > > > > > >, std::allocator<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::unordered_map<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::map<int, onnx::OpSchema, std::less<int>, std::allocator<std::pair<int const, onnx::OpSchema> > >, std::hash<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::equal_to<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::allocator<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::map<int, onnx::OpSchema, std::less<int>, std::allocator<std::pair<int const, onnx::OpSchema> > > > > > > >, std::__detail::_Select1st, std::equal_to<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::hash<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::__detail::_Mod_range_hashing, std::__detail::_Default_ranged_hash, std::__detail::_Prime_rehash_policy, std::__detail::_Hashtable_traits<true, false, true> >::~_Hashtable() [clone .lto_priv.0] ()
    at /nix/store/p4jmp3r6n472icf481vdn1la6iiyisjx-python3.13-onnxruntime-1.22.2/lib/python3.13/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
#13 0x00007ffff7444271 in __run_exit_handlers (status=status@entry=2, listp=0x7ffff75fa680 <__exit_funcs>, run_list_atexit=run_list_atexit@entry=true, run_dtors=run_dtors@entry=true)
    at exit.c:108
#14 0x00007ffff744433e in __GI_exit (status=status@entry=2) at exit.c:138
#15 0x00007ffff7bbad0b in Py_Exit (sts=2) at Python/pylifecycle.c:3523
#16 0x00007ffff7bb952d in handle_system_exit () at Python/pythonrun.c:679
#17 _PyErr_PrintEx (tstate=0x7ffff7e1edd0 <_PyRuntime+283024>, set_sys_last_vars=<optimized out>) at Python/pythonrun.c:731
#18 0x00007ffff7bdf7ce in PyErr_PrintEx (set_sys_last_vars=1) at Python/pythonrun.c:768
#19 PyErr_Print () at Python/pythonrun.c:774
#20 _PyRun_SimpleFileObject (fp=fp@entry=0x55555562af20, filename=filename@entry=0x7ffff6f7beb0, closeit=closeit@entry=1, flags=flags@entry=0x7fffffff4408) at Python/pythonrun.c:523
#21 0x00007ffff7be1b08 in _PyRun_AnyFileObject (fp=0x55555562af20, filename=0x7ffff6f7beb0, closeit=1, flags=0x7fffffff4408) at Python/pythonrun.c:77
#22 pymain_run_file_obj (program_name=0x7ffff6fe0830, filename=0x7ffff6f7beb0, skip_source_first_line=0) at Modules/main.c:410
#23 pymain_run_file (config=0x7ffff7df14c8 <_PyRuntime+96392>) at Modules/main.c:429
#24 pymain_run_python (exitcode=0x7fffffff43fc) at Modules/main.c:696
#25 Py_RunMain () at Modules/main.c:775
#26 0x00007ffff742a4d8 in __libc_start_call_main (main=main@entry=0x555555555050 <main>, argc=argc@entry=4, argv=argv@entry=0x7fffffff4628)
    at ../sysdeps/nptl/libc_start_call_main.h:58
#27 0x00007ffff742a59b in __libc_start_main_impl
    (main=0x555555555050 <main>, argc=4, argv=0x7fffffff4628, init=<optimized out>, fini=<optimized out>, rtld_fini=<optimized out>, stack_end=0x7fffffff4618)
    at ../csu/libc-start.c:360
#28 0x0000555555555085 in _start ()
```
