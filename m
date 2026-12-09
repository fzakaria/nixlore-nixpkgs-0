From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: 0.17.3 -> 0.17.7
Date: Wed, 09 Dec 2026 17:05:49 +0000
Message-ID: <599708.r6265372392@nixpkgs.nixlore.dev>
In-Reply-To: <599708@nixpkgs.nixlore.dev>
References: <599708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599708#pullrequestreview-6265372392
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reviewed head 972ee238 on x86_64-linux.

Hashes and inputs check out:
- I recomputed the 0.17.7 tarball hash and it matches the PR.
- skia m158.4 is the tag skia-bindings 0.158.0 expects, and all 13 entries in skia-externals.json match skia/DEPS at m158.4.

Build and runtime:
- nix build succeeds and the 237 unit tests pass.
- The binary reports 0.17.7.
- The GUI attaches to Neovim as a UI in embedded and --server modes and exits 0 on :qa!.
- The installed desktop entry uses --no-stdin. I checked that the flag blocks piped stdin while the default still reads it, so the launcher fix works.

GHA review run: https://github.com/caverav/nixpkgs-review-gha/actions/runs/48270960465
- x86_64-linux and aarch64-linux built neovide.
- aarch64-darwin was cancelled twice before it started because of macOS runner capacity. The earlier review comment shows it built at this same head.
- x86_64-darwin is not in meta.platforms (lib.platforms.darwin only has aarch64-darwin), so that leg cannot build this package.

Two body items to settle before merge, neither is a code blocker:
1. The automation/AI policy box is unchecked. The commit has Assisted-by: Crush (gemini-4-neon), which covers the commit. Please tick the box, and keep the PR description in your own words since the policy does not allow LLM prose there.
2. Only aarch64-darwin is ticked under "Built on platform". The earlier review comment and the run above show both Linux systems building.

No code blockers from me.
