From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ci/eval/compare: mass rebuids will ping non-relevant maintainers
Date: Tue, 05 May 2026 14:56:23 +0000
Message-ID: <516896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516896
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of the way [ci/eval/compare/maintainers.nix](https://github.com/NixOS/nixpkgs/blob/master/ci/eval/compare/maintainers.nix) is implemented, if a mass-rebuild PR edits `all-packages.nix`, maintainers for a bunch of non-relevant packages will get pinged. Specifically, it will be packages which have their `description`, `longDescription`, `maintainers`, or `teams` set in `all-packages.nix`.

As a particular example, the @NixOS/security-review team was pinged in #431131 because it's listed as a team maintainer of `git-doc`, which was among the packages rebuilt _and_ has its `description` set in `all-packages.nix`.

I see three ways to avoid/mitigate this:

1. Add an exception in `maintainers.nix` for `all-packages.nix`,
2. Move all `description`/`longDescription`/`maintainers`/`teams` settings out of `all-packages.nix`,
3. Change the "changed files" logic into a "changed file ranges" logic, to gracefully and correctly handle cases like this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516896
