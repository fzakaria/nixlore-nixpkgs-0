From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv/meta: Propagate nonTeamMaintainers if possible
Date: Mon, 04 May 2026 08:03:24 +0000
Message-ID: <516366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516366
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the problem where if `meta` for package A is inherited from package B, both team and non-team maintainers would end up in nonTeamMaintainers, because by default it would take the value from meta.maintainers, which when accessed also contains team maintainers for backwards compatibility reasons.

Noticed in https://github.com/NixOS/nixpkgs/pull/435641#event-25075587713, where both the security team and its members were requested for review, because the PR also triggered rebuilds for `gnupg1`, and `gnupg1.meta.nonTeamMaintainers` contained all team members individually, because it was inherited from `gnupg`: https://github.com/NixOS/nixpkgs/blob/510a31f5644e010379b51ed3955c4a72ba36d73b/pkgs/tools/security/gnupg/1compat.nix#L38

With this PR, `gnupg1.meta.nonTeamMaintainers` matches `gnupg.meta.nonTeamMaintainers`, therefore fixing the problem.

## Things done
- [x] Checked that `nonTeamMaintainers` now matches

---
GitHub: https://github.com/NixOS/nixpkgs/pull/516366
base-commit: e5dcc0f042a9aff8445e971acb7d105e1862a18a
