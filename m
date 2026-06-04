From: "phibkro" <phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.24.0 -> 0.30.4
Date: Thu, 04 Jun 2026 09:24:47 +0000
Message-ID: <527892.c4620804331@nixpkgs.nixlore.dev>
In-Reply-To: <527892@nixpkgs.nixlore.dev>
References: <527892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527892#issuecomment-4620804331
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Correction — `ollama-vulkan` was broken at PR-open time

The PR body originally claimed all four variants (`ollama`, `ollama-cuda`, `ollama-rocm`, `ollama-vulkan`) built green under `nixpkgs-review rev HEAD`. That was incorrect for `ollama-vulkan`: the local review ran on a shallow clone and the followup wrapper opened the PR despite a `1 package failed to build: ollama-vulkan` summary. Apologies for the misstatement.

The actual failure mode was `cmake: find_package(SPIRV-Headers REQUIRED)` at `ggml-vulkan/CMakeLists.txt:14`, fixed by 6432d78bff4d which adds `spirv-headers` to `nativeBuildInputs` and wires it across the `ExternalProject_Add` boundary that hosts each per-accelerator runner build:

1. `spirv-headers` in `nativeBuildInputs` so the parent cmake configure sees `SPIRV-HeadersConfig.cmake`.
2. `export CMAKE_PREFIX_PATH="${spirv-headers}:..."` in `preBuild` — child cmake invocations inherit env vars, not the parent's `-D` flags.
3. `export NIX_CFLAGS_COMPILE="-isystem ${spirv-headers}/include …"` — upstream `llama.cpp`'s `target_link_libraries(ggml-vulkan PRIVATE Vulkan::Vulkan)` notably does **not** link `SPIRV-Headers::SPIRV-Headers`, so the interface include directory the cmake config exports never reaches the compile commands. Forcing the include via the env is more durable than patching the link line across llama.cpp pins.

Re-verified locally: `ollama-vulkan` builds end-to-end, `$out/lib/ollama/vulkan/libggml-vulkan.so` is present (not a silent CPU fallback).
