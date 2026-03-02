From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] deep-live-cam: init at 2.6 and init dependencies
Date: Mon, 02 Mar 2026 23:39:53 +0000
Message-ID: <496013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496013
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deep-Live-Cam is a real time face swap and one-click video deepfake with only a single image

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
   > :warning: Cuda support is still evading success, help here be much desired and appreciated
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

## Additional dependencies initialized/packaged in this pull request

- `basicsr` at `1.4.2` -> Open Source Image and Video Restoration Toolbox for Super-resolution, Denoise, Deblurring, etc.
- `comtypes` at `1.1.7` -> A pure Python, lightweight COM client and server framework, based on the ctypes Python FFI package.
- `facexlib` at `0.2.5` -> FaceXlib aims at providing ready-to-use face-related functions based on current STOA open-source methods.
- `gfpgan` at `1.3.8` -> GFPGAN aims at developing Practical Algorithms for Real-world Face Restoration.
- `opennsfw2` at `0.10.2` -> Keras implementation of the Yahoo Open-NSFW model
- `pygrabber` at `0.2` -> Python library that enables you to use video cameras from Python on Windows

## Execution providers tested

### CPU (default)

It will be **slow** and live preview will **drop** frames, but seems to work!

Here is sample of terminal output to expect from `result/bin/run.py`;
```
FontManager error: [Errno 13] Permission denied: '~/.fonts/Roboto-Regular.ttf'
FontManager error: [Errno 13] Permission denied: '~/.fonts/Roboto-Medium.ttf'
FontManager error: [Errno 13] Permission denied: '~/.fonts/CustomTkinter_shapes_font.otf'
customtkinter.windows.widgets.font warning: Preferred drawing method 'font_shapes' can not be used because the font file could not be loaded.
Using 'circle_shapes' instead. The rendering quality will be bad!
[gpu_processing] cv2.cuda.GpuMat exists but missing: createGaussianFilter, resize, cvtColor – falling back to CPU.
[ WARN:0@10.465] global cap_gstreamer.cpp:1173 isPipelinePlaying OpenCV | GStreamer warning: GStreamer: pipeline have not been created
[ WARN:0@10.660] global cap_gstreamer.cpp:1173 isPipelinePlaying OpenCV | GStreamer warning: GStreamer: pipeline have not been created
[ WARN:0@10.660] global cap_v4l.cpp:914 open VIDEOIO(V4L2:/dev/video1): can't open camera by index
...
[ERROR:0@11.005] global obsensor_uvc_stream_channel.cpp:163 getStreamChannelGroup Camera index out of range
[ WARN:0@118.800] global cap_gstreamer.cpp:1173 isPipelinePlaying OpenCV | GStreamer warning: GStreamer: pipeline have not been created
Applied providers: ['CPUExecutionProvider'], with options: {'CPUExecutionProvider': {}}
model ignore: ~/.insightface/models/buffalo_l/1k3d68.onnx landmark_3d_68
Applied providers: ['CPUExecutionProvider'], with options: {'CPUExecutionProvider': {}}
model ignore: ~/.insightface/models/buffalo_l/2d106det.onnx landmark_2d_106
Applied providers: ['CPUExecutionProvider'], with options: {'CPUExecutionProvider': {}}
find model: ~/.insightface/models/buffalo_l/det_10g.onnx detection [1, 3, '?', '?'] 127.5 128.0
Applied providers: ['CPUExecutionProvider'], with options: {'CPUExecutionProvider': {}}
model ignore: ~/.insightface/models/buffalo_l/genderage.onnx genderage
Applied providers: ['CPUExecutionProvider'], with options: {'CPUExecutionProvider': {}}
find model: ~/.insightface/models/buffalo_l/w600k_r50.onnx recognition ['None', 3, 112, 112] 127.5 127.5
set det-size: (320, 320)
[DLC.FACE-SWAPPER] Loading face swapper model from: /nix/store/wyl9xpbdcq5fs9xqgiyjmsac0nl6v0fl-deep-live-cam-2.6/lib/python3.12/site-packages/models/inswapper_128.onnx
Applied providers: ['CPUExecutionProvider'], with options: {'CPUExecutionProvider': {}}
inswapper-shape: [1, 3, 128, 128]
[DLC.FACE-SWAPPER] Face swapper model loaded successfully.
[ WARN:0@169.307] global cap_gstreamer.cpp:1173 isPipelinePlaying OpenCV | GStreamer warning: GStreamer: pipeline have not been created
```
### GPU via `config.cudaSupport = true`

Here is sample of terminal output errors from `result/bin/run.py --execution-provider cuda`;
```
[ERROR:0@11.679] global obsensor_uvc_stream_channel.cpp:163 getStreamChannelGroup Camera index out of range
[ WARN:0@50.711] global cap_gstreamer.cpp:1173 isPipelinePlaying OpenCV | GStreamer warning: GStreamer: pipeline have not been created
Applied providers: ['CUDAExecutionProvider', 'CPUExecutionProvider'], with options: {'CPUExecutionProvider': {}, 'CUDAExecutionProvider': {'sdpa_kernel': '0', 'use_tf32': '1', 'fuse_conv_bias': '0', 'prefer_nhwc': '0', 'tunable_op_max_tuning_duration_ms': '0', 'enable_skip_layer_norm_strict_mode': '0', 'tunable_op_tuning_enable': '0', 'tunable_op_enable': '0', 'use_ep_level_unified_stream': '0', 'device_id': '0', 'has_user_compute_stream': '0', 'gpu_external_empty_cache': '0', 'cudnn_conv_algo_search': 'EXHAUSTIVE', 'cudnn_conv1d_pad_to_nc1d': '0', 'gpu_mem_limit': '18446744073709551615', 'gpu_external_alloc': '0', 'gpu_external_free': '0', 'arena_extend_strategy': 'kNextPowerOfTwo', 'do_copy_in_default_stream': '1', 'enable_cuda_graph': '0', 'user_compute_stream': '0', 'cudnn_conv_use_max_workspace': '1'}}
model ignore: ~/.insightface/models/buffalo_l/1k3d68.onnx landmark_3d_68
Applied providers: ['CUDAExecutionProvider', 'CPUExecutionProvider'], with options: {'CPUExecutionProvider': {}, 'CUDAExecutionProvider': {'sdpa_kernel': '0', 'use_tf32': '1', 'fuse_conv_bias': '0', 'prefer_nhwc': '0', 'tunable_op_max_tuning_duration_ms': '0', 'enable_skip_layer_norm_strict_mode': '0', 'tunable_op_tuning_enable': '0', 'tunable_op_enable': '0', 'use_ep_level_unified_stream': '0', 'device_id': '0', 'has_user_compute_stream': '0', 'gpu_external_empty_cache': '0', 'cudnn_conv_algo_search': 'EXHAUSTIVE', 'cudnn_conv1d_pad_to_nc1d': '0', 'gpu_mem_limit': '18446744073709551615', 'gpu_external_alloc': '0', 'gpu_external_free': '0', 'arena_extend_strategy': 'kNextPowerOfTwo', 'do_copy_in_default_stream' : '1', 'enable_cuda_graph': '0', 'user_compute_stream': '0', 'cudnn_conv_use_max_workspace': '1'}}
model ignore: ~/.insightface/models/buffalo_l/2d106det.onnx landmark_2d_106
Applied providers: ['CUDAExecutionProvider', 'CPUExecutionProvider'], with options: {'CPUExecutionProvider': {}, 'CUDAExecutionProvider': {'sdpa_kernel': '0', 'use_tf32': '1', 'fuse_conv_bias': '0', 'prefer_nhwc': '0', 'tunable_op_max_tuning_duration_ms': '0', 'enable_skip_layer_norm_strict_mode': '0', 'tunable_op_tuning_enable': '0', 'tunable_op_enable': '0', 'use_ep_level_unified_stream': '0', 'device_id': '0', 'has_user_compute_stream': '0', 'gpu_external_empty_cache': '0', 'cudnn_conv_algo_search': 'EXHAUSTIVE', 'cudnn_conv1d_pad_to_nc1d': '0', 'gpu_mem_limit': '18446744073709551615', 'gpu_external_alloc': '0', 'gpu_external_free': '0', 'arena_extend_strategy': 'kNextPowerOfTwo', 'do_copy_in_default_stream': '1', 'enable_cuda_graph': '0', 'user_compute_stream': '0', 'cudnn_conv_use_max_workspace': '1'}}
find model: ~/.insightface/models/buffalo_l/det_10g.onnx detection [1, 3, '?', '?'] 127.5 128.0
Applied providers: ['CUDAExecutionProvider', 'CPUExecutionProvider'], with options: {'CPUExecutionProvider': {}, 'CUDAExecutionProvider': {'sdpa_kernel': '0', 'use_tf32': '1', 'fuse_conv_bias': '0', 'prefer_nhwc': '0', 'tunable_op_max_tuning_duration_ms': '0', 'enable_skip_layer_norm_strict_mode': '0', 'tunable_op_tuning_enable': '0', 'tunable_op_enable': '0', 'use_ep_level_unified_stream': '0', 'device_id': '0', 'has_user_compute_stream': '0', 'gpu_external_empty_cache': '0', 'cudnn_conv_algo_search': 'EXHAUSTIVE', 'cudnn_conv1d_pad_to_nc1d': '0', 'gpu_mem_limit': '18446744073709551615', 'gpu_external_alloc': '0', 'gpu_external_free': '0', 'arena_extend_strategy': 'kNextPowerOfTwo', 'do_copy_in_default_stream': '1', 'enable_cuda_graph': '0', 'user_compute_stream': '0', 'cudnn_conv_use_max_workspace': '1'}}
model ignore: ~/.insightface/models/buffalo_l/genderage.onnx genderage
Applied providers: ['CUDAExecutionProvider', 'CPUExecutionProvider'], with options: {'CPUExecutionProvider': {}, 'CUDAExecutionProvider': {'sdpa_kernel': '0', 'use_tf32': '1', 'fuse_conv_bias': '0', 'prefer_nhwc': '0', 'tunable_op_max_tuning_duration_ms': '0', 'enable_skip_layer_norm_strict_mode': '0', 'tunable_op_tuning_enable': '0', 'tunable_op_enable': '0', 'use_ep_level_unified_stream': '0', 'device_id': '0', 'has_user_compute_stream': '0', 'gpu_external_empty_cache': '0', 'cudnn_conv_algo_search': 'EXHAUSTIVE', 'cudnn_conv1d_pad_to_nc1d': '0', 'gpu_mem_limit': '18446744073709551615', 'gpu_external_alloc': '0', 'gpu_external_free': '0', 'arena_extend_strategy': 'kNextPowerOfTwo', 'do_copy_in_default_stream': '1', 'enable_cuda_graph': '0', 'user_compute_stream': '0', 'cudnn_conv_use_max_workspace': '1'}}
find model: ~/.insightface/models/buffalo_l/w600k_r50.onnx recognition ['None', 3, 112, 112] 127.5 127.5 set det-size: (320, 320)
2026-03-02 15:08:07.321819112 [E:onnxruntime:Default, cudnn_fe_call.cc:33 CudaErrString<cudnn_frontend::error_object>] execute(handle, plan->get_raw_desc(), variant_pack_descriptor.get_ptr()) failed with message: func(handle, stream, m, n, k, static_cast<const T_IN*>(d_B), ldb, static_cast<T_OUT*>(d_C), static_cast<const T_IN*>(d_A), parms, texB, texB_offset, alphaVal, betaVal, doBiasAct, static_cast<const T_OUT*>(zData), static_cast<const T_OUT*>(bias), doRelu, propNan, dilation_h, dilation_w, outputType, launch_params), and code: CUDNN_STATUS_EXECUTION_FAILED
2026-03-02 15:08:07.321869032 [E:onnxruntime:Default, cudnn_fe_call.cc:93 CudaCall] CUDNN_FE failure 11: CUDNN_BACKEND_API_FAILED ; GPU=0 ; hostname=nixos ; file=/build/source/onnxruntime/core/providers/cuda/nn/conv.cc ; line=483 ; expr=s_.cudnn_fe_graph->execute(cudnn_handle, s_.variant_pack, ws.get()); 
2026-03-02 15:08:07.321900127 [E:onnxruntime:, sequential_executor.cc:572 ExecuteKernel] Non-zero status code returned while running Conv node. Name:'Conv_0' Status Message: CUDNN_FE failure 11: CUDNN_BACKEND_API_FAILED ; GPU=0 ; hostname=nixos ; file=/build/source/onnxruntime/core/providers/cuda/nn/conv.cc ; line=483 ; expr=s_.cudnn_fe_graph->execute(cudnn_handle, s_.variant_pack, ws.get()); 
2026-03-02 15:08:07.322507991 [E:onnxruntime:Default, cudnn_fe_call.cc:33 CudaErrString<cudnn_frontend::error_object>] execute(handle, plan->get_raw_desc(), variant_pack_descriptor.get_ptr()) failed with message: func(handle, stream, m, n, k, static_cast<const T_IN*>(d_B), ldb, static_cast<T_OUT*>(d_C), static_cast<const T_IN*>(d_A), parms, texB, texB_offset, alphaVal, betaVal, doBiasAct, static_cast<const T_OUT*>(zData), static_cast<const T_OUT*>(bias), doRelu, propNan, dilation_h, dilation_w, outputType, launch_params), and code: CUDNN_STATUS_EXECUTION_FAILED
2026-03-02 15:08:07.322543331 [E:onnxruntime:Default, cudnn_fe_call.cc:93 CudaCall] CUDNN_FE failure 11: CUDNN_BACKEND_API_FAILED ; GPU=0 ; hostname=nixos ; file=/build/source/onnxruntime/core/providers/cuda/nn/conv.cc ; line=483 ; expr=s_.cudnn_fe_graph->execute(cudnn_handle, s_.variant_pack, ws.get()); 
2026-03-02 15:08:07.322580290 [E:onnxruntime:, sequential_executor.cc:572 ExecuteKernel] Non-zero status code returned while running Conv node. Name:'Conv_0' Status Message: CUDNN_FE failure 11: CUDNN_BACKEND_API_FAILED ; GPU=0 ; hostname=nixos ; file=/build/source/onnxruntime/core/providers/cuda/nn/conv.cc ; line=483 ; expr=s_.cudnn_fe_graph->execute(cudnn_handle, s_.variant_pack, ws.get()); 
Exception in thread Thread-3 (_processing_thread_func):
Traceback (most recent call last):
  File "/nix/store/by9gvhyjawm7g7gkkgpj28aas6fl8ws7-python3-3.12.12/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
Exception in thread Thread-2 (_detection_thread_func):
Traceback (most recent call last):
  File "/nix/store/by9gvhyjawm7g7gkkgpj28aas6fl8ws7-python3-3.12.12/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
    self.run()
  File "/nix/store/by9gvhyjawm7g7gkkgpj28aas6fl8ws7-python3-3.12.12/lib/python3.12/threading.py", line 1012, in run
    self.run()
  File "/nix/store/by9gvhyjawm7g7gkkgpj28aas6fl8ws7-python3-3.12.12/lib/python3.12/threading.py", line 1012, in run
    self._target(*self._args, **self._kwargs)
  File "/nix/store/yln5wkr39igadrnfgj96hhwhmplmwniv-deep-live-cam-2.6/lib/python3.12/site-packages/modules/ui.py", line 1078, in _processing_thread_func
    self._target(*self._args, **self._kwargs)
  File "/nix/store/yln5wkr39igadrnfgj96hhwhmplmwniv-deep-live-cam-2.6/lib/python3.12/site-packages/modules/ui.py", line 1038, in _detection_thread_func
    face = get_one_face(frame)
           ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yln5wkr39igadrnfgj96hhwhmplmwniv-deep-live-cam-2.6/lib/python3.12/site-packages/modules/face_analyser.py", line 38, in get_one_face
    source_image = get_one_face(cv2.imread(modules.globals.source_path))
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yln5wkr39igadrnfgj96hhwhmplmwniv-deep-live-cam-2.6/lib/python3.12/site-packages/modules/face_analyser.py", line 38, in get_one_face
    face = get_face_analyser().get(frame)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    face = get_face_analyser().get(frame)
  File "/nix/store/a5fd5skz7fd6jgrd401z6vg0nnjjjms0-python3.12-insightface-0.7.3/lib/python3.12/site-packages/insightface/app/face_analysis.py", line 59, in get
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/a5fd5skz7fd6jgrd401z6vg0nnjjjms0-python3.12-insightface-0.7.3/lib/python3.12/site-packages/insightface/app/face_analysis.py", line 59, in get
    bboxes, kpss = self.det_model.detect(img,
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^
    bboxes, kpss = self.det_model.detect(img,
  File "/nix/store/a5fd5skz7fd6jgrd401z6vg0nnjjjms0-python3.12-insightface-0.7.3/lib/python3.12/site-packages/insightface/model_zoo/retinaface.py", line 224, in detect
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/a5fd5skz7fd6jgrd401z6vg0nnjjjms0-python3.12-insightface-0.7.3/lib/python3.12/site-packages/insightface/model_zoo/retinaface.py", line 224, in detect
    scores_list, bboxes_list, kpss_list = self.forward(det_img, self.det_thresh)
    scores_list, bboxes_list, kpss_list = self.forward(det_img, self.det_thresh)
                                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/a5fd5skz7fd6jgrd401z6vg0nnjjjms0-python3.12-insightface-0.7.3/lib/python3.12/site-packages/insightface/model_zoo/retinaface.py", line 152, in forward
  File "/nix/store/a5fd5skz7fd6jgrd401z6vg0nnjjjms0-python3.12-insightface-0.7.3/lib/python3.12/site-packages/insightface/model_zoo/retinaface.py", line 152, in forward
    net_outs = self.session.run(self.output_names, {self.input_name : blob})
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/h5g1nr4bp3swmw3ycxvigac081d9d899-python3.12-onnxruntime-1.23.2/lib/python3.12/site-packages/onnxruntime/capi/onnxruntime_inference_collection.py", line 287, in run
    net_outs = self.session.run(self.output_names, {self.input_name : blob})
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/h5g1nr4bp3swmw3ycxvigac081d9d899-python3.12-onnxruntime-1.23.2/lib/python3.12/site-packages/onnxruntime/capi/onnxruntime_inference_collection.py", line 287, in run
    return self._sess.run(output_names, input_feed, run_options)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
onnxruntime.capi.onnxruntime_pybind11_state.Fail: [ONNXRuntimeError] : 1 : FAIL : Non-zero status code returned while running Conv node. Name:'Conv_0' Status Message: CUDNN_FE failure 11: CUDNN_BACKEND_API_FAILED ; GPU=0 ; hostname=nixos ; file=/build/source/onnxruntime/core/providers/cuda/nn/conv.cc ; line=483 ; expr=s_.cudnn_fe_graph->execute(cudnn_handle, s_.variant_pack, ws.get()); 
    return self._sess.run(output_names, input_feed, run_options)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
onnxruntime.capi.onnxruntime_pybind11_state.Fail: [ONNXRuntimeError] : 1 : FAIL : Non-zero status code returned while running Conv node. Name:'Conv_0' Status Message: CUDNN_FE failure 11: CUDNN_BACKEND_API_FAILED ; GPU=0 ; hostname=nixos ; file=/build/source/onnxruntime/core/providers/cuda/nn/conv.cc ; line=483 ; expr=s_.cudnn_fe_graph->execute(cudnn_handle, s_.variant_pack, ws.get()); 
```
## Warnings and bits that may be worth additional scrutiny

- `hacksider/Deep-Live-Cam:2.6` is broken on Linux for "Live" mode, but Git `ref` targeted does work for CPU
- `hacksider/Deep-Live-Cam` symbolic links does not seem to work for `.onnx` and `.pth` files fetched from HuggingFace, best route known is copy/install to `$out` paths prescribed
  - For the super curious, upstream `modules/processors/frame/face_swapper.py` file may be where symbolic link support could be added
- `pygrabber` version `0.2` depends on its own self at version `0.1`?!
- `kerasWithCuda`, and `torchvisionWithCuda`, may not need be added, it may be wiser to instead update dependencies to be aware of `config.cudaSupport`
- Double-checking that licences be correct would be much appreciated, I double/triple-checked 'em myself but also know myself makes mistakes ;-)
- `insightface` downloads stuff to user home directory, which is not ideal

### When `config.cudaSupport` is `true`

- `jax` is pretty (very) slow when it reaches `pytest flags: -m pytest tests/ -k not\ \(test_custom_linear_solve_aux\) --numprocesses=4 -Wignore::DeprecationWarning`
   ```
   ..s.ss...s.sss.sss..ss.s...ss....sss..s...ss...sss.sss..s.sssssssss...ss [ 82%]
   s.....sss.s...sss..sss..ss......sss.....sss...s...ss...sss[gw0] node down: Not properly terminated
   F
   replacing crashed worker gw0
   ...
          > =================================== FAILURES ===================================
          > ___________________________ tests/random_lax_test.py ___________________________
          > [gw0] linux -- Python 3.12.12 /nix/store/by9gvhyjawm7g7gkkgpj28aas6fl8ws7-python3-3.12.12/bin/python3.12
          > worker 'gw0' crashed while running 'tests/random_lax_test.py::DistributionsTest::testBernoulliSmallProbabilty'
          > =========================== short test summary info ============================
          > FAILED tests/random_lax_test.py::DistributionsTest::testBernoulliSmallProbabilty
          > ========= 1 failed, 30360 passed, 21607 skipped in 5786.29s (1:36:26) ==========
          For full logs, run:
            nix log /nix/store/zsyiz9j1h67sqp0x5fack109wdr3hvl9-python3.12-jax-0.8.2.drv
   error: Cannot build '/nix/store/n431xk3pq9z1yzsflq7kvgyq7svimrf6-python3.12-keras-3.13.2.drv'.
          Reason: 1 dependency failed.
          Output paths:
            /nix/store/7phb3k8y72nbx6k5izav518hc9la2dxv-python3.12-keras-3.13.2
            /nix/store/rkfb3jybldmhb6ba93jq2qq5j8k07l0i-python3.12-keras-3.13.2-dist
   error: Cannot build '/nix/store/kfcycs8biawv03qzk90wwvzl3f9j0xm5-python3.12-opennsfw2-0.10.2.drv'.
          Reason: 1 dependency failed.
          Output paths:
            /nix/store/2fw331r89z1hx1nkl6nndilw4dqydbsc-python3.12-opennsfw2-0.10.2-dist
            /nix/store/345jvzmj0b70l81sisyna9ak34xkvsq9-python3.12-opennsfw2-0.10.2
   error: Cannot build '/nix/store/y2aksp3qphbkmdsbh2p7z5xr9h58kxqj-deep-live-cam-2.6.drv'.
          Reason: 1 dependency failed.
          Output paths:
            /nix/store/inwkkn84cpncrca19md45mb464103052-deep-live-cam-2.6
            /nix/store/q3qqgq294j2z2ba46akml756a47yzdw9-deep-live-cam-2.6-dist
   ```
   ...  Following seems to fix above build failure after churning for about two hours
   ```nix
   let
     pkgs = (import <nixpkgs> {
       config = {
         cudaSupport = true;
         allowUnfree = true;
       };
       overlays = [
         (self: super: {
           python312Packages = super.python312Packages.override {
             overrides = pythonSelf: pythonSuper: {
               jax = pythonSuper.jax.overrideAttrs (oldAttrs: {
                 pytestFlags = [
                   "--numprocesses=2"
                   "--max-worker-restart=10"
                   "-Wignore::DeprecationWarning"
                 ];
               });
             };
           };
         })
       ];
     }).pkgs;
   in
   ```
  - Attributions;
    - https://github.com/NixOS/nixpkgs/issues/282184
    - https://discourse.nixos.org/t/help-how-to-get-jax-cuda-12-working-under-nix-ubuntu-24-04-rtx-2080/71842
    - https://pytest-xdist.readthedocs.io/en/stable/crash.html
    - https://github.com/NixOS/nixpkgs/issues/445824
    - https://discourse.nixos.org/t/jaxlibwithcuda-not-using-cuda/36873
    - https://wiki.nixos.org/wiki/JAX
    - it is not an OOM issue, `free -h` reports 8+ gigs free
    - it is consistent, over two tests, at 82% for node to go down
- `matplotlib`
   > `mkdir -p failed for path /homeless-shelter/.config/matplotlib: [Errno 13] Permission denied: '/homeless-shelter'`
   > `Matplotlib created a temporary cache directory at /build/matplotlib-1233f4cv because there was an issue with the default path (/homeless-shelter/.config/matplotlib); it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.`
- `opencv-python-withCuda` blasts the following error for a few minutes before _magically_ succeeding
   ```
   Fontconfig error: No writable cache directories
           /var/cache/fontconfig
           /homeless-shelter/.cache/fontconfig
   Fontconfig error: Cannot load default config file: No such file: (null)
   ```
- `tf2onnx`
   > `Executing pythonImportsCheckPhase`
   > `Check whether the following modules can be imported: tf2onnx`
   > `2026-03-01 17:29:29.794250: I tensorflow/core/platform/cpu_feature_guard.cc:210] This TensorFlow binary is optimized to use available CPU instructions in performance-critical operations.`
   > `To enable the following instructions: AVX2 FMA, in other operations, rebuild TensorFlow with the appropriate compiler flags.`

## Known error states

- `python3Packages = pkgs.python311Packages` -> Build/install tests fail
- `python3Packages = pkgs.python313Packages` -> `basicsr` -- "error: future-1.0.0 not supported for interpreter python3.13"
- `python3Packages = pkgs.python314Packages` -> "error: tensorflow-bin: unsupported configuration: x86_64-linux_314"
- `python3Packages = pkgs.python315Packages` -> "error: jaxlib-bin is not supported on x86_64-linux"

## TODO(s)

- Investigate non-critical runtime errors about missing; `~/.fonts/Roboto-Regular.ttf`, `~/.fonts/Roboto-Medium.ttf`, and `~/.fonts/CustomTkinter_shapes_font.otf`
  - Upstream `modules/processors/frame/face_masking.py`, and `modules/ui.py`, files are only place "font" could be `grep`ed, all points at `cv2` too
  - [NixOS Wiki -- Fonts](https://nixos.wiki/wiki/Fonts)
  - [NixOS Discourse-- Guidelines on packaging fonts](https://discourse.nixos.org/t/guidelines-on-packaging-fonts/7683)
  - [NixOS Wiki -- Wrapers vs. Dotfiles](https://nixos.wiki/wiki/Wrappers_vs._Dotfiles)
  - Seems `pkgs.roboto` may satisfy first two runtime errors
  - https://github.com/TomSchimansky/CustomTkinter/issues/1681
  - CustomTkinter provides fonts via `https://github.com/TomSchimansky/CustomTkinter/tree/master/customtkinter/assets/fonts`
  - `pkgs/development/python-modules/customtkinter/default.nix` references a patch file which references fonts
  - Error/warning seems to be from -> `https://github.com/TomSchimansky/CustomTkinter/blob/50a8bb140e8234b9832562745bedba2f9d60a723/customtkinter/windows/widgets/font/__init__.py`
  - So `assets/fonts` needs to be copied to some `$out/` path via `postInstall` hook?
  - Also there is a newer version `5.3.0` for CustomTkinter that Git history advertises some bug/perf fixes
- Maybe, if really necessary, pin packages prescribed by `requirements.txt` of `hacksider/Deep-Live-Cam` and its dependencies ex.
   ```nix
   cv2-enumerate-cameras_1-1-15 = python3Packages.cv2-enumerate-cameras.overrideAttrs (oldAttrs: rec {
     version = "1.1.15";
     src = fetchFromGitHub {
       owner = "lukehugh";
       repo = "cv2_enumerate_cameras";
       tag = "v${version}";
       hash = "sha256-pBuP0XvGibzsXZ2qD48MHqYofR6Xc9g+vE1XzVhn4s8=";
     };
   });
   ```
- `pkgs/by-name/de/deep-live-cam/package.nix`
  - maybe get cleverer with `preBuild` phase finding source files, or maybe submit PR to upstream about using common directory structure to make installs easier for all consumers
  - maybe make certain `huggingface.hacksider.deep-live-cam` fetches, and copies within `postInstall` phase, conditional on `config.cudaSupport`
- `insightface` when `cudaSupport` is `true` results in build failure
   ```
   Running phase: pythonCatchConflictsPhase
   Found duplicated packages in closure for dependency 'opencv_python': 
     opencv_python 4.13.0 (/nix/store/9mmprgz5vmk0w0l70z2g4w3qv6rmhijf-python3.12-opencv-python-4.13.0)
       dependency chain:
         this derivation: /nix/store/jakbx6bal5kjmv4l93p0zwspw6cgzy8m-deep-live-cam-2.6
         ...depending on: /nix/store/dyklnvz5kazxmlhb3q4wl9d2xsj13jd1-python3.12-BasicSR-1.4.2
         ...depending on: /nix/store/9mmprgz5vmk0w0l70z2g4w3qv6rmhijf-python3.12-opencv-python-4.13.0
     opencv_python 4.13.0 (/nix/store/gg6jfmphmp96401zrxiyb3rzl91xcv74-python3.12-opencv-python-4.13.0)
       dependency chain:
         this derivation: /nix/store/jakbx6bal5kjmv4l93p0zwspw6cgzy8m-deep-live-cam-2.6
         ...depending on: /nix/store/hfg45z8bli9771jz1l248hml4sr4a2fq-python3.12-insightface-0.7.3
         ...depending on: /nix/store/ikpqhambrkp9snvk5aph9wsrs6qr455g-python3.12-albumentations-2.0.8
         ...depending on: /nix/store/fgsa0id4yqrxs1ir1ha7cr6vs7nnf3g5-python3.12-albucore-0.0.24
         ...depending on: /nix/store/gg6jfmphmp96401zrxiyb3rzl91xcv74-python3.12-opencv-python-4.13.0
   Found duplicated packages in closure for dependency 'opencv': 
     opencv 4.13.0 (/nix/store/bx52ylsjcixlymgyi3v7ya5bn3r4kici-opencv-4.13.0)
       dependency chain:
         this derivation: /nix/store/jakbx6bal5kjmv4l93p0zwspw6cgzy8m-deep-live-cam-2.6
         ...depending on: /nix/store/dyklnvz5kazxmlhb3q4wl9d2xsj13jd1-python3.12-BasicSR-1.4.2
         ...depending on: /nix/store/9mmprgz5vmk0w0l70z2g4w3qv6rmhijf-python3.12-opencv-python-4.13.0
         ...depending on: /nix/store/bx52ylsjcixlymgyi3v7ya5bn3r4kici-opencv-4.13.0
     opencv 4.13.0 (/nix/store/fl3h4cjkzk5kk0a23ygk81vag5v4q6bv-opencv-4.13.0)
       dependency chain:
         this derivation: /nix/store/jakbx6bal5kjmv4l93p0zwspw6cgzy8m-deep-live-cam-2.6
         ...depending on: /nix/store/hfg45z8bli9771jz1l248hml4sr4a2fq-python3.12-insightface-0.7.3
         ...depending on: /nix/store/ikpqhambrkp9snvk5aph9wsrs6qr455g-python3.12-albumentations-2.0.8
         ...depending on: /nix/store/fgsa0id4yqrxs1ir1ha7cr6vs7nnf3g5-python3.12-albucore-0.0.24
         ...depending on: /nix/store/gg6jfmphmp96401zrxiyb3rzl91xcv74-python3.12-opencv-python-4.13.0
         ...depending on: /nix/store/fl3h4cjkzk5kk0a23ygk81vag5v4q6bv-opencv-4.13.0

   Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
   error: Cannot build '/nix/store/v8ahnk9clqh6p70xdjsj296v63v0iklm-deep-live-cam-2.6.drv'.
   ```
   ... Requires overrideing three dependecies using opencv

   ```nix
   let
     albucore-withCuda = python3Packages.albucore.override {
       opencv-python = opencv-python-withCuda;
     };
     albumentations-withCuda = python3Packages.albumentations.override {
       opencv-python = opencv-python-withCuda;
       albucore = albucore-withCuda;
     };
     insightface-withCuda = python3Packages.insightface.override {
       albumentations = albumentations-withCuda;
       opencv4 = python3Packages.opencv4Full;
     };
   in
   ```
## Additional resources and mentions

- [NixOS Discourse -- Nix Flake `devShells` CUDAExecutionProvider (NVIDIA) error with Python `onnxruntime`](https://discourse.nixos.org/t/nix-flake-devshells-cudaexecutionprovider-nvidia-error-with-python-onnxruntime/75512), may be related or at least worthwhile to cross-link to this PR

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---

## Updates

- 2026-03-03 04:16 UTC -> did `nix fmt` and also reviewed `pkgs/by-name/README.md` if there are more CI/CD errors then I may need an adult x-}
- 2026-04-04 17:07 UTC -> `nvidia-smi` is reportting GPU _may_ be in use when running `deep-live-cam` after installation via Home Manager module, frame-rate is still potato slow :tm: but that might be due to my hardware being old and cranky
   ```
   +-----------------------------------------------------------------------------------------+
   | NVIDIA-SMI 580.142                Driver Version: 580.142        CUDA Version: 13.0     |
   +-----------------------------------------+------------------------+----------------------+
   | GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
   | Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
   |                                         |                        |               MIG M. |
   |=========================================+========================+======================|
   |   0  NVIDIA GeForce GTX 960M        Off |   00000000:02:00.0 Off |                  N/A |
   | N/A   42C    P0            N/A  /  200W |      33MiB /   4096MiB |      0%      Default |
   |                                         |                        |                  N/A |
   +-----------------------------------------+------------------------+----------------------+

   +-----------------------------------------------------------------------------------------+
   | Processes:                                                                              |
   |  GPU   GI   CI              PID   Type   Process name                        GPU Memory |
   |        ID   ID                                                               Usage      |
   |=========================================================================================|
   |    0   N/A  N/A           21302      C   ...ython3-3.12.12/bin/python3.12         29MiB |
   +-----------------------------------------------------------------------------------------+
   ```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/496013
base-commit: 8a234e7a76cd471d4b6797d71a1e70972e2ff648
