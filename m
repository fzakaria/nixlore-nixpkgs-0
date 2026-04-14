From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/llama-cpp: add multi-instance support
Date: Tue, 14 Apr 2026 02:01:51 +0000
Message-ID: <488117.c4240832898@nixpkgs.nixlore.dev>
In-Reply-To: <488117@nixpkgs.nixlore.dev>
References: <488117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488117#issuecomment-4240832898
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@descention Thanks for flagging the `device` property — that's a great point. You're right that `modelsPreset` with `device` (e.g. `device = cuda0`) is the way to go for serving multiple models across GPUs of the same architecture. The router mode handles it natively.

The multi-instance support in this PR is specifically for a different problem: GPUs with **different architectures** in the same machine (e.g. an AMD MI50 `gfx906` alongside a Radeon PRO W7500 `gfx1102`, or mixed AMD + NVIDIA). Each architecture needs its own package build with different `rocmGpuTargets` or `cudaSupport`, which can't be done within a single llama-server process.

I've updated the module docs and option descriptions to make this distinction clear — `modelsPreset` for same-arch multi-GPU, `instances` for mixed architectures.
