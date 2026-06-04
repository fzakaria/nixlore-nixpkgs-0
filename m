From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Thu, 04 Jun 2026 18:27:55 +0000
Message-ID: <511524.c4625003162@nixpkgs.nixlore.dev>
In-Reply-To: <511524@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#issuecomment-4625003162
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am genuinely unsure how the deduplication would work here — could you clarify? In both approaches `mathlib__archive` and `mathlib` contain different file formats (compressed vs unpacked), so there would not seem to be anything to deduplicate between them.

I was just referring to the Mathlib sources themselves, not to the binaries. If we don't compress source files ourselves, it won't increase the download sizes too much because Hydra already uses xz compression, and it wouldn't balloon disk usage because sources in `mathlib__archive` and `mathlib` would be hard-linked. The only mathlib__archive overhead would be the compressed ltars, which I agree are unavoidable. From this point of view, the overheads are:

- 31MiB overhead on disk: 348MiB for leantar's individually-zstd-compressed files, vs 317MiB using xz -9e.
- 54MiB of network overhead: 374MiB for compressing the full directory (zstd ltars and sources) with xz (assuming Hydra uses default compression values), vs 317MiB using xz -9e.

The above is just arguing that compressing ltars individually and not compressing Mathlib sources at all is "good enough", in the sense that it special-cases Lean's quirks (namely `olean` space inefficiency) by using available tools, but otherwise replicates the same tradeoffs every other package takes. The single-archive solution is more efficient but arguably deviates more from Nix/Hydra practices. But honestly I don't have a strong opinion either way, I'm just glad the archive is under 400MiB.

> I will benchmark the compression time tradeoffs later today.

Thanks for running xz benchmarks! installPhase's wall clock time (with `xz -9e`) was more than 50% of buildPhase's when I tried it earlier, which I found a bit ridiculous given how resource-intensive mathlib is to compile. But I didn't check if it was just due to a lack of parallelism (maybe leantar was the bottleneck even without compression?).
