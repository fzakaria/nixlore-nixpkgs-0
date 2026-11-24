From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages_10.llvm: init at 10.1 (LLVM 24)
Date: Tue, 24 Nov 2026 15:54:38 +0000
Message-ID: <579515.c7136815904@nixpkgs.nixlore.dev>
In-Reply-To: <579515@nixpkgs.nixlore.dev>
References: <579515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579515#issuecomment-7136815904
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all, a quick update on this series:

- **Rebased** all 19 PRs onto current master (`6bd0125b6ffe`, 2026-11-22). 26.11 has branched, so release notes are now in `rl-2705`
- **Rebuilt** the ROCm 10.1 stack and its consumers on x86_64-linux: 142 derivations from source, including torch 2.15.0 (Python 3.13 and 3.14), vllm, ollama, llama-cpp and blender
- **Tested** on real GPUs, gfx1102 (Radeon Pro W7500) and gfx906 (MI50): all smoke tests pass, with the same results as before the rebase (table in #579527)
- **Known failures, both from master:** opensplat (C++20, fixed by #553190), and mslk → xformers → vllm (unpackaged flydsl, fixed by the new #592609)
- **In this PR:** keeps the pre-24 `llvm-lit-cfg-add-libs-to-dylib-path.patch` via `patchesFn`: master now picks an LLVM 24 variant of it, which doesn't apply to ROCm's fork (it reports 24.0.0 but predates that change)

Thanks for taking a look!
