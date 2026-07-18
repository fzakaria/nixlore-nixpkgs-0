From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/immich: nvidia gpu not working
Date: Sat, 18 Jul 2026 01:00:52 +0000
Message-ID: <543096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543096
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The nvidia gpu is selected but not used by immich-machine-learning.service.

### Steps to reproduce

1. enable immich
2. enable immich-machine-learning
3. set the nvidia gpu as acceleratonDevice

### Expected behaviour

The gpu should be used fo rmachine learning

### Screenshots

_No response_

### Relevant log output

```console
Jul 18 02:33:28 kaeru machine-learning[136204]: 
Jul 18 02:33:28 kaeru machine-learning[136204]: 2026-07-18 02:33:28.754265029 [W:onnxruntime:Default, onnxruntime_pybind_state.cc:1094 CreateExecutionProviderFactoryInstance] Failed to create CUDAExecutionProvider. Require cuDNN 9.* and CUDA 12.*. Please install all dependencies as mentioned in the GPU requirements page (https://onnxruntime.ai/docs/execution-providers/CUDA-ExecutionProvider.html#requirements), make sure they're in the PATH, and that your GPU is supported.
Jul 18 02:33:29 kaeru machine-learning[136204]: /nix/store/h67aqrvnv3zgv6crzyl3201ryl10d5d2-python3.13-fastapi-0.135.3/lib/python3.13/site-packages/fastapi/routing.py:328: FastAPIDeprecationWarning: ORJSONResponse is deprecated, FastAPI now serializes data directly to JSON bytes via Pydantic when a return type or response model is set, which is faster and doesn't need a custom response class. Read more in the FastAPI docs: https://fastapi.tiangolo.com/advanced/custom-response/#orjson-or-response-model and https://fastapi.tiangolo.com/tutorial/response-model/
Jul 18 02:33:29 kaeru machine-learning[136204]:   return await dependant.call(**values)
Jul 18 02:33:29 kaeru machine-learning[136204]: 2026-07-18 02:33:29.454217226 [E:onnxruntime:Default, provider_bridge_ort.cc:2369 TryGetProviderInfo_CUDA] /build/source/onnxruntime/core/session/provider_bridge_ort.cc:1962 onnxruntime::Provider& onnxruntime::ProviderLibrary::Get() [ONNXRuntimeError] : 1 : FAIL : Failed to load library /nix/store/fsx8ab4a8w303x3dsw6jll18bp94yyj0-python3.13-onnxruntime-1.26.0/lib/python3.13/site-packages/onnxruntime/capi/libonnxruntime_providers_cuda.so with error: /nix/store/fsx8ab4a8w303x3dsw6jll18bp94yyj0-python3.13-onnxruntime-1.26.0/lib/python3.13/site-packages/onnxruntime/capi/libonnxruntime_providers_cuda.so: undefined symbol: nvrtcGetProgramLogSize
Jul 18 02:33:29 kaeru machine-learning[136204]: 
Jul 18 02:33:29 kaeru machine-learning[136204]: 2026-07-18 02:33:29.454236783 [W:onnxruntime:Default, onnxruntime_pybind_state.cc:1094 CreateExecutionProviderFactoryInstance] Failed to create CUDAExecutionProvider. Require cuDNN 9.* and CUDA 12.*. Please install all dependencies as mentioned in the GPU requirements page (https://onnxruntime.ai/docs/execution-providers/CUDA-ExecutionProvider.html#requirements), make sure they're in the PATH, and that your GPU is supported.
Jul 18 02:33:30 kaeru machine-learning[136204]: /nix/store/h67aqrvnv3zgv6crzyl3201ryl10d5d2-python3.13-fastapi-0.135.3/lib/python3.13/site-packages/fastapi/routing.py:328: FastAPIDeprecationWarning: ORJSONResponse is deprecated, FastAPI now serializes data directly to JSON bytes via Pydantic when a return type or response model is set, which is faster and doesn't need a custom response class. Read more in the FastAPI docs: https://fastapi.tiangolo.com/advanced/custom-response/#orjson-or-response-model and https://fastapi.tiangolo.com/tutorial/response-model/
Jul 18 02:33:30 kaeru machine-learning[136204]:   return await dependant.call(**values)
Jul 18 02:33:30 kaeru machine-learning[136204]: /nix/store/h67aqrvnv3zgv6crzyl3201ryl10d5d2-python3.13-fastapi-0.135.3/lib/python3.13/site-packages/fastapi/routing.py:328: FastAPIDeprecationWarning: ORJSONResponse is deprecated, FastAPI now serializes data directly to JSON bytes via Pydantic when a return type or response model is set, which is faster and doesn't need a custom response class. Read more in the FastAPI docs: https://fastapi.tiangolo.com/advanced/custom-response/#orjson-or-response-model and https://fastapi.tiangolo.com/tutorial/response-model/
Jul 18 02:33:30 kaeru machine-learning[136204]:   return await dependant.call(**values)
Jul 18 02:33:30 kaeru machine-learning[136204]: /nix/store/hapjj4fqdsddrnfqdwjwwjlbpanwadg0-python3.13-insightface-1.0.1/lib/python3.13/site-packages/insightface/utils/face_align.py:23: FutureWarning: `estimate` is deprecated since version 0.26 and will be removed in version 2.2. Please use `SimilarityTransform.from_estimate` class constructor instead.
Jul 18 02:33:30 kaeru machine-learning[136204]:   tform.estimate(lmk, dst)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.11 (Zokor), 26.11.20260616.567a49d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/pfwrb65dsv8phlsf1m98bvz11cvgb290-source`


### Notify maintainers

@jvanbruegge 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/543096
