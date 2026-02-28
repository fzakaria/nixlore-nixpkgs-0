From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: fix rocm build
Date: Sat, 28 Feb 2026 10:19:32 +0000
Message-ID: <487987.c3976835851@nixpkgs.nixlore.dev>
In-Reply-To: <487987@nixpkgs.nixlore.dev>
References: <487987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487987#issuecomment-3976835851
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can replicate this

I think my error above was not related to flash-attn ~but my ROCm target, gfx906.~ Actually, it might be related to the AWQ quant and my target? I am already doing some hacky things to get vllm running on my target, but I tried to add (read: messily hack in) flash-attn to my build [here](https://github.com/NixOS/nixpkgs/commit/2b475c5ac0b431d771e7a39ab8072d2a37acd07b) and observed the same error. @conroy-cheers if you want to use the hacks I made in that commit as a reference for an attempt to get flash-attn into this build, go for it. I would recommend branching the `vllm-flash-attn'` build based on `cudaSupport` or `rocmSupport` flags, and simply using the Triton based build for ROCm.

~Further update, I was able to successfully run `vllm serve Qwen/Qwen3-VL-4B-Instruct --max-model-len 4096 --gpu-memory-utilization 0.95 --limit-mm-per-prompt '{"image": 0, "video": 0}'` to test the flash-attn packaging linked above. Seems to be working, so I think the issue I was seeing previously was with the quantization of that model.~ I take it back, it seems to default to Triton's attention backend.
