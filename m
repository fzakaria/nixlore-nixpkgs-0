From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 20.0.0 -> 22.0.0, python3Packages.pyarrow: 20.0.0 -> 22.0.0
Date: Mon, 17 Nov 2025 09:47:29 +0000
Message-ID: <426611.c3540848081@nixpkgs.nixlore.dev>
In-Reply-To: <426611@nixpkgs.nixlore.dev>
References: <426611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426611#issuecomment-3540848081
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

frigate fails with:
```
       > ============== 165 passed, 1 deselected, 1931 warnings in 19.74s ===============
       > /nix/store/53hhz0y5jzlg353n0dxsjx73iyi644xp-pytest-check-hook/nix-support/setup-hook: line 23:   541 Segmentation fault         (core dumped) /nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13 "${flagsArray[@]}"
```
Before that it only prints a bunch of deprecation warnings.

Edit: Stacktrace:
```
#0  0x0000000000000111 in ?? ()
#1  0x00007ffedd1aa7c7 in google::protobuf::internal::RepeatedPtrFieldBase::DestroyProtos() ()
   from /nix/store/jr4nmpapmsak1a3qamngxdg4gr92ghjb-python3.13-tensorflow-2.20.0/lib/python3.13/site-packages/tensorflow/libtensorflow_framework.so.2
#2  0x00007ffeadf65f1a in onnx::GraphProto::~GraphProto() ()
   from /nix/store/spwplg9yk96s5b1a5fk80gwj60q6g2vq-python3.13-onnxruntime-1.22.2/lib/python3.13/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
#3  0x00007ffeadf68793 in onnx::AttributeProto::~AttributeProto() ()
   from /nix/store/spwplg9yk96s5b1a5fk80gwj60q6g2vq-python3.13-onnxruntime-1.22.2/lib/python3.13/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
#4  0x00007ffeadf68911 in onnx::AttributeProto::~AttributeProto() ()
   from /nix/store/spwplg9yk96s5b1a5fk80gwj60q6g2vq-python3.13-onnxruntime-1.22.2/lib/python3.13/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
#5  0x00007ffedd1aa7c7 in google::protobuf::internal::RepeatedPtrFieldBase::DestroyProtos() ()
   from /nix/store/jr4nmpapmsak1a3qamngxdg4gr92ghjb-python3.13-tensorflow-2.20.0/lib/python3.13/site-packages/tensorflow/libtensorflow_framework.so.2
#6  0x00007ffeadf682c9 in onnx::NodeProto::~NodeProto() ()
   from /nix/store/spwplg9yk96s5b1a5fk80gwj60q6g2vq-python3.13-onnxruntime-1.22.2/lib/python3.13/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
#7  0x00007ffeadf68321 in onnx::NodeProto::~NodeProto() ()
   from /nix/store/spwplg9yk96s5b1a5fk80gwj60q6g2vq-python3.13-onnxruntime-1.22.2/lib/python3.13/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
#8  0x00007ffedd1aa7c7 in google::protobuf::internal::RepeatedPtrFieldBase::DestroyProtos() ()
   from /nix/store/jr4nmpapmsak1a3qamngxdg4gr92ghjb-python3.13-tensorflow-2.20.0/lib/python3.13/site-packages/tensorflow/libtensorflow_framework.so.2
#9  0x00007ffeadf68c22 in onnx::FunctionProto::~FunctionProto() ()
   from /nix/store/spwplg9yk96s5b1a5fk80gwj60q6g2vq-python3.13-onnxruntime-1.22.2/lib/python3.13/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
#10 0x00007ffeadf0bb3a in std::_Sp_counted_ptr<onnx::FunctionProto*, (__gnu_cxx::_Lock_policy)2>::_M_dispose() ()
   from /nix/store/spwplg9yk96s5b1a5fk80gwj60q6g2vq-python3.13-onnxruntime-1.22.2/lib/python3.13/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
#11 0x00007ffead4dc1da in std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release() ()
   from /nix/store/spwplg9yk96s5b1a5fk80gwj60q6g2vq-python3.13-onnxruntime-1.22.2/lib/python3.13/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
#12 0x00007ffead523b28 in onnx::OpSchema::~OpSchema() [clone .lto_priv.0] ()
   from /nix/store/spwplg9yk96s5b1a5fk80gwj60q6g2vq-python3.13-onnxruntime-1.22.2/lib/python3.13/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
#13 0x00007ffead5d5929 in std::_Hashtable<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::unordered_map<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::map<int, onnx::OpSchema, std::less<int>, std::allocator<std::pair<int const, onnx::OpSchema> > >, std::hash<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::equal_to<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::allocator<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::map<int, onnx::OpSchema, std::less<int>, std::allocator<std::pair<int const, onnx::OpSchema> > > > > > >, std::allocator<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::unordered_map<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::map<int, onnx::OpSchema, std::less<int>, std::allocator<std::pair<int const, onnx::OpSchema> > >, std::hash<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::equal_to<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::allocator<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::map<int, onnx::OpSchema, std::less<int>, std::allocator<std::pair<int const, onnx::OpSchema> > > > > > > >, std::__detail::_Select1st, std::equal_to<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::hash<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::__detail::_Mod_range_hashing, std::__detail::_Default_ranged_hash, std::__detail::_Prime_rehash_policy, std::__detail::_Hashtable_traits<true, false, true> >::~_Hashtable() [clone .lto_priv.0] ()
   from /nix/store/spwplg9yk96s5b1a5fk80gwj60q6g2vq-python3.13-onnxruntime-1.22.2/lib/python3.13/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
#14 0x00007ffff7444271 in __run_exit_handlers () from /nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib/libc.so.6
#15 0x00007ffff744433e in exit () from /nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib/libc.so.6
#16 0x00007ffff742a4df in __libc_start_call_main () from /nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib/libc.so.6
#17 0x00007ffff742a59b in __libc_start_main_impl () from /nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib/libc.so.6
#18 0x0000555555555085 in _start ()
```
**Edit2:**
It fails at the same point on master...
