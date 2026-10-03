From: "imTHAI" <imTHAI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.27.1 -> 1.30.0
Date: Sat, 03 Oct 2026 14:50:59 +0000
Message-ID: <569116.c5970277790@nixpkgs.nixlore.dev>
In-Reply-To: <569116@nixpkgs.nixlore.dev>
References: <569116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569116#issuecomment-5970277790
X-GitHub-Login: imTHAI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the bump! On x86_64-linux this PR fails in checkPhase on one OpenVINO EP test. Reproduced twice with the same derivation (`h177bjd5ac3ihlgzg4smzr6nfl0wzv04-onnxruntime-1.30.0.drv`, on top of nixos-unstable c59305b): once on GitHub Actions `ubuntu-latest`, once on a local NixOS VM.

5906 tests ran, 5686 passed, 219 skipped, 1 failed:

```
[ RUN      ] OVEP_Tests/OVEPOVIRModelsExportEPContextTests.ExportEpCtxFromOVIRModel/embed_off
openvino_ep_context_test.cc:418: Failure
Value of: ex.what()
Expected: has substring "session.model_external_initializers_file_folder_path"
  Actual: "Exception during initialization: .../openvino/onnx_ctx_model_helper.cc:266 ... EPCtxHandler::..."
openvino_ep_context_test.cc:419: Failure
Expected: has substring "ep.context_file_path"
[  FAILED  ] ...ExportEpCtxFromOVIRModel/embed_off, where GetParam() = false
```

The exception is thrown as expected, only its message doesn't contain the option names the test looks for, so it looks like a mismatch between this test and the OpenVINO version in nixpkgs rather than a functional issue. `embed_on` passes.

aarch64-linux and aarch64-darwin build and pass checks fine. With `doCheck = false` on x86_64-linux, the library works for an `ort` 2.0.0-rc.13 consumer (api-28): https://github.com/NixOS/nixpkgs/pull/569703
