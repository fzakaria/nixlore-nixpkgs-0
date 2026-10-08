From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] copr-cli: init at 2.5
Date: Thu, 08 Oct 2026 17:02:43 +0000
Message-ID: <521630.c6064984022@nixpkgs.nixlore.dev>
In-Reply-To: <521630@nixpkgs.nixlore.dev>
References: <521630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521630#issuecomment-6064984022
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current signed candidate `a51bd51620d62399071133707bb6d6473d807bfa` includes two source-verified repairs:

- Koji's installed library files require both LGPL-2.1-only and GPL-2.0-or-later metadata. The earlier CLI review's GPL claim about `cli/koji` was incorrect; `koji/arch.py` and `koji/rpmdiff.py` confirm the GPL component.
- Supply `wget` as a PATH fallback for `download-build`, add Koji's RPM Python binding and import checks for `koji.arch`/`koji.rpmdiff`, and remove server-only `koji-sweep-db` because its required `kojihub` modules are absent from the pinned PyPI distribution.

Scoped treefmt, Nix parsing, signed normal publication/readback and [native Nixpkgs checks](https://github.com/NixOS/nixpkgs/actions/runs/37898003948) passed. A full successor Codex CLI comparison against `06253f9a5460148b720b1e60a27114736efef43a` completed without actionable findings (actual model `gpt-5.6-sol`); this is separate from the unanswered native GitHub review.

[Hosted qualification 37898302545](https://github.com/caniko/nixpkgs-review-gha/actions/runs/37898302545) **passed on exact repaired head `a51bd51620d62399071133707bb6d6473d807bfa`** for x86_64-linux, aarch64-linux and aarch64-darwin. Each system built all **ten expected Copr/Koji package and dist outputs**, with empty failed/broken/nonexistent lists. Actual worker logs ran both Python 3.13 and 3.14 import checks for `koji`, `koji.arch` and `koji.rpmdiff`, proving the RPM binding loads. Copr CLI's output references include the wget runtime fallback. All per-system/final artifacts match provider SHA-256 digests; successful cache publication and exact anonymous narinfo readback cover all thirty reported outputs. Changed-package discovery and explicit additions remained enabled. Actual checkout logs and the synthetic merge's verified parents bind integration `b35f8424b27594ddc191a2d3ba140c11ba9e1c12` to target `06253f9a5460148b720b1e60a27114736efef43a` and this head; the reported PR base is distinct from that actual checkout target. This is recorded package/import/cache qualification; upstream unit suites, manual network/service execution and NAR restore integrity are not claimed.

Accountable human review remains requested for this complete addition and its assistance/final-inclusion metadata. The original commits `41c4a85a`/`5938f53d` lack assistance trailers; their history is preserved, and the author must confirm actual original assistance facts. Once the exact current package/review/native gates pass, a Nixpkgs WRITE committer must perform protected merge-queue admission with `--match-head-commit a51bd51620d62399071133707bb6d6473d807bfa`.

AI-assisted maintenance and text: OpenCode (GPT-6.1 Sol); source diagnostics: Codex CLI (gpt-5.6-sol).
