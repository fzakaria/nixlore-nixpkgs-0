From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "ci/github-script/get-pr-commit-details: output file list for merge commits"
Date: Wed, 05 Aug 2026 21:36:37 +0000
Message-ID: <549680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549680
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#548277

Merge commits can show as changing files that weren't manually edited. See e.g. `git show -m --stat 752e10e708481f7b954d8003460a82a2e557d3a6`, which came from PR #540153 (which did not edit the github-teams file). That one caused a false positive, reported at https://github.com/NixOS/nixpkgs/pull/549606#issuecomment-5195819534 and https://github.com/NixOS/nixpkgs/pull/509418#issuecomment-5195824442.

Since this wasn't really needed, remove it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/549680
base-commit: b15477f00dcc4053606e1fdee5639502f86c6e1e
