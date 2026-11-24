From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] rocmPackages_10: add MIOpen
Date: Tue, 24 Nov 2026 15:54:52 +0000
Message-ID: <579524.c7136822471@nixpkgs.nixlore.dev>
In-Reply-To: <579524@nixpkgs.nixlore.dev>
References: <579524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579524#issuecomment-7136822471
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all, a quick update on this series:

- **Rebased** all 19 PRs onto current master (`6bd0125b6ffe`, 2026-11-22). 26.11 has branched, so release notes are now in `rl-2705`
- **Rebuilt** the ROCm 10.1 stack and its consumers on x86_64-linux: 142 derivations from source, including torch 2.15.0 (Python 3.13 and 3.14), vllm, ollama, llama-cpp and blender
- **Tested** on real GPUs, gfx1102 (Radeon Pro W7500) and gfx906 (MI50): all smoke tests pass, with the same results as before the rebase (table in #579527)
- **Known failures, both from master:** opensplat (C++20, fixed by #553190), and mslk → xformers → vllm (unpackaged flydsl, fixed by the new #592609)
- **In this PR:** the copy commit is redone from master's current miopen (`withComposableKernel` now follows `composable_kernel.meta.broken`)

Thanks for taking a look!
