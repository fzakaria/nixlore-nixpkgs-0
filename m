From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.tensorflow: 2.19.0 -> 2.20.0
Date: Sun, 07 Sep 2025 15:47:25 +0000
Message-ID: <436579.c3263862404@nixpkgs.nixlore.dev>
In-Reply-To: <436579@nixpkgs.nixlore.dev>
References: <436579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436579#issuecomment-3263862404
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stack trace goes something like this:
```
#0  0x00007fb2967a2872 in google::protobuf::MessageLite::CheckTypeAndMergeFrom(google::protobuf::MessageLite const&) ()
   from /nix/store/wxxn4c134h8lv3qbvpkfywa45pbishw8-python3.12-tensorflow-2.20.0/lib/python3.12/site-packages/tensorflow/libtensorflow_framework.so.2
(gdb) bt full
#0  0x00007fb2967a2872 in google::protobuf::MessageLite::CheckTypeAndMergeFrom(google::protobuf::MessageLite const&) () from /nix/store/wxxn4c134h8lv3qbvpkfywa45pbishw8-python3.12-tensorflow-2.20.0/lib/python3.12/site-packages/tensorflow/libtensorflow_framework.so.2
No symbol table info available.
#1  0x00007fb2967ab08c in void google::protobuf::internal::RepeatedPtrFieldBase::MergeFrom<google::protobuf::MessageLite>(google::protobuf::internal::RepeatedPtrFieldBase const&) () from /nix/store/wxxn4c134h8lv3qbvpkfywa45pbishw8-python3.12-tensorflow-2.20.0/lib/python3.12/site-packages/tensorflow/libtensorflow_framework.so.2
No symbol table info available.
#2  0x00007fb20373c176 in onnx::NodeProto::MergeImpl(google::protobuf::MessageLite&, google::protobuf::MessageLite const&) () from /nix/store/s0s8vh8sndbwfgj2zyq4qr9zhyks6m6r-python3-3.12.11-env/lib/python3.12/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
No symbol table info available.
#3  0x00007fb2036ee08e in onnx::OpSchema onnx::GetOpSchema<onnx::MeanVarianceNormalization_Onnx_ver9>() () from /nix/store/s0s8vh8sndbwfgj2zyq4qr9zhyks6m6r-python3-3.12.11-env/lib/python3.12/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
No symbol table info available.
#4  0x00007fb202d63dad in onnx::OpSet_Onnx_ver9::ForEachSchema(std::function<void (onnx::OpSchema&&)>) () from /nix/store/s0s8vh8sndbwfgj2zyq4qr9zhyks6m6r-python3-3.12.11-env/lib/python3.12/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
No symbol table info available.
#5  0x00007fb203919532 in onnxruntime::Environment::Initialize(std::unique_ptr<onnxruntime::logging::LoggingManager, std::default_delete<onnxruntime::logging::LoggingManager> >, OrtThreadingOptions const*, bool)::{lambda()#1}::operator()() const [clone .isra.0] ()
   from /nix/store/s0s8vh8sndbwfgj2zyq4qr9zhyks6m6r-python3-3.12.11-env/lib/python3.12/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
No symbol table info available.
#6  0x00007fb29849fffb in __pthread_once_slow.isra.0 () from /nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib/libc.so.6
No symbol table info available.
#7  0x00007fb2984a0071 in pthread_once@GLIBC_2.2.5 () from /nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib/libc.so.6
No symbol table info available.
#8  0x00007fb202d854c7 in onnxruntime::Environment::Initialize(std::unique_ptr<onnxruntime::logging::LoggingManager, std::default_delete<onnxruntime::logging::LoggingManager> >, OrtThreadingOptions const*, bool) () from /nix/store/s0s8vh8sndbwfgj2zyq4qr9zhyks6m6r-python3-3.12.11-env/lib/python3.12/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
No symbol table info available.
#9  0x00007fb202d879a2 in onnxruntime::Environment::Create(std::unique_ptr<onnxruntime::logging::LoggingManager, std::default_delete<onnxruntime::logging::LoggingManager> >, std::unique_ptr<onnxruntime::Environment, std::default_delete<onnxruntime::Environment> >&, OrtThreadingOptions const*, bool) ()
   from /nix/store/s0s8vh8sndbwfgj2zyq4qr9zhyks6m6r-python3-3.12.11-env/lib/python3.12/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
No symbol table info available.
#10 0x00007fb202d39553 in onnxruntime::python::(anonymous namespace)::EnvInitializer::SharedInstance() [clone .lto_priv.0] () from /nix/store/s0s8vh8sndbwfgj2zyq4qr9zhyks6m6r-python3-3.12.11-env/lib/python3.12/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
No symbol table info available.
#11 0x00007fb202d39fa8 in onnxruntime::python::CreateInferencePybindStateModule(pybind11::module_&) () from /nix/store/s0s8vh8sndbwfgj2zyq4qr9zhyks6m6r-python3-3.12.11-env/lib/python3.12/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
No symbol table info available.
#12 0x00007fb202cf9cd6 in PyInit_onnxruntime_pybind11_state () from /nix/store/s0s8vh8sndbwfgj2zyq4qr9zhyks6m6r-python3-3.12.11-env/lib/python3.12/site-packages/onnxruntime/capi/onnxruntime_pybind11_state.so
No symbol table info available.
#13 0x00007fb298bf801f in _imp_create_dynamic () from /nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/libpython3.12.so.1.0
No symbol table info available.
#14 0x00007fb298a5bbcd in cfunction_vectorcall_FASTCALL () from /nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/libpython3.12.so.1.0
No symbol table info available.
#15 0x00007fb298c0c63c in _PyEval_EvalFrameDefault () from /nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/libpython3.12.so.1.0
No symbol table info available.
```
Onnxruntime wants protobuf, which it is dynamically linked against, but gets protobuf that is already statically linked into tensorflow, which is already in memory.
