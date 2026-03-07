From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [staging-next] Build failure: onnxruntime
Date: Sat, 07 Mar 2026 13:27:57 +0000
Message-ID: <497556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497556
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix build nixpkgs/staging-next#onnxruntime

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
o
[ 70%] Building CXX object CMakeFiles/onnxruntime_optimizer.dir/build/source/onnxruntime/core/optimizer/utils.cc.o
cc1plus: all warnings being treated as errors
make[2]: *** [CMakeFiles/onnxruntime_flatbuffers.dir/build.make:79: CMakeFiles/onnxruntime_flatbuffers.dir/build/source/onnxruntime/core/flatbuffers/flatbuffers_utils.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:963: CMakeFiles/onnxruntime_flatbuffers.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
cc1plus: all warnings being treated as errors
make[2]: *** [CMakeFiles/onnxruntime_graph.dir/build.make:93: CMakeFiles/onnxruntime_graph.dir/build/source/onnxruntime/core/graph/contrib_ops/bert_defs.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 70%] Linking CXX executable onnxruntime_mlas_q4dq
[ 70%] Linking CXX static library libonnxruntime_lora.a
[ 70%] Built target onnxruntime_lora
/build/source/onnxruntime/core/framework/graph_partitioner.cc: In function 'onnxruntime::common::Status onnxruntime::CreateEpContextModel(const ExecutionProviders&, const Graph&, const epctx::ModelGenOptions&, const logging::Logger&)':
/build/source/onnxruntime/core/framework/graph_partitioner.cc:960:33: error: ignoring return value of 'bool google::protobuf::MessageLite::SerializeToArray(void*, int) const', declared with attribute 'nodiscard' [-Werror=unused-result]
  960 |     model_proto.SerializeToArray(buffer.get(), static_cast<int>(buffer_size));
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/pmkqamcl1ckjak3bgjyi4zfp23am0bmv-protobuf-34.0/include/google/protobuf/generated_message_tctable_decl.h:24,
                 from /build/source/build/_deps/onnx-build/onnx/onnx-ml.pb.h:24,
                 from /nix/store/sxv0ngpjpkjlrfjidz96ka8qmffj3izb-onnx-src/onnx/onnx_pb.h:51,
                 from /nix/store/sxv0ngpjpkjlrfjidz96ka8qmffj3izb-onnx-src/onnx/defs/data_type_utils.h:13,
                 from /nix/store/sxv0ngpjpkjlrfjidz96ka8qmffj3izb-onnx-src/onnx/defs/schema.h:25,
                 from /build/source/include/onnxruntime/core/graph/onnx_protobuf.h:22,
                 from /build/source/include/onnxruntime/core/framework/data_types.h:19,
                 from /build/source/include/onnxruntime/core/framework/ort_value.h:11,
                 from /build/source/include/onnxruntime/core/graph/graph.h:30,
                 from /build/source/onnxruntime/core/framework/graph_partitioner.h:7,
                 from /build/source/onnxruntime/core/framework/graph_partitioner.cc:4:
/nix/store/pmkqamcl1ckjak3bgjyi4zfp23am0bmv-protobuf-34.0/include/google/protobuf/message_lite.h:771:44: note: declared here
  771 |   PROTOBUF_FUTURE_ADD_EARLY_NODISCARD bool SerializeToArray(void* data,
      |                                            ^~~~~~~~~~~~~~~~
/build/source/onnxruntime/core/framework/graph_partitioner.cc:973:35: error: ignoring return value of 'bool google::protobuf::MessageLite::SerializeToOstream(std::ostream*) const', declared with attribute 'nodiscard' [-Werror=unused-result]
  973 |     model_proto.SerializeToOstream(&out_stream);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~
/nix/store/pmkqamcl1ckjak3bgjyi4zfp23am0bmv-protobuf-34.0/include/google/protobuf/message_lite.h:797:44: note: declared here
  797 |   PROTOBUF_FUTURE_ADD_EARLY_NODISCARD bool SerializeToOstream(
      |                                            ^~~~~~~~~~~~~~~~~~
[ 70%] Built target onnxruntime_mlas_q4dq
cc1plus: all warnings being treated as errors
make[2]: *** [CMakeFiles/onnxruntime_framework.dir/build.make:471: CMakeFiles/onnxruntime_framework.dir/build/source/onnxruntime/core/framework/graph_partitioner.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 71%] Linking CXX static library libonnxruntime_optimizer.a
[ 71%] Linking CXX static library libonnx.a
[ 71%] Built target onnxruntime_optimizer
[ 71%] Built target onnx
make[1]: *** [CMakeFiles/Makefile2:1289: CMakeFiles/onnxruntime_framework.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:1223: CMakeFiles/onnxruntime_graph.dir/all] Error 2
[ 71%] Linking CXX static library libonnxruntime_util.a
[ 71%] Built target onnxruntime_util
make: *** [Makefile:146: all] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.19.5, NixOS, 26.05 (Yarara), 26.05.20260302.fef4edd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.0-pre20260302-dev_092064d
System type: aarch64-linux
Additional system types:
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yuka/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/yuka/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/yuka/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yuka/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/619j9x09m202z4xjl10hl909b09kynra-lix-2.95.0-pre20260302-dev_092064d/share`
 - nixpkgs: `/nix/store/nhc6ka5fmzp4mys8bp249hndwf53bvi5-source`

### Notify maintainers

@puffnfresh @ck3d

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497556
