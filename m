From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] srcOnly: differentiate between computed and passed `drvAttrs` via `overrideAttrs`
Date: Wed, 16 Jul 2025 22:05:43 +0000
Message-ID: <425937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425937
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd recommend reviewing this PR commit-by-commit.

As mentioned in one commit, the initial change to tests.srcOnly can be moved to any position in the chain without the tests ever breaking, i.e. `getEquivAttrs` and `.drvAttrs` is equivalent for the derivations originally tested, but not for e.g. `pkgs.git`.

Because this PR fixes the duplication of `__impureHostDeps` by `srcOnly`, we unfortunately have to deal with a darwin rebuild, though I don't see how it would break anything. (I think practically everything that depends on the node infra somehow depends on `srcOnly nodejs` which exhibits this issue. Luckily, GHC uses `srcOnly` as a builder only, so we don't have a Haskell rebuild on our hands.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/425937
base-commit: 846eb2cec070c1c7ef8033ec73b8142f6bf5ca81
