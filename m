From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.11.0 -> 0.11.3
Date: Wed, 06 Aug 2025 13:19:53 +0000
Message-ID: <431380.c3160152162@nixpkgs.nixlore.dev>
In-Reply-To: <431380@nixpkgs.nixlore.dev>
References: <431380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431380#issuecomment-3160152162
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just testing this on main fails on darwin.

```
llama> ggml_metal_init: allocating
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
ollama> goroutine 7 gp=0x140000dc380 m=0 mp=0x10252ac80 [syscall]:
ollama> runtime.cgocall(0x1021f5fe4, 0x14000043248)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/cgocall.go:167 +0x44 fp=0x14000043210 sp=0x140000431d0 pc=0x1020f0b04
ollama> github.com/ollama/ollama/ml/backend/ggml._Cfunc_ggml_backend_dev_init(0x1025506a8, 0x0)
ollama>         _cgo_gotypes.go:755 +0x34 fp=0x14000043240 sp=0x14000043210 pc=0x1021e3954
ollama> github.com/ollama/ollama/ml/backend/ggml.New.func25(...)
ollama>         /private/tmp/nix-build-ollama-0.11.3.drv-0/source/ml/backend/ggml/ggml.go:399
ollama> github.com/ollama/ollama/ml/backend/ggml.New({0x140000280c0, 0x53}, {0x0, 0x0, 0x1, {0x0, 0x0, 0x0}, 0x0})
ollama>         /private/tmp/nix-build-ollama-0.11.3.drv-0/source/ml/backend/ggml/ggml.go:399 +0x1f1c fp=0x14000043ce0 sp=0x14000043240 pc=0x1021e6dbc
ollama> github.com/ollama/ollama/ml/backend/ggml.setup({0x10238ef20, 0x140000dc1c0})
ollama>         /private/tmp/nix-build-ollama-0.11.3.drv-0/source/ml/backend/ggml/ggml_test.go:39 +0x3fc fp=0x14000043f10 sp=0x14000043ce0 pc=0x1021dd88c
ollama> github.com/ollama/ollama/ml/backend/ggml.TestMXFP4Ops(0x140000dc1c0)
ollama>         /private/tmp/nix-build-ollama-0.11.3.drv-0/source/ml/backend/ggml/mxfp4_test.go:46 +0x2c fp=0x14000043f60 sp=0x14000043f10 pc=0x1021ddbec
ollama> testing.tRunner(0x140000dc1c0, 0x102389a50)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1792 +0xe4 fp=0x14000043fb0 sp=0x14000043f60 pc=0x102166434
ollama> testing.(*T).Run.gowrap1()
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1851 +0x2c fp=0x14000043fd0 sp=0x14000043fb0 pc=0x1021672bc
ollama> runtime.goexit({})
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/asm_arm64.s:1223 +0x4 fp=0x14000043fd0 sp=0x14000043fd0 pc=0x1020fad24
ollama> created by testing.(*T).Run in goroutine 1
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1851 +0x374
ollama>
ollama> goroutine 1 gp=0x140000021c0 m=nil [chan receive]:
ollama> runtime.gopark(0x1020fbc20?, 0x14000085938?, 0x47?, 0x1b?, 0x10289c0d0?)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/proc.go:435 +0xc8 fp=0x140000858f0 sp=0x140000858d0 pc=0x1020f3338
ollama> runtime.chanrecv(0x140000a2310, 0x140000859f7, 0x1)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/chan.go:664 +0x42c fp=0x14000085970 sp=0x140000858f0 pc=0x10208e4dc
ollama> runtime.chanrecv1(0x102529f40?, 0x1023913c0?)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/chan.go:506 +0x14 fp=0x140000859a0 sp=0x14000085970 pc=0x10208e0a4
ollama> testing.(*T).Run(0x140000dc000, {0x1022bf8b7?, 0x14000085ab8?}, 0x102389a50)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1859 +0x388 fp=0x14000085a80 sp=0x140000859a0 pc=0x102167198
ollama> testing.runTests.func1(0x140000dc000)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:2279 +0x40 fp=0x14000085ac0 sp=0x14000085a80 pc=0x1021690d0
ollama> testing.tRunner(0x140000dc000, 0x14000085be8)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:1792 +0xe4 fp=0x14000085b10 sp=0x14000085ac0 pc=0x102166434
ollama> testing.runTests(0x1400000e288, {0x1024b89a0, 0x3, 0x3}, {0x10289c170?, 0x102890108?, 0x10252a140?})
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:2277 +0x3ec fp=0x14000085c10 sp=0x14000085b10 pc=0x102168fec
ollama> testing.(*M).Run(0x140000ac280)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/testing/testing.go:2142 +0x588 fp=0x14000085e40 sp=0x14000085c10 pc=0x102167d48
ollama> github.com/ollama/ollama/ml/backend/ggml.TestMain(0x140000ac280)
ollama>         /private/tmp/nix-build-ollama-0.11.3.drv-0/source/ml/backend/ggml/ggml_test.go:18 +0x180 fp=0x14000085ea0 sp=0x14000085e40 pc=0x1021dd460
ollama> main.main()
ollama>         _testmain.go:51 +0x98 fp=0x14000085f40 sp=0x14000085ea0 pc=0x1021eb8e8
ollama> runtime.main()
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/proc.go:283 +0x284 fp=0x14000085fd0 sp=0x14000085f40 pc=0x1020bf474
ollama> runtime.goexit({})
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/asm_arm64.s:1223 +0x4 fp=0x14000085fd0 sp=0x14000085fd0 pc=0x1020fad24
ollama>
ollama> goroutine 2 gp=0x14000002c40 m=nil [force gc (idle)]:
ollama> runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/proc.go:435 +0xc8 fp=0x1400006cf90 sp=0x1400006cf70 pc=0x1020f3338
ollama> runtime.goparkunlock(...)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/proc.go:441
ollama> runtime.forcegchelper()
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/proc.go:348 +0xb8 fp=0x1400006cfd0 sp=0x1400006cf90 pc=0x1020bf7c8
ollama> runtime.goexit({})
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/asm_arm64.s:1223 +0x4 fp=0x1400006cfd0 sp=0x1400006cfd0 pc=0x1020fad24
ollama> created by runtime.init.7 in goroutine 1
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/proc.go:336 +0x24
ollama>
ollama> goroutine 3 gp=0x14000003500 m=nil [GC sweep wait]:
ollama> runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/proc.go:435 +0xc8 fp=0x1400006d760 sp=0x1400006d740 pc=0x1020f3338
ollama> runtime.goparkunlock(...)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/proc.go:441
ollama> runtime.bgsweep(0x14000022200)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/mgcsweep.go:276 +0xa0 fp=0x1400006d7b0 sp=0x1400006d760 pc=0x1020a8850
ollama> runtime.gcenable.gowrap1()
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/mgc.go:204 +0x28 fp=0x1400006d7d0 sp=0x1400006d7b0 pc=0x10209c6c8
ollama> runtime.goexit({})
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/asm_arm64.s:1223 +0x4 fp=0x1400006d7d0 sp=0x1400006d7d0 pc=0x1020fad24
ollama> created by runtime.gcenable in goroutine 1
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/mgc.go:204 +0x6c
ollama>
ollama> goroutine 4 gp=0x140000036c0 m=nil [GC scavenge wait]:
ollama> runtime.gopark(0x14000022200?, 0x102301ee8?, 0x1?, 0x0?, 0x140000036c0?)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/proc.go:435 +0xc8 fp=0x1400006df60 sp=0x1400006df40 pc=0x1020f3338
ollama> runtime.goparkunlock(...)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/proc.go:441
ollama> runtime.(*scavengerState).park(0x10252a1c0)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/mgcscavenge.go:425 +0x5c fp=0x1400006df90 sp=0x1400006df60 pc=0x1020a635c
ollama> runtime.bgscavenge(0x14000022200)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/mgcscavenge.go:653 +0x44 fp=0x1400006dfb0 sp=0x1400006df90 pc=0x1020a6894
ollama> runtime.gcenable.gowrap2()
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/mgc.go:205 +0x28 fp=0x1400006dfd0 sp=0x1400006dfb0 pc=0x10209c668
ollama> runtime.goexit({})
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/asm_arm64.s:1223 +0x4 fp=0x1400006dfd0 sp=0x1400006dfd0 pc=0x1020fad24
ollama> created by runtime.gcenable in goroutine 1
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/mgc.go:205 +0xac
ollama>
ollama> goroutine 5 gp=0x14000003c00 m=nil [finalizer wait]:
ollama> runtime.gopark(0x1400006c5b8?, 0x1020f3e84?, 0x1?, 0xc5?, 0x1021163c4?)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/proc.go:435 +0xc8 fp=0x1400006c590 sp=0x1400006c570 pc=0x1020f3338
ollama> runtime.runfinq()
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/mfinal.go:196 +0x108 fp=0x1400006c7d0 sp=0x1400006c590 pc=0x10209b6c8
ollama> runtime.goexit({})
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/asm_arm64.s:1223 +0x4 fp=0x1400006c7d0 sp=0x1400006c7d0 pc=0x1020fad24
ollama> created by runtime.createfing in goroutine 1
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/mfinal.go:166 +0x80
ollama>
ollama> goroutine 6 gp=0x14000003dc0 m=nil [chan receive]:
ollama> runtime.gopark(0x0?, 0x0?, 0x0?, 0x0?, 0x0?)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/proc.go:435 +0xc8 fp=0x1400006e6f0 sp=0x1400006e6d0 pc=0x1020f3338
ollama> runtime.chanrecv(0x140000a20e0, 0x0, 0x1)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/chan.go:664 +0x42c fp=0x1400006e770 sp=0x1400006e6f0 pc=0x10208e4dc
ollama> runtime.chanrecv1(0x0?, 0x0?)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/chan.go:506 +0x14 fp=0x1400006e7a0 sp=0x1400006e770 pc=0x10208e0a4
ollama> runtime.unique_runtime_registerUniqueMapCleanup.func2(...)
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/mgc.go:1797
ollama> runtime.unique_runtime_registerUniqueMapCleanup.gowrap1()
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/mgc.go:1800 +0x3c fp=0x1400006e7d0 sp=0x1400006e7a0 pc=0x10209f8ec
ollama> runtime.goexit({})
ollama>         /nix/store/kw1vd98s15vj700m3gx2x2xca2z477i3-go-1.24.5/share/go/src/runtime/asm_arm64.s:1223 +0x4 fp=0x1400006e7d0 sp=0x1400006e7d0 pc=0x1020fad24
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
ollama> r8      0x23db7c22a2627b2d
ollama> r9      0x23db7c20a251042d
ollama> r10     0xa
ollama> r11     0x0
ollama> r12     0x38
ollama> r13     0x14c829f50
ollama> r14     0x10000020035a629
ollama> r15     0x20035a628
ollama> r16     0x148
ollama> r17     0x2018c0eb8
ollama> r18     0x0
ollama> r19     0x6
ollama> r20     0x103
ollama> r21     0x200337fe0
ollama> r22     0x1298ac000
ollama> r23     0xffffffffffffffff
ollama> r24     0x1fe1dd000
ollama> r25     0x1f9f49000
ollama> r26     0x19fcf26cc
ollama> r27     0x1299042c0
ollama> r28     0x10230c4dd
ollama> r29     0x16dd7c3f0
ollama> lr      0x19391c88c
ollama> sp      0x16dd7c3d0
ollama> pc      0x1938e25b0
ollama> fault   0x1938e25b0
ollama> FAIL    github.com/ollama/ollama/ml/backend/ggml        3.515s
ollama> FAIL
error: builder for '/nix/store/030gab45nnjx08zwcgs946k7jyjn47hg-ollama-0.11.3.drv' failed with exit code 1;
       last 25 log lines:
       > r11     0x0
       > r12     0x38
       > r13     0x14c829f50
       > r14     0x10000020035a629
       > r15     0x20035a628
       > r16     0x148
       > r17     0x2018c0eb8
       > r18     0x0
       > r19     0x6
       > r20     0x103
       > r21     0x200337fe0
       > r22     0x1298ac000
       > r23     0xffffffffffffffff
       > r24     0x1fe1dd000
       > r25     0x1f9f49000
       > r26     0x19fcf26cc
       > r27     0x1299042c0
       > r28     0x10230c4dd
       > r29     0x16dd7c3f0
       > lr      0x19391c88c
       > sp      0x16dd7c3d0
       > pc      0x1938e25b0
       > fault   0x1938e25b0
       > FAIL   github.com/ollama/ollama/ml/backend/ggml        3.515s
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
┃        > r13     0x14c829f50
┃        > r14     0x10000020035a629
┃        > r15     0x20035a628
┃        > r16     0x148
┃        > r17     0x2018c0eb8
┃        > r18     0x0
┃        > r19     0x6
┃        > r20     0x103
┃        > r21     0x200337fe0
┃        > r22     0x1298ac000
┃        > r23     0xffffffffffffffff
┃        > r24     0x1fe1dd000
┃        > r25     0x1f9f49000
┃        > r26     0x19fcf26cc
┃        > r27     0x1299042c0
┃        > r28     0x10230c4dd
┃        > r29     0x16dd7c3f0
┃        > lr      0x19391c88c
┃        > sp      0x16dd7c3d0
┃        > pc      0x1938e25b0
┃        > fault   0x1938e25b0
┃        > FAIL github.com/ollama/ollama/ml/backend/ggml        3.515s
┃        > FAIL
```
