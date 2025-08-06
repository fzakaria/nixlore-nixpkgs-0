From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama: build failure (regression) on aarch64-darwin
Date: Wed, 06 Aug 2025 18:37:08 +0000
Message-ID: <431464.c3161191271@nixpkgs.nixlore.dev>
In-Reply-To: <431464@nixpkgs.nixlore.dev>
References: <431464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431464#issuecomment-3161191271
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Critical part of the log. IN `github.com/ollama/ollama/ml/backend/ggml`:

```sh
ollama> Running phase: checkPhase
ollama> ok      github.com/ollama/ollama/api    0.521s
ollama> ok      github.com/ollama/ollama/app/lifecycle  0.422s
ollama> ok      github.com/ollama/ollama/cmd    0.641s
ollama> ok      github.com/ollama/ollama/convert        0.473s
ollama> ok      github.com/ollama/ollama/discover       0.447s
ollama> ok      github.com/ollama/ollama/envconfig      0.408s
ollama> ok      github.com/ollama/ollama/format 0.398s
ollama> ok      github.com/ollama/ollama/fs/ggml        0.406s
ollama> ok      github.com/ollama/ollama/fs/gguf        0.414s
ollama> ok      github.com/ollama/ollama/fs/util/bufioutil      0.395s
ollama> # github.com/ollama/ollama/integration
ollama> package github.com/ollama/ollama/integration: build constraints exclude all Go files in /private/tmp/nix-build-ollama-0.11.3.drv-0/source/integration
ollama> FAIL    github.com/ollama/ollama/integration [setup failed]
ollama> FAIL
ollama> ok      github.com/ollama/ollama/kvcache        0.397s
ollama> ok      github.com/ollama/ollama/llama  0.434s
ollama> ok      github.com/ollama/ollama/llm    0.442s
ollama> time=2025-08-06T13:25:09.948Z level=INFO source=ggml.go:92 msg="" architecture=test file_type=unknown name="" description="" num_tensors=1 num_key_values=3
ollama> time=2025-08-06T13:25:09.949Z level=INFO source=ggml.go:104 msg=system Metal.0.EMBED_LIBRARY=1 Metal.0.BF16=1 CPU.0.ARM_FMA=1 CPU.0.FP16_VA=1 CPU.0.DOTPROD=1 CPU.0.LLAMAFILE=1 CPU.0.ACCELERATE=1 compiler=cgo(clang)
ollama> time=2025-08-06T13:25:09.966Z level=INFO source=ggml.go:367 msg="offloading 1 repeating layers to GPU"
ollama> time=2025-08-06T13:25:09.966Z level=INFO source=ggml.go:371 msg="offloading output layer to CPU"
ollama> time=2025-08-06T13:25:09.966Z level=INFO source=ggml.go:378 msg="offloaded 1/2 layers to GPU"
ollama> time=2025-08-06T13:25:09.966Z level=INFO source=ggml.go:381 msg="model weights" buffer=Metal size="32 B"
ollama> ggml_metal_init: allocating
ollama> ggml_metal_init: picking default device: Apple M4
ollama> ggml_metal_load_library: using embedded metal library
ollama> ggml_metal_init: GPU name:   Apple M4
ollama> ggml_metal_init: GPU family: MTLGPUFamilyApple9  (1009)
ollama> ggml_metal_init: GPU family: MTLGPUFamilyCommon3 (3003)
ollama> ggml_metal_init: GPU family: MTLGPUFamilyMetal4  (5002)
ollama> ggml_metal_init: simdgroup reduction   = true
ollama> ggml_metal_init: simdgroup matrix mul. = true
ollama> ggml_metal_init: has residency sets    = false
ollama> ggml_metal_init: has bfloat            = true
ollama> ggml_metal_init: use bfloat            = true
ollama> ggml_metal_init: hasUnifiedMemory      = true
ollama> ggml_metal_init: recommendedMaxWorkingSetSize  = 12713.12 MB
ollama> -[MTLComputePipelineDescriptorInternal setComputeFunction:withType:]:857: failed assertion `computeFunction must not be nil.'
ollama> SIGABRT: abort
```

For diagnosis, this part is the same on x86_64-linux (which passes) and aarch64-darwin (fails):
```sh
# github.com/ollama/ollama/integration
package github.com/ollama/ollama/integration: build constraints exclude all Go files in /build/source/integration
FAIL    github.com/ollama/ollama/integration [setup failed]
FAIL
```

Also for diagnosis, sandbox true/relaxed/false doesn't matter.
