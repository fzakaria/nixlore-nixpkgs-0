From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.27.1 -> 1.32.0
Date: Wed, 04 Nov 2026 18:26:14 +0000
Message-ID: <547208.r5773583051@nixpkgs.nixlore.dev>
In-Reply-To: <547208@nixpkgs.nixlore.dev>
References: <547208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547208#pullrequestreview-5773583051
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104182614.8LN-voITBqT5ePVjXW-WlEjr-AB0hWntT9d5MitIKiY@z>

- [x] Diff looks good
- [x] Hashes match

Does not build on x64 linux, fails in the checkPhase:
```
onnxruntime> 2026-11-04 18:23:38.020901228 [E:onnxruntime:, inference_session.cc:3309 operator()] Exception during initialization: /build/source/onnxruntime/core/providers/openvino/onnx_ctx_model_helper.cc:266 std::shared_ptr<onnxruntime::openvino_ep::SharedContext> onnxruntime::openvino_ep::EPCtxHandler::Initialize(const std::vector<onnxruntime::IExecutionProvider::FusedNodeAndGraph>&, const onnxruntime::openvino_ep::SessionContext&) [ONNXRuntimeError] : 1 : FAIL : tensorprotoutils.cc:461 ValidateExternalDataPathFromDir External data path does not exist: "/build/source/build/testdata/ovir_epctx_export_embed_off/external_initializers/mul_1_ovir_epctx_export_OpenVINOExecutionProvider.bin"
onnxruntime>
onnxruntime> /build/source/onnxruntime/test/providers/openvino/openvino_ep_context_test.cc:418: Failure
onnxruntime> Value of: ex.what()
onnxruntime> Expected: has substring "session.model_external_initializers_file_folder_path"
onnxruntime>   Actual: 0x7fffdc51d2a0 pointing to "Exception during initialization: /build/source/onnxruntime/core/providers/openvino/onnx_ctx_model_helper.cc:266 std::shared_ptr<onnxruntime::openvino_ep::SharedContext> onnxruntime::openvino_ep::EPCtxHandler::Initialize(const std::vector<onnxruntime::IExecutionProvider::FusedNodeAndGraph>&, const onnxruntime::openvino_ep::SessionContext&) [ONNXRuntimeError] : 1 : FAIL : tensorprotoutils.cc:461 ValidateExternalDataPathFromDir External data path does not exist: \"/build/source/build/testdata/ovir_epctx_export_embed_off/external_initializers/mul_1_ovir_epctx_export_OpenVINOExecutionProvider.bin\"\n" (of type char const*)
onnxruntime>
onnxruntime> /build/source/onnxruntime/test/providers/openvino/openvino_ep_context_test.cc:419: Failure
onnxruntime> Value of: ex.what()
onnxruntime> Expected: has substring "ep.context_file_path"
onnxruntime>   Actual: 0x7fffdc51d2a0 pointing to "Exception during initialization: /build/source/onnxruntime/core/providers/openvino/onnx_ctx_model_helper.cc:266 std::shared_ptr<onnxruntime::openvino_ep::SharedContext> onnxruntime::openvino_ep::EPCtxHandler::Initialize(const std::vector<onnxruntime::IExecutionProvider::FusedNodeAndGraph>&, const onnxruntime::openvino_ep::SessionContext&) [ONNXRuntimeError] : 1 : FAIL : tensorprotoutils.cc:461 ValidateExternalDataPathFromDir External data path does not exist: \"/build/source/build/testdata/ovir_epctx_export_embed_off/external_initializers/mul_1_ovir_epctx_export_OpenVINOExecutionProvider.bin\"\n" (of type char const*)
onnxruntime>
onnxruntime> [  FAILED  ] OVEP_Tests/OVEPOVIRModelsExportEPContextTests.ExportEpCtxFromOVIRModel/embed_off, where GetParam() = false (43 ms)
```
