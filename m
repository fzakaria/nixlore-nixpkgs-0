From: "jadeezomg" <jadeezomg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Mon, 25 May 2026 22:51:22 +0000
Message-ID: <507754.c4537781031@nixpkgs.nixlore.dev>
In-Reply-To: <507754@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#issuecomment-4537781031
X-GitHub-Login: jadeezomg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heyo, tried to build it via the proposed package, but vulkan shader linking fails, replacing whisper-vulkan with whisper-cpp fixes the build. 

LLM generated report, so I can't vouch for correctness: 

> `handy`'s Tauri backend pulls in `transcribe-rs` with the `whisper-vulkan` feature, which
> transitively requires `whisper-rs-sys 0.15`. During the build, `whisper-rs-sys` compiles
> `ggml-vulkan.cpp` via cmake. That file unconditionally declares and references
> `matmul_id_subgroup_*_cm1_*` extern symbols — these are cooperative matrix type-1 (coopmat1)
> SPIR-V shaders that the bundled `vulkan-shaders-gen` binary is supposed to generate and embed
> as C arrays.
> 
> `vulkan-shaders-gen` only emits coopmat1 shaders when the SPIR-V compiler (`shaderc`/`glslc`)
> supports the `SPV_KHR_cooperative_matrix` extension with coopmat1 semantics. The shaderc version
> bundled in this nixpkgs revision does not meet that requirement, so the shaders are never
> generated and the symbols are absent at link time.
> 
> This is a bug in `ggml`'s build system: shader generation is conditional on compiler capability,
> but the C++ extern declarations referencing the generated data are unconditional.
> 

**Package:** `pkgs.handy`  
**Version:** 0.8.3  
**Platform:** `x86_64-linux`  
**nixpkgs rev:** `0712eb952b106a59525d24b830484afca1bfaf43` (branch `handy`, `github:philocalyst/nixpkgs`)

---

```
ld.bfd: libwhisper_rs_sys-*.rlib(ggml-vulkan.cpp.o): in function `ggml_vk_load_shaders(...)':
ggml-vulkan.cpp: undefined reference to `matmul_id_subgroup_mxfp4_f32_aligned_cm1_data'
ggml-vulkan.cpp: undefined reference to `matmul_id_subgroup_mxfp4_f32_aligned_cm1_len'
ggml-vulkan.cpp: undefined reference to `matmul_id_subgroup_iq1_m_f32_aligned_f16acc_cm1_data'
... (hundreds more _cm1_ symbols)
collect2: error: ld returned 1 exit status
```

Full toolchain at time of failure:

- `binutils`: 2.46
- `gcc-wrapper`: 15.2.0
- `whisper-rs-sys`: 0.15.0
