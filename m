From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] testers.hasPkgConfigModules: Fix meta propagation
Date: Wed, 24 Jun 2026 13:30:07 +0000
Message-ID: <534949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534949
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs to forward `nonTeamMaintainers` instead of `maintainers`, because the latter is autopopulated from the former, which in case of teams means all teams members would be added as well.

This is what caused an update to curlMinimal to request individual team members instead of just the team itself: https://github.com/NixOS/nixpkgs/pull/534906

## Things done
- [x] Tested that `nix-instantiate --eval -A tests.pkg-config.defaultPkgConfigPackages.libcurl.meta.nonTeamMaintainers` now only contains the single non-team maintainer of libcurl.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/534949
base-commit: b42da4e511d0cf195ea6074045ebbe498a4dbcf1
