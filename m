From: "AsbjornOlling" <AsbjornOlling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shaderc: use correct dependency revisions
Date: Wed, 20 Aug 2025 10:00:30 +0000
Message-ID: <435018.c3205305574@nixpkgs.nixlore.dev>
In-Reply-To: <435018@nixpkgs.nixlore.dev>
References: <435018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435018#issuecomment-3205305574
X-GitHub-Login: AsbjornOlling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To demonstrate that this shaderc obsoletes the need for a patch in llama.cpp (introduced in https://github.com/NixOS/nixpkgs/pull/432350 )

```
asbjorn@furnace ~> nix repl
Nix 2.28.4
Type :? for help.
nix-repl> unstable = builtins.getFlake "github:nixos/nixpkgs/nixos-unstable"                                                      

nix-repl> myfix = builtins.getFlake "github:AsbjornOlling/nixpkgs/fix-shaderc-dependencies"                                       

nix-repl> llama-cpp-vulkan = unstable.legacyPackages.x86_64-linux.llama-cpp.override { vulkanSupport = true; }

nix-repl> :b llama-cpp-vulkan

This derivation produced the following outputs:
  out -> /nix/store/r40jh1rnxlzyvvq1p589774w2q5jr1b3-llama-cpp-6134

nix-repl> llama-cpp-vulkan-unpatched = llama-cpp-vulkan.overrideAttrs { patches = []; }

nix-repl> :b llama-cpp-vulkan-unpatched 
error: builder for '/nix/store/yamw83hjz17rzin4s3piz8ydf0sb8pcy-llama-cpp-6134.drv' failed with exit code 1;
       last 25 log lines:
       > /build/source/ggml/src/ggml-vulkan/ggml-vulkan.cpp:2341:101: note: in definition of macro 'CREATE_MM'
       >  2341 |         ggml_vk_create_pipeline(device, device-> PIPELINE_NAME ->a_l, #NAMELC #F16ACC "_aligned_l", NAMELC ## _aligned ## F16ACC ## _cm2_len, NAMELC ## _aligned ## F16ACC ## _cm2_data, "main", PARAMCOUNT, sizeof(PUSHCONST), l_ ## WG_DENOMS, l_ ## WARPTILE, l_align);   \
       >       |                                                                                                     ^~~~~~
       > /build/source/ggml/src/ggml-vulkan/ggml-vulkan.cpp:2380:48: error: 'matmul_id_bf16_aligned_cm2_data' was not declared in this scope; did you mean 'matmul_id_f16_aligned_cm2_data'?
       >  2380 |             CREATE_MM(pipeline_matmul_id_bf16, matmul_id_bf16, , wg_denoms, warptile, vk_mat_mat_id_push_constants, 4)
       >       |                                                ^~~~~~~~~~~~~~
       > /build/source/ggml/src/ggml-vulkan/ggml-vulkan.cpp:2341:143: note: in definition of macro 'CREATE_MM'
       >  2341 |         ggml_vk_create_pipeline(device, device-> PIPELINE_NAME ->a_l, #NAMELC #F16ACC "_aligned_l", NAMELC ## _aligned ## F16ACC ## _cm2_len, NAMELC ## _aligned ## F16ACC ## _cm2_data, "main", PARAMCOUNT, sizeof(PUSHCONST), l_ ## WG_DENOMS, l_ ## WARPTILE, l_align);   \
       >       |                                                                                                                                               ^~~~~~
       > [71/126] Building CXX object common/CMakeFiles/common.dir/chat-parser.cpp.o
       > [72/126] Building CXX object src/CMakeFiles/llama.dir/llama-vocab.cpp.o
       > [73/126] Building CXX object common/CMakeFiles/common.dir/speculative.cpp.o
       > [74/126] Building CXX object common/CMakeFiles/common.dir/json-partial.cpp.o
       > [75/126] Building CXX object common/CMakeFiles/common.dir/sampling.cpp.o
       > [76/126] Building CXX object src/CMakeFiles/llama.dir/llama-quant.cpp.o
       > [77/126] Building CXX object src/CMakeFiles/llama.dir/llama-sampling.cpp.o
       > [78/126] Building CXX object common/CMakeFiles/common.dir/common.cpp.o
       > [79/126] Building CXX object src/CMakeFiles/llama.dir/unicode.cpp.o
       > [80/126] Building CXX object common/CMakeFiles/common.dir/regex-partial.cpp.o
       > [81/126] Building CXX object common/CMakeFiles/common.dir/json-schema-to-grammar.cpp.o
       > [82/126] Building CXX object src/CMakeFiles/llama.dir/llama-model.cpp.o
       > [83/126] Building CXX object common/CMakeFiles/common.dir/arg.cpp.o
       > [84/126] Building CXX object common/CMakeFiles/common.dir/chat.cpp.o
       > [85/126] Building CXX object ggml/src/ggml-vulkan/CMakeFiles/ggml-vulkan.dir/ggml-vulkan-shaders.cpp.o
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/yamw83hjz17rzin4s3piz8ydf0sb8pcy-llama-cpp-6134.drv
[0 built (1 failed)]
nix-repl> :b llama-cpp-vulkan-unpatched.override { shaderc = myfix.legacyPackages.x86_64-linux.shaderc; }

This derivation produced the following outputs:
  out -> /nix/store/kma63d04j7wf7j24mwhmjncr1jj6ckll-llama-cpp-6134

nix-repl> 
```

llama-cpp-vulkan w/ patch to remove bf16: builds
llama-cpp-vulkan w/o patch: fails to build
llama-cpp-vulkan w/o patch, but with shaderc from this PR: builds
