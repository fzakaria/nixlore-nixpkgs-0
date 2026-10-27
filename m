From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Tue, 27 Oct 2026 04:28:36 +0000
Message-ID: <573885.c6433764190@nixpkgs.nixlore.dev>
In-Reply-To: <573885@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#issuecomment-6433764190
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @anund for the careful review and all the time you put into it, and thanks @LunNova and @amarshall for the feedback too. You were right that this was too much for one PR.

I've split it up as you suggested:

- Prep PRs, against master: #579509, #579510, #579511, #579512, #579513
- `rocmPackages_10` in 13 parts, against master, with no rebuilds of existing packages: #579514 → #579515 → #579516 → #579517 → #579518 → #579519 → #579520 → #579521 → #579522 → #579523 → #579524 → #579525 → #579526
- The switch, against staging: #579527

Each PR has a table showing where it fits in the series, and your review comments are addressed in the PR that touches that code.

It took a few more days than I expected, mostly compile time: a full rebuild of the ROCm set and its main consumers is about 200 derivations and takes around two days on one 24-core machine. The final head was rebuilt from the toolchain up. That includes torch for Python 3.13 and 3.14, vllm, ollama, llama-cpp, blender, onnxruntime and magma.

It's been tested on two different AMD GPUs, a Radeon Pro W7500 (gfx1102, RDNA3) and an MI50 (gfx906, Vega 20). Both pass the same checks: rocminfo and amd-smi, a hipcc kernel, torch matmul and an MIOpen convolution, `torch.profiler` and `rocprofv3`, `import vllm`, and llama.cpp.

Thanks also for the pointer to ROCm/rocm-systems#7789. It's the same OMPT deadlock. Until it lands, the series carries a small rocprofiler-sdk patch instead of the torch workaround.

I'll close this PR now that the series is open.
