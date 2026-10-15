From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama-cpu: 0.40.3 -> 0.40.4
Date: Thu, 15 Oct 2026 21:42:13 +0000
Message-ID: <574539.r5540292285@nixpkgs.nixlore.dev>
In-Reply-To: <574539@nixpkgs.nixlore.dev>
References: <574539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574539#pullrequestreview-5540292285
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux (NixOS unstable). The diff matches what I got following `update.sh` by hand, and the `ollama-rocm` built from this branch is the same store path I tested.

By hand:

- `ollama-rocm` on a Radeon RX 6800 (gfx1030): `ollama serve` with an empty model store, `ollama run qwen2.5:0.5b` and a short conversation of three turns. It loads `rocm_v7_2/libggml-hip.so`, offloads 25/25 layers to the GPU, `ollama ps` shows 100% GPU, and it generates at about 300 tokens/s.

Scripted:

- Built `ollama`, `ollama-rocm` and `ollama-vulkan`; `/api/generate` and `/api/chat` answer on all three (CPU, and GPU through ROCm and RADV).
- `ollama.tests.service`, `service-rocm` and `service-vulkan` pass.

Not tested: CUDA, Darwin, aarch64-linux.

I used Claude Code (claude-opus-5-5) to run the builds and the scripted tests and to draft this review; I did the test listed as by hand.

Reviewed-by: jontxux <jontxux@users.noreply.github.com>
