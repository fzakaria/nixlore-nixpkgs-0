From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] onnxruntime: 1.22.2 -> 1.23.1
Date: Mon, 12 Jan 2026 12:47:16 +0000
Message-ID: <450587.c3738390966@nixpkgs.nixlore.dev>
In-Reply-To: <450587@nixpkgs.nixlore.dev>
References: <450587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450587#issuecomment-3738390966
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `fullProtobuf` is set to `true` (i.e. `onnxruntime_USE_FULL_PROTOBUF` is enabled), one of the tests fails:
```
1/8 Test #7: onnxruntime_logging_apis_test ...........   Passed    0.01 sec
2/8 Test #8: onnxruntime_ep_graph_test ...............Subprocess aborted***Exception:   0.15 sec
[libprotobuf ERROR /build/source/src/google/protobuf/descriptor_database.cc:642] File already exists in database: onnx/onnx-ml.proto
[libprotobuf FATAL /build/source/src/google/protobuf/descriptor.cc:1986] CHECK failed: GeneratedDatabase()->Add(encoded_file_descriptor, size):
terminate called after throwing an instance of 'google::protobuf::FatalException'
  what():  CHECK failed: GeneratedDatabase()->Add(encoded_file_descriptor, size):

3/8 Test #6: onnxruntime_customopregistration_test ...   Passed    0.52 sec
4/8 Test #3: onnx_test_pytorch_operator ..............   Passed    0.68 sec
5/8 Test #5: onnxruntime_global_thread_pools_test ....   Passed    0.94 sec
6/8 Test #2: onnx_test_pytorch_converted .............   Passed    1.03 sec
7/8 Test #4: onnxruntime_shared_lib_test .............   Passed    2.12 sec
8/8 Test #1: onnxruntime_test_all ....................   Passed  171.67 sec

88% tests passed, 1 tests failed out of 8

Total Test time (real) = 171.68 sec

The following tests FAILED:
          8 - onnxruntime_ep_graph_test (Subprocess aborted)
Errors while running CTest
make: *** [Makefile:71: test] Error 8
```
