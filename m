From: "uwu-420" <uwu-420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [26.05] vivaldi: 8.1.4087.48 -> 8.1.4087.58
Date: Fri, 31 Jul 2026 10:12:24 +0000
Message-ID: <547706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547706
X-GitHub-Login: uwu-420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports #543292 and #546453. The two merged commits are cherry-picked in order because `release-26.05` was still on 8.1.4087.48.

#547133 handles the separate `libffmpeg.so` rpath fix. Its patch applies cleanly on top of this branch.

Tests:

- `nixpkgs-review rev HEAD --branch release-26.05 --package vivaldi --systems aarch64-linux --extra-nixpkgs-config '{ allowUnfree = true; }'`
- `NIXPKGS_ALLOW_UNFREE=1 nix build --impure --no-link --rebuild .#vivaldi` on `aarch64-linux`
- `vivaldi --version` reports `Vivaldi 8.1.4087.58 stable`
- Verified both source hashes with `nix store prefetch-file`

Automation disclosure: OpenAI Codex (GPT-5) assisted with investigating and validating this backport and drafting this PR description.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/547706
base-commit: 5b4f72e1705a63aace42900610c4db82cb4af0ec
