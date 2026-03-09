From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.triton: add patch to support ROCm gfx906 target
Date: Mon, 09 Mar 2026 23:35:46 +0000
Message-ID: <497412.c4027621754@nixpkgs.nixlore.dev>
In-Reply-To: <497412@nixpkgs.nixlore.dev>
References: <497412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497412#issuecomment-4027621754
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Needs some minimal testing)

I have smoke tested this patch on gfx906 hardware. My method was admittedly a bit convoluted - I applied this patch directly to Triton [here](https://github.com/triton-lang/triton/commit/82deb76aa8978beeb16f8d52348bd44270764d16), then modified a fork of nixpkgs to [point at it](https://github.com/NixOS/nixpkgs/commit/bcbdd0393f8dd297eca8122df4a62f17eeefa507), then swapped [this flake](https://github.com/Wulfsta/vllm-flake/blob/main/flake.nix) to point at this fork. The resulting Triton build is the same (up to the commit history of nixpkgs). I was able to run [this](https://github.com/Wulfsta/vllm-flake/blob/main/test.py) vLLM smoke test, as well as serve models with the `TRITON_ATTN` backend. I chose this method because it would avoid a rebuild of the ROCm stack for my target, and the effort to rebase that fork and get vLLM 0.16.0 patched and building again. I also ran a build without the overlay, to ensure the patch applied correctly and the package built. I can't help with testing on other targets or architectures unfortunately. :slightly_smiling_face:
