From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: fix rocm build
Date: Fri, 20 Feb 2026 01:29:03 +0000
Message-ID: <487987.c3931065368@nixpkgs.nixlore.dev>
In-Reply-To: <487987@nixpkgs.nixlore.dev>
References: <487987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487987#issuecomment-3931065368
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the stack trace it provided did not indicate any specific problem as far as i could tell.

Try running with `VLLM_LOGGING_LEVEL=DEBUG vllm ...` and see if this is related to something like `no amdsmi`. I recall seeing that when I tried it on my side, and had to add the `amdsmi` bit [here](https://github.com/Wulfsta/nixpkgs/commit/b0a740d974d3486215bc222de4f520288e5129ab) to resolve this.

Edit: I can replicate this, here is a stack trace:

Error
```
vllm serve cyankiwi/Qwen3-Omni-30B-A3B-Instruct-AWQ-4bit
(APIServer pid=3249556) INFO 02-19 20:30:29 [utils.py:325] 
(APIServer pid=3249556) INFO 02-19 20:30:29 [utils.py:325]        █     █     █▄   ▄█
(APIServer pid=3249556) INFO 02-19 20:30:29 [utils.py:325]  ▄▄ ▄█ █     █     █ ▀▄▀ █  version 0.15.1
(APIServer pid=3249556) INFO 02-19 20:30:29 [utils.py:325]   █▄█▀ █     █     █     █  model   cyankiwi/Qwen3-Omni-30B-A3B-Instruct-AWQ-4bit
(APIServer pid=3249556) INFO 02-19 20:30:29 [utils.py:325]    ▀▀  ▀▀▀▀▀ ▀▀▀▀▀ ▀     ▀
(APIServer pid=3249556) INFO 02-19 20:30:29 [utils.py:325] 
(APIServer pid=3249556) INFO 02-19 20:30:29 [utils.py:261] non-default args: {'model_tag': 'cyankiwi/Qwen3-Omni-30B-A3B-Instruct-AWQ-4bit', 'api_server_count': 1, 'model': 'cyankiwi/Qwen3-Omni-30B-A3B-Instruct-AWQ-4bit'}
config.json: 649kB [00:00, 30.4MB/s]
(APIServer pid=3249556) Unrecognized keys in `rope_scaling` for 'rope_type'='default': {'interleaved', 'mrope_section', 'mrope_interleaved'}
(APIServer pid=3249556) [2026-02-19 20:30:30] WARNING modeling_rope_utils.py:557: Unrecognized keys in `rope_scaling` for 'rope_type'='default': {'interleaved', 'mrope_section', 'mrope_interleaved'}
(APIServer pid=3249556) Unrecognized keys in `rope_scaling` for 'rope_type'='default': {'interleaved', 'mrope_section'}
(APIServer pid=3249556) [2026-02-19 20:30:30] WARNING modeling_rope_utils.py:557: Unrecognized keys in `rope_scaling` for 'rope_type'='default': {'interleaved', 'mrope_section'}
preprocessor_config.json: 100%|██████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 603/603 [00:00<00:00, 4.55MB/s]
(APIServer pid=3249556) INFO 02-19 20:30:42 [model.py:541] Resolved architecture: Qwen3OmniMoeForConditionalGeneration
(APIServer pid=3249556) INFO 02-19 20:30:42 [model.py:1561] Using max model len 65536
(APIServer pid=3249556) WARNING 02-19 20:30:42 [quark_ocp_mx.py:158] AITER is not found or QuarkOCP_MX is not supported on the current platform. QuarkOCP_MX quantization will not be available.
(APIServer pid=3249556) INFO 02-19 20:30:43 [scheduler.py:226] Chunked prefill is enabled with max_num_batched_tokens=2048.
(APIServer pid=3249556) INFO 02-19 20:30:43 [vllm.py:624] Asynchronous scheduling is enabled.
generation_config.json: 100%|████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 146/146 [00:00<00:00, 1.16MB/s]
tokenizer_config.json: 7.39kB [00:00, 5.22MB/s]
vocab.json: 2.78MB [00:00, 11.1MB/s]
merges.txt: 1.67MB [00:00, 8.51MB/s]
tokenizer.json: 100%|████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 11.4M/11.4M [00:01<00:00, 7.94MB/s]
added_tokens.json: 100%|█████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████| 904/904 [00:00<00:00, 6.39MB/s]
special_tokens_map.json: 1.01kB [00:00, 2.59MB/s]
chat_template.jinja: 6.52kB [00:00, 24.1MB/s]
(EngineCore_DP0 pid=3250175) INFO 02-19 20:31:02 [core.py:96] Initializing a V1 LLM engine (v0.15.1) with config: model='cyankiwi/Qwen3-Omni-30B-A3B-Instruct-AWQ-4bit', speculative_config=None, tokenizer='cyankiwi/Qwen3-Omni-30B-A3B-Instruct-AWQ-4bit', skip_tokenizer_init=False, tokenizer_mode=auto, revision=None, tokenizer_revision=None, trust_remote_code=False, dtype=torch.bfloat16, max_seq_len=65536, download_dir=None, load_for
mat=auto, tensor_parallel_size=1, pipeline_parallel_size=1, data_parallel_size=1, disable_custom_all_reduce=True, quantization=compressed-tensors, enforce_eager=False, enable_return_routed_experts=False, kv_cache_dtype=auto, device_config=cuda, structured_outputs_config=StructuredOutputsConfig(backend='auto', disable_fallback=False, disable_any_whitespace=False, disable_additional_properties=False, reasoning_parser='', reasoning_p
arser_plugin='', enable_in_reasoning=False), observability_config=ObservabilityConfig(show_hidden_metrics_for_version=None, otlp_traces_endpoint=None, collect_detailed_traces=None, kv_cache_metrics=False, kv_cache_metrics_sample=0.01, cudagraph_metrics=False, enable_layerwise_nvtx_tracing=False, enable_mfu_metrics=False, enable_mm_processor_stats=False, enable_logging_iteration_details=False), seed=0, served_model_name=cyankiwi/Qw
en3-Omni-30B-A3B-Instruct-AWQ-4bit, enable_prefix_caching=True, enable_chunked_prefill=True, pooler_config=None, compilation_config={'level': None, 'mode': <CompilationMode.VLLM_COMPILE: 3>, 'debug_dump_path': None, 'cache_dir': '', 'compile_cache_save_format': 'binary', 'backend': 'inductor', 'custom_ops': ['none', '+sparse_attn_indexer'], 'splitting_ops': ['vllm::unified_attention', 'vllm::unified_attention_with_output', 'vllm::
unified_mla_attention', 'vllm::unified_mla_attention_with_output', 'vllm::mamba_mixer2', 'vllm::mamba_mixer', 'vllm::short_conv', 'vllm::linear_attention', 'vllm::plamo2_mamba_mixer', 'vllm::gdn_attention_core', 'vllm::kda_attention', 'vllm::sparse_attn_indexer', 'vllm::rocm_aiter_sparse_attn_indexer', 'vllm::unified_kv_cache_update'], 'compile_mm_encoder': False, 'compile_sizes': [], 'compile_ranges_split_points': [2048], 'induct
or_compile_config': {'enable_auto_functionalized_v2': False, 'combo_kernels': True, 'benchmark_combo_kernel': True}, 'inductor_passes': {}, 'cudagraph_mode': <CUDAGraphMode.FULL_AND_PIECEWISE: (2, 1)>, 'cudagraph_num_of_warmups': 1, 'cudagraph_capture_sizes': [1, 2, 4, 8, 16, 24, 32, 40, 48, 56, 64, 72, 80, 88, 96, 104, 112, 120, 128, 136, 144, 152, 160, 168, 176, 184, 192, 200, 208, 216, 224, 232, 240, 248, 256, 272, 288, 304, 32
0, 336, 352, 368, 384, 400, 416, 432, 448, 464, 480, 496, 512], 'cudagraph_copy_inputs': False, 'cudagraph_specialize_lora': True, 'use_inductor_graph_partition': False, 'pass_config': {'fuse_norm_quant': False, 'fuse_act_quant': False, 'fuse_attn_quant': False, 'eliminate_noops': True, 'enable_sp': False, 'fuse_gemm_comms': False, 'fuse_allreduce_rms': False}, 'max_cudagraph_capture_size': 512, 'dynamic_shapes_config': {'type': <
DynamicShapesType.BACKED: 'backed'>, 'evaluate_guards': False, 'assume_32_bit_indexing': True}, 'local_cache_dir': None, 'static_all_moe_layers': []}
(EngineCore_DP0 pid=3250175) INFO 02-19 20:31:04 [parallel_state.py:1212] world_size=1 rank=0 local_rank=0 distributed_init_method=tcp://10.0.0.2:39689 backend=nccl
(EngineCore_DP0 pid=3250175) INFO 02-19 20:31:04 [parallel_state.py:1423] rank 0 in world size 1 is assigned as DP rank 0, PP rank 0, PCP rank 0, TP rank 0, EP rank 0
(EngineCore_DP0 pid=3250175) The image processor of type `Qwen2VLImageProcessor` is now loaded as a fast processor by default, even if the model checkpoint was saved with a slow processor. This is a breaking change and may produce slightly different outputs. To continue using the slow processor, instantiate this class with `use_fast=False`. Note that this behavior will be extended to all models in a future release.
(EngineCore_DP0 pid=3250175) [2026-02-19 20:31:06] WARNING logging.py:328: The image processor of type `Qwen2VLImageProcessor` is now loaded as a fast processor by default, even if the model checkpoint was saved with a slow processor. This is a breaking change and may produce slightly different outputs. To continue using the slow processor, instantiate this class with `use_fast=False`. Note that this behavior will be extended to a
ll models in a future release.
video_preprocessor_config.json: 1.17kB [00:00, 7.59MB/s]
(EngineCore_DP0 pid=3250175) INFO 02-19 20:31:13 [gpu_model_runner.py:4033] Starting to load model cyankiwi/Qwen3-Omni-30B-A3B-Instruct-AWQ-4bit...
(EngineCore_DP0 pid=3250175) INFO 02-19 20:31:14 [rocm.py:396] Using Torch SDPA backend for ViT model.
(EngineCore_DP0 pid=3250175) INFO 02-19 20:31:14 [mm_encoder_attention.py:77] Using AttentionBackendEnum.TORCH_SDPA for MMEncoderAttention.
(EngineCore_DP0 pid=3250175) WARNING 02-19 20:31:14 [activation.py:667] [ROCm] PyTorch's native GELU with tanh approximation is unstable. Falling back to GELU(approximate='none').
(EngineCore_DP0 pid=3250175) WARNING 02-19 20:31:14 [compressed_tensors.py:766] Acceleration for non-quantized schemes is not supported by Compressed Tensors. Falling back to UnquantizedLinearMethod
(EngineCore_DP0 pid=3250175) INFO 02-19 20:31:14 [vllm.py:624] Asynchronous scheduling is enabled.
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946] EngineCore failed to start.
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946] Traceback (most recent call last):
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/v1/engine/core.py", line 937, in run_engine_core
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     engine_core = EngineCoreProc(*args, engine_index=dp_rank, **kwargs)
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/v1/engine/core.py", line 691, in __init__
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     super().__init__(
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ~~~~~~~~~~~~~~~~^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         vllm_config,
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         ^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ...<3 lines>...
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         internal_dp_balancing,
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         ^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     )
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/v1/engine/core.py", line 105, in __init__
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     self.model_executor = executor_class(vllm_config)
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]                           ~~~~~~~~~~~~~~^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/v1/executor/abstract.py", line 101, in __init__
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     self._init_executor()
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ~~~~~~~~~~~~~~~~~~~^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/v1/executor/uniproc_executor.py", line 48, in _init_executor
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     self.driver_worker.load_model()
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/v1/worker/gpu_worker.py", line 275, in load_model
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     self.model_runner.load_model(eep_scale_up=eep_scale_up)
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/v1/worker/gpu_model_runner.py", line 4052, in load_model
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     self.model = model_loader.load_model(
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]                  ~~~~~~~~~~~~~~~~~~~~~~~^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         vllm_config=self.vllm_config, model_config=self.model_config
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     )
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/model_loader/base_loader.py", line 50, in load_model
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     model = initialize_model(
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         vllm_config=vllm_config, model_config=model_config, prefix=prefix
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     )
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/model_loader/utils.py", line 48, in initialize_model
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     return model_class(vllm_config=vllm_config, prefix=prefix)
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/models/qwen3_omni_moe_thinker.py", line 1631, in __init__
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     self.language_model = Qwen3MoeLLMForCausalLM(
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]                           ~~~~~~~~~~~~~~~~~~~~~~^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         vllm_config=vllm_config.with_hf_config(
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ...<3 lines>...
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         prefix=maybe_prefix(prefix, "language_model"),
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     )
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/models/qwen3_omni_moe_thinker.py", line 1054, in __init__
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     self.model = Qwen3MoeLLMModel(
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]                  ~~~~~~~~~~~~~~~~^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         vllm_config=vllm_config, prefix=maybe_prefix(prefix, "model")
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     )
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/compilation/decorators.py", line 306, in __init__
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     old_init(self, **kwargs)
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ~~~~~~~~^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/models/qwen3_omni_moe_thinker.py", line 998, in __init__
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     super().__init__(vllm_config=vllm_config, prefix=prefix)
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/compilation/decorators.py", line 306, in __init__
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     old_init(self, **kwargs)
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ~~~~~~~~^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/models/qwen3_moe.py", line 450, in __init__
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     self.start_layer, self.end_layer, self.layers = make_layers(
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]                                                     ~~~~~~~~~~~^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         config.num_hidden_layers,
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         ^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         lambda prefix: Qwen3MoeDecoderLayer(vllm_config=vllm_config, prefix=prefix),
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         prefix=f"{prefix}.layers",
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         ^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     )
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/models/utils.py", line 707, in make_layers
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     maybe_offload_to_cpu(layer_fn(prefix=f"{prefix}.{idx}"))
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]                          ~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/models/qwen3_moe.py", line 452, in <lambda>
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     lambda prefix: Qwen3MoeDecoderLayer(vllm_config=vllm_config, prefix=prefix),
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]                    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/models/qwen3_moe.py", line 367, in __init__
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     self.self_attn = Qwen3MoeAttention(
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]                      ~~~~~~~~~~~~~~~~~^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         hidden_size=self.hidden_size,
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ...<10 lines>...
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         dual_chunk_attention_config=dual_chunk_attention_config,
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     )
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/models/qwen3_moe.py", line 290, in __init__
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     self.qkv_proj = QKVParallelLinear(
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]                     ~~~~~~~~~~~~~~~~~^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         hidden_size,
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         ^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ...<5 lines>...
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         prefix=f"{prefix}.qkv_proj",
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     )
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/layers/linear.py", line 981, in __init__
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     super().__init__(
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ~~~~~~~~~~~~~~~~^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         input_size=input_size,
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         ^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ...<8 lines>...
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         disable_tp=disable_tp,
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         ^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     )
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/layers/linear.py", line 495, in __init__
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     self.quant_method.create_weights(
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         layer=self,
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         ^^^^^^^^^^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ...<9 lines>...
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         ),
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         ^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     )
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/layers/quantization/compressed_tensors/compressed_tensors.py", line 922, in create_weights
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     layer.scheme.create_weights(
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ~~~~~~~~~~~~~~~~~~~~~~~~~~~^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         layer=layer,
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         ^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ...<5 lines>...
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         weight_loader=weight_loader,
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     )
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ^
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/layers/quantization/compressed_tensors/schemes/compressed_tensors_wNa16.py", line 111, in create_weights
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     kernel_type = choose_mp_linear_kernel(mp_linear_kernel_config)
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/layers/quantization/kernels/mixed_precision/__init__.py", line 110, in choose_mp_linear_kernel
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     raise ValueError(
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     ...<2 lines>...
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]     )
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946] ValueError: Failed to find a kernel that can implement the WNA16 linear layer. Reasons: 
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]  CutlassW4A8LinearKernel cannot implement due to: CUTLASS only supported on CUDA
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]  MacheteLinearKernel cannot implement due to: Machete only supported on CUDA
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]  AllSparkLinearKernel cannot implement due to: AllSpark currently does not support device_capability = 90.
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]  MarlinLinearKernel cannot implement due to: Marlin only supported on CUDA
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]  Dynamic4bitLinearKernel cannot implement due to: Only CPU is supported
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]  BitBLASLinearKernel cannot implement due to: bitblas is not installed. Please install bitblas by running `pip install bitblas>=0.1.0`
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]  ConchLinearKernel cannot implement due to: Group size (32) not supported by ConchLinearKernel, supported group sizes are: [-1, 128]
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]  ExllamaLinearKernel cannot implement due to: Exllama only supports float16 activations
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]  XPUwNa16LinearKernel cannot implement due to: IPEX wNa16 only supported on XPU/CPU devices
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]  CPUWNA16LinearKernel cannot implement due to: CPUWNA16 only supported on CPU
(EngineCore_DP0 pid=3250175) Process EngineCore_DP0:
(EngineCore_DP0 pid=3250175) Traceback (most recent call last):
(EngineCore_DP0 pid=3250175)   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/multiprocessing/process.py", line 313, in _bootstrap
(EngineCore_DP0 pid=3250175)     self.run()
(EngineCore_DP0 pid=3250175)     ~~~~~~~~^^
(EngineCore_DP0 pid=3250175)   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/multiprocessing/process.py", line 108, in run
(EngineCore_DP0 pid=3250175)     self._target(*self._args, **self._kwargs)
(EngineCore_DP0 pid=3250175)     ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/v1/engine/core.py", line 950, in run_engine_core
(EngineCore_DP0 pid=3250175)     raise e
(EngineCore_DP0 pid=3250175)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/v1/engine/core.py", line 937, in run_engine_core
(EngineCore_DP0 pid=3250175)     engine_core = EngineCoreProc(*args, engine_index=dp_rank, **kwargs)
(EngineCore_DP0 pid=3250175)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/v1/engine/core.py", line 691, in __init__
(EngineCore_DP0 pid=3250175)     super().__init__(
(EngineCore_DP0 pid=3250175)     ~~~~~~~~~~~~~~~~^
(EngineCore_DP0 pid=3250175)         vllm_config,
(EngineCore_DP0 pid=3250175)         ^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175)     ...<3 lines>...
(EngineCore_DP0 pid=3250175)         internal_dp_balancing,
(EngineCore_DP0 pid=3250175)         ^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175)     )
(EngineCore_DP0 pid=3250175)     ^
(EngineCore_DP0 pid=3250175)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/v1/engine/core.py", line 105, in __init__
(EngineCore_DP0 pid=3250175)     self.model_executor = executor_class(vllm_config)
(EngineCore_DP0 pid=3250175)                           ~~~~~~~~~~~~~~^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/v1/executor/abstract.py", line 101, in __init__
(EngineCore_DP0 pid=3250175)     self._init_executor()
(EngineCore_DP0 pid=3250175)     ~~~~~~~~~~~~~~~~~~~^^
(EngineCore_DP0 pid=3250175)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/v1/executor/uniproc_executor.py", line 48, in _init_executor
(EngineCore_DP0 pid=3250175)     self.driver_worker.load_model()
(EngineCore_DP0 pid=3250175)     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
(EngineCore_DP0 pid=3250175)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/v1/worker/gpu_worker.py", line 275, in load_model
(EngineCore_DP0 pid=3250175)     self.model_runner.load_model(eep_scale_up=eep_scale_up)
(EngineCore_DP0 pid=3250175)     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/v1/worker/gpu_model_runner.py", line 4052, in load_model
(EngineCore_DP0 pid=3250175)     self.model = model_loader.load_model(
(EngineCore_DP0 pid=3250175)                  ~~~~~~~~~~~~~~~~~~~~~~~^
(EngineCore_DP0 pid=3250175)         vllm_config=self.vllm_config, model_config=self.model_config
(EngineCore_DP0 pid=3250175)         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175)     )
(EngineCore_DP0 pid=3250175)     ^
(EngineCore_DP0 pid=3250175)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/model_loader/base_loader.py", line 50, in load_model
(EngineCore_DP0 pid=3250175)     model = initialize_model(
(EngineCore_DP0 pid=3250175)         vllm_config=vllm_config, model_config=model_config, prefix=prefix
(EngineCore_DP0 pid=3250175)     )
(EngineCore_DP0 pid=3250175)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/model_loader/utils.py", line 48, in initialize_model
(EngineCore_DP0 pid=3250175)     return model_class(vllm_config=vllm_config, prefix=prefix)
(EngineCore_DP0 pid=3250175)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/models/qwen3_omni_moe_thinker.py", line 1631, in __init__
(EngineCore_DP0 pid=3250175)     self.language_model = Qwen3MoeLLMForCausalLM(
(EngineCore_DP0 pid=3250175)                           ~~~~~~~~~~~~~~~~~~~~~~^
(EngineCore_DP0 pid=3250175)         vllm_config=vllm_config.with_hf_config(
(EngineCore_DP0 pid=3250175)         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175)     ...<3 lines>...
(EngineCore_DP0 pid=3250175)         prefix=maybe_prefix(prefix, "language_model"),
(EngineCore_DP0 pid=3250175)         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175)     )
(EngineCore_DP0 pid=3250175)     ^
(EngineCore_DP0 pid=3250175)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/models/qwen3_omni_moe_thinker.py", line 1054, in __init__
(EngineCore_DP0 pid=3250175)     self.model = Qwen3MoeLLMModel(
(EngineCore_DP0 pid=3250175)                  ~~~~~~~~~~~~~~~~^
(EngineCore_DP0 pid=3250175)         vllm_config=vllm_config, prefix=maybe_prefix(prefix, "model")
(EngineCore_DP0 pid=3250175)         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175)     )
(EngineCore_DP0 pid=3250175)     ^
(EngineCore_DP0 pid=3250175)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/compilation/decorators.py", line 306, in __init__
(EngineCore_DP0 pid=3250175)     old_init(self, **kwargs)
(EngineCore_DP0 pid=3250175)     ~~~~~~~~^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/models/qwen3_omni_moe_thinker.py", line 998, in __init__
(EngineCore_DP0 pid=3250175)     super().__init__(vllm_config=vllm_config, prefix=prefix)
(EngineCore_DP0 pid=3250175)     ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/compilation/decorators.py", line 306, in __init__
(EngineCore_DP0 pid=3250175)     old_init(self, **kwargs)
(EngineCore_DP0 pid=3250175)     ~~~~~~~~^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/models/qwen3_moe.py", line 450, in __init__
(EngineCore_DP0 pid=3250175)     self.start_layer, self.end_layer, self.layers = make_layers(
(EngineCore_DP0 pid=3250175)                                                     ~~~~~~~~~~~^
(EngineCore_DP0 pid=3250175)         config.num_hidden_layers,
(EngineCore_DP0 pid=3250175)         ^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175)         lambda prefix: Qwen3MoeDecoderLayer(vllm_config=vllm_config, prefix=prefix),
(EngineCore_DP0 pid=3250175)         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175)         prefix=f"{prefix}.layers",
(EngineCore_DP0 pid=3250175)         ^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175)     )
(EngineCore_DP0 pid=3250175)     ^
(EngineCore_DP0 pid=3250175)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/models/utils.py", line 707, in make_layers
(EngineCore_DP0 pid=3250175)     maybe_offload_to_cpu(layer_fn(prefix=f"{prefix}.{idx}"))
(EngineCore_DP0 pid=3250175)                          ~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/models/qwen3_moe.py", line 452, in <lambda>
(EngineCore_DP0 pid=3250175)     lambda prefix: Qwen3MoeDecoderLayer(vllm_config=vllm_config, prefix=prefix),
(EngineCore_DP0 pid=3250175)                    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/models/qwen3_moe.py", line 367, in __init__
(EngineCore_DP0 pid=3250175)     self.self_attn = Qwen3MoeAttention(
(EngineCore_DP0 pid=3250175)                      ~~~~~~~~~~~~~~~~~^
(EngineCore_DP0 pid=3250175)         hidden_size=self.hidden_size,
(EngineCore_DP0 pid=3250175)         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175)     ...<10 lines>...
(EngineCore_DP0 pid=3250175)         dual_chunk_attention_config=dual_chunk_attention_config,
(EngineCore_DP0 pid=3250175)         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175)     )
(EngineCore_DP0 pid=3250175)     ^
(EngineCore_DP0 pid=3250175)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/models/qwen3_moe.py", line 290, in __init__
(EngineCore_DP0 pid=3250175)     self.qkv_proj = QKVParallelLinear(
(EngineCore_DP0 pid=3250175)                     ~~~~~~~~~~~~~~~~~^
(EngineCore_DP0 pid=3250175)         hidden_size,
(EngineCore_DP0 pid=3250175)         ^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175)     ...<5 lines>...
(EngineCore_DP0 pid=3250175)         prefix=f"{prefix}.qkv_proj",
(EngineCore_DP0 pid=3250175)         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175)     )
(EngineCore_DP0 pid=3250175)     ^
(EngineCore_DP0 pid=3250175)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/layers/linear.py", line 981, in __init__
(EngineCore_DP0 pid=3250175)     super().__init__(
(EngineCore_DP0 pid=3250175)     ~~~~~~~~~~~~~~~~^
(EngineCore_DP0 pid=3250175)         input_size=input_size,
(EngineCore_DP0 pid=3250175)         ^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175)     ...<8 lines>...
(EngineCore_DP0 pid=3250175)         disable_tp=disable_tp,
(EngineCore_DP0 pid=3250175)         ^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175)     )
(EngineCore_DP0 pid=3250175)     ^
(EngineCore_DP0 pid=3250175)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/layers/linear.py", line 495, in __init__
(EngineCore_DP0 pid=3250175)     self.quant_method.create_weights(
(EngineCore_DP0 pid=3250175)     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
(EngineCore_DP0 pid=3250175)         layer=self,
(EngineCore_DP0 pid=3250175)         ^^^^^^^^^^^
(EngineCore_DP0 pid=3250175)     ...<9 lines>...
(EngineCore_DP0 pid=3250175)         ),
(EngineCore_DP0 pid=3250175)         ^^
(EngineCore_DP0 pid=3250175)     )
(EngineCore_DP0 pid=3250175)     ^
(EngineCore_DP0 pid=3250175)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/layers/quantization/compressed_tensors/compressed_tensors.py", line 922, in create_weights
(EngineCore_DP0 pid=3250175)     layer.scheme.create_weights(
(EngineCore_DP0 pid=3250175)     ~~~~~~~~~~~~~~~~~~~~~~~~~~~^
(EngineCore_DP0 pid=3250175)         layer=layer,
(EngineCore_DP0 pid=3250175)         ^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175)     ...<5 lines>...
(EngineCore_DP0 pid=3250175)         weight_loader=weight_loader,
(EngineCore_DP0 pid=3250175)         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(EngineCore_DP0 pid=3250175)     )
(EngineCore_DP0 pid=3250175)     ^
(EngineCore_DP0 pid=3250175)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/layers/quantization/compressed_tensors/schemes/compressed_tensors_wNa16.py", line 111, in create_weights
(EngineCore_DP0 pid=3250175)     kernel_type = choose_mp_linear_kernel(mp_linear_kernel_config)
(EngineCore_DP0 pid=3250175)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/model_executor/layers/quantization/kernels/mixed_precision/__init__.py", line 110, in choose_mp_linear_kernel
(EngineCore_DP0 pid=3250175)     raise ValueError(
(EngineCore_DP0 pid=3250175)     ...<2 lines>...
(EngineCore_DP0 pid=3250175)     )
(EngineCore_DP0 pid=3250175) ValueError: Failed to find a kernel that can implement the WNA16 linear layer. Reasons: 
(EngineCore_DP0 pid=3250175)  CutlassW4A8LinearKernel cannot implement due to: CUTLASS only supported on CUDA
(EngineCore_DP0 pid=3250175)  MacheteLinearKernel cannot implement due to: Machete only supported on CUDA
(EngineCore_DP0 pid=3250175)  AllSparkLinearKernel cannot implement due to: AllSpark currently does not support device_capability = 90.
(EngineCore_DP0 pid=3250175)  MarlinLinearKernel cannot implement due to: Marlin only supported on CUDA
(EngineCore_DP0 pid=3250175)  Dynamic4bitLinearKernel cannot implement due to: Only CPU is supported
(EngineCore_DP0 pid=3250175)  BitBLASLinearKernel cannot implement due to: bitblas is not installed. Please install bitblas by running `pip install bitblas>=0.1.0`
(EngineCore_DP0 pid=3250175)  ConchLinearKernel cannot implement due to: Group size (32) not supported by ConchLinearKernel, supported group sizes are: [-1, 128]
(EngineCore_DP0 pid=3250175)  ExllamaLinearKernel cannot implement due to: Exllama only supports float16 activations
(EngineCore_DP0 pid=3250175)  XPUwNa16LinearKernel cannot implement due to: IPEX wNa16 only supported on XPU/CPU devices
(EngineCore_DP0 pid=3250175)  CPUWNA16LinearKernel cannot implement due to: CPUWNA16 only supported on CPU
[rank0]:[W219 20:31:15.662134705 ProcessGroupNCCL.cpp:1524] Warning: WARNING: destroy_process_group() was not called before program exit, which can leak resources. For more info, please see https://pytorch.org/docs/stable/distributed.html#shutdown (function operator())
(APIServer pid=3249556) Traceback (most recent call last):
(APIServer pid=3249556)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/bin/.vllm-wrapped", line 9, in <module>
(APIServer pid=3249556)     sys.exit(main())
(APIServer pid=3249556)              ~~~~^^
(APIServer pid=3249556)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/entrypoints/cli/main.py", line 73, in main
(APIServer pid=3249556)     args.dispatch_function(args)
(APIServer pid=3249556)     ~~~~~~~~~~~~~~~~~~~~~~^^^^^^
(APIServer pid=3249556)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/entrypoints/cli/serve.py", line 111, in cmd
(APIServer pid=3249556)     uvloop.run(run_server(args))
(APIServer pid=3249556)     ~~~~~~~~~~^^^^^^^^^^^^^^^^^^
(APIServer pid=3249556)   File "/nix/store/lndv95jznxxbk7b920pwh91d9kj96zz1-python3.13-uvloop-0.22.0/lib/python3.13/site-packages/uvloop/__init__.py", line 96, in run
(APIServer pid=3249556)     return __asyncio.run(
(APIServer pid=3249556)            ~~~~~~~~~~~~~^
(APIServer pid=3249556)         wrapper(),
(APIServer pid=3249556)         ^^^^^^^^^^
(APIServer pid=3249556)     ...<2 lines>...
(APIServer pid=3249556)         **run_kwargs
(APIServer pid=3249556)         ^^^^^^^^^^^^
(APIServer pid=3249556)     )
(APIServer pid=3249556)     ^
(APIServer pid=3249556)   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/asyncio/runners.py", line 195, in run
(APIServer pid=3249556)     return runner.run(main)
(APIServer pid=3249556)            ~~~~~~~~~~^^^^^^
(APIServer pid=3249556)   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/asyncio/runners.py", line 118, in run
(APIServer pid=3249556)     return self._loop.run_until_complete(task)
(APIServer pid=3249556)            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
(APIServer pid=3249556)   File "uvloop/loop.pyx", line 1518, in uvloop.loop.Loop.run_until_complete
(APIServer pid=3249556)   File "/nix/store/lndv95jznxxbk7b920pwh91d9kj96zz1-python3.13-uvloop-0.22.0/lib/python3.13/site-packages/uvloop/__init__.py", line 48, in wrapper
(APIServer pid=3249556)     return await main
(APIServer pid=3249556)            ^^^^^^^^^^
(APIServer pid=3249556)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/entrypoints/openai/api_server.py", line 919, in run_server
(APIServer pid=3249556)     await run_server_worker(listen_address, sock, args, **uvicorn_kwargs)
(APIServer pid=3249556)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/entrypoints/openai/api_server.py", line 938, in run_server_worker
(APIServer pid=3249556)     async with build_async_engine_client(
(APIServer pid=3249556)                ~~~~~~~~~~~~~~~~~~~~~~~~~^
(APIServer pid=3249556)         args,
(APIServer pid=3249556)         ^^^^^
(APIServer pid=3249556)         client_config=client_config,
(APIServer pid=3249556)         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=3249556)     ) as engine_client:
(APIServer pid=3249556)     ^
(APIServer pid=3249556)   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/contextlib.py", line 214, in __aenter__
(APIServer pid=3249556)     return await anext(self.gen)
(APIServer pid=3249556)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=3249556)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/entrypoints/openai/api_server.py", line 147, in build_async_engine_client
(APIServer pid=3249556)     async with build_async_engine_client_from_engine_args(
(APIServer pid=3249556)                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
(APIServer pid=3249556)         engine_args,
(APIServer pid=3249556)         ^^^^^^^^^^^^
(APIServer pid=3249556)     ...<2 lines>...
(APIServer pid=3249556)         client_config=client_config,
(APIServer pid=3249556)         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=3249556)     ) as engine:
(APIServer pid=3249556)     ^
(APIServer pid=3249556)   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/contextlib.py", line 214, in __aenter__
(APIServer pid=3249556)     return await anext(self.gen)
(APIServer pid=3249556)            ^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=3249556)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/entrypoints/openai/api_server.py", line 188, in build_async_engine_client_from_engine_args
(APIServer pid=3249556)     async_llm = AsyncLLM.from_vllm_config(
(APIServer pid=3249556)         vllm_config=vllm_config,
(APIServer pid=3249556)     ...<6 lines>...
(APIServer pid=3249556)         client_index=client_index,
(APIServer pid=3249556)     )
(APIServer pid=3249556)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/v1/engine/async_llm.py", line 228, in from_vllm_config
(APIServer pid=3249556)     return cls(
(APIServer pid=3249556)         vllm_config=vllm_config,
(APIServer pid=3249556)     ...<9 lines>...
(APIServer pid=3249556)         client_index=client_index,
(APIServer pid=3249556)     )
(APIServer pid=3249556)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/v1/engine/async_llm.py", line 155, in __init__
(APIServer pid=3249556)     self.engine_core = EngineCoreClient.make_async_mp_client(
(APIServer pid=3249556)                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
(APIServer pid=3249556)         vllm_config=vllm_config,
(APIServer pid=3249556)         ^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=3249556)     ...<4 lines>...
(APIServer pid=3249556)         client_index=client_index,
(APIServer pid=3249556)         ^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=3249556)     )
(APIServer pid=3249556)     ^
(APIServer pid=3249556)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/v1/engine/core_client.py", line 122, in make_async_mp_client
(APIServer pid=3249556)     return AsyncMPClient(*client_args)
(APIServer pid=3249556)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/v1/engine/core_client.py", line 819, in __init__
(APIServer pid=3249556)     super().__init__(
(APIServer pid=3249556)     ~~~~~~~~~~~~~~~~^
(APIServer pid=3249556)         asyncio_mode=True,
(APIServer pid=3249556)         ^^^^^^^^^^^^^^^^^^
(APIServer pid=3249556)     ...<3 lines>...
(APIServer pid=3249556)         client_addresses=client_addresses,
(APIServer pid=3249556)         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=3249556)     )
(APIServer pid=3249556)     ^
(APIServer pid=3249556)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/v1/engine/core_client.py", line 479, in __init__
(APIServer pid=3249556)     with launch_core_engines(vllm_config, executor_class, log_stats) as (
(APIServer pid=3249556)          ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=3249556)   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/contextlib.py", line 148, in __exit__
(APIServer pid=3249556)     next(self.gen)
(APIServer pid=3249556)     ~~~~^^^^^^^^^^
(APIServer pid=3249556)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/v1/engine/utils.py", line 933, in launch_core_engines
(APIServer pid=3249556)     wait_for_engine_startup(
(APIServer pid=3249556)     ~~~~~~~~~~~~~~~~~~~~~~~^
(APIServer pid=3249556)         handshake_socket,
(APIServer pid=3249556)         ^^^^^^^^^^^^^^^^^
(APIServer pid=3249556)     ...<6 lines>...
(APIServer pid=3249556)         coordinator.proc if coordinator else None,
(APIServer pid=3249556)         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
(APIServer pid=3249556)     )
(APIServer pid=3249556)     ^
(APIServer pid=3249556)   File "/nix/store/fhdgx4sz562g1z5nzbvgyzd90dfn2xgc-python3.13-vllm-0.15.1/lib/python3.13/site-packages/vllm/v1/engine/utils.py", line 992, in wait_for_engine_startup
(APIServer pid=3249556)     raise RuntimeError(
(APIServer pid=3249556)     ...<3 lines>...
(APIServer pid=3249556)     )
(APIServer pid=3249556) RuntimeError: Engine core initialization failed. See root cause above. Failed core proc(s): {}
```
The core issue seems to be:
```
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946] ValueError: Failed to find a kernel that can implement the WNA16 linear layer. Reasons: 
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]  CutlassW4A8LinearKernel cannot implement due to: CUTLASS only supported on CUDA
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]  MacheteLinearKernel cannot implement due to: Machete only supported on CUDA
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]  AllSparkLinearKernel cannot implement due to: AllSpark currently does not support device_capability = 90.
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]  MarlinLinearKernel cannot implement due to: Marlin only supported on CUDA
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]  Dynamic4bitLinearKernel cannot implement due to: Only CPU is supported
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]  BitBLASLinearKernel cannot implement due to: bitblas is not installed. Please install bitblas by running `pip install bitblas>=0.1.0`
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]  ConchLinearKernel cannot implement due to: Group size (32) not supported by ConchLinearKernel, supported group sizes are: [-1, 128]
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]  ExllamaLinearKernel cannot implement due to: Exllama only supports float16 activations
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]  XPUwNa16LinearKernel cannot implement due to: IPEX wNa16 only supported on XPU/CPU devices
(EngineCore_DP0 pid=3250175) ERROR 02-19 20:31:15 [core.py:946]  CPUWNA16LinearKernel cannot implement due to: CPUWNA16 only supported on CPU
```
