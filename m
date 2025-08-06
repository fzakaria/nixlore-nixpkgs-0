From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ollama: build failure (regression) on aarch64-darwin
Date: Wed, 06 Aug 2025 13:53:59 +0000
Message-ID: <431464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431464
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

There is a regression bug during `checkPhase` of ollama

### Steps to reproduce

1. Build the package.

### Expected behaviour

It should build!

### Screenshots

_No response_

### Relevant log output

```console
ollama> building '/nix/store/030gab45nnjx08zwcgs946k7jyjn47hg-ollama-0.11.3.drv'
ollama> Running phase: unpackPhase
ollama> unpacking source archive /nix/store/91466ly2ys79j9jdbaf785skxqhp00dz-source
ollama> source root is source
ollama> Running phase: patchPhase
ollama> Running phase: updateAutotoolsGnuConfigScriptsPhase
ollama> Running phase: configurePhase
ollama> Running phase: buildPhase
ollama> -- The C compiler identification is Clang 19.1.7
ollama> -- The CXX compiler identification is Clang 19.1.7
ollama> -- Detecting C compiler ABI info
ollama> -- Detecting C compiler ABI info - done
ollama> -- Check for working C compiler: /nix/store/yr2068d9m3nsc3g5gbjgj1n3fbr9rb89-clang-wrapper-19.1.7/bin/clang - skipped
ollama> -- Detecting C compile features
ollama> -- Detecting C compile features - done
ollama> -- Detecting CXX compiler ABI info
ollama> -- Detecting CXX compiler ABI info - done
ollama> -- Check for working CXX compiler: /nix/store/yr2068d9m3nsc3g5gbjgj1n3fbr9rb89-clang-wrapper-19.1.7/bin/clang++ - skipped
ollama> -- Detecting CXX compile features
ollama> -- Detecting CXX compile features - done
ollama> -- Performing Test CMAKE_HAVE_LIBC_PTHREAD
ollama> -- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
ollama> -- Found Threads: TRUE
ollama> -- Warning: ccache not found - consider installing it for faster compilation or disable this warning with GGML_CCACHE=OFF
ollama> -- CMAKE_SYSTEM_PROCESSOR: arm64
ollama> -- Including CPU backend
ollama> -- ARM detected
ollama> -- Performing Test GGML_COMPILER_SUPPORTS_FP16_FORMAT_I3E
ollama> -- Performing Test GGML_COMPILER_SUPPORTS_FP16_FORMAT_I3E - Failed
ollama> -- ARM feature DOTPROD enabled
ollama> -- ARM feature FMA enabled
ollama> -- ARM feature FP16_VECTOR_ARITHMETIC enabled
ollama> -- Adding CPU backend variant ggml-cpu:
ollama> -- Looking for a CUDA compiler
ollama> -- Looking for a CUDA compiler - NOTFOUND
ollama> -- Looking for a HIP compiler
ollama> -- Looking for a HIP compiler - NOTFOUND
ollama> -- Configuring done (1.6s)
ollama> -- Generating done (0.0s)
ollama> -- Build files have been written to: /tmp/nix-build-ollama-0.11.3.drv-0/source/build
ollama> [  4%] Building CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-feats.dir/ggml-cpu/cpu-feats-x86.cpp.o
ollama> [  8%] Building CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/ggml-threading.cpp.o
ollama> [ 13%] Building CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/gguf.cpp.o
ollama> [ 17%] Building CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/ggml-opt.cpp.o
ollama> [ 26%] Building C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/ggml-quants.c.o
ollama> [ 26%] Building CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/ggml-backend.cpp.o
ollama> [ 30%] Building C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/ggml.c.o
ollama> [ 34%] Building C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/ggml-alloc.c.o
ollama> [ 34%] Built target ggml-cpu-feats
ollama> [ 39%] Linking CXX shared library ../../../../../lib/ollama/libggml-base.dylib
ollama> [ 39%] Built target ggml-base
ollama> [ 43%] Building CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/amx/amx.cpp.o
ollama> [ 52%] Building C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/ggml-cpu-quants.c.o
ollama> [ 56%] Building CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/binary-ops.cpp.o
ollama> [ 56%] Building CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/ggml-cpu-aarch64.cpp.o
ollama> [ 60%] Building CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/unary-ops.cpp.o
ollama> [ 65%] Building C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/ggml-cpu.c.o
ollama> [ 69%] Building CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/ggml-cpu-traits.cpp.o
ollama> [ 78%] Building CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/ggml-cpu.cpp.o
ollama> [ 78%] Building CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/amx/mmq.cpp.o
ollama> [ 82%] Building CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/ggml-cpu-hbm.cpp.o
ollama> [ 86%] Building CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/vec.cpp.o
ollama> [ 91%] Building CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/ops.cpp.o
ollama> [ 95%] Building CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/llamafile/sgemm.cpp.o
ollama> [100%] Linking CXX shared module ../../../../../lib/ollama/libggml-cpu.so
ollama> [100%] Built target ggml-cpu
ollama> Building subPackage .
ollama> Building subPackage ./api
ollama> Building subPackage ./app
ollama> Building subPackage ./app/assets
ollama> Building subPackage ./app/lifecycle
ollama> Building subPackage ./app/store
ollama> Building subPackage ./app/tray
ollama> Building subPackage ./app/tray/commontray
ollama> Building subPackage ./app/tray/wintray
ollama> package github.com/ollama/ollama/app/tray/wintray: build constraints exclude all Go files in /private/tmp/nix-build-ollama-0.11.3.drv-0/source/app/tray/wintray
ollama> Building subPackage ./auth
ollama> Building subPackage ./cmd
ollama> Building subPackage ./cmd/runner
ollama> Building subPackage ./convert
ollama> Building subPackage ./convert/sentencepiece
ollama> Building subPackage ./discover
ollama> Building subPackage ./envconfig
ollama> Building subPackage ./format
ollama> Building subPackage ./fs
ollama> Building subPackage ./fs/ggml
ollama> Building subPackage ./fs/gguf
ollama> Building subPackage ./fs/util/bufioutil
ollama> Building subPackage ./integration
ollama> package github.com/ollama/ollama/integration: build constraints exclude all Go files in /private/tmp/nix-build-ollama-0.11.3.drv-0/source/integration
ollama> Building subPackage ./kvcache
ollama> Building subPackage ./llama
ollama> Building subPackage ./llama/llama.cpp/common
ollama> Building subPackage ./llama/llama.cpp/src
ollama> Building subPackage ./llama/llama.cpp/tools/mtmd
ollama> Building subPackage ./llm
ollama> Building subPackage ./logutil
ollama> Building subPackage ./ml
ollama> Building subPackage ./ml/backend
ollama> Building subPackage ./ml/backend/ggml
ollama> Building subPackage ./ml/backend/ggml/ggml/src
ollama> Building subPackage ./ml/backend/ggml/ggml/src/ggml-blas
ollama> Building subPackage ./ml/backend/ggml/ggml/src/ggml-cpu
ollama> Building subPackage ./ml/backend/ggml/ggml/src/ggml-cpu/llamafile
ollama> Building subPackage ./ml/backend/ggml/ggml/src/ggml-metal
ollama> Building subPackage ./ml/nn
ollama> Building subPackage ./ml/nn/fast
ollama> Building subPackage ./ml/nn/rope
ollama> Building subPackage ./model
ollama> Building subPackage ./model/imageproc
ollama> Building subPackage ./model/input
ollama> Building subPackage ./model/models
ollama> Building subPackage ./model/models/gemma2
ollama> Building subPackage ./model/models/gemma3
ollama> Building subPackage ./model/models/gemma3n
ollama> Building subPackage ./model/models/gptoss
ollama> Building subPackage ./model/models/llama
ollama> Building subPackage ./model/models/llama4
ollama> Building subPackage ./model/models/mistral3
ollama> Building subPackage ./model/models/mllama
ollama> Building subPackage ./model/models/qwen2
ollama> Building subPackage ./model/models/qwen25vl
ollama> Building subPackage ./model/models/qwen3
ollama> Building subPackage ./openai
ollama> Building subPackage ./parser
ollama> Building subPackage ./progress
ollama> Building subPackage ./readline
ollama> Building subPackage ./runner
ollama> Building subPackage ./runner/common
ollama> Building subPackage ./runner/llamarunner
ollama> Building subPackage ./runner/ollamarunner
ollama> Building subPackage ./sample
ollama> Building subPackage ./server
ollama> Building subPackage ./server/internal/cache/blob
ollama> Building subPackage ./server/internal/client/ollama
ollama> Building subPackage ./server/internal/internal/backoff
ollama> Building subPackage ./server/internal/internal/names
ollama> Building subPackage ./server/internal/internal/stringsx
ollama> Building subPackage ./server/internal/internal/syncs
ollama> Building subPackage ./server/internal/manifest
ollama> Building subPackage ./server/internal/registry
ollama> Building subPackage ./server/internal/testutil
ollama> Building subPackage ./template
ollama> Building subPackage ./thinking
ollama> Building subPackage ./tools
ollama> Building subPackage ./types/errtypes
ollama> Building subPackage ./types/model
ollama> Building subPackage ./types/syncmap
ollama> Building subPackage ./version
ollama> buildPhase completed in 1 minutes 6 seconds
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
ollama> PC=0x1938e25b0 m=0 sigcode=0
ollama> signal arrived during cgo execution
ollama>
ollama> goroutine 7 gp=0x140000dc380 m=0 mp=0x10305ac80 [syscall]:
ollama> runtime.cgocall(0x102d25fe4, 0x14000043248)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/cgocall.go:167 +0x44 fp=0x14000043210 sp=0x140000431d0 pc=0x102c20b04
ollama> github.com/ollama/ollama/ml/backend/ggml._Cfunc_ggml_backend_dev_init(0x1030806a8, 0x0)
ollama>         _cgo_gotypes.go:755 +0x34 fp=0x14000043240 sp=0x14000043210 pc=0x102d13954
ollama> github.com/ollama/ollama/ml/backend/ggml.New.func25(...)
ollama>         /private/tmp/nix-build-ollama-0.11.3.drv-0/source/ml/backend/ggml/ggml.go:399
ollama> github.com/ollama/ollama/ml/backend/ggml.New({0x140000280c0, 0x54}, {0x0, 0x0, 0x1, {0x0, 0x0, 0x0}, 0x0})
ollama>         /private/tmp/nix-build-ollama-0.11.3.drv-0/source/ml/backend/ggml/ggml.go:399 +0x1f1c fp=0x14000043ce0 sp=0x14000043240 pc=0x102d16dbc
ollama> github.com/ollama/ollama/ml/backend/ggml.setup({0x102ebef20, 0x140000dc1c0})
ollama>         /private/tmp/nix-build-ollama-0.11.3.drv-0/source/ml/backend/ggml/ggml_test.go:39 +0x3fc fp=0x14000043f10 sp=0x14000043ce0 pc=0x102d0d88c
ollama> github.com/ollama/ollama/ml/backend/ggml.TestMXFP4Ops(0x140000dc1c0)
ollama>         /private/tmp/nix-build-ollama-0.11.3.drv-0/source/ml/backend/ggml/mxfp4_test.go:46 +0x2c fp=0x14000043f60 sp=0x14000043f10 pc=0x102d0dbec
ollama> testing.tRunner(0x140000dc1c0, 0x102eb9a50)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1792 +0xe4 fp=0x14000043fb0 sp=0x14000043f60 pc=0x102c96434
ollama> testing.(*T).Run.gowrap1()
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1851 +0x2c fp=0x14000043fd0 sp=0x14000043fb0 pc=0x102c972bc
ollama> runtime.goexit({})
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/asm_arm64.s:1223 +0x4 fp=0x14000043fd0 sp=0x14000043fd0 pc=0x102c2ad24
ollama> created by testing.(*T).Run in goroutine 1
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1851 +0x374
ollama>
ollama> goroutine 1 gp=0x140000021c0 m=nil [chan receive]:
ollama> runtime.gopark(0x102c2bc20?, 0x14000085938?, 0x94?, 0x6b?, 0x1033cc0d0?)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/proc.go:435 +0xc8 fp=0x140000858f0 sp=0x140000858d0 pc=0x102c23338
ollama> runtime.chanrecv(0x140000a2310, 0x140000859f7, 0x1)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/chan.go:664 +0x42c fp=0x14000085970 sp=0x140000858f0 pc=0x102bbe4dc
ollama> runtime.chanrecv1(0x103059f40?, 0x102ec13c0?)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/chan.go:506 +0x14 fp=0x140000859a0 sp=0x14000085970 pc=0x102bbe0a4
ollama> testing.(*T).Run(0x140000dc000, {0x102def8b7?, 0x14000085ab8?}, 0x102eb9a50)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1859 +0x388 fp=0x14000085a80 sp=0x140000859a0 pc=0x102c97198
ollama> testing.runTests.func1(0x140000dc000)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:2279 +0x40 fp=0x14000085ac0 sp=0x14000085a80 pc=0x102c990d0
ollama> testing.tRunner(0x140000dc000, 0x14000085be8)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1792 +0xe4 fp=0x14000085b10 sp=0x14000085ac0 pc=0x102c96434
ollama> testing.runTests(0x1400000e288, {0x102fe89a0, 0x3, 0x3}, {0x1033cc170?, 0x1033c0108?, 0x10305a140?})
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:2277 +0x3ec fp=0x14000085c10 sp=0x14000085b10 pc=0x102c98fec
ollama> testing.(*M).Run(0x140000ac320)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:2142 +0x588 fp=0x14000085e40 sp=0x14000085c10 pc=0x102c97d48
ollama> github.com/ollama/ollama/ml/backend/ggml.TestMain(0x140000ac320)
ollama>         /private/tmp/nix-build-ollama-0.11.3.drv-0/source/ml/backend/ggml/ggml_test.go:18 +0x180 fp=0x14000085ea0 sp=0x14000085e40 pc=0x102d0d460
ollama> main.main()
ollama>         _testmain.go:51 +0x98 fp=0x14000085f40 sp=0x14000085ea0 pc=0x102d1b8e8
ollama> runtime.main()
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/proc.go:283 +0x284 fp=0x14000085fd0 sp=0x14000085f40 pc=0x102bef474
ollama> runtime.goexit({})
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/asm_arm64.s:1223 +0x4 fp=0x14000085fd0 sp=0x14000085fd0 pc=0x102c2ad24
ollama>
ollama> goroutine 2 gp=0x14000002c40 m=nil [force gc (idle)]:
ollama> runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/proc.go:435 +0xc8 fp=0x1400006cf90 sp=0x1400006cf70 pc=0x102c23338
ollama> runtime.goparkunlock(...)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/proc.go:441
ollama> runtime.forcegchelper()
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/proc.go:348 +0xb8 fp=0x1400006cfd0 sp=0x1400006cf90 pc=0x102bef7c8
ollama> runtime.goexit({})
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/asm_arm64.s:1223 +0x4 fp=0x1400006cfd0 sp=0x1400006cfd0 pc=0x102c2ad24
ollama> created by runtime.init.7 in goroutine 1
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/proc.go:336 +0x24
ollama>
ollama> goroutine 3 gp=0x14000003500 m=nil [GC sweep wait]:
ollama> runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/proc.go:435 +0xc8 fp=0x1400006d760 sp=0x1400006d740 pc=0x102c23338
ollama> runtime.goparkunlock(...)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/proc.go:441
ollama> runtime.bgsweep(0x14000022200)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/mgcsweep.go:276 +0xa0 fp=0x1400006d7b0 sp=0x1400006d760 pc=0x102bd8850
ollama> runtime.gcenable.gowrap1()
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/mgc.go:204 +0x28 fp=0x1400006d7d0 sp=0x1400006d7b0 pc=0x102bcc6c8
ollama> runtime.goexit({})
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/asm_arm64.s:1223 +0x4 fp=0x1400006d7d0 sp=0x1400006d7d0 pc=0x102c2ad24
ollama> created by runtime.gcenable in goroutine 1
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/mgc.go:204 +0x6c
ollama>
ollama> goroutine 4 gp=0x140000036c0 m=nil [GC scavenge wait]:
ollama> runtime.gopark(0x14000022200?, 0x102e31ee8?, 0x1?, 0x0?, 0x140000036c0?)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/proc.go:435 +0xc8 fp=0x1400006df60 sp=0x1400006df40 pc=0x102c23338
ollama> runtime.goparkunlock(...)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/proc.go:441
ollama> runtime.(*scavengerState).park(0x10305a1c0)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/mgcscavenge.go:425 +0x5c fp=0x1400006df90 sp=0x1400006df60 pc=0x102bd635c
ollama> runtime.bgscavenge(0x14000022200)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/mgcscavenge.go:653 +0x44 fp=0x1400006dfb0 sp=0x1400006df90 pc=0x102bd6894
ollama> runtime.gcenable.gowrap2()
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/mgc.go:205 +0x28 fp=0x1400006dfd0 sp=0x1400006dfb0 pc=0x102bcc668
ollama> runtime.goexit({})
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/asm_arm64.s:1223 +0x4 fp=0x1400006dfd0 sp=0x1400006dfd0 pc=0x102c2ad24
ollama> created by runtime.gcenable in goroutine 1
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/mgc.go:205 +0xac
ollama>
ollama> goroutine 5 gp=0x14000003c00 m=nil [finalizer wait]:
ollama> runtime.gopark(0x1400006c5b8?, 0x102c23e84?, 0x1?, 0xc5?, 0x102c463c4?)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/proc.go:435 +0xc8 fp=0x1400006c590 sp=0x1400006c570 pc=0x102c23338
ollama> runtime.runfinq()
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/mfinal.go:196 +0x108 fp=0x1400006c7d0 sp=0x1400006c590 pc=0x102bcb6c8
ollama> runtime.goexit({})
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/asm_arm64.s:1223 +0x4 fp=0x1400006c7d0 sp=0x1400006c7d0 pc=0x102c2ad24
ollama> created by runtime.createfing in goroutine 1
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/mfinal.go:166 +0x80
ollama>
ollama> goroutine 6 gp=0x14000003dc0 m=nil [chan receive]:
ollama> runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/proc.go:435 +0xc8 fp=0x1400006e6f0 sp=0x1400006e6d0 pc=0x102c23338
ollama> runtime.chanrecv(0x140000a20e0, 0x0, 0x1)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/chan.go:664 +0x42c fp=0x1400006e770 sp=0x1400006e6f0 pc=0x102bbe4dc
ollama> runtime.chanrecv1(0x0?, 0x0?)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/chan.go:506 +0x14 fp=0x1400006e7a0 sp=0x1400006e770 pc=0x102bbe0a4
ollama> runtime.unique_runtime_registerUniqueMapCleanup.func2(...)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/mgc.go:1797
ollama> runtime.unique_runtime_registerUniqueMapCleanup.gowrap1()
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/mgc.go:1800 +0x3c fp=0x1400006e7d0 sp=0x1400006e7a0 pc=0x102bcf8ec
ollama> runtime.goexit({})
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/asm_arm64.s:1223 +0x4 fp=0x1400006e7d0 sp=0x1400006e7d0 pc=0x102c2ad24
ollama> created by unique.runtime_registerUniqueMapCleanup in goroutine 1
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/mgc.go:1795 +0x78
ollama>
ollama> r0      0x0
ollama> r1      0x0
ollama> r2      0x0
ollama> r3      0x0
ollama> r4      0x73
ollama> r5      0x2e
ollama> r6      0x0
ollama> r7      0x0
ollama> r8      0x6ec548e5dbcac9fa
ollama> r9      0x6ec548e7dbf9b6fa
ollama> r10     0xa
ollama> r11     0x0
ollama> r12     0x38
ollama> r13     0x12b026950
ollama> r14     0x10000020035a629
ollama> r15     0x20035a628
ollama> r16     0x148
ollama> r17     0x2018c0eb8
ollama> r18     0x0
ollama> r19     0x6
ollama> r20     0x103
ollama> r21     0x200337fe0
ollama> r22     0x12a0fc000
ollama> r23     0xffffffffffffffff
ollama> r24     0x1fe1dd000
ollama> r25     0x1f9f49000
ollama> r26     0x19fcf26cc
ollama> r27     0x12a13a860
ollama> r28     0x102e3c4dd
ollama> r29     0x16d24c3f0
ollama> lr      0x19391c88c
ollama> sp      0x16d24c3d0
ollama> pc      0x1938e25b0
ollama> fault   0x1938e25b0
ollama> FAIL    github.com/ollama/ollama/ml/backend/ggml        0.479s
ollama> FAIL
error: builder for '/nix/store/030gab45nnjx08zwcgs946k7jyjn47hg-ollama-0.11.3.drv' failed with exit code 1;
       last 25 log lines:
       > r11     0x0
       > r12     0x38
       > r13     0x12b026950
       > r14     0x10000020035a629
       > r15     0x20035a628
       > r16     0x148
       > r17     0x2018c0eb8
       > r18     0x0
       > r19     0x6
       > r20     0x103
       > r21     0x200337fe0
       > r22     0x12a0fc000
       > r23     0xffffffffffffffff
       > r24     0x1fe1dd000
       > r25     0x1f9f49000
       > r26     0x19fcf26cc
       > r27     0x12a13a860
       > r28     0x102e3c4dd
       > r29     0x16d24c3f0
       > lr      0x19391c88c
       > sp      0x16d24c3d0
       > pc      0x1938e25b0
       > fault   0x1938e25b0
       > FAIL   github.com/ollama/ollama/ml/backend/ggml        0.479s
       > FAIL
       For full logs, run:
         nix log /nix/store/030gab45nnjx08zwcgs946k7jyjn47hg-ollama-0.11.3.drv
error: 1 dependencies of derivation '/nix/store/ia9rx7apkayck8pb8ksdkysbhzms6wgw-home-manager-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/md8snz0nqx24q97ssgcmng381wba8n50-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fwclqkh0d07h8s3nlmspvs5qpc8726gy-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wvplwkpqzgxg06mq6lh56ch1lkqz7g20-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kwdv4mkhgbfhb21n865c6862dcl5dlxp-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p5y0bi8mcyf6wka6g63b4zzzw8ih94z5-activation-eveeifyeve.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z53r8kz1m2v9sd9s98hx4064zqwyl5rr-darwin-system-25.11.e04a388.drv' failed to build
┏━ 1 Errors:
┃ error: builder for '/nix/store/030gab45nnjx08zwcgs946k7jyjn47hg-ollama-0.11.3.drv' failed with exit code 1;
┃        last 25 log lines:
┃        > r11     0x0
┃        > r12     0x38
┃        > r13     0x12b026950
┃        > r14     0x10000020035a629
┃        > r15     0x20035a628
┃        > r16     0x148
┃        > r17     0x2018c0eb8
┃        > r18     0x0
┃        > r19     0x6
┃        > r20     0x103
┃        > r21     0x200337fe0
┃        > r22     0x12a0fc000
┃        > r23     0xffffffffffffffff
┃        > r24     0x1fe1dd000
┃        > r25     0x1f9f49000
┃        > r26     0x19fcf26cc
┃        > r27     0x12a13a860
┃        > r28     0x102e3c4dd
┃        > r29     0x16d24c3f0
┃        > lr      0x19391c88c
┃        > sp      0x16d24c3d0
┃        > pc      0x1938e25b0
┃        > fault   0x1938e25b0
┃        > FAIL github.com/ollama/ollama/ml/backend/ggml        0.479s
┃        > FAIL
┃        For full logs, run:
┃          nix log /nix/store/030gab45nnjx08zwcgs946k7jyjn47hg-ollama-0.11.3.drv
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.0.0, macOS 26.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/cxm2pydim6pkc7nh5qkbl7q21ipp5bmz-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

CC @NixOS/darwin-maintainers 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/431464
