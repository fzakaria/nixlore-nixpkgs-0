From: "sentros" <sentros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: onnxruntime: Crashes on AMD due to OpenVINO
Date: Sat, 05 Sep 2026 11:22:06 +0000
Message-ID: <560185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560185
X-GitHub-Login: sentros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I've noticed that after onnxruntime got openvino support I've been unable to get immich machine learning to run. Now I might be wrong here but I think the reason is on [here](https://github.com/NixOS/nixpkgs/pull/527714/changes) somewhere. From what I understand onnxruntime is always compiled with OpenVINO support. This is a problem on my system as I'm running an AMD based system.

I've tried my best to build it without openvino and with cuda or rocm support but thus far I've failed to get it working with immich machine learning. Now this might also be something to do with immich... or not. In any case debugging this has been quite a headache as onnxruntime takes over an hour to compile so trying to pin point this with my meger skills is very slow.

Also I haven't found a way to use env variables or similar to instruct immich machine learning to not use openvino which would side step this problem.

### Steps to reproduce

- Have amd based system
- Install immich via: `services.immich.enable = true;`
- Run f.ex. face detection job in immich
- See crash via `sudo journalctl -n 30 -fu  immich-machine-learning.service`

### Expected behaviour

Face detection and similar machine learning based jobs should run without issues

### Screenshots

_No response_

### Relevant log output
```console
Sep 05 11:40:23 nixos machine-learning[6585]: [2026-09-05 11:40:23 +0300] [6585] [ERROR] Exception in ASGI application
Sep 05 11:40:23 nixos machine-learning[6585]: Traceback (most recent call last):
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/f7xfdv1zcwsm4qvzxp7wrrxly9pi27z9-python3.14-uvicorn-0.51.0/lib/python3.14/site-packages/uvicorn/protocols/http/httptools_impl.py", line 422, in run_asgi
Sep 05 11:40:23 nixos machine-learning[6585]:     result = await app(  # type: ignore[func-returns-value]
Sep 05 11:40:23 nixos machine-learning[6585]:              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 05 11:40:23 nixos machine-learning[6585]:         self.scope, self.receive, self.send
Sep 05 11:40:23 nixos machine-learning[6585]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 05 11:40:23 nixos machine-learning[6585]:     )
Sep 05 11:40:23 nixos machine-learning[6585]:     ^
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/f7xfdv1zcwsm4qvzxp7wrrxly9pi27z9-python3.14-uvicorn-0.51.0/lib/python3.14/site-packages/uvicorn/middleware/proxy_headers.py", line 63, in __call__
Sep 05 11:40:23 nixos machine-learning[6585]:     return await self.app(scope, receive, send)
Sep 05 11:40:23 nixos machine-learning[6585]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/bk71siyzciw1ixab7fl5ra93d09qx48y-python3.14-fastapi-0.141.1/lib/python3.14/site-packages/fastapi/applications.py", line 1163, in __call__
Sep 05 11:40:23 nixos machine-learning[6585]:     await super().__call__(scope, receive, send)
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/mr6m3d61pprk75f22c9gjqg1r15n47r1-python3.14-starlette-1.3.1/lib/python3.14/site-packages/starlette/applications.py", line 90, in __call__
Sep 05 11:40:23 nixos machine-learning[6585]:     await self.middleware_stack(scope, receive, send)
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/mr6m3d61pprk75f22c9gjqg1r15n47r1-python3.14-starlette-1.3.1/lib/python3.14/site-packages/starlette/middleware/errors.py", line 186, in __call__
Sep 05 11:40:23 nixos machine-learning[6585]:     raise exc
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/mr6m3d61pprk75f22c9gjqg1r15n47r1-python3.14-starlette-1.3.1/lib/python3.14/site-packages/starlette/middleware/errors.py", line 164, in __call__
Sep 05 11:40:23 nixos machine-learning[6585]:     await self.app(scope, receive, _send)
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/mr6m3d61pprk75f22c9gjqg1r15n47r1-python3.14-starlette-1.3.1/lib/python3.14/site-packages/starlette/middleware/exceptions.py", line 63, in __call__
Sep 05 11:40:23 nixos machine-learning[6585]:     await wrap_app_handling_exceptions(self.app, conn)(scope, receive, send)
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/mr6m3d61pprk75f22c9gjqg1r15n47r1-python3.14-starlette-1.3.1/lib/python3.14/site-packages/starlette/_exception_handler.py", line 53, in wrapped_app
Sep 05 11:40:23 nixos machine-learning[6585]:     raise exc
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/mr6m3d61pprk75f22c9gjqg1r15n47r1-python3.14-starlette-1.3.1/lib/python3.14/site-packages/starlette/_exception_handler.py", line 42, in wrapped_app
Sep 05 11:40:23 nixos machine-learning[6585]:     await app(scope, receive, sender)
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/bk71siyzciw1ixab7fl5ra93d09qx48y-python3.14-fastapi-0.141.1/lib/python3.14/site-packages/fastapi/middleware/asyncexitstack.py", line 18, in __call__
Sep 05 11:40:23 nixos machine-learning[6585]:     await self.app(scope, receive, send)
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/mr6m3d61pprk75f22c9gjqg1r15n47r1-python3.14-starlette-1.3.1/lib/python3.14/site-packages/starlette/routing.py", line 660, in __call__
Sep 05 11:40:23 nixos machine-learning[6585]:     await self.middleware_stack(scope, receive, send)
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/bk71siyzciw1ixab7fl5ra93d09qx48y-python3.14-fastapi-0.141.1/lib/python3.14/site-packages/fastapi/routing.py", line 2734, in app
Sep 05 11:40:23 nixos machine-learning[6585]:     await route.handle(scope, receive, send)
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/bk71siyzciw1ixab7fl5ra93d09qx48y-python3.14-fastapi-0.141.1/lib/python3.14/site-packages/fastapi/routing.py", line 1281, in handle
Sep 05 11:40:23 nixos machine-learning[6585]:     await super().handle(scope, receive, send)
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/mr6m3d61pprk75f22c9gjqg1r15n47r1-python3.14-starlette-1.3.1/lib/python3.14/site-packages/starlette/routing.py", line 276, in handle
Sep 05 11:40:23 nixos machine-learning[6585]:     await self.app(scope, receive, send)
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/bk71siyzciw1ixab7fl5ra93d09qx48y-python3.14-fastapi-0.141.1/lib/python3.14/site-packages/fastapi/routing.py", line 158, in app
Sep 05 11:40:23 nixos machine-learning[6585]:     await wrap_app_handling_exceptions(app, request)(scope, receive, send)
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/mr6m3d61pprk75f22c9gjqg1r15n47r1-python3.14-starlette-1.3.1/lib/python3.14/site-packages/starlette/_exception_handler.py", line 53, in wrapped_app
Sep 05 11:40:23 nixos machine-learning[6585]:     raise exc
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/mr6m3d61pprk75f22c9gjqg1r15n47r1-python3.14-starlette-1.3.1/lib/python3.14/site-packages/starlette/_exception_handler.py", line 42, in wrapped_app
Sep 05 11:40:23 nixos machine-learning[6585]:     await app(scope, receive, sender)
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/bk71siyzciw1ixab7fl5ra93d09qx48y-python3.14-fastapi-0.141.1/lib/python3.14/site-packages/fastapi/routing.py", line 144, in app
Sep 05 11:40:23 nixos machine-learning[6585]:     response = await f(request)
Sep 05 11:40:23 nixos machine-learning[6585]:                ^^^^^^^^^^^^^^^^
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/bk71siyzciw1ixab7fl5ra93d09qx48y-python3.14-fastapi-0.141.1/lib/python3.14/site-packages/fastapi/routing.py", line 706, in app
Sep 05 11:40:23 nixos machine-learning[6585]:     raw_response = await run_endpoint_function(
Sep 05 11:40:23 nixos machine-learning[6585]:                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 05 11:40:23 nixos machine-learning[6585]:     ...<3 lines>...
Sep 05 11:40:23 nixos machine-learning[6585]:     )
Sep 05 11:40:23 nixos machine-learning[6585]:     ^
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/bk71siyzciw1ixab7fl5ra93d09qx48y-python3.14-fastapi-0.141.1/lib/python3.14/site-packages/fastapi/routing.py", line 352, in run_endpoint_function
Sep 05 11:40:23 nixos machine-learning[6585]:     return await dependant.call(**values)
Sep 05 11:40:23 nixos machine-learning[6585]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/ssx4gqm49na7y56ck13cv7hv8yffnc23-immich-machine-learning-3.1.0/lib/python3.14/site-packages/immich_ml/main.py", line 181, in predict
Sep 05 11:40:23 nixos machine-learning[6585]:     response = await run_inference(inputs, entries)
Sep 05 11:40:23 nixos machine-learning[6585]:                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/ssx4gqm49na7y56ck13cv7hv8yffnc23-immich-machine-learning-3.1.0/lib/python3.14/site-packages/immich_ml/main.py", line 206, in run_inference
Sep 05 11:40:23 nixos machine-learning[6585]:     await asyncio.gather(*[_run_inference(entry) for entry in without_deps])
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/ssx4gqm49na7y56ck13cv7hv8yffnc23-immich-machine-learning-3.1.0/lib/python3.14/site-packages/immich_ml/main.py", line 200, in _run_inference
Sep 05 11:40:23 nixos machine-learning[6585]:     model = await load(model)
Sep 05 11:40:23 nixos machine-learning[6585]:             ^^^^^^^^^^^^^^^^^
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/ssx4gqm49na7y56ck13cv7hv8yffnc23-immich-machine-learning-3.1.0/lib/python3.14/site-packages/immich_ml/main.py", line 244, in load
Sep 05 11:40:23 nixos machine-learning[6585]:     return await run(_load, model)
Sep 05 11:40:23 nixos machine-learning[6585]:            ^^^^^^^^^^^^^^^^^^^^^^^
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/ssx4gqm49na7y56ck13cv7hv8yffnc23-immich-machine-learning-3.1.0/lib/python3.14/site-packages/immich_ml/main.py", line 219, in run
Sep 05 11:40:23 nixos machine-learning[6585]:     return await asyncio.get_running_loop().run_in_executor(thread_pool, partial_func)
Sep 05 11:40:23 nixos machine-learning[6585]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/concurrent/futures/thread.py", line 86, in run
Sep 05 11:40:23 nixos machine-learning[6585]:     result = ctx.run(self.task)
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/concurrent/futures/thread.py", line 73, in run
Sep 05 11:40:23 nixos machine-learning[6585]:     return fn(*args, **kwargs)
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/ssx4gqm49na7y56ck13cv7hv8yffnc23-immich-machine-learning-3.1.0/lib/python3.14/site-packages/immich_ml/main.py", line 231, in _load
Sep 05 11:40:23 nixos machine-learning[6585]:     model.load()
Sep 05 11:40:23 nixos machine-learning[6585]:     ~~~~~~~~~~^^
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/ssx4gqm49na7y56ck13cv7hv8yffnc23-immich-machine-learning-3.1.0/lib/python3.14/site-packages/immich_ml/models/base.py", line 53, in load
Sep 05 11:40:23 nixos machine-learning[6585]:     self.session = self._load()
Sep 05 11:40:23 nixos machine-learning[6585]:                    ~~~~~~~~~~^^
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/ssx4gqm49na7y56ck13cv7hv8yffnc23-immich-machine-learning-3.1.0/lib/python3.14/site-packages/immich_ml/models/facial_recognition/detection.py", line 21, in _load
Sep 05 11:40:23 nixos machine-learning[6585]:     session = self._make_session(self.model_path)
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/ssx4gqm49na7y56ck13cv7hv8yffnc23-immich-machine-learning-3.1.0/lib/python3.14/site-packages/immich_ml/models/base.py", line 115, in _make_session
Sep 05 11:40:23 nixos machine-learning[6585]:     session = OrtSession(model_path)
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/ssx4gqm49na7y56ck13cv7hv8yffnc23-immich-machine-learning-3.1.0/lib/python3.14/site-packages/immich_ml/sessions/ort.py", line 62, in __init__
Sep 05 11:40:23 nixos machine-learning[6585]:     self.session = ort.InferenceSession(
Sep 05 11:40:23 nixos machine-learning[6585]:                    ~~~~~~~~~~~~~~~~~~~~^
Sep 05 11:40:23 nixos machine-learning[6585]:         self.model_path.as_posix(),
Sep 05 11:40:23 nixos machine-learning[6585]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 05 11:40:23 nixos machine-learning[6585]:     ...<2 lines>...
Sep 05 11:40:23 nixos machine-learning[6585]:         sess_options=self.sess_options,
Sep 05 11:40:23 nixos machine-learning[6585]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 05 11:40:23 nixos machine-learning[6585]:     )
Sep 05 11:40:23 nixos machine-learning[6585]:     ^
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/5m4knp7232gd2s7gabknfj0z0g56fmi5-python3.14-onnxruntime-1.27.1/lib/python3.14/site-packages/onnxruntime/capi/onnxruntime_inference_collection.py", line 528, in __init__
Sep 05 11:40:23 nixos machine-learning[6585]:     self._create_inference_session(providers, provider_options, disabled_optimizers)
Sep 05 11:40:23 nixos machine-learning[6585]:     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 05 11:40:23 nixos machine-learning[6585]:   File "/nix/store/5m4knp7232gd2s7gabknfj0z0g56fmi5-python3.14-onnxruntime-1.27.1/lib/python3.14/site-packages/onnxruntime/capi/onnxruntime_inference_collection.py", line 634, in _create_inference_session
Sep 05 11:40:23 nixos machine-learning[6585]:     sess.initialize_session(providers, provider_options, disabled_optimizers)
Sep 05 11:40:23 nixos machine-learning[6585]:     ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 05 11:40:23 nixos machine-learning[6585]: onnxruntime.capi.onnxruntime_pybind11_state.Fail: [ONNXRuntimeError] : 1 : FAIL : Exception during initialization: /build/source/onnxruntime/core/providers/openvino/backends/basic_backend.cc:136 onnxruntime::openvino_ep::BasicBackend::BasicBackend(std::unique_ptr<onnx::ModelProto>&, onnxruntime::openvino_ep::SessionContext&, const onnxruntime::openvino_ep::SubGraphContext&, onnxruntime::openvino_ep::SharedContext&, onnxruntime::openvino_ep::ptr_stream_t&) /build/source/onnxruntime/core/providers/openvino/ov_interface.cc:28 auto onnxruntime::openvino_ep::OvExceptionBoundary(Func&&, std::format_string<Args ...>&&, Args&& ...) [with bool typed = false; Func = OVCore::CompileModel(std::shared_ptr<const ov::Model>&, std::string&, ov::AnyMap&, bool, const std::string&)::<lambda()>; Args = {const std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&}; std::format_string<Args ...> = std::basic_format_string<char, const std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&>] [OpenVINO-EP] Exception while Loading Network for graph OpenVINOExecutionProvider_OpenVINO-EP-subgraph_8_0: Exception from src/inference/src/cpp/core.cpp:117:
Sep 05 11:40:23 nixos machine-learning[6585]: Exception from src/inference/src/dev/plugin.cpp:54:
Sep 05 11:40:23 nixos machine-learning[6585]: Check 'false' failed at src/plugins/intel_gpu/src/plugin/program_builder.cpp:168:
Sep 05 11:40:23 nixos machine-learning[6585]: [GPU] ProgramBuilder build failed!
Sep 05 11:40:23 nixos machine-learning[6585]: Check '!is_dynamic() || has_upper_bound()' failed at src/plugins/intel_gpu/src/runtime/layout.cpp:280:
Sep 05 11:40:23 nixos machine-learning[6585]: [GPU] get_tensor() is called for dynamic shape without upper bound
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.3, NixOS, 26.11 (Zokor), 26.11.20260904.801bef6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/dgl0m61l12l94psyr98mlyz7r48mkjnx-source

### Notify maintainers

@puffnfresh @ck3d

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/560185
