From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype: 1.0.1 -> 1.1.0
Date: Sat, 10 Oct 2026 17:55:41 +0000
Message-ID: <571285.r5480198211@nixpkgs.nixlore.dev>
In-Reply-To: <571285@nixpkgs.nixlore.dev>
References: <571285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571285#pullrequestreview-5480198211
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Reviewed.

- The `cargoPatches` rationale checks out: `buildFeatures` never enables `openvino-whisper`, so dropping the `[patch.crates-io]` fork override is safe for this package, and removing the whole section from `Cargo.toml` while rewriting all four `openvino-*` lock entries to `registry+` is consistent.
- Verified all four `checksum` values in the lock rewrite against crates.io's published 0.11.0 artifacts (openvino-finder, openvino-genai, openvino-genai-sys, openvino-sys) — all match.
- nixpkgs-review built all packages on x86_64-linux (4/4) and aarch64-linux (3/3), and all CI checks pass; the fixed-output `cargoHash` matching further confirms the vendor step now succeeds.
- AI-assistance disclosure per the automation policy is present in the PR body.

Good to merge.

Reviewed-by: repparw <repparw@users.noreply.github.com>
