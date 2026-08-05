From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srt-xtransmit: 0.2.0 -> 0.3.0
Date: Wed, 05 Aug 2026 21:25:54 +0000
Message-ID: <549638.r4868893508@nixpkgs.nixlore.dev>
In-Reply-To: <549638@nixpkgs.nixlore.dev>
References: <549638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549638#pullrequestreview-4868893508
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified on NixOS (x86_64-linux). LGTM 👍

**Upstream is latest**
- `v0.3.0` is the newest release *and* newest tag on `maxsharabayko/srt-xtransmit` (published 2026-08-05, not a prerelease; `releases/latest` = `v0.3.0`). Tag `v0.3.0` → commit `0838786a73b0d6251fab178cdf5eb6fadb5351b6`.

**narHash independently verified**
Recomputed the source hash straight from upstream (with submodules), not from the PR's derivation:
```
nix run nixpkgs#nix-prefetch-github -- maxsharabayko srt-xtransmit --rev v0.3.0 --fetch-submodules
# => sha256-v2JMkuSChO6SWh33qG1Js6JSOXAQls0FKFkg314ULUU=
```
Exact match to the hash in this PR (and `.gitmodules` is present at the tag, so `fetchSubmodules = true` is correct).

**Build**
`nix-build -A srt-xtransmit` builds cleanly; existing `cmakeFlags` and the custom `installPhase` still work for 0.3.0.

**Runtime**
- `srt-xtransmit --help` runs (SRT library v1.5.6), `0.3.0` baked into the store path.
- Localhost SRT loopback test: `generate` (caller) → `receive` (listener) over `127.0.0.1`, steady 20 Mbps for ~6 s. ~12.9 MB / 9496 packets received, **0 lost**; with `--enable-metrics` on both sides, no errors/warnings.

Runtime-verified, not just a build.

Reviewed-by: randomizedcoder <randomizedcoder@users.noreply.github.com>
