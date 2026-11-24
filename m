From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] rocmPackages: 7.2.4 -> 10.1
Date: Tue, 24 Nov 2026 15:54:57 +0000
Message-ID: <579527.c7136824819@nixpkgs.nixlore.dev>
In-Reply-To: <579527@nixpkgs.nixlore.dev>
References: <579527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579527#issuecomment-7136824819
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all, a quick update on this series:

- **Rebased** all 19 PRs onto current master (`6bd0125b6ffe`, 2026-11-22). 26.11 has branched, so release notes are now in `rl-2705`
- **Rebuilt** the ROCm 10.1 stack and its consumers on x86_64-linux: 142 derivations from source, including torch 2.15.0 (Python 3.13 and 3.14), vllm, ollama, llama-cpp and blender
- **Tested** on real GPUs, gfx1102 (Radeon Pro W7500) and gfx906 (MI50): all smoke tests pass, with the same results as before the rebase (table in #579527)
- **Known failures, both from master:** opensplat (C++20, fixed by #553190), and mslk → xformers → vllm (unpackaged flydsl, fixed by the new #592609)
- **In this PR:** resolved the `all-packages.nix` conflict (dvtm moved to `by-name`); release notes moved to `rl-2705`; build and smoke-test results in the description are updated

Thanks for taking a look!
