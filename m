From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesh-llm, skippy-native-runtime: init at 0.80.0
Date: Fri, 06 Nov 2026 23:19:52 +0000
Message-ID: <571722.c6698302550@nixpkgs.nixlore.dev>
In-Reply-To: <571722@nixpkgs.nixlore.dev>
References: <571722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571722#issuecomment-6698302550
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to MeshLLM main of 2026-11-06, which has the upstream fixes for most of the test skips, so they're gone: the CI-controller exclude, the artifact-hook, relay and "Text file busy" skips, the darwin ps and deadline skips, and the CA bundle for `scan_refresh`. Left: `inspect_local_gguf` (Mesh-LLM/mesh-llm#2740), the two Linux ACL tests, which can't set ACLs in the sandbox (Mesh-LLM/mesh-llm#2883), upstream's CI process supervision, whose tests need /bin/sleep, and a CA bundle for the analytics tests (Mesh-LLM/mesh-llm#2740).
Dropped the two llama.cpp patches. They only matter for a GCC older than 14, and nixpkgs' CUDA host compilers are now GCC 14.4 (CUDA 12) and 16.2 (CUDA 13); without them a CUDA 12 build on a Jetson Orin Nano builds both armv9.2 `+sme` variants.
`skippy-native-runtime-vulkan` is now unavailable on darwin: upstream packages only Metal and CPU runtimes for macOS.
mesh-llm takes `vulkanSupport` (on by default on Linux) to leave out the Vulkan runtime, and `rocmGpuTargets` to build the ROCm runtime only for your AMD GPUs; the defaults are unchanged.

*Prepared with Claude Code (claude-opus-5-5).*
